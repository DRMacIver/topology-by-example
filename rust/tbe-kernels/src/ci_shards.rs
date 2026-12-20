//! Fast Rust port of `tools/lean_ci_shards.py`'s hot DAG scheduling kernels:
//! - Parallel Lean file header import + line-count scanner (`scan_lean_headers`)
//! - Exact Shewchuk `fsum`, 4-CPU list-scheduling simulator (`sim_4cpu`)
//! - Critical-path-first bounded-overlap wave packer (`pack_wave_cp_first`)
//! - Multi-budget wave auto-tuner (`plan_remaining_waves`, evaluated in parallel via `rayon`)
//!
//! All module names are mapped to sorted `u32` IDs (`0..N`) so lexicographic tie-breaking is
//! integer comparison, membership checks are O(1) array lookups, and results match Python
//! bit-for-bit.

use rayon::prelude::*;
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

    /// Exact port of `_sim_4cpu(nodes, deps, cpu, topo_rank)`.
    pub fn sim_4cpu(&self, nodes: &[u32], topo_rank: Option<&[u32]>) -> Result<(f64, f64, f64), String> {
        if nodes.is_empty() {
            return Ok((0.0, 0.0, 0.0));
        }
        let mut in_nodes = vec![false; self.n];
        let mut costs = Vec::with_capacity(nodes.len());
        let mut heavy_costs = Vec::new();
        for &u in nodes {
            in_nodes[u as usize] = true;
            let c = self.cpu[u as usize];
            costs.push(c);
            if c >= 25.0 {
                heavy_costs.push(c);
            }
        }
        let tot = fsum(&costs);
        let heavy = fsum(&heavy_costs);

        let mut indeg = vec![0u32; self.n];
        let mut children: Vec<Vec<u32>> = vec![Vec::new(); self.n];
        for &u in nodes {
            let mut d = 0u32;
            for &v in &self.deps[u as usize] {
                if in_nodes[v as usize] {
                    d += 1;
                    children[v as usize].push(u);
                }
            }
            indeg[u as usize] = d;
        }

        let order: Vec<u32> = if let Some(tr) = topo_rank {
            let mut ord = nodes.to_vec();
            ord.sort_unstable_by_key(|&u| tr[u as usize]);
            ord
        } else {
            let mut left = indeg.clone();
            let mut ord = Vec::with_capacity(nodes.len());
            for &u in nodes {
                if indeg[u as usize] == 0 {
                    ord.push(u);
                }
            }
            let mut head = 0usize;
            while head < ord.len() {
                let u = ord[head];
                head += 1;
                for &w in &children[u as usize] {
                    left[w as usize] -= 1;
                    if left[w as usize] == 0 {
                        ord.push(w);
                    }
                }
            }
            if ord.len() != nodes.len() {
                return Err("Cycle detected in Lean module import graph".to_string());
            }
            ord
        };

        let mut rcp = vec![0.0f64; self.n];
        let mut mcp = 0.0f64;
        for &u in order.iter().rev() {
            let mut best_child = 0.0f64;
            for &w in &children[u as usize] {
                if rcp[w as usize] > best_child {
                    best_child = rcp[w as usize];
                }
            }
            let val = self.cpu[u as usize] + best_child;
            rcp[u as usize] = val;
            if val > mcp {
                mcp = val;
            }
        }

        let mut ready: BinaryHeap<SimItem> = BinaryHeap::new();
        for &u in nodes {
            if indeg[u as usize] == 0 {
                ready.push(SimItem(OrdF64(-rcp[u as usize]), u));
            }
        }
        let mut running: BinaryHeap<SimItem> = BinaryHeap::new();
        let mut t = 0.0f64;
        let mut max_t = 0.0f64;
        let mut done_now = Vec::with_capacity(4);

        while !ready.is_empty() || !running.is_empty() {
            while running.len() < 4 {
                let Some(SimItem(_, u)) = ready.pop() else {
                    break;
                };
                let fin = t + self.cpu[u as usize];
                running.push(SimItem(OrdF64(fin), u));
                if fin > max_t {
                    max_t = fin;
                }
            }
            let Some(SimItem(OrdF64(nt), u)) = running.pop() else {
                break;
            };
            t = nt;
            done_now.clear();
            done_now.push(u);
            while let Some(&SimItem(OrdF64(ft), u2)) = running.peek() {
                if ft <= t + 1e-9 {
                    running.pop();
                    done_now.push(u2);
                } else {
                    break;
                }
            }
            for &du in &done_now {
                for &w in &children[du as usize] {
                    indeg[w as usize] -= 1;
                    if indeg[w as usize] == 0 {
                        ready.push(SimItem(OrdF64(-rcp[w as usize]), w));
                    }
                }
            }
        }

        let eff_wall = (tot + 0.18 * heavy) / EFF_CORES_PER_RUNNER;
        let wall = mcp.max(eff_wall).max(max_t);
        Ok((tot, mcp, wall))
    }

    fn closure_missing(
        &self,
        seeds: &[u32],
        in_rem: &[bool],
        in_worker: &[bool],
    ) -> Vec<u32> {
        let mut visited = vec![false; self.n];
        let mut stack: Vec<u32> = Vec::new();
        for &s in seeds {
            if in_rem[s as usize] && !visited[s as usize] {
                visited[s as usize] = true;
                stack.push(s);
            }
        }
        let mut missing = Vec::new();
        while let Some(u) = stack.pop() {
            if !in_worker[u as usize] {
                missing.push(u);
            }
            for &v in &self.deps[u as usize] {
                if in_rem[v as usize] && !visited[v as usize] {
                    visited[v as usize] = true;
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
        let owned_rank;
        let topo_rank = match topo_rank_in {
            Some(r) => r,
            None => {
                owned_rank = self.topo_rank(rem_mask)?;
                &owned_rank
            }
        };
        let k = speeds.len();
        let mut wnodes_list: Vec<Vec<u32>> = vec![Vec::new(); k];
        let mut wnodes_mask: Vec<Vec<bool>> = vec![vec![false; self.n]; k];
        let mut wcpu = vec![0.0f64; k];
        let mut wheavy = vec![0.0f64; k];
        let mut wfcp: Vec<Vec<f64>> = vec![vec![0.0f64; self.n]; k];
        let mut wmax_cp = vec![0.0f64; k];
        let mut owner: Vec<i32> = vec![-1; self.n];
        let mut owned_list: Vec<u32> = Vec::new();

        let mut heavy_key: Vec<(bool, OrdF64, i64, usize)> = Vec::with_capacity(k);
        let mut light_key: Vec<(i64, OrdF64, usize)> = Vec::with_capacity(k);
        for i in 0..k {
            let load = (wmax_cp[i].max(wcpu[i] / EFF_CORES_PER_RUNNER) * speeds[i]).round_ties_even() as i64;
            heavy_key.push((wmax_cp[i] >= 28.0, OrdF64(speeds[i]), load, i));
            light_key.push((load, OrdF64(speeds[i]), i));
        }

        let mut unbuilt: Vec<Vec<u32>> = vec![Vec::new(); self.n];
        let mut in_wave_rem = rem_mask.to_vec();
        let mut pq: BinaryHeap<PackItem> = BinaryHeap::new();
        let mut in_pq = vec![false; self.n];

        for u in 0..self.n {
            if !rem_mask[u] {
                continue;
            }
            for &v in &self.deps[u] {
                if !done_mask[v as usize] {
                    unbuilt[u].push(v);
                }
            }
            if unbuilt[u].is_empty() {
                pq.push(PackItem(OrdF64(-self.rcp[u]), OrdF64(-self.cpu[u]), u as u32));
                in_pq[u] = true;
            }
        }

        let mut cand_workers: Vec<usize> = Vec::with_capacity(k);
        let mut req_owners: Vec<usize> = Vec::new();

        while let Some(PackItem(_, _, u)) = pq.pop() {
            let uu = u as usize;
            if !in_wave_rem[uu] {
                continue;
            }
            if unbuilt[uu].iter().any(|&v| owner[v as usize] < 0) {
                continue;
            }
            req_owners.clear();
            for &v in &unbuilt[uu] {
                let ow = owner[v as usize] as usize;
                if !req_owners.contains(&ow) {
                    req_owners.push(ow);
                }
            }

            if req_owners.len() > 1 {
                if max_dup <= 0.0 {
                    continue;
                }
                req_owners.sort_unstable_by(|&a, &b| {
                    OrdF64(speeds[a]).cmp(&OrdF64(speeds[b])).then_with(|| a.cmp(&b))
                });
                let mut best_cand: Option<((OrdF64, OrdF64, usize), usize, Vec<u32>)> = None;
                for &i in &req_owners {
                    let missing = self.closure_missing(&unbuilt[uu], rem_mask, &wnodes_mask[i]);
                    if missing.iter().any(|&x| owner[x as usize] < 0) {
                        continue;
                    }
                    let dup_costs: Vec<f64> = missing.iter().map(|&x| self.cpu[x as usize]).collect();
                    let dup_cost = fsum(&dup_costs);
                    if dup_cost > max_dup {
                        continue;
                    }
                    if ((wcpu[i] + dup_cost + self.cpu[uu]) / EFF_CORES_PER_RUNNER) * speeds[i] > budget {
                        continue;
                    }
                    let mut sim_nodes = wnodes_list[i].clone();
                    sim_nodes.extend_from_slice(&missing);
                    if !wnodes_mask[i][uu] {
                        sim_nodes.push(u);
                    }
                    let (_, _, est_w_raw) = self.sim_4cpu(&sim_nodes, Some(topo_rank))?;
                    let est_w = est_w_raw * speeds[i];
                    if est_w <= budget {
                        let sc = (OrdF64(dup_cost * speeds[i]), OrdF64(est_w), i);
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
                missing.sort_unstable_by_key(|&x| topo_rank[x as usize]);
                for x in missing {
                    let xx = x as usize;
                    if !wnodes_mask[i][xx] {
                        wnodes_mask[i][xx] = true;
                        wnodes_list[i].push(x);
                        wcpu[i] += self.cpu[xx];
                        if self.cpu[xx] >= 25.0 {
                            wheavy[i] += self.cpu[xx];
                        }
                        let mut dep_max = 0.0f64;
                        for &v in &self.deps[xx] {
                            if wnodes_mask[i][v as usize] && wfcp[i][v as usize] > dep_max {
                                dep_max = wfcp[i][v as usize];
                            }
                        }
                        let xf = self.cpu[xx] + dep_max;
                        wfcp[i][xx] = xf;
                        if xf > wmax_cp[i] {
                            wmax_cp[i] = xf;
                        }
                    }
                }
                let load = (wmax_cp[i].max(wcpu[i] / EFF_CORES_PER_RUNNER) * speeds[i]).round_ties_even() as i64;
                heavy_key[i] = (wmax_cp[i] >= 28.0, OrdF64(speeds[i]), load, i);
                light_key[i] = (load, OrdF64(speeds[i]), i);
                owner[uu] = i as i32;
                owned_list.push(u);
                in_wave_rem[uu] = false;
            } else {
                cand_workers.clear();
                if req_owners.len() == 1 {
                    cand_workers.push(req_owners[0]);
                } else {
                    cand_workers.extend(0..k);
                    if self.cpu[uu] >= 28.0 {
                        cand_workers.sort_unstable_by_key(|&idx| heavy_key[idx]);
                    } else {
                        cand_workers.sort_unstable_by_key(|&idx| light_key[idx]);
                    }
                }

                let mut chosen: Option<(usize, f64, f64, f64)> = None;
                for &i in &cand_workers {
                    let mut dep_max = 0.0f64;
                    for &v in &unbuilt[uu] {
                        if wfcp[i][v as usize] > dep_max {
                            dep_max = wfcp[i][v as usize];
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
                                let mut sim_nodes = wnodes_list[i].clone();
                                if !wnodes_mask[i][uu] {
                                    sim_nodes.push(u);
                                }
                                let (_, _, sim_w) = self.sim_4cpu(&sim_nodes, Some(topo_rank))?;
                                if sim_w * speeds[i] > budget {
                                    continue;
                                }
                            }
                        }
                        chosen = Some((i, uf, ncp, ncpu));
                        break;
                    }
                }

                if chosen.is_none() && req_owners.is_empty() {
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
                wnodes_mask[i][uu] = true;
                wnodes_list[i].push(u);
                owner[uu] = i as i32;
                owned_list.push(u);
                wfcp[i][uu] = uf;
                wmax_cp[i] = ncp;
                wcpu[i] = ncpu;
                let load = (wmax_cp[i].max(wcpu[i] / EFF_CORES_PER_RUNNER) * speeds[i]).round_ties_even() as i64;
                heavy_key[i] = (wmax_cp[i] >= 28.0, OrdF64(speeds[i]), load, i);
                light_key[i] = (load, OrdF64(speeds[i]), i);
                if self.cpu[uu] >= 25.0 {
                    wheavy[i] += self.cpu[uu];
                }
                in_wave_rem[uu] = false;
            }

            for &w in &self.rdeps[uu] {
                let ww = w as usize;
                if in_wave_rem[ww] && !in_pq[ww] && unbuilt[ww].iter().all(|&v| owner[v as usize] >= 0) {
                    let ok = if max_dup > 0.0 {
                        true
                    } else {
                        let first = unbuilt[ww].first().map(|&v| owner[v as usize]);
                        unbuilt[ww].iter().all(|&v| Some(owner[v as usize]) == first)
                    };
                    if ok {
                        pq.push(PackItem(OrdF64(-self.rcp[ww]), OrdF64(-self.cpu[ww]), w));
                        in_pq[ww] = true;
                    }
                }
            }
        }

        if owned_list.is_empty() {
            let mut seeds: Vec<u32> = (0..self.n as u32)
                .filter(|&x| rem_mask[x as usize] && unbuilt[x as usize].is_empty())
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
                wnodes_mask[i][u as usize] = true;
                wnodes_list[i].push(u);
                owner[u as usize] = i as i32;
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
                    let (_, _, mw_cand) = self.sim_4cpu(&cand, None)?;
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

                let (wn, wd) = self.pack_wave_cp_first(
                    &rem_mask,
                    &done_mask,
                    &cur_speeds,
                    budget,
                    if wi == 1 { md1 } else { md },
                    None,
                )?;
                let mut w_wall = 0.0f64;
                for i in 0..cur_workers.len() {
                    if !wn[i].is_empty() {
                        let (_, _, sw) = self.sim_4cpu(&wn[i], None)?;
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
            let (_, _, mw_tot) = self.sim_4cpu(&merge_all, None)?;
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
            budgets.par_iter().map(|&b| eval_budget(b)).collect();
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
        for wi in start_wave..max_waves {
            if rem_count == 0 {
                break;
            }
            let b = if wi == max_waves - 1 { 1e9 } else { fallback_budget };
            let (wn, wd) = self.pack_wave_cp_first(&rem_mask, &done_mask, speeds, b, 80.0, None)?;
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
pub fn scan_lean_headers(paths: &[String]) -> Result<Vec<(Vec<String>, usize)>, String> {
    paths
        .par_iter()
        .map(|p| {
            let raw = fs::read(p).map_err(|e| format!("{p}: {e}"))?;
            let lines_count = memchr::memchr_iter(b'\n', &raw).count() + 1;
            let imports = scan_header_imports_bytes(&raw);
            Ok((imports, lines_count))
        })
        .collect()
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
        if st == b"module" || st == b"prelude" {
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

/// Match `^\s*(?:public\s+|meta\s+)*import\s+(?:all\s+)?([A-Za-z0-9_.]+)`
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
