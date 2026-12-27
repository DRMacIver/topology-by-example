//! Fast Rust port of `tools/lean_ci_shards.py`'s hot DAG scheduling kernels:
//! - Parallel Lean file header import + line-count scanner (`scan_lean_headers`)
//! - Exact Shewchuk `fsum`, 4-CPU list-scheduling simulator (`sim_4cpu`)
//! - Critical-path-first bounded-overlap wave packer (`pack_wave_cp_first`)
//! - Multi-budget wave auto-tuner (`plan_remaining_waves`, evaluated in parallel via `rayon`)
//!
//! All module names are mapped to sorted `u32` IDs (`0..N`) so lexicographic tie-breaking is
//! integer comparison, membership checks are O(1) array lookups, and results match Python
//! bit-for-bit.

use std::cmp::Ordering;
use std::collections::BinaryHeap;
use std::fs;

const EFF_CORES_PER_RUNNER: f64 = 2.95;
const SYNC_OVERHEAD_S: f64 = 22.0;

/// Exact Shewchuk floating-point summation matching Python's `math.fsum`.
pub fn fsum(values: &[f64]) -> f64 {
    let mut partials: Vec<f64> = Vec::new();
    for &x_in in values {
        let mut x = x_in;
        let mut i = 0usize;
        for j in 0..partials.len() {
            let mut y = partials[j];
            if x.abs() < y.abs() {
                std::mem::swap(&mut x, &mut y);
            }
            let hi = x + y;
            let lo = y - (hi - x);
            if lo != 0.0 {
                partials[i] = lo;
                i += 1;
            }
            x = hi;
        }
        partials.truncate(i);
        partials.push(x);
    }
    // Final exact rounding pass matching CPython `math_fsum`:
    let mut n = partials.len();
    let mut hi = 0.0f64;
    if n > 0 {
        n -= 1;
        hi = partials[n];
        while n > 0 {
            n -= 1;
            let x = hi;
            let y = partials[n];
            hi = x + y;
            let yr = hi - x;
            let lo = y - yr;
            if lo != 0.0 {
                if n > 0 && ((lo < 0.0 && partials[n - 1] < 0.0) || (lo > 0.0 && partials[n - 1] > 0.0)) {
                    let y2 = lo * 2.0;
                    let x2 = hi + y2;
                    if y2 == x2 - hi {
                        hi = x2;
                    }
                }
                break;
            }
        }
    }
    hi
}

/// Ordered `f64` wrapper for min-heaps (non-NaN).
#[derive(Clone, Copy, Debug)]
struct OrdF64(f64);

impl PartialEq for OrdF64 {
    fn eq(&self, other: &Self) -> bool {
        self.0 == other.0
    }
}
impl Eq for OrdF64 {}
impl PartialOrd for OrdF64 {
    fn partial_cmp(&self, other: &Self) -> Option<Ordering> {
        Some(self.cmp(other))
    }
}
impl Ord for OrdF64 {
    fn cmp(&self, other: &Self) -> Ordering {
        self.0.total_cmp(&other.0)
    }
}

/// Reverse min-heap entry `(key1, key2, node_id)`.
#[derive(Clone, Copy, Eq, PartialEq)]
struct PackItem(OrdF64, OrdF64, u32);

impl Ord for PackItem {
    fn cmp(&self, other: &Self) -> Ordering {
        // Min-heap: smaller (key1, key2, id) pops FIRST -> reverse ordering for BinaryHeap
        other
            .0
            .cmp(&self.0)
            .then_with(|| other.1.cmp(&self.1))
            .then_with(|| other.2.cmp(&self.2))
    }
}
impl PartialOrd for PackItem {
    fn partial_cmp(&self, other: &Self) -> Option<Ordering> {
        Some(self.cmp(other))
    }
}

#[derive(Clone, Copy, Eq, PartialEq)]
struct SimItem(OrdF64, u32);

impl Ord for SimItem {
    fn cmp(&self, other: &Self) -> Ordering {
        other.0.cmp(&self.0).then_with(|| other.1.cmp(&self.1))
    }
}
impl PartialOrd for SimItem {
    fn partial_cmp(&self, other: &Self) -> Option<Ordering> {
        Some(self.cmp(other))
    }
}

/// Reusable scratch buffers for [`ShardGraph::sim_4cpu_with`], avoiding O(n) allocations
/// on every simulation call inside `pack_wave_cp_first`.
struct SimScratch {
    in_nodes: Vec<bool>,
    indeg: Vec<u32>,
    left: Vec<u32>,
    children: Vec<Vec<u32>>,
    rcp: Vec<f64>,
    costs: Vec<f64>,
    heavy_costs: Vec<f64>,
    order: Vec<u32>,
    ready: BinaryHeap<SimItem>,
    running: BinaryHeap<SimItem>,
    done_now: Vec<u32>,
}

impl SimScratch {
    fn new(n: usize) -> Self {
        Self {
            in_nodes: vec![false; n],
            indeg: vec![0; n],
            left: vec![0; n],
            children: vec![Vec::new(); n],
            rcp: vec![0.0; n],
            costs: Vec::new(),
            heavy_costs: Vec::new(),
            order: Vec::new(),
            ready: BinaryHeap::new(),
            running: BinaryHeap::new(),
            done_now: Vec::with_capacity(4),
        }
    }
}

struct PackScratch {
    unbuilt_start: Vec<u32>,
    unbuilt_data: Vec<u32>,
    wnodes_mask: Vec<Vec<bool>>,
    wfcp: Vec<Vec<f64>>,
    owner: Vec<i32>,
    in_wave_rem: Vec<bool>,
    in_pq: Vec<bool>,
    pq: BinaryHeap<PackItem>,
    cand_workers: Vec<usize>,
    req_owners: Vec<usize>,
    sim_nodes: Vec<u32>,
    dfs_stack: Vec<u32>,
    dup_costs: Vec<f64>,
}

impl PackScratch {
    fn new(n: usize) -> Self {
        Self {
            unbuilt_start: vec![0u32; n + 1],
            unbuilt_data: Vec::new(),
            wnodes_mask: Vec::new(),
            wfcp: Vec::new(),
            owner: vec![-1; n],
            in_wave_rem: vec![false; n],
            in_pq: vec![false; n],
            pq: BinaryHeap::new(),
            cand_workers: Vec::new(),
            req_owners: Vec::new(),
            sim_nodes: Vec::new(),
            dfs_stack: Vec::new(),
            dup_costs: Vec::new(),
        }
    }

    fn reset(&mut self, n: usize, k: usize, rem_mask: &[bool]) {
        if self.wnodes_mask.len() < k {
            self.wnodes_mask.resize_with(k, || vec![false; n]);
            self.wfcp.resize_with(k, || vec![0.0f64; n]);
        }
        for i in 0..k {
            self.wnodes_mask[i].fill(false);
            self.wfcp[i].fill(0.0);
        }
        self.owner.fill(-1);
        self.in_wave_rem.copy_from_slice(rem_mask);
        self.in_pq.fill(false);
        self.pq.clear();
        self.unbuilt_data.clear();
    }
}

/// Compact integer DAG over `0..n` (module names sorted lexicographically by the caller).
pub struct ShardGraph {
    pub n: usize,
    pub deps: Vec<Vec<u32>>,
    pub rdeps: Vec<Vec<u32>>,
    pub cpu: Vec<f64>,
    pub rcp: Vec<f64>,
}

impl ShardGraph {
    /// Topological rank of `nodes` (boolean mask), matching Python `_topo_order`.
    pub fn topo_rank(&self, in_mask: &[bool]) -> Result<Vec<u32>, String> {
        let mut indeg = vec![0u32; self.n];
        let mut rev: Vec<Vec<u32>> = vec![Vec::new(); self.n];
        let mut count = 0usize;
        for u in 0..self.n {
            if !in_mask[u] {
                continue;
            }
            count += 1;
            let mut d = 0u32;
            for &v in &self.deps[u] {
                if in_mask[v as usize] {
                    d += 1;
                    rev[v as usize].push(u as u32);
                }
            }
            indeg[u] = d;
        }
        let mut heap: BinaryHeap<std::cmp::Reverse<u32>> = BinaryHeap::new();
        for u in 0..self.n {
            if in_mask[u] && indeg[u] == 0 {
                heap.push(std::cmp::Reverse(u as u32));
            }
        }
        let mut rank = vec![u32::MAX; self.n];
        let mut idx = 0u32;
        while let Some(std::cmp::Reverse(u)) = heap.pop() {
            rank[u as usize] = idx;
            idx += 1;
            for &w in &rev[u as usize] {
                indeg[w as usize] -= 1;
                if indeg[w as usize] == 0 {
                    heap.push(std::cmp::Reverse(w));
                }
            }
        }
        if idx as usize != count {
            return Err("Cycle detected in Lean module import graph".to_string());
        }
        Ok(rank)
    }

    /// Sink targets of `nodes` ordered by `(-fcp[u], -cpu[u], u)`, matching Python `_ordered_targets`.
    pub fn ordered_targets(&self, nodes: &[u32]) -> Result<Vec<u32>, String> {
        if nodes.is_empty() {
            return Ok(Vec::new());
        }
        let mut in_set = vec![false; self.n];
        for &u in nodes {
            in_set[u as usize] = true;
        }
        let mut indeg = vec![0u32; self.n];
        let mut rev: Vec<Vec<u32>> = vec![Vec::new(); self.n];
        for &u in nodes {
            let mut d = 0u32;
            for &v in &self.deps[u as usize] {
                if in_set[v as usize] {
                    d += 1;
                    rev[v as usize].push(u);
                }
            }
            indeg[u as usize] = d;
        }
        let mut order: Vec<u32> = Vec::with_capacity(nodes.len());
        for &u in nodes {
            if indeg[u as usize] == 0 {
                order.push(u);
            }
        }
        let mut sinks: Vec<u32> = Vec::new();
        let mut head = 0usize;
        while head < order.len() {
            let u = order[head];
            head += 1;
            let ch = &rev[u as usize];
            if ch.is_empty() {
                sinks.push(u);
            } else {
                for &w in ch {
                    indeg[w as usize] -= 1;
                    if indeg[w as usize] == 0 {
                        order.push(w);
                    }
                }
            }
        }
        if order.len() != nodes.len() {
            return Err("Cycle detected in Lean module import graph".to_string());
        }
        let mut fcp = vec![0.0f64; self.n];
        for &u in &order {
            let mut best = 0.0f64;
            for &v in &self.deps[u as usize] {
                if in_set[v as usize] {
                    let fv = fcp[v as usize];
                    if fv > best {
                        best = fv;
                    }
                }
            }
            fcp[u as usize] = self.cpu[u as usize] + best;
        }
        sinks.sort_by(|&a, &b| {
            fcp[b as usize]
                .total_cmp(&fcp[a as usize])
                .then_with(|| self.cpu[b as usize].total_cmp(&self.cpu[a as usize]))
                .then_with(|| a.cmp(&b))
        });
        Ok(sinks)
    }

    /// Batch compute `(ordered_targets, total_cpu, cp, wall)` for every shard in a wave.
    pub fn wave_records(
        &self,
        shards: &[Vec<u32>],
    ) -> Result<Vec<(Vec<u32>, f64, f64, f64)>, String> {
        let mut out = Vec::with_capacity(shards.len());
        for nodes in shards {
            if nodes.is_empty() {
                out.push((Vec::new(), 0.0, 0.0, 0.0));
                continue;
            }
            let targets = self.ordered_targets(nodes)?;
            let (tot, mcp, wall) = self.sim_4cpu(nodes, None)?;
            out.push((targets, tot, mcp, wall));
        }
        Ok(out)
    }

    /// Exact lexicographic topological order matching `_topo_order(nodes, deps)`.
    pub fn topo_order_lex(&self, mask: &[bool]) -> Result<Vec<u32>, String> {
        let mut indeg = vec![0u32; self.n];
        let mut rev: Vec<Vec<u32>> = vec![Vec::new(); self.n];
        let mut count = 0usize;
        for u in 0..self.n {
            if !mask[u] {
                continue;
            }
            count += 1;
            for &v in &self.deps[u] {
                if mask[v as usize] {
                    indeg[u] += 1;
                    rev[v as usize].push(u as u32);
                }
            }
        }
        let mut heap: BinaryHeap<std::cmp::Reverse<u32>> = BinaryHeap::new();
        for u in 0..self.n {
            if mask[u] && indeg[u] == 0 {
                heap.push(std::cmp::Reverse(u as u32));
            }
        }
        let mut order = Vec::with_capacity(count);
        while let Some(std::cmp::Reverse(u)) = heap.pop() {
            order.push(u);
            for &w in &rev[u as usize] {
                indeg[w as usize] -= 1;
                if indeg[w as usize] == 0 {
                    heap.push(std::cmp::Reverse(w));
                }
            }
        }
        if order.len() != count {
            return Err("Cycle detected in Lean module import graph".to_string());
        }
        Ok(order)
    }

    /// Exact port of `_sim_4cpu(nodes, deps, cpu, topo_rank)`.
    pub fn sim_4cpu(&self, nodes: &[u32], topo_rank: Option<&[u32]>) -> Result<(f64, f64, f64), String> {
        if nodes.is_empty() {
            return Ok((0.0, 0.0, 0.0));
        }
        let mut scratch = SimScratch::new(self.n);
        self.sim_4cpu_with(&mut scratch, nodes, topo_rank, false)
    }

    /// Reusable-scratch variant of [`Self::sim_4cpu`] with O(|nodes| + |edges|) work per call.
    /// When `already_topo` is true, `nodes` is already in a valid topological order and sorting is skipped.
    fn sim_4cpu_with(
        &self,
        sc: &mut SimScratch,
        nodes: &[u32],
        topo_rank: Option<&[u32]>,
        already_topo: bool,
    ) -> Result<(f64, f64, f64), String> {
        if nodes.is_empty() {
            return Ok((0.0, 0.0, 0.0));
        }
        sc.costs.clear();
        sc.heavy_costs.clear();
        for &u in nodes {
            let uu = u as usize;
            sc.in_nodes[uu] = true;
            sc.children[uu].clear();
            let c = self.cpu[uu];
            sc.costs.push(c);
            if c >= 25.0 {
                sc.heavy_costs.push(c);
            }
        }
        let tot = fsum(&sc.costs);
        let heavy = fsum(&sc.heavy_costs);

        for &u in nodes {
            let uu = u as usize;
            let mut d = 0u32;
            for &v in &self.deps[uu] {
                if sc.in_nodes[v as usize] {
                    d += 1;
                    sc.children[v as usize].push(u);
                }
            }
            sc.indeg[uu] = d;
        }

        sc.order.clear();
        if already_topo {
            sc.order.extend_from_slice(nodes);
        } else if let Some(tr) = topo_rank {
            sc.order.extend_from_slice(nodes);
            sc.order.sort_unstable_by_key(|&u| tr[u as usize]);
        } else {
            for &u in nodes {
                let uu = u as usize;
                let d = sc.indeg[uu];
                sc.left[uu] = d;
                if d == 0 {
                    sc.order.push(u);
                }
            }
            let mut head = 0usize;
            while head < sc.order.len() {
                let u = sc.order[head];
                head += 1;
                let len = sc.children[u as usize].len();
                for idx in 0..len {
                    let w = sc.children[u as usize][idx];
                    sc.left[w as usize] -= 1;
                    if sc.left[w as usize] == 0 {
                        sc.order.push(w);
                    }
                }
            }
            if sc.order.len() != nodes.len() {
                for &u in nodes {
                    sc.in_nodes[u as usize] = false;
                }
                return Err("Cycle detected in Lean module import graph".to_string());
            }
        }

        let mut mcp = 0.0f64;
        for &u in sc.order.iter().rev() {
            let uu = u as usize;
            let mut best_child = 0.0f64;
            for &w in &sc.children[uu] {
                if sc.rcp[w as usize] > best_child {
                    best_child = sc.rcp[w as usize];
                }
            }
            let val = self.cpu[uu] + best_child;
            sc.rcp[uu] = val;
            if val > mcp {
                mcp = val;
            }
        }

        sc.ready.clear();
        for &u in nodes {
            if sc.indeg[u as usize] == 0 {
                sc.ready.push(SimItem(OrdF64(-sc.rcp[u as usize]), u));
            }
        }
        sc.running.clear();
        let mut t = 0.0f64;
        let mut max_t = 0.0f64;

        while !sc.ready.is_empty() || !sc.running.is_empty() {
            while sc.running.len() < 4 {
                let Some(SimItem(_, u)) = sc.ready.pop() else {
                    break;
                };
                let fin = t + self.cpu[u as usize];
                sc.running.push(SimItem(OrdF64(fin), u));
                if fin > max_t {
                    max_t = fin;
                }
            }
            let Some(SimItem(OrdF64(nt), u)) = sc.running.pop() else {
                break;
            };
            t = nt;
            sc.done_now.clear();
            sc.done_now.push(u);
            while let Some(&SimItem(OrdF64(ft), u2)) = sc.running.peek() {
                if ft <= t + 1e-9 {
                    sc.running.pop();
                    sc.done_now.push(u2);
                } else {
                    break;
                }
            }
            for &du in &sc.done_now {
                for &w in &sc.children[du as usize] {
                    sc.indeg[w as usize] -= 1;
                    if sc.indeg[w as usize] == 0 {
                        sc.ready.push(SimItem(OrdF64(-sc.rcp[w as usize]), w));
                    }
                }
            }
        }

        for &u in nodes {
            sc.in_nodes[u as usize] = false;
        }
        let eff_wall = (tot + 0.18 * heavy) / EFF_CORES_PER_RUNNER;
        let wall = mcp.max(eff_wall).max(max_t);
        Ok((tot, mcp, wall))
    }

    fn closure_missing_with(
        &self,
        seeds: &[u32],
        in_rem: &[bool],
        in_worker: &[bool],
        visited_gen: &mut [u32],
        gen_id: &mut u32,
        stack: &mut Vec<u32>,
    ) -> Vec<u32> {
        *gen_id = gen_id.wrapping_add(1);
        if *gen_id == 0 {
            visited_gen.fill(0);
            *gen_id = 1;
        }
        let g = *gen_id;
        stack.clear();
        for &s in seeds {
            let su = s as usize;
            // `in_worker` is downward-closed in `in_rem`: if `s` is already in `in_worker`,
            // every ancestor of `s` in `in_rem` is already in `in_worker` too.
            if in_rem[su] && !in_worker[su] && visited_gen[su] != g {
                visited_gen[su] = g;
                stack.push(s);
            }
        }
        let mut missing = Vec::new();
        while let Some(u) = stack.pop() {
            missing.push(u);
            for &v in &self.deps[u as usize] {
                let vu = v as usize;
                if in_rem[vu] && !in_worker[vu] && visited_gen[vu] != g {
                    visited_gen[vu] = g;
                    stack.push(v);
                }
            }
        }
        missing
    }

    /// Exact port of `_pack_wave_cp_first`.
    pub fn pack_wave_cp_first(
        &self,
        rem_mask: &[bool],
        done_mask: &[bool],
        speeds: &[f64],
        budget: f64,
        max_dup: f64,
        topo_rank_in: Option<&[u32]>,
    ) -> Result<(Vec<Vec<u32>>, Vec<u32>), String> {
        let mut sim_scratch = SimScratch::new(self.n);
        let mut pack_scratch = PackScratch::new(self.n);
        let mut visited_gen = vec![0u32; self.n];
        let mut gen_id = 0u32;
        self.pack_wave_cp_first_with(
            rem_mask,
            done_mask,
            speeds,
            budget,
            max_dup,
            topo_rank_in,
            &mut sim_scratch,
            &mut pack_scratch,
            &mut visited_gen,
            &mut gen_id,
        )
    }

    #[allow(clippy::too_many_arguments)]
    fn pack_wave_cp_first_with(
        &self,
        rem_mask: &[bool],
        done_mask: &[bool],
        speeds: &[f64],
        budget: f64,
        max_dup: f64,
        topo_rank_in: Option<&[u32]>,
        sim_scratch: &mut SimScratch,
        ps: &mut PackScratch,
        visited_gen: &mut [u32],
        gen_id: &mut u32,
    ) -> Result<(Vec<Vec<u32>>, Vec<u32>), String> {
        let owned_rank;
        let topo_rank = match topo_rank_in {
            Some(r) => r,
            None => {
                owned_rank = self.topo_rank(rem_mask)?;
                &owned_rank
            }
        };
        let k = speeds.len();
        ps.reset(self.n, k, rem_mask);
        let mut wnodes_list: Vec<Vec<u32>> = vec![Vec::new(); k];
        let mut wcpu = vec![0.0f64; k];
        let mut wheavy = vec![0.0f64; k];
        let mut wmax_cp = vec![0.0f64; k];
        let mut owned_list: Vec<u32> = Vec::new();

        let mut heavy_key: Vec<(bool, OrdF64, i64, usize)> = Vec::with_capacity(k);
        let mut light_key: Vec<(i64, OrdF64, usize)> = Vec::with_capacity(k);
        for i in 0..k {
            let load = (wmax_cp[i].max(wcpu[i] / EFF_CORES_PER_RUNNER) * speeds[i]).round_ties_even() as i64;
            heavy_key.push((wmax_cp[i] >= 28.0, OrdF64(speeds[i]), load, i));
            light_key.push((load, OrdF64(speeds[i]), i));
        }

        for u in 0..self.n {
            ps.unbuilt_start[u] = ps.unbuilt_data.len() as u32;
            if !rem_mask[u] {
                continue;
            }
            for &v in &self.deps[u] {
                if !done_mask[v as usize] {
                    ps.unbuilt_data.push(v);
                }
            }
            if ps.unbuilt_data.len() as u32 == ps.unbuilt_start[u] {
                ps.pq.push(PackItem(OrdF64(-self.rcp[u]), OrdF64(-self.cpu[u]), u as u32));
                ps.in_pq[u] = true;
            }
        }
        ps.unbuilt_start[self.n] = ps.unbuilt_data.len() as u32;

        while let Some(PackItem(_, _, u)) = ps.pq.pop() {
            let uu = u as usize;
            if !ps.in_wave_rem[uu] {
                continue;
            }
            let u_s = ps.unbuilt_start[uu] as usize;
            let u_e = ps.unbuilt_start[uu + 1] as usize;
            let u_unbuilt = &ps.unbuilt_data[u_s..u_e];
            if u_unbuilt.iter().any(|&v| ps.owner[v as usize] < 0) {
                continue;
            }
            ps.req_owners.clear();
            for &v in u_unbuilt {
                let ow = ps.owner[v as usize] as usize;
                if !ps.req_owners.contains(&ow) {
                    ps.req_owners.push(ow);
                }
            }

            if ps.req_owners.len() > 1 {
                if max_dup <= 0.0 {
                    continue;
                }
                ps.req_owners.sort_unstable_by(|&a, &b| {
                    OrdF64(speeds[a]).cmp(&OrdF64(speeds[b])).then_with(|| a.cmp(&b))
                });
                let mut best_cand: Option<((OrdF64, OrdF64, usize), usize, Vec<u32>)> = None;
                for &i in &ps.req_owners {
                    let mut missing = self.closure_missing_with(
                        &ps.unbuilt_data[u_s..u_e],
                        rem_mask,
                        &ps.wnodes_mask[i],
                        visited_gen,
                        gen_id,
                        &mut ps.dfs_stack,
                    );
                    if missing.iter().any(|&x| ps.owner[x as usize] < 0) {
                        continue;
                    }
                    ps.dup_costs.clear();
                    let mut dup_heavy = 0.0f64;
                    for &x in &missing {
                        let c = self.cpu[x as usize];
                        ps.dup_costs.push(c);
                        if c >= 25.0 {
                            dup_heavy += c;
                        }
                    }
                    let dup_cost = fsum(&ps.dup_costs);
                    if dup_cost > max_dup {
                        continue;
                    }
                    let dup_weighted = dup_cost * speeds[i];
                    if best_cand.as_ref().is_some_and(|(bsc, _, _)| dup_weighted > bsc.0.0) {
                        continue;
                    }
                    let tot_cpu = wcpu[i] + dup_cost + self.cpu[uu];
                    if (tot_cpu / EFF_CORES_PER_RUNNER) * speeds[i] > budget {
                        continue;
                    }
                    // Exact lower bound: sim_4cpu returns wall >= eff_wall.
                    let u_heavy = if self.cpu[uu] >= 25.0 { self.cpu[uu] } else { 0.0 };
                    let eff_lb = (tot_cpu + 0.18 * (wheavy[i] + dup_heavy + u_heavy)) / EFF_CORES_PER_RUNNER;
                    if eff_lb * speeds[i] > budget + 1e-6 {
                        continue;
                    }
                    missing.sort_unstable_by_key(|&x| topo_rank[x as usize]);
                    ps.sim_nodes.clear();
                    ps.sim_nodes.extend_from_slice(&wnodes_list[i]);
                    ps.sim_nodes.extend_from_slice(&missing);
                    if !ps.wnodes_mask[i][uu] {
                        ps.sim_nodes.push(u);
                    }
                    let (_, _, est_w_raw) = self.sim_4cpu_with(sim_scratch, &ps.sim_nodes, Some(topo_rank), true)?;
                    let est_w = est_w_raw * speeds[i];
                    if est_w <= budget {
                        let sc = (OrdF64(dup_weighted), OrdF64(est_w), i);
                        if best_cand.as_ref().map_or(true, |(bsc, _, _)| sc < *bsc) {
                            best_cand = Some((sc, i, missing));
                        }
                    }
                }
                let Some((_, i, mut missing)) = best_cand else {
                    continue;
                };
                if !missing.contains(&u) {
                    missing.push(u);
                }
                for x in missing {
                    let xx = x as usize;
                    if !ps.wnodes_mask[i][xx] {
                        ps.wnodes_mask[i][xx] = true;
                        wnodes_list[i].push(x);
                        wcpu[i] += self.cpu[xx];
                        if self.cpu[xx] >= 25.0 {
                            wheavy[i] += self.cpu[xx];
                        }
                        let mut dep_max = 0.0f64;
                        for &v in &self.deps[xx] {
                            if ps.wnodes_mask[i][v as usize] && ps.wfcp[i][v as usize] > dep_max {
                                dep_max = ps.wfcp[i][v as usize];
                            }
                        }
                        let xf = self.cpu[xx] + dep_max;
                        ps.wfcp[i][xx] = xf;
                        if xf > wmax_cp[i] {
                            wmax_cp[i] = xf;
                        }
                    }
                }
                let load = (wmax_cp[i].max(wcpu[i] / EFF_CORES_PER_RUNNER) * speeds[i]).round_ties_even() as i64;
                heavy_key[i] = (wmax_cp[i] >= 28.0, OrdF64(speeds[i]), load, i);
                light_key[i] = (load, OrdF64(speeds[i]), i);
                ps.owner[uu] = i as i32;
                owned_list.push(u);
                ps.in_wave_rem[uu] = false;
            } else {
                ps.cand_workers.clear();
                if ps.req_owners.len() == 1 {
                    ps.cand_workers.push(ps.req_owners[0]);
                } else {
                    ps.cand_workers.extend(0..k);
                    if self.cpu[uu] >= 28.0 {
                        ps.cand_workers.sort_unstable_by_key(|&idx| heavy_key[idx]);
                    } else {
                        ps.cand_workers.sort_unstable_by_key(|&idx| light_key[idx]);
                    }
                }

                let mut chosen: Option<(usize, f64, f64, f64)> = None;
                for &i in &ps.cand_workers {
                    let mut dep_max = 0.0f64;
                    for &v in &ps.unbuilt_data[u_s..u_e] {
                        if ps.wfcp[i][v as usize] > dep_max {
                            dep_max = ps.wfcp[i][v as usize];
                        }
                    }
                    let uf = self.cpu[uu] + dep_max;
                    let ncp = wmax_cp[i].max(uf);
                    let ncpu = wcpu[i] + self.cpu[uu];
                    let nw = ncp.max(ncpu / EFF_CORES_PER_RUNNER) * speeds[i];
                    if nw <= budget {
                        if nw > budget * 0.85 && wnodes_list[i].len() >= 4 {
                            let h_add = if self.cpu[uu] >= 25.0 { self.cpu[uu] } else { 0.0 };
                            let eff = (ncpu + 0.18 * (wheavy[i] + h_add)) / EFF_CORES_PER_RUNNER;
                            if eff * speeds[i] > budget + 1e-6 {
                                continue;
                            }
                            let bound = ncp.max(eff).max(ncpu / 4.0 + 0.75 * ncp);
                            if bound * speeds[i] > budget - 1e-6 {
                                ps.sim_nodes.clear();
                                ps.sim_nodes.extend_from_slice(&wnodes_list[i]);
                                if !ps.wnodes_mask[i][uu] {
                                    ps.sim_nodes.push(u);
                                }
                                let (_, _, sim_w) = self.sim_4cpu_with(sim_scratch, &ps.sim_nodes, Some(topo_rank), true)?;
                                if sim_w * speeds[i] > budget {
                                    continue;
                                }
                            }
                        }
                        chosen = Some((i, uf, ncp, ncpu));
                        break;
                    }
                }

                if chosen.is_none() && ps.req_owners.is_empty() {
                    let mut empty: Vec<usize> = (0..k).filter(|&j| wnodes_list[j].is_empty()).collect();
                    empty.sort_unstable_by(|&a, &b| {
                        OrdF64(speeds[a]).cmp(&OrdF64(speeds[b])).then_with(|| a.cmp(&b))
                    });
                    if let Some(&i) = empty.first() {
                        chosen = Some((i, self.cpu[uu], self.cpu[uu], self.cpu[uu]));
                    }
                }

                let Some((i, uf, ncp, ncpu)) = chosen else {
                    continue;
                };
                ps.wnodes_mask[i][uu] = true;
                wnodes_list[i].push(u);
                ps.owner[uu] = i as i32;
                owned_list.push(u);
                ps.wfcp[i][uu] = uf;
                wmax_cp[i] = ncp;
                wcpu[i] = ncpu;
                let load = (wmax_cp[i].max(wcpu[i] / EFF_CORES_PER_RUNNER) * speeds[i]).round_ties_even() as i64;
                heavy_key[i] = (wmax_cp[i] >= 28.0, OrdF64(speeds[i]), load, i);
                light_key[i] = (load, OrdF64(speeds[i]), i);
                if self.cpu[uu] >= 25.0 {
                    wheavy[i] += self.cpu[uu];
                }
                ps.in_wave_rem[uu] = false;
            }

            for &w in &self.rdeps[uu] {
                let ww = w as usize;
                if ps.in_wave_rem[ww] && !ps.in_pq[ww] {
                    let ws = ps.unbuilt_start[ww] as usize;
                    let we = ps.unbuilt_start[ww + 1] as usize;
                    let w_unbuilt = &ps.unbuilt_data[ws..we];
                    if w_unbuilt.iter().all(|&v| ps.owner[v as usize] >= 0) {
                        let ok = if max_dup > 0.0 {
                            true
                        } else {
                            let first = w_unbuilt.first().map(|&v| ps.owner[v as usize]);
                            w_unbuilt.iter().all(|&v| Some(ps.owner[v as usize]) == first)
                        };
                        if ok {
                            ps.pq.push(PackItem(OrdF64(-self.rcp[ww]), OrdF64(-self.cpu[ww]), w));
                            ps.in_pq[ww] = true;
                        }
                    }
                }
            }
        }

        if owned_list.is_empty() {
            let mut seeds: Vec<u32> = (0..self.n as u32)
                .filter(|&x| {
                    let xu = x as usize;
                    rem_mask[xu] && ps.unbuilt_start[xu] == ps.unbuilt_start[xu + 1]
                })
                .collect();
            seeds.sort_unstable_by(|&a, &b| {
                OrdF64(-self.rcp[a as usize])
                    .cmp(&OrdF64(-self.rcp[b as usize]))
                    .then_with(|| a.cmp(&b))
            });
            for u in seeds {
                let i = (0..k)
                    .min_by(|&a, &b| {
                        OrdF64(wcpu[a] * speeds[a])
                            .cmp(&OrdF64(wcpu[b] * speeds[b]))
                            .then_with(|| OrdF64(speeds[a]).cmp(&OrdF64(speeds[b])))
                            .then_with(|| a.cmp(&b))
                    })
                    .unwrap();
                ps.wnodes_mask[i][u as usize] = true;
                wnodes_list[i].push(u);
                ps.owner[u as usize] = i as i32;
                owned_list.push(u);
                wcpu[i] += self.cpu[u as usize];
            }
        }

        Ok((wnodes_list, owned_list))
    }

    /// Exact port of `_plan_remaining_waves` (evaluates the 6 budgets in parallel with rayon).
    #[allow(clippy::too_many_arguments)]
    pub fn plan_remaining_waves(
        &self,
        rem0: &[u32],
        done0: &[u32],
        base_merge: &[u32],
        worker_ids: &[String],
        speeds: &[f64],
        start_wave: usize,
        max_waves: usize,
        budgets: &[f64],
        fallback_budget: f64,
        silo_rejoin_candidates: &[(String, f64, f64)],
        elapsed_before_start: f64,
    ) -> Result<PlanResult, String> {
        if rem0.is_empty() {
            return Ok(PlanResult {
                waves: Vec::new(),
                extra_merge: Vec::new(),
                mode: "empty_tail",
                budget_s: 0.0,
                md1: 0.0,
                md: 0.0,
                est_rem_score_s: None,
                silo_rejoin: Vec::new(),
                wave_rosters: Vec::new(),
            });
        }
        let mut rem0_mask = vec![false; self.n];
        for &u in rem0 {
            rem0_mask[u as usize] = true;
        }
        let mut done0_mask = vec![false; self.n];
        for &u in done0 {
            done0_mask[u as usize] = true;
        }
        let (_, _, base_mw) = self.sim_4cpu(base_merge, None)?;
        let rem_slots = max_waves.saturating_sub(start_wave).max(1);

        if rem0.len() <= 25 || rem_slots == 1 {
            let (wn, wd) = self.pack_wave_cp_first(&rem0_mask, &done0_mask, speeds, 1e9, 45.0, None)?;
            let mut wd_mask = vec![false; self.n];
            for &u in &wd {
                wd_mask[u as usize] = true;
            }
            let leftover: Vec<u32> = rem0.iter().copied().filter(|&u| !wd_mask[u as usize]).collect();
            return Ok(PlanResult {
                waves: vec![(wn, wd)],
                extra_merge: leftover,
                mode: "single_tail",
                budget_s: 0.0,
                md1: 45.0,
                md: 45.0,
                est_rem_score_s: None,
                silo_rejoin: Vec::new(),
                wave_rosters: Vec::new(),
            });
        }

        let topo_rank0 = self.topo_rank(&rem0_mask)?;
        let eval_budget = |budget: f64| -> Result<Option<(f64, PlanResult)>, String> {
            let (md1, md) = (24.0f64, 36.0f64);
            let mut rem_mask = rem0_mask.clone();
            let mut rem_count = rem0.len();
            let mut done_mask = done0_mask.clone();
            let mut waves_out: Vec<(Vec<Vec<u32>>, Vec<u32>)> = Vec::new();
            let mut wave_rosters: Vec<(Vec<String>, Vec<f64>)> = Vec::new();
            let mut rejoin_map: Vec<(String, usize)> = Vec::new();
            let mut tot_wall = 0.0f64;
            let mut t_start = elapsed_before_start;
            let mut extra_merge: Vec<u32> = Vec::new();
            let mut sim_scratch = SimScratch::new(self.n);
            let mut pack_scratch = PackScratch::new(self.n);
            let mut visited_gen = vec![0u32; self.n];
            let mut gen_id = 0u32;

            for wi in start_wave..max_waves {
                if rem_count == 0 {
                    break;
                }
                if rem_count <= 25 {
                    let mut cand: Vec<u32> = base_merge.to_vec();
                    let mut seen_cand = vec![false; self.n];
                    for &u in base_merge {
                        seen_cand[u as usize] = true;
                    }
                    let mut rem_vec = Vec::with_capacity(rem_count);
                    for u in 0..self.n as u32 {
                        if rem_mask[u as usize] {
                            rem_vec.push(u);
                            if !seen_cand[u as usize] {
                                cand.push(u);
                            }
                        }
                    }
                    let (_, _, mw_cand) = self.sim_4cpu_with(&mut sim_scratch, &cand, None, false)?;
                    if mw_cand <= 14.0f64.max(base_mw + 8.0) {
                        extra_merge = rem_vec;
                        rem_mask.fill(false);
                        rem_count = 0;
                        break;
                    }
                }

                let mut cur_workers: Vec<String> = worker_ids.to_vec();
                let mut cur_speeds: Vec<f64> = speeds.to_vec();
                if !silo_rejoin_candidates.is_empty() && wi >= 6 {
                    for (sw, sw_sp, est_fin) in silo_rejoin_candidates {
                        if rejoin_map.iter().any(|(k, _)| k == sw) {
                            cur_workers.push(sw.clone());
                            cur_speeds.push(*sw_sp);
                        } else if wi == 6 && est_fin + 25.0 <= t_start {
                            rejoin_map.push((sw.clone(), wi));
                            cur_workers.push(sw.clone());
                            let bumped = ((sw_sp * 1.20) * 10000.0).round_ties_even() / 10000.0;
                            cur_speeds.push(bumped);
                        }
                    }
                }

                let (wn, wd) = self.pack_wave_cp_first_with(
                    &rem_mask,
                    &done_mask,
                    &cur_speeds,
                    budget,
                    if wi == 1 { md1 } else { md },
                    Some(&topo_rank0),
                    &mut sim_scratch,
                    &mut pack_scratch,
                    &mut visited_gen,
                    &mut gen_id,
                )?;
                let mut w_wall = 0.0f64;
                for i in 0..cur_workers.len() {
                    if !wn[i].is_empty() {
                        let (_, _, sw) = self.sim_4cpu_with(&mut sim_scratch, &wn[i], Some(&topo_rank0), true)?;
                        let wall = cur_speeds[i] * sw;
                        if wall > w_wall {
                            w_wall = wall;
                        }
                    }
                }
                tot_wall += w_wall;
                t_start += w_wall + SYNC_OVERHEAD_S;
                for &u in &wd {
                    done_mask[u as usize] = true;
                    if rem_mask[u as usize] {
                        rem_mask[u as usize] = false;
                        rem_count -= 1;
                    }
                }
                waves_out.push((wn, wd));
                wave_rosters.push((cur_workers, cur_speeds));
            }

            if rem_count > 0 {
                return Ok(None);
            }
            let sync = waves_out.len() as f64 * SYNC_OVERHEAD_S;
            let mut merge_all: Vec<u32> = base_merge.to_vec();
            let mut seen = vec![false; self.n];
            for &u in base_merge {
                seen[u as usize] = true;
            }
            for &u in &extra_merge {
                if !seen[u as usize] {
                    merge_all.push(u);
                }
            }
            let (_, _, mw_tot) = self.sim_4cpu_with(&mut sim_scratch, &merge_all, None, false)?;
            let extra_mw = (mw_tot - base_mw).max(0.0);
            let score = tot_wall + sync + extra_mw;
            let has_rejoin = !rejoin_map.is_empty();
            Ok(Some((
                score,
                PlanResult {
                    waves: waves_out,
                    extra_merge,
                    mode: "cp_first_autotune",
                    budget_s: budget,
                    md1,
                    md,
                    est_rem_score_s: Some((score * 10.0).round_ties_even() / 10.0),
                    silo_rejoin: rejoin_map,
                    wave_rosters: if has_rejoin { wave_rosters } else { Vec::new() },
                },
            )))
        };

        let results: Vec<Result<Option<(f64, PlanResult)>, String>> =
            crate::par::map_indexed(budgets, 0, 1, |&b| eval_budget(b));
        let mut best: Option<(f64, PlanResult)> = None;
        for r in results {
            if let Some((score, plan)) = r? {
                if best.as_ref().map_or(true, |(bs, _)| score < *bs) {
                    best = Some((score, plan));
                }
            }
        }
        if let Some((_, plan)) = best {
            return Ok(plan);
        }

        // Fallback path
        let mut rem_mask = rem0_mask;
        let mut rem_count = rem0.len();
        let mut done_mask = done0_mask;
        let mut waves_out = Vec::new();
        let mut sim_scratch = SimScratch::new(self.n);
        let mut pack_scratch = PackScratch::new(self.n);
        let mut visited_gen = vec![0u32; self.n];
        let mut gen_id = 0u32;
        for wi in start_wave..max_waves {
            if rem_count == 0 {
                break;
            }
            let b = if wi == max_waves - 1 { 1e9 } else { fallback_budget };
            let (wn, wd) = self.pack_wave_cp_first_with(
                &rem_mask,
                &done_mask,
                speeds,
                b,
                80.0,
                Some(&topo_rank0),
                &mut sim_scratch,
                &mut pack_scratch,
                &mut visited_gen,
                &mut gen_id,
            )?;
            for &u in &wd {
                done_mask[u as usize] = true;
                if rem_mask[u as usize] {
                    rem_mask[u as usize] = false;
                    rem_count -= 1;
                }
            }
            waves_out.push((wn, wd));
        }
        let leftover: Vec<u32> = (0..self.n as u32).filter(|&u| rem_mask[u as usize]).collect();
        Ok(PlanResult {
            waves: waves_out,
            extra_merge: leftover,
            mode: "cp_first_fallback",
            budget_s: fallback_budget,
            md1: 0.0,
            md: 0.0,
            est_rem_score_s: None,
            silo_rejoin: Vec::new(),
            wave_rosters: Vec::new(),
        })
    }
}

pub struct PlanResult {
    pub waves: Vec<(Vec<Vec<u32>>, Vec<u32>)>,
    pub extra_merge: Vec<u32>,
    pub mode: &'static str,
    pub budget_s: f64,
    pub md1: f64,
    pub md: f64,
    pub est_rem_score_s: Option<f64>,
    pub silo_rejoin: Vec<(String, usize)>,
    pub wave_rosters: Vec<(Vec<String>, Vec<f64>)>,
}

/// Scan Lean file headers in parallel to extract top-of-file imports and line counts
/// matching `tools/lean_ci_shards.py::_scan_header_imports` + `raw.count(b"\n") + 1`.
/// When `need_lines` is provided, files with `need_lines[i] == false` only read the header
/// prefix (in 4KB chunks) and return `0` for the line count.
pub fn scan_lean_headers(
    paths: &[String],
    need_lines: Option<&[bool]>,
) -> Result<Vec<(Vec<String>, usize)>, String> {
    use std::io::Read;
    let n = paths.len();
    let nthreads = crate::par::thread_count(n, 0, 16);
    let scan_one = |i: usize, buf: &mut Vec<u8>| -> Result<(Vec<String>, usize), String> {
        let p = &paths[i];
        let want_lines = need_lines.map_or(true, |nl| nl[i]);
        if want_lines {
            buf.clear();
            let mut f = fs::File::open(p).map_err(|e| format!("{p}: {e}"))?;
            f.read_to_end(buf).map_err(|e| format!("{p}: {e}"))?;
            let lines_count = memchr::memchr_iter(b'\n', buf).count() + 1;
            let imports = scan_header_imports_bytes(buf);
            Ok((imports, lines_count))
        } else {
            let imports = scan_header_imports_prefix(std::path::Path::new(p))?;
            Ok((imports, 0))
        }
    };
    if nthreads <= 1 {
        let mut buf = Vec::with_capacity(16384);
        let mut out = Vec::with_capacity(n);
        for i in 0..n {
            out.push(scan_one(i, &mut buf)?);
        }
        return Ok(out);
    }
    let next = std::sync::atomic::AtomicUsize::new(0);
    let batch = 16usize;
    let per_thread: Vec<Result<Vec<(usize, (Vec<String>, usize))>, String>> =
        std::thread::scope(|scope| {
            let next_ref = &next;
            let handles: Vec<_> = (0..nthreads)
                .map(|_| {
                    scope.spawn(move || {
                        let mut buf = Vec::with_capacity(16384);
                        let mut local = Vec::with_capacity(n / nthreads + batch);
                        loop {
                            let start = next_ref.fetch_add(batch, std::sync::atomic::Ordering::Relaxed);
                            if start >= n {
                                break;
                            }
                            let end = (start + batch).min(n);
                            for i in start..end {
                                local.push((i, scan_one(i, &mut buf)?));
                            }
                        }
                        Ok(local)
                    })
                })
                .collect();
            handles.into_iter().map(|h| h.join().expect("scan_lean_headers panicked")).collect()
        });
    let mut out: Vec<Option<(Vec<String>, usize)>> = vec![None; n];
    for part in per_thread {
        for (i, v) in part? {
            out[i] = Some(v);
        }
    }
    Ok(out.into_iter().map(|v| v.expect("missing scan entry")).collect())
}

/// Read only the header prefix of a `.lean` file in 4KB chunks using the exact same
/// line grammar as `scan_header_imports_bytes`.
fn scan_header_imports_prefix(path: &std::path::Path) -> Result<Vec<String>, String> {
    use std::io::Read;
    let mut file = fs::File::open(path).map_err(|e| format!("{}: {e}", path.display()))?;
    let mut buf = [0u8; 4096];
    let mut carry: Vec<u8> = Vec::new();
    let mut ds: Vec<String> = Vec::new();
    let mut in_block: i32 = 0;

    loop {
        let n = file.read(&mut buf).map_err(|e| format!("{}: {e}", path.display()))?;
        let eof = n == 0;
        if n > 0 {
            carry.extend_from_slice(&buf[..n]);
        }
        let mut start = 0usize;
        let len = carry.len();
        let mut done = false;
        while start < len {
            let nl = memchr::memchr(b'\n', &carry[start..len]);
            let line_end = match nl {
                Some(rel) => start + rel,
                None if eof => len,
                None => break,
            };
            let line = carry[start..line_end].strip_suffix(b"\r").unwrap_or(&carry[start..line_end]);
            let st = trim_ascii_bytes(line);
            if !st.is_empty() {
                if in_block > 0 {
                    in_block += count_pair(st, b'/', b'-') - count_pair(st, b'-', b'/');
                    if in_block < 0 {
                        in_block = 0;
                    }
                } else if st.starts_with(b"--") {
                    // line comment
                } else if st.starts_with(b"/-") {
                    in_block = count_pair(st, b'/', b'-') - count_pair(st, b'-', b'/');
                    if in_block < 0 {
                        in_block = 0;
                    }
                } else if !is_header_keyword(st) {
                    if let Some(mod_name) = match_import_line(st) {
                        if !ds.iter().any(|s| s == mod_name) {
                            ds.push(mod_name.to_string());
                        }
                    } else {
                        done = true;
                        break;
                    }
                }
            }
            start = if nl.is_some() { line_end + 1 } else { len };
        }
        if done || eof {
            break;
        }
        carry.drain(..start);
    }
    Ok(ds)
}

fn scan_header_imports_bytes(raw: &[u8]) -> Vec<String> {
    let mut ds: Vec<String> = Vec::new();
    let mut in_block: i32 = 0;
    for line in raw.split(|&b| b == b'\n') {
        let line = line.strip_suffix(b"\r").unwrap_or(line);
        let st = trim_ascii_bytes(line);
        if st.is_empty() {
            continue;
        }
        if in_block > 0 {
            in_block += count_pair(st, b'/', b'-') - count_pair(st, b'-', b'/');
            if in_block < 0 {
                in_block = 0;
            }
            continue;
        }
        if st.starts_with(b"--") {
            continue;
        }
        if st.starts_with(b"/-") {
            in_block = count_pair(st, b'/', b'-') - count_pair(st, b'-', b'/');
            if in_block < 0 {
                in_block = 0;
            }
            continue;
        }
        if is_header_keyword(st) {
            continue;
        }
        if let Some(mod_name) = match_import_line(st) {
            if !ds.iter().any(|s| s == mod_name) {
                ds.push(mod_name.to_string());
            }
            continue;
        }
        break;
    }
    ds
}

/// Whether a trimmed header line is `module` or `prelude`, possibly followed by a line comment.
fn is_header_keyword(st: &[u8]) -> bool {
    let code = match st.windows(2).position(|w| w == b"--") {
        Some(i) => trim_ascii_bytes(&st[..i]),
        None => st,
    };
    code == b"module" || code == b"prelude"
}

fn trim_ascii_bytes(b: &[u8]) -> &[u8] {
    let start = b
        .iter()
        .position(|c| !matches!(c, b' ' | b'\t' | b'\r' | b'\n' | 0x0b | 0x0c))
        .unwrap_or(b.len());
    let end = b
        .iter()
        .rposition(|c| !matches!(c, b' ' | b'\t' | b'\r' | b'\n' | 0x0b | 0x0c))
        .map_or(start, |i| i + 1);
    &b[start..end]
}

fn count_pair(b: &[u8], a: u8, c: u8) -> i32 {
    let mut count = 0i32;
    let mut i = 0;
    while i + 1 < b.len() {
        if b[i] == a && b[i + 1] == c {
            count += 1;
            i += 2;
        } else {
            i += 1;
        }
    }
    count
}

/// Match `^\s*(?:public\s+|meta\s+|private\s+)*import\s+(?:all\s+)?([A-Za-z0-9_.]+)`
fn match_import_line(mut s: &[u8]) -> Option<&str> {
    loop {
        if let Some(r) = s.strip_prefix(b"public") {
            let t = trim_start_ws(r);
            if t.len() < r.len() {
                s = t;
                continue;
            }
        }
        if let Some(r) = s.strip_prefix(b"meta") {
            let t = trim_start_ws(r);
            if t.len() < r.len() {
                s = t;
                continue;
            }
        }
        if let Some(r) = s.strip_prefix(b"private") {
            let t = trim_start_ws(r);
            if t.len() < r.len() {
                s = t;
                continue;
            }
        }
        break;
    }
    let r = s.strip_prefix(b"import")?;
    let mut t = trim_start_ws(r);
    if t.len() == r.len() {
        return None;
    }
    if let Some(r2) = t.strip_prefix(b"all") {
        let t2 = trim_start_ws(r2);
        if t2.len() < r2.len() {
            t = t2;
        }
    }
    let end = t
        .iter()
        .position(|&c| !(c.is_ascii_alphanumeric() || c == b'_' || c == b'.'))
        .unwrap_or(t.len());
    if end == 0 {
        return None;
    }
    std::str::from_utf8(&t[..end]).ok()
}

/// Strip nested `/- ... -/` and `-- ...` comments from a single header line, updating `depth`.
fn strip_header_line_comments(line: &[u8], depth: &mut usize) -> Vec<u8> {
    let mut out = Vec::with_capacity(line.len());
    let mut i = 0;
    let n = line.len();
    while i < n {
        if i + 1 < n && line[i] == b'/' && line[i + 1] == b'-' {
            *depth += 1;
            i += 2;
        } else if *depth > 0 && i + 1 < n && line[i] == b'-' && line[i + 1] == b'/' {
            *depth -= 1;
            i += 2;
        } else if *depth == 0 {
            if i + 1 < n && line[i] == b'-' && line[i + 1] == b'-' {
                break;
            }
            out.push(line[i]);
            i += 1;
        } else {
            i += 1;
        }
    }
    out
}

/// Read only the header of a `.lean` file (in 4KB chunks) and extract its ordered imports,
/// matching `lean_dependencies.imports` / `check_no_wip_imports.header_imports`.
fn scan_header_imports_fast(path: &std::path::Path) -> Result<Vec<String>, String> {
    use std::io::Read;
    let mut file = fs::File::open(path).map_err(|e| format!("{}: {e}", path.display()))?;
    let mut buf = [0u8; 4096];
    let mut carry: Vec<u8> = Vec::new();
    let mut imports: Vec<String> = Vec::new();
    let mut depth = 0usize;

    loop {
        let n = file.read(&mut buf).map_err(|e| format!("{}: {e}", path.display()))?;
        let eof = n == 0;
        if n > 0 {
            carry.extend_from_slice(&buf[..n]);
        }
        let mut start = 0usize;
        let len = carry.len();
        let mut done = false;
        while start < len {
            let nl = carry[start..len].iter().position(|&b| b == b'\n');
            let line_end = match nl {
                Some(rel) => start + rel,
                None if eof => len,
                None => break,
            };
            let mut line = &carry[start..line_end];
            if line.ends_with(b"\r") {
                line = &line[..line.len() - 1];
            }
            let code = strip_header_line_comments(line, &mut depth);
            let st = trim_ascii_bytes(&code);
            if !st.is_empty() && st != b"module" && st != b"prelude" {
                if let Some(m) = match_import_line(st) {
                    imports.push(m.to_string());
                } else if !contains_word_import(st) {
                    done = true;
                    break;
                }
            }
            start = if nl.is_some() { line_end + 1 } else { len };
        }
        if done || eof {
            break;
        }
        carry.drain(..start);
    }
    Ok(imports)
}

fn contains_word_import(s: &[u8]) -> bool {
    let needle = b"import";
    if s.len() < needle.len() {
        return false;
    }
    for i in 0..=s.len() - needle.len() {
        if &s[i..i + needle.len()] == needle {
            let left_ok = i == 0 || !(s[i - 1].is_ascii_alphanumeric() || s[i - 1] == b'_');
            let right_ok = i + needle.len() == s.len()
                || !(s[i + needle.len()].is_ascii_alphanumeric() || s[i + needle.len()] == b'_');
            if left_ok && right_ok {
                return true;
            }
        }
    }
    false
}

/// Walk a Lean source directory in Rust (skipping `.lake*`, `exclude_top` at top level, and
/// `exclude_any` at any path component) and extract header imports in parallel.
/// Returns sorted `(relative_posix_path, imports)` pairs.
pub fn scan_lean_dir_imports(
    root: &str,
    exclude_top: &[String],
    exclude_any: &[String],
) -> Result<Vec<(String, Vec<String>)>, String> {
    use std::path::{Path, PathBuf};

    fn walk(
        dir: &Path,
        root: &Path,
        depth: usize,
        exclude_top: &[String],
        exclude_any: &[String],
        out: &mut Vec<(String, PathBuf)>,
    ) -> Result<(), String> {
        let entries = fs::read_dir(dir).map_err(|e| format!("{}: {e}", dir.display()))?;
        for entry in entries {
            let entry = entry.map_err(|e| format!("{}: {e}", dir.display()))?;
            let name_os = entry.file_name();
            let Some(name) = name_os.to_str() else {
                continue;
            };
            if name.starts_with(".lake") {
                continue;
            }
            if depth == 0 && exclude_top.iter().any(|x| x == name) {
                continue;
            }
            if exclude_any.iter().any(|x| x == name) {
                continue;
            }
            let path = entry.path();
            let ft = entry.file_type().map_err(|e| format!("{}: {e}", path.display()))?;
            if ft.is_dir() {
                walk(&path, root, depth + 1, exclude_top, exclude_any, out)?;
            } else if ft.is_file() && name.ends_with(".lean") {
                let rel = path
                    .strip_prefix(root)
                    .map_err(|e| format!("{}: {e}", path.display()))?;
                let posix = rel
                    .components()
                    .map(|c| c.as_os_str().to_string_lossy())
                    .collect::<Vec<_>>()
                    .join("/");
                out.push((posix, path));
            }
        }
        Ok(())
    }

    let root_path = Path::new(root);
    if !root_path.is_dir() {
        return Ok(Vec::new());
    }
    let mut files: Vec<(String, PathBuf)> = Vec::new();
    walk(root_path, root_path, 0, exclude_top, exclude_any, &mut files)?;
    files.sort_by(|a, b| a.0.cmp(&b.0));

    crate::par::try_map_indexed(&files, 0, 16, |(rel, path)| {
        let imps = scan_header_imports_fast(path)?;
        Ok::<(String, Vec<String>), String>((rel.clone(), imps))
    })
}

fn trim_start_ws(b: &[u8]) -> &[u8] {
    let start = b
        .iter()
        .position(|c| !matches!(c, b' ' | b'\t' | b'\r' | b'\n' | 0x0b | 0x0c))
        .unwrap_or(b.len());
    &b[start..]
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn fsum_exact() {
        assert_eq!(fsum(&[0.1, 0.2, 0.3]), 0.6);
        assert_eq!(fsum(&[0.3, 0.2, 0.1]), 0.6);
        assert_eq!(fsum(&[1e100, 1.0, -1e100]), 1.0);
    }

    #[test]
    fn sim_4cpu_simple() {
        let g = ShardGraph {
            n: 3,
            deps: vec![vec![], vec![], vec![]],
            rdeps: vec![vec![], vec![], vec![]],
            cpu: vec![0.1, 0.2, 0.3],
            rcp: vec![0.1, 0.2, 0.3],
        };
        let (tot, mcp, _wall) = g.sim_4cpu(&[0, 1, 2], None).unwrap();
        assert_eq!(tot, 0.6);
        assert_eq!(mcp, 0.3);
    }
}
