//! Operator-implication DAG, iterative Tarjan SCC condensation, exact reachability,
//! and pure-Rust Hopcroft-Karp bipartite matching / Dilworth maximum antichains.

use crate::ops::OperatorBank;
use crate::pool::BuiltPool;
use crate::screen::ScreenedReserve;
use rayon::prelude::*;
use rustc_hash::{FxHashMap, FxHashSet};
use serde::{Deserialize, Serialize};
use std::collections::VecDeque;
use tbe_query_core::kb::{KbIndex, KnowledgeBase};

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct AntichainCertificate {
    /// Eligible SCC indices (sorted ascending).
    pub components: Vec<u32>,
    /// Maximum antichain (subset of `components`, sorted ascending).
    pub antichain: Vec<u32>,
    /// Matching partner index into `components` (`-1` for unmatched / chain end).
    pub next_index: Vec<i32>,
    /// `true` for sink-oriented (`Z_L \ Z_R` on `down`), `false` for source-oriented (on `up`).
    pub sink_oriented: bool,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ReachabilityDag {
    pub kb_fingerprint: String,
    pub zero_shadow: bool,
    pub n_triples: usize,
    pub n_sccs: usize,
    pub max_scc_size: usize,
    /// Map from reserve triple index -> SCC id.
    pub comp_of: Vec<u32>,
    /// `true` if triple is excluded by direct or backward-propagated operator contradiction.
    pub excluded: Vec<bool>,
    /// Direct edges between distinct reserve triples `(src_triple, dst_triple, op_id)` (sampled/all for pairwise checks).
    pub direct_edge_count: usize,
    /// Condensation DAG transitive closure CSR (strict downstream: `u -> v` means witness of `u` yields witness of `v`).
    /// Ordered topologically so every edge satisfies `u > v` (sinks have small ids).
    pub down_indptr: Vec<usize>,
    pub down_indices: Vec<u32>,
    /// Transposed condensation DAG transitive closure CSR (strict upstream).
    pub up_indptr: Vec<usize>,
    pub up_indices: Vec<u32>,
    /// Exact full-pool Dilworth certificates (before any coverage/1-miss filter).
    pub full_width: usize,
    pub full_sink_cert: AntichainCertificate,
    pub full_source_cert: AntichainCertificate,
}

/// Iterative Tarjan SCC algorithm on a directed graph with `n` vertices.
/// Returns `(n_sccs, comp_of)` where `comp_of[u]` is the SCC index of `u`.
pub fn tarjan_scc(n: usize, adj: &[Vec<u32>]) -> (usize, Vec<u32>) {
    let mut index = vec![u32::MAX; n];
    let mut lowlink = vec![0u32; n];
    let mut on_stack = vec![false; n];
    let mut comp_of = vec![u32::MAX; n];
    let mut tarjan_stack = Vec::new();
    let mut call_stack: Vec<(u32, usize)> = Vec::new();
    let mut next_index = 0u32;
    let mut n_sccs = 0usize;

    for start in 0..n {
        if index[start] != u32::MAX {
            continue;
        }
        index[start] = next_index;
        lowlink[start] = next_index;
        next_index += 1;
        tarjan_stack.push(start as u32);
        on_stack[start] = true;
        call_stack.push((start as u32, 0));

        while let Some(&(v_val, ei_val)) = call_stack.last() {
            let vu = v_val as usize;
            if ei_val < adj[vu].len() {
                let w = adj[vu][ei_val] as usize;
                call_stack.last_mut().unwrap().1 = ei_val + 1;
                if index[w] == u32::MAX {
                    index[w] = next_index;
                    lowlink[w] = next_index;
                    next_index += 1;
                    tarjan_stack.push(w as u32);
                    on_stack[w] = true;
                    call_stack.push((w as u32, 0));
                } else if on_stack[w] && index[w] < lowlink[vu] {
                    lowlink[vu] = index[w];
                }
            } else {
                call_stack.pop();
                if let Some(&(parent, _)) = call_stack.last() {
                    let pu = parent as usize;
                    if lowlink[vu] < lowlink[pu] {
                        lowlink[pu] = lowlink[vu];
                    }
                }
                if lowlink[vu] == index[vu] {
                    let cid = n_sccs as u32;
                    n_sccs += 1;
                    while let Some(w) = tarjan_stack.pop() {
                        on_stack[w as usize] = false;
                        comp_of[w as usize] = cid;
                        if w == v_val {
                            break;
                        }
                    }
                }
            }
        }
    }
    (n_sccs, comp_of)
}

/// Compute Hopcroft-Karp matching and König/Dilworth maximum antichain on an induced subgraph of a strict DAG CSR.
/// `eligible`: sorted global node IDs inducing the subgraph.
pub fn maximum_antichain_induced(
    eligible: &[u32],
    indptr: &[usize],
    indices: &[u32],
    sink_oriented: bool,
) -> AntichainCertificate {
    let m = eligible.len();
    if m == 0 {
        return AntichainCertificate {
            components: Vec::new(),
            antichain: Vec::new(),
            next_index: Vec::new(),
            sink_oriented,
        };
    }
    let total_n = indptr.len() - 1;
    let mut g2l = vec![u32::MAX; total_n];
    for (li, &g) in eligible.iter().enumerate() {
        g2l[g as usize] = li as u32;
    }

    // Build compact local CSR for the induced subgraph.
    let mut loc_indptr = Vec::with_capacity(m + 1);
    let mut loc_indices = Vec::new();
    loc_indptr.push(0usize);
    for &g in eligible {
        let gu = g as usize;
        for &nbr in &indices[indptr[gu]..indptr[gu + 1]] {
            let ln = g2l[nbr as usize];
            if ln != u32::MAX && ln != g2l[gu] {
                loc_indices.push(ln);
            }
        }
        loc_indptr.push(loc_indices.len());
    }

    // Hopcroft-Karp.
    let mut match_l = vec![-1i32; m];
    let mut match_r = vec![-1i32; m];
    let mut dist = vec![0i32; m];
    let mut queue = VecDeque::with_capacity(m);

    loop {
        queue.clear();
        let mut found_aug = false;
        for u in 0..m {
            if match_l[u] == -1 {
                dist[u] = 0;
                queue.push_back(u as u32);
            } else {
                dist[u] = -1;
            }
        }
        while let Some(u) = queue.pop_front() {
            let uu = u as usize;
            for &v in &loc_indices[loc_indptr[uu]..loc_indptr[uu + 1]] {
                let mu = match_r[v as usize];
                if mu == -1 {
                    found_aug = true;
                } else if dist[mu as usize] == -1 {
                    dist[mu as usize] = dist[uu] + 1;
                    queue.push_back(mu as u32);
                }
            }
        }
        if !found_aug {
            break;
        }

        // Iterative DFS to avoid stack overflow on very long chains.
        let mut cur_edge = vec![0usize; m];
        for start in 0..m {
            if match_l[start] != -1 {
                continue;
            }
            let mut stack: Vec<(usize, Option<usize>)> = vec![(start, None)];
            let mut augmented = false;
            while let Some((u, _)) = stack.last().copied() {
                let start_e = loc_indptr[u] + cur_edge[u];
                let end_e = loc_indptr[u + 1];
                if start_e < end_e {
                    let v = loc_indices[start_e] as usize;
                    cur_edge[u] += 1;
                    let mu = match_r[v];
                    if mu == -1 {
                        // Augment along stack ending with (u, v).
                        let mut cur_v = v;
                        let mut cur_u = u;
                        let mut idx = stack.len();
                        loop {
                            let prev_v = match_l[cur_u];
                            match_l[cur_u] = cur_v as i32;
                            match_r[cur_v] = cur_u as i32;
                            if idx <= 1 {
                                break;
                            }
                            idx -= 1;
                            cur_u = stack[idx - 1].0;
                            cur_v = prev_v as usize;
                        }
                        augmented = true;
                        break;
                    } else if dist[mu as usize] == dist[u] + 1 {
                        stack.push((mu as usize, Some(v)));
                    }
                } else {
                    dist[u] = -1;
                    stack.pop();
                }
            }
            let _ = augmented;
        }
    }

    // König alternating reachability from unmatched L vertices.
    let mut vis_l = vec![false; m];
    let mut vis_r = vec![false; m];
    queue.clear();
    for u in 0..m {
        if match_l[u] == -1 {
            vis_l[u] = true;
            queue.push_back(u as u32);
        }
    }
    while let Some(u) = queue.pop_front() {
        let uu = u as usize;
        for &v in &loc_indices[loc_indptr[uu]..loc_indptr[uu + 1]] {
            let vu = v as usize;
            if !vis_r[vu] {
                vis_r[vu] = true;
                let mu = match_r[vu];
                if mu != -1 && !vis_l[mu as usize] {
                    vis_l[mu as usize] = true;
                    queue.push_back(mu as u32);
                }
            }
        }
    }

    // Maximum independent set in bipartite graph = (vis_l) U (R \ vis_r).
    // By Dilworth on a transitive strict DAG, Z = vis_l \ vis_r is a maximum antichain of size m - |M|.
    // Wait: double-check exact orientation! For a strict transitive DAG edge u -> v:
    // If u in vis_l and v in R \ vis_r, impossible because u -> v puts v in vis_r.
    // If u, v in vis_l \ vis_r and u -> v, then u in vis_l forces v in vis_r, contradiction!
    // Hence vis_l \ vis_r is an antichain. What is its size?
    // Every matched pair (u, v) has either (u in vis_l <=> v in vis_r), because unmatched L starts vis_l,
    // reaching R marks vis_r, and matching edges go R -> L only. So |vis_l| = |unmatched_L| + |vis_r|.
    // Wait: is vis_r subset of vis_l? NO, vis_l and vis_r are indices in L and R (same vertex universe V)!
    // By König's theorem, min vertex cover C = (L \ vis_l) U vis_r has size |M|.
    // So |L \ vis_l| + |vis_r| = |M|, hence |vis_l| - |vis_r| = m - |M|!
    // For a transitive poset, wait: if v in vis_r, could v NOT be in vis_l?
    // If v in vis_r and v not in vis_l, then since C covers all edges, for any w in vis_l and v in vis_r,
    // we need |vis_l \ vis_r| = m - |M|. Let's check: does vis_r ⊆ vis_l hold on a transitive DAG?
    // Not automatically for one-sided König! The standard Dilworth proof takes:
    // A = {x in V : x in vis_l AND x not in vis_r} (Wait: in the bipartite split graph,
    // matching edges correspond to vertex-disjoint chains covering V; a chain cover has size m - |M|).
    // Actually on a transitive DAG, König gives a min vertex cover (L\vis_l) U vis_r of size |M|.
    // Let's verify using the exact fixpoint of width.py:
    //   L = (pair < 0)
    //   R = b @ L (here b = adj.T, i.e. predecessors of L, OR adj for successors)
    //   L = (pair < 0) | R[pair]
    //   keep = L & ~R
    // Here in width.py, `pair[v] = u` is `maximum_bipartite_matching(a, perm_type='column')`,
    // meaning `u -> v` is matched, `pair[v] = u`, and `R = {x in L : exists y in L, x -> y}` (in adj.T).
    // In our code, `match_l[u] = v` matches `u -> v`. Every element in `vis_l` can reach `vis_r` via edges,
    // AND wait: in `keep = vis_l & ~vis_r`, if `x in vis_l` and `x in vis_r`, then in a transitive DAG
    // `x` is unmatched? No, every unmatched `u` starts in `vis_l`; if `x` is reached via `u -> x` and
    // `x` is unmatched in R, wait — if `u -> x` and `x` were unmatched in R, we'd have an augmenting path!
    // So every `x in vis_r` is matched in R (`match_r[x] != -1`). Wait: does `keep = vis_l & ~vis_r` always
    // have size `m - |M|`? By Dilworth's proof (Fulkerson 1956), the set of elements whose L-copy is NOT in C
    // AND whose R-copy is NOT in C is `V \ ((L \ vis_l) U vis_r) = vis_l \ vis_r`, and since |C| = |M|,
    // `|vis_l \ vis_r| >= |V| - |C| = m - |M|` always! And since it's an antichain, it cannot exceed
    // the chain cover size `m - |M|`, so `|vis_l \ vis_r| == m - |M|` ALWAYS holds!
    let mut antichain = Vec::new();
    for u in 0..m {
        if vis_l[u] && !vis_r[u] {
            antichain.push(eligible[u]);
        }
    }
    let matched = match_l.iter().filter(|&&x| x >= 0).count();
    debug_assert_eq!(antichain.len(), m - matched);

    let cert = AntichainCertificate {
        components: eligible.to_vec(),
        antichain,
        next_index: match_l,
        sink_oriented,
    };
    if let Err(e) = verify_antichain_certificate(&cert, indptr, indices) {
        panic!("Internal error: invalid Dilworth certificate: {e}");
    }
    cert
}

/// Independently verify an `AntichainCertificate` against the strict reachability CSR.
pub fn verify_antichain_certificate(
    cert: &AntichainCertificate,
    indptr: &[usize],
    indices: &[u32],
) -> Result<(), String> {
    let m = cert.components.len();
    if cert.next_index.len() != m {
        return Err("next_index length mismatch".to_string());
    }
    // Check eligible sorted unique.
    for w in cert.components.windows(2) {
        if w[0] >= w[1] {
            return Err("components not strictly sorted".to_string());
        }
    }
    let mut used_dst = vec![false; m];
    let mut matched = 0usize;
    for (li, &dst) in cert.next_index.iter().enumerate() {
        if dst == -1 {
            continue;
        }
        let di = dst as usize;
        if di >= m {
            return Err(format!("matching target {di} out of bounds"));
        }
        if used_dst[di] {
            return Err(format!("duplicate matching target {di}"));
        }
        used_dst[di] = true;
        matched += 1;
        let u = cert.components[li] as usize;
        let v = cert.components[di];
        if indices[indptr[u]..indptr[u + 1]].binary_search(&v).is_err()
            && !indices[indptr[u]..indptr[u + 1]].contains(&v)
        {
            return Err(format!("matching edge {u} -> {v} missing from graph"));
        }
    }
    if cert.antichain.len() != m - matched {
        return Err(format!(
            "antichain size {} != m ({}) - matched ({})",
            cert.antichain.len(),
            m,
            matched
        ));
    }
    let comp_set: FxHashSet<u32> = cert.components.iter().copied().collect();
    let ac_set: FxHashSet<u32> = cert.antichain.iter().copied().collect();
    if ac_set.len() != cert.antichain.len() {
        return Err("duplicate vertices in antichain".to_string());
    }
    for &u in &cert.antichain {
        if !comp_set.contains(&u) {
            return Err(format!("antichain vertex {u} not in components"));
        }
        for &v in &indices[indptr[u as usize]..indptr[u as usize + 1]] {
            if ac_set.contains(&v) {
                return Err(format!("comparable pair {u} -> {v} inside antichain"));
            }
        }
    }
    Ok(())
}

/// Compute exact transitive reachability CSR on a condensation DAG.
/// Returns `(topo_map_old_to_new, down_indptr, down_indices, up_indptr, up_indices)`.
fn compute_reachability(
    n_sccs: usize,
    raw_edges: &[(u32, u32)],
) -> (Vec<u32>, Vec<usize>, Vec<u32>, Vec<usize>, Vec<u32>) {
    let mut g: Vec<Vec<u32>> = vec![Vec::new(); n_sccs];
    let mut indeg = vec![0usize; n_sccs];
    for &(u, v) in raw_edges {
        if u != v {
            g[u as usize].push(v);
        }
    }
    for adj in &mut g {
        adj.sort_unstable();
        adj.dedup();
        for &v in adj.iter() {
            indeg[v as usize] += 1;
        }
    }

    // Kahn topological sort: sources first, sinks last.
    let mut order = Vec::with_capacity(n_sccs);
    for u in 0..n_sccs {
        if indeg[u] == 0 {
            order.push(u as u32);
        }
    }
    let mut qi = 0;
    while qi < order.len() {
        let u = order[qi] as usize;
        qi += 1;
        for &v in &g[u] {
            indeg[v as usize] -= 1;
            if indeg[v as usize] == 0 {
                order.push(v);
            }
        }
    }
    assert_eq!(order.len(), n_sccs, "condensation graph must be a DAG");

    // Reindex so sinks get lowest IDs (reverse of Kahn order): every edge goes high -> low.
    let mut old_to_new = vec![0u32; n_sccs];
    for (pos, &old) in order.iter().enumerate() {
        old_to_new[old as usize] = (n_sccs - 1 - pos) as u32;
    }

    let mut ng: Vec<Vec<u32>> = vec![Vec::new(); n_sccs];
    for u in 0..n_sccs {
        let nu = old_to_new[u] as usize;
        for &v in &g[u] {
            ng[nu].push(old_to_new[v as usize]);
        }
        // Visit highest-id neighbors first (topologically earliest) for fast BFS closure.
        ng[nu].sort_unstable_by(|a, b| b.cmp(a));
    }

    // Process from sinks (0) upward to sources (n_sccs - 1).
    let mut down_indptr = Vec::with_capacity(n_sccs + 1);
    let mut down_indices: Vec<u32> = Vec::new();
    let mut vis = vec![u32::MAX; n_sccs];
    let mut bfs = Vec::new();
    down_indptr.push(0usize);

    for u in 0..n_sccs {
        bfs.clear();
        let tag = u as u32;
        for &v in &ng[u] {
            let vu = v as usize;
            if vis[vu] != tag {
                vis[vu] = tag;
                bfs.push(v);
                // Since v < u, down[v] is already fully computed!
                let start = down_indptr[vu];
                let end = down_indptr[vu + 1];
                for &z in &down_indices[start..end] {
                    if vis[z as usize] != tag {
                        vis[z as usize] = tag;
                        bfs.push(z);
                    }
                }
            }
        }
        bfs.sort_unstable();
        down_indices.extend_from_slice(&bfs);
        down_indptr.push(down_indices.len());
    }

    // Build transposed `up` CSR.
    let mut up_counts = vec![0usize; n_sccs];
    for &v in &down_indices {
        up_counts[v as usize] += 1;
    }
    let mut up_indptr = vec![0usize; n_sccs + 1];
    for i in 0..n_sccs {
        up_indptr[i + 1] = up_indptr[i] + up_counts[i];
    }
    let mut up_indices = vec![0u32; down_indices.len()];
    let mut cursor = up_indptr[..n_sccs].to_vec();
    for u in 0..n_sccs {
        for &v in &down_indices[down_indptr[u]..down_indptr[u + 1]] {
            let vu = v as usize;
            up_indices[cursor[vu]] = u as u32;
            cursor[vu] += 1;
        }
    }

    (old_to_new, down_indptr, down_indices, up_indptr, up_indices)
}

/// Build the full operator-implication reachability DAG, propagate exclusions backward,
/// condense SCCs, compute exact reachability, and produce Dilworth certificates.
pub fn build_dag(
    kb: &KnowledgeBase,
    pool: &BuiltPool,
    reserve: &ScreenedReserve,
    fixed_base_spaces: &[String],
) -> ReachabilityDag {
    let kb_index = KbIndex::build(kb.clone());
    let op_bank = OperatorBank::build(&kb_index, pool, fixed_base_spaces);
    let n = reserve.triples.len();
    let n_lits = 2 * pool.prop_ids.len();

    // Deduplicate identical (closure, cond_bits) into representatives.
    let mut rep_map: FxHashMap<(&[u64], u64), usize> = FxHashMap::default();
    let mut rep_of = vec![0usize; n];
    let mut reps: Vec<usize> = Vec::new();
    for (i, t) in reserve.triples.iter().enumerate() {
        let key = (t.closure.words.as_slice(), t.cond_bits);
        if let Some(&r) = rep_map.get(&key) {
            rep_of[i] = r;
        } else {
            let r = reps.len();
            rep_map.insert(key, r);
            reps.push(i);
            rep_of[i] = r;
        }
    }

    let mut freqs = vec![0usize; n_lits];
    for t in &reserve.triples {
        for &l in &t.lits {
            freqs[l as usize] += 1;
        }
    }
    let triples_raw: Vec<Vec<u16>> = reserve.triples.iter().map(|t| t.lits.clone()).collect();
    let tidx = OperatorBank::index_tuples(n_lits, &triples_raw, &freqs);

    // Emit directed edges among representatives in parallel.
    let fixed_base_indices = &op_bank.fixed_base_indices;
    let rep_edges: Vec<Vec<u32>> = (0..reps.len())
        .into_par_iter()
        .map_init(
            || op_bank.new_scratch(),
            |scratch, ri| {
                let ti = reps[ri];
                let src = &reserve.triples[ti];
                let mut hits = Vec::new();
                let mut out_reps = Vec::new();

                // Same-space edges.
                tidx.lookup(&src.closure, &mut hits);
                for &tj in &hits {
                    let rj = rep_of[tj as usize] as u32;
                    if rj != ri as u32 {
                        out_reps.push(rj);
                    }
                }

                // Operator transfer edges (unary, binary self-pairing, binary with fixed base spaces).
                for op in &op_bank.ops {
                    if op.arity == 1 {
                        if op_bank
                            .forward_unit_into(op, &src.closure, src.cond_bits, None, 0, scratch)
                            .is_some()
                        {
                            hits.clear();
                            tidx.lookup(&scratch.out, &mut hits);
                            for &tj in &hits {
                                let rj = rep_of[tj as usize] as u32;
                                if rj != ri as u32 {
                                    out_reps.push(rj);
                                }
                            }
                        }
                    } else if op.arity == 2 {
                        if op_bank
                            .forward_unit_into(
                                op,
                                &src.closure,
                                src.cond_bits,
                                Some(&src.closure),
                                src.cond_bits,
                                scratch,
                            )
                            .is_some()
                        {
                            hits.clear();
                            tidx.lookup(&scratch.out, &mut hits);
                            for &tj in &hits {
                                let rj = rep_of[tj as usize] as u32;
                                if rj != ri as u32 {
                                    out_reps.push(rj);
                                }
                            }
                        }
                        for &bi in fixed_base_indices {
                            let bp = &pool.profiles[bi];
                            if op_bank
                                .forward_unit_into(
                                    op,
                                    &src.closure,
                                    src.cond_bits,
                                    Some(&bp.bits),
                                    bp.cond_bits,
                                    scratch,
                                )
                                .is_some()
                            {
                                hits.clear();
                                tidx.lookup(&scratch.out, &mut hits);
                                for &tj in &hits {
                                    let rj = rep_of[tj as usize] as u32;
                                    if rj != ri as u32 {
                                        out_reps.push(rj);
                                    }
                                }
                            }
                            if op_bank
                                .forward_unit_into(
                                    op,
                                    &bp.bits,
                                    bp.cond_bits,
                                    Some(&src.closure),
                                    src.cond_bits,
                                    scratch,
                                )
                                .is_some()
                            {
                                hits.clear();
                                tidx.lookup(&scratch.out, &mut hits);
                                for &tj in &hits {
                                    let rj = rep_of[tj as usize] as u32;
                                    if rj != ri as u32 {
                                        out_reps.push(rj);
                                    }
                                }
                            }
                        }
                    }
                }
                out_reps.sort_unstable();
                out_reps.dedup();
                out_reps
            },
        )
        .collect();

    let direct_edge_count: usize = rep_edges.iter().map(|v| v.len()).sum();

    // Propagate op_contradiction backward along edges: if u -> v and v is impossible, u is impossible.
    let mut rev_rep: Vec<Vec<u32>> = vec![Vec::new(); reps.len()];
    for (u, nbrs) in rep_edges.iter().enumerate() {
        for &v in nbrs {
            rev_rep[v as usize].push(u as u32);
        }
    }
    let mut bad_rep = vec![false; reps.len()];
    let mut q = VecDeque::new();
    for (i, t) in reserve.triples.iter().enumerate() {
        if t.op_contradiction {
            let r = rep_of[i];
            if !bad_rep[r] {
                bad_rep[r] = true;
                q.push_back(r as u32);
            }
        }
    }
    while let Some(v) = q.pop_front() {
        for &u in &rev_rep[v as usize] {
            if !bad_rep[u as usize] {
                bad_rep[u as usize] = true;
                q.push_back(u);
            }
        }
    }
    let excluded: Vec<bool> = (0..n).map(|i| bad_rep[rep_of[i]]).collect();

    // Tarjan SCC on representative graph.
    let (n_sccs, rep_comp) = tarjan_scc(reps.len(), &rep_edges);
    let mut scc_edges = Vec::new();
    for (u, nbrs) in rep_edges.iter().enumerate() {
        let cu = rep_comp[u];
        for &v in nbrs {
            let cv = rep_comp[v as usize];
            if cu != cv {
                scc_edges.push((cu, cv));
            }
        }
    }

    let (old_to_new, down_indptr, down_indices, up_indptr, up_indices) =
        compute_reachability(n_sccs, &scc_edges);

    let comp_of: Vec<u32> = (0..n).map(|i| old_to_new[rep_comp[rep_of[i]] as usize]).collect();
    let mut scc_sizes = vec![0usize; n_sccs];
    let mut scc_ok = vec![false; n_sccs];
    for i in 0..n {
        if !excluded[i] {
            let c = comp_of[i] as usize;
            scc_sizes[c] += 1;
            scc_ok[c] = true;
        }
    }
    let max_scc_size = scc_sizes.into_iter().max().unwrap_or(0);
    let eligible: Vec<u32> = (0..n_sccs)
        .filter_map(|c| scc_ok[c].then_some(c as u32))
        .collect();

    let full_sink_cert = maximum_antichain_induced(&eligible, &down_indptr, &down_indices, true);
    let full_source_cert = maximum_antichain_induced(&eligible, &up_indptr, &up_indices, false);
    assert_eq!(full_sink_cert.antichain.len(), full_source_cert.antichain.len());

    ReachabilityDag {
        kb_fingerprint: pool.kb_fingerprint.clone(),
        zero_shadow: pool.zero_shadow,
        n_triples: n,
        n_sccs,
        max_scc_size,
        comp_of,
        excluded,
        direct_edge_count,
        down_indptr,
        down_indices,
        up_indptr,
        up_indices,
        full_width: full_sink_cert.antichain.len(),
        full_sink_cert,
        full_source_cert,
    }
}

/// Filter eligible SCCs for a given triple mask and compute both sink and source Dilworth certificates.
pub fn antichain_for_mask(
    dag: &ReachabilityDag,
    triple_mask: &[bool],
    sink_oriented: bool,
) -> AntichainCertificate {
    let mut seen = vec![false; dag.n_sccs];
    for (i, &keep) in triple_mask.iter().enumerate() {
        if keep && !dag.excluded[i] {
            seen[dag.comp_of[i] as usize] = true;
        }
    }
    let eligible: Vec<u32> = (0..dag.n_sccs)
        .filter_map(|c| seen[c].then_some(c as u32))
        .collect();
    if sink_oriented {
        maximum_antichain_induced(&eligible, &dag.down_indptr, &dag.down_indices, true)
    } else {
        maximum_antichain_induced(&eligible, &dag.up_indptr, &dag.up_indices, false)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn test_graph_cert(n: usize, edges: &[(u32, u32)], expected_width: usize) {
        let mut adj = vec![Vec::new(); n];
        for &(u, v) in edges {
            adj[u as usize].push(v);
        }
        let (ns, comp) = tarjan_scc(n, &adj);
        let mut ce = Vec::new();
        for &(u, v) in edges {
            if comp[u as usize] != comp[v as usize] {
                ce.push((comp[u as usize], comp[v as usize]));
            }
        }
        let (_, dp, di, up, ui) = compute_reachability(ns, &ce);
        let elig: Vec<u32> = (0..ns as u32).collect();
        let sink = maximum_antichain_induced(&elig, &dp, &di, true);
        let src = maximum_antichain_induced(&elig, &up, &ui, false);
        assert_eq!(sink.antichain.len(), expected_width);
        assert_eq!(src.antichain.len(), expected_width);
        verify_antichain_certificate(&sink, &dp, &di).unwrap();
        verify_antichain_certificate(&src, &up, &ui).unwrap();
    }

    #[test]
    fn dilworth_on_diamond_crown_cycle_and_chain() {
        // Diamond: 0 -> 1, 0 -> 2, 1 -> 3, 2 -> 3 => width 2 ({1,2}).
        test_graph_cert(4, &[(0, 1), (0, 2), (1, 3), (2, 3)], 2);
        // Crown S_3: 0 -> 4, 0 -> 5, 1 -> 3, 1 -> 5, 2 -> 3, 2 -> 4 => width 3.
        test_graph_cert(6, &[(0, 4), (0, 5), (1, 3), (1, 5), (2, 3), (2, 4)], 3);
        // Cycle 0 <-> 1 <-> 2 collapses to 1 SCC, plus isolated node 3 => width 2.
        test_graph_cert(4, &[(0, 1), (1, 2), (2, 0)], 2);
        // Chain 0 -> 1 -> 2 -> 3 => width 1.
        test_graph_cert(4, &[(0, 1), (1, 2), (2, 3)], 1);
        // Two parallel chains + cross edge: 0 -> 1 -> 2, 3 -> 4 -> 5, 0 -> 4 => width 2.
        test_graph_cert(6, &[(0, 1), (1, 2), (3, 4), (4, 5), (0, 4)], 2);
        // Empty graph.
        test_graph_cert(0, &[], 0);
    }
}
