//! Parallel bitset minimal-gap miner (arities 2, 3, and anchored 4–6).

use crate::bitset::{lit_neg, lit_prop, LitBits, ProfileColumns};
use crate::pool::{exact_closure, solver_from_clauses, unit_closure, BuiltPool, Holdout};
use crate::score::CompiledScorer;
use rayon::prelude::*;
use rustc_hash::{FxHashMap, FxHashSet};
use serde::{Deserialize, Serialize};
use std::collections::BTreeMap;
use tbe_query_core::sat::{Lit, SatSolver, SolveResult};

#[derive(Debug, Clone, Default, Serialize, Deserialize)]
pub struct ArityStats {
    pub raw_minimal: usize,
    pub passed_zero_compat: usize,
    pub sat: usize,
    pub after_excl: usize,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct MinedGaps {
    pub kb_fingerprint: String,
    pub zero_shadow: bool,
    pub n_props: usize,
    pub n_profiles: usize,
    pub by_arity: BTreeMap<usize, ArityStats>,
    /// All surviving mined minimal gaps (each sorted ascending by literal code).
    pub queries: Vec<Vec<u16>>,
    pub pool_digest: String,
}

impl MinedGaps {
    /// Check saved query shapes before indexing the pool's literal columns.
    pub fn validate_queries(&self) -> Result<(), String> {
        validate_queries(&self.queries, self.n_props)
    }
}

/// Shape and bounds checks shared by mined gaps and external construction probes.
pub fn validate_queries(queries: &[Vec<u16>], n_props: usize) -> Result<(), String> {
    for (i, q) in queries.iter().enumerate() {
        if !(2..=6).contains(&q.len())
            || q.iter().any(|&l| lit_prop(l) >= n_props)
            || q.windows(2).any(|p| lit_prop(p[0]) >= lit_prop(p[1]))
        {
            return Err(format!("invalid mined query at position {}", i + 1));
        }
    }
    Ok(())
}

fn check_sat_cached(
    sat: &mut SatSolver,
    models: &mut Vec<LitBits>,
    n_props: usize,
    lits: &[u16],
) -> bool {
    'outer: for m in models.iter() {
        for &l in lits {
            if !m.has(l as usize) {
                continue 'outer;
            }
        }
        return true;
    }
    let assump: Vec<Lit> = lits.iter().map(|&l| Lit(l as u32)).collect();
    match sat.solve(&assump) {
        SolveResult::Unsat(_) => false,
        SolveResult::Sat => {
            let snap = sat.snapshot_model(n_props);
            let mut bits = LitBits::new(2 * n_props);
            for (v, &val) in snap.iter().enumerate() {
                if val == 1 {
                    bits.set(v << 1);
                } else if val == 2 {
                    bits.set((v << 1) | 1);
                }
            }
            if models.len() < 4096 {
                models.push(bits);
            }
            true
        }
    }
}

/// Recover candidate literals from old reserves, never their old outcomes or
/// closures. Recheck minimality, SAT and catalogue membership on the target pool.
pub fn remine_reserves(
    pool: &BuiltPool,
    reserves: &[crate::screen::ScreenedReserve],
) -> Result<MinedGaps, String> {
    let n = pool.prop_ids.len();
    let indices: FxHashMap<_, _> = pool
        .prop_ids
        .iter()
        .enumerate()
        .map(|(i, id)| (id, i))
        .collect();
    let mut queries = Vec::new();
    for reserve in reserves {
        if pool.zero_shadow && !reserve.zero_shadow {
            return Err("cannot promote shadow candidates into a zero-shadow pool".into());
        }
        for t in &reserve.triples {
            let mut q = Vec::with_capacity(t.lits.len());
            for &l in &t.lits {
                let id = reserve
                    .prop_ids
                    .get(lit_prop(l))
                    .ok_or("invalid reserve literal")?;
                let new = indices
                    .get(id)
                    .ok_or_else(|| format!("retired property {id}"))?;
                q.push(crate::bitset::lit_code(*new, l & 1 == 0));
            }
            q.sort_unstable();
            queries.push(q);
        }
    }
    queries.sort_unstable();
    queries.dedup();
    let cols = ProfileColumns::from_bitsets(2 * n, pool.profiles.iter().map(|p| &p.bits));
    let mut sat = solver_from_clauses(n, &pool.zfc_clauses);
    let mut models = Vec::new();
    let mut by_arity = BTreeMap::<usize, ArityStats>::new();
    queries.retain(|q| {
        let stats = by_arity.entry(q.len()).or_default();
        if !cols.is_minimal_gap(q) {
            return false;
        }
        stats.raw_minimal += 1;
        stats.passed_zero_compat += 1;
        if !check_sat_cached(&mut sat, &mut models, n, q) {
            return false;
        }
        stats.sat += 1;
        if pool.excluded_queries.binary_search(q).is_ok() {
            return false;
        }
        stats.after_excl += 1;
        true
    });
    Ok(MinedGaps {
        kb_fingerprint: pool.kb_fingerprint.clone(),
        pool_digest: pool.digest(),
        zero_shadow: pool.zero_shadow,
        n_props: n,
        n_profiles: pool.profiles.len(),
        by_arity,
        queries,
    })
}

/// Enumerate all minimal SAT-consistent gaps of arity 2 (and arity 3 when `max_arity >= 3`).
pub fn mine_minimal_gaps(pool: &BuiltPool, max_arity: usize) -> MinedGaps {
    mine_small(pool, max_arity, &MineFilter::default())
}

fn mine_small(pool: &BuiltPool, max_arity: usize, filter: &MineFilter) -> MinedGaps {
    let n_props = pool.prop_ids.len();
    let n_lits = 2 * n_props;
    let cols = ProfileColumns::from_bitsets(n_lits, pool.profiles.iter().map(|p| &p.bits));
    let compiled = CompiledMineFilter::compile(pool, filter);
    let excl: FxHashSet<Vec<u16>> = pool.excluded_queries.iter().cloned().collect();
    let single_ok: Vec<bool> = (0..n_lits).map(|l| cols.any_match1(l)).collect();

    #[derive(Default)]
    struct Shard {
        raw2: usize,
        raw3: usize,
        filtered2: usize,
        filtered3: usize,
        sat2: usize,
        sat3: usize,
        pairs: Vec<Vec<u16>>,
        triples: Vec<Vec<u16>>,
    }

    let shards: Vec<Shard> = (0..n_lits)
        .into_par_iter()
        .map_init(
            || {
                (
                    solver_from_clauses(n_props, &pool.zfc_clauses),
                    Vec::<LitBits>::new(),
                )
            },
            |(sat, models), a| {
                let mut sh = Shard::default();
                if !single_ok[a] {
                    return sh;
                }
                let pa = lit_prop(a as u16);
                let ca = cols.col(a);
                let b_start = (a | 1) + 1;
                let nw = cols.n_words;
                let mut pair_ok: Vec<u16> = Vec::new();
                for (b, &ok) in single_ok.iter().enumerate().skip(b_start) {
                    if !ok || lit_prop(b as u16) == pa {
                        continue;
                    }
                    let cb = cols.col(b);
                    let mut ab_hit = false;
                    for w in 0..nw {
                        if (ca[w] & cb[w]) != 0 {
                            ab_hit = true;
                            break;
                        }
                    }
                    if !ab_hit {
                        sh.raw2 += 1;
                        let p = vec![a as u16, b as u16];
                        if !compiled.passes(&cols, &p) {
                            continue;
                        }
                        sh.filtered2 += 1;
                        if check_sat_cached(sat, models, n_props, &p) {
                            sh.sat2 += 1;
                            if !excl.contains(&p) {
                                sh.pairs.push(p);
                            }
                        }
                    } else if max_arity >= 3 {
                        pair_ok.push(b as u16);
                    }
                }
                if max_arity < 3 {
                    return sh;
                }
                for (bi, &b) in pair_ok.iter().enumerate() {
                    let b = b as usize;
                    let cb = cols.col(b);
                    let b_prop = lit_prop(b as u16);
                    for &c in &pair_ok[bi + 1..] {
                        let c = c as usize;
                        if lit_prop(c as u16) == b_prop || (c & !1) == (b & !1) {
                            continue;
                        }
                        let cc = cols.col(c);
                        let mut bc_hit = false;
                        let mut abc_hit = false;
                        for w in 0..nw {
                            let x = cb[w] & cc[w];
                            if x != 0 {
                                bc_hit = true;
                                if (x & ca[w]) != 0 {
                                    abc_hit = true;
                                    break;
                                }
                            }
                        }
                        if bc_hit && !abc_hit {
                            sh.raw3 += 1;
                            let t = vec![a as u16, b as u16, c as u16];
                            if !compiled.passes(&cols, &t) {
                                continue;
                            }
                            sh.filtered3 += 1;
                            if check_sat_cached(sat, models, n_props, &t) {
                                sh.sat3 += 1;
                                if !excl.contains(&t) {
                                    sh.triples.push(t);
                                }
                            }
                        }
                    }
                }
                sh
            },
        )
        .collect();

    let mut s2 = ArityStats::default();
    let mut s3 = ArityStats::default();
    let mut pairs = Vec::new();
    let mut triples = Vec::new();
    for sh in shards {
        s2.raw_minimal += sh.raw2;
        s2.passed_zero_compat += sh.filtered2;
        s2.sat += sh.sat2;
        s3.raw_minimal += sh.raw3;
        s3.passed_zero_compat += sh.filtered3;
        s3.sat += sh.sat3;
        pairs.extend(sh.pairs);
        triples.extend(sh.triples);
    }
    s2.after_excl = pairs.len();
    s3.after_excl = triples.len();

    let mut by_arity = BTreeMap::new();
    by_arity.insert(2, s2);
    if max_arity >= 3 {
        by_arity.insert(3, s3);
    }
    let mut queries = pairs;
    queries.extend(triples);
    queries.sort_unstable();
    queries.dedup();

    MinedGaps {
        kb_fingerprint: pool.kb_fingerprint.clone(),
        pool_digest: pool.digest(),
        zero_shadow: pool.zero_shadow,
        n_props,
        n_profiles: pool.profiles.len(),
        by_arity,
        queries,
    }
}

#[derive(Debug, Clone, Default, Serialize, Deserialize)]
pub struct MineFilter {
    /// If `Some(min_cov)`, reject any candidate with an explicitly compatible profile having coverage >= `min_cov`.
    pub zero_compat_min_cov: Option<u16>,
    /// If `Some(min_cov)`, reject any candidate with an explicitly compatible NAMED profile having coverage >= `min_cov`.
    pub zero_compat_named_min_cov: Option<u16>,
    /// If `true`, reject any candidate that is 1 fact away from an explicitly compatible NAMED profile.
    pub no_named_1miss: bool,
    /// If `true`, reject any candidate that is 1 fact away from ANY explicitly compatible pool profile.
    pub no_any_1miss: bool,
    /// Property indices excluded from appearing (positively or negatively) in any mined query.
    #[serde(default)]
    pub exclude_props: Vec<usize>,
    /// Literal codes excluded from appearing in any mined query.
    #[serde(default)]
    pub exclude_lits: Vec<u16>,
}

impl MineFilter {
    pub fn is_empty(&self) -> bool {
        self.zero_compat_min_cov.is_none()
            && self.zero_compat_named_min_cov.is_none()
            && !self.no_named_1miss
            && !self.no_any_1miss
            && self.exclude_props.is_empty()
            && self.exclude_lits.is_empty()
    }

    /// Apply the same profile tests to a saved batch before computing exact closures.
    /// This lets several screening policies share one enumeration and SAT pass.
    pub fn retain_candidates(&self, pool: &BuiltPool, queries: &mut Vec<Vec<u16>>) {
        if self.is_empty() {
            return;
        }
        let filter = CompiledMineFilter::compile(pool, self);
        let cols = ProfileColumns::from_bitsets(
            2 * pool.prop_ids.len(),
            pool.profiles.iter().map(|p| &p.bits),
        );
        *queries = std::mem::take(queries)
            .into_par_iter()
            .filter(|q| filter.passes(&cols, q))
            .collect();
    }
}

struct CompiledMineFilter {
    cols_compat: Option<ProfileColumns>,
    cols_compat_named: Option<ProfileColumns>,
    cols_named: Option<ProfileColumns>,
    no_any_1miss: bool,
    excl_lit: Vec<bool>,
}

impl CompiledMineFilter {
    fn compile(pool: &BuiltPool, filter: &MineFilter) -> Self {
        let n_lits = 2 * pool.prop_ids.len();
        let cols_compat = filter.zero_compat_min_cov.map(|min_cov| {
            let ps: Vec<&LitBits> = pool
                .profiles
                .iter()
                .filter_map(|p| (p.coverage >= min_cov).then_some(&p.bits))
                .collect();
            ProfileColumns::from_filtered_bitsets(n_lits, &ps)
        });
        let cols_compat_named = filter.zero_compat_named_min_cov.map(|min_cov| {
            let ps: Vec<&LitBits> = pool
                .profiles
                .iter()
                .filter_map(|p| (p.is_named && p.coverage >= min_cov).then_some(&p.bits))
                .collect();
            ProfileColumns::from_filtered_bitsets(n_lits, &ps)
        });
        let cols_named = filter.no_named_1miss.then(|| {
            let ps: Vec<&LitBits> = pool
                .profiles
                .iter()
                .filter_map(|p| p.is_named.then_some(&p.bits))
                .collect();
            ProfileColumns::from_filtered_bitsets(n_lits, &ps)
        });
        let mut excl_lit = vec![false; n_lits];
        for &p in &filter.exclude_props {
            let l0 = p << 1;
            if l0 + 1 < n_lits {
                excl_lit[l0] = true;
                excl_lit[l0 + 1] = true;
            }
        }
        for &l in &filter.exclude_lits {
            if (l as usize) < n_lits {
                excl_lit[l as usize] = true;
            }
        }
        Self {
            cols_compat,
            cols_compat_named,
            cols_named,
            no_any_1miss: filter.no_any_1miss,
            excl_lit,
        }
    }

    #[inline]
    fn lit_excluded(&self, l: u16) -> bool {
        self.excl_lit.get(l as usize).copied().unwrap_or(false)
    }

    #[inline]
    fn passes(&self, cols_full: &ProfileColumns, q: &[u16]) -> bool {
        if q.iter().any(|&l| self.lit_excluded(l)) {
            return false;
        }
        if let Some(ref c) = self.cols_compat {
            if c.has_explicit_compat(q) {
                return false;
            }
        }
        if let Some(ref cn) = self.cols_compat_named {
            if cn.has_explicit_compat(q) {
                return false;
            }
        }
        if let Some(ref nm) = self.cols_named {
            if nm.has_explicit_1miss_compat(q) {
                return false;
            }
        }
        !(self.no_any_1miss && cols_full.has_explicit_1miss_compat(q))
    }
}

/// For a shared prefix, one propagation can rule out many possible last
/// signs. Every survivor still needs a model or an exact SAT check.
fn prune_last_signs(
    sat: &mut SatSolver,
    n_props: usize,
    prefix: &[u16],
    candidates: &mut Vec<u16>,
) {
    // With few alternatives the shared pass rarely pays for itself.
    if candidates.len() < 4 {
        return;
    }
    if let Some(forced) = unit_closure(sat, n_props, prefix) {
        candidates.retain(|&d| !forced.has(lit_neg(d) as usize));
    } else {
        candidates.clear();
    }
}

/// Exact helper: enumerate all minimal 3-gaps `(b, c, d)` inside `cols_sub` disjoint from
/// `fixed_lits` such that `verify_rest(b, c, d)` holds, applying `filter`.
fn mine_sub_triples<F>(
    pool: &BuiltPool,
    cols_full: &ProfileColumns,
    cols_sub: &ProfileColumns,
    fixed_lits: &[u16],
    filter: &CompiledMineFilter,
    excl: &FxHashSet<Vec<u16>>,
    verify_rest: F,
) -> (ArityStats, Vec<Vec<u16>>)
where
    F: Fn(usize, usize, usize) -> bool + Sync,
{
    let n_props = pool.prop_ids.len();
    let n_lits = 2 * n_props;
    let fixed_props: FxHashSet<usize> = fixed_lits.iter().map(|&l| lit_prop(l)).collect();
    let single_ok: Vec<bool> = (0..n_lits)
        .map(|l| {
            !fixed_props.contains(&lit_prop(l as u16))
                && !filter.lit_excluded(l as u16)
                && cols_sub.any_match1(l)
        })
        .collect();
    let nw = cols_sub.n_words;

    struct Shard {
        raw: usize,
        zc: usize,
        sat: usize,
        out: Vec<Vec<u16>>,
    }

    let shards: Vec<Shard> = (0..n_lits)
        .into_par_iter()
        .map_init(
            || {
                (
                    solver_from_clauses(n_props, &pool.zfc_clauses),
                    Vec::<LitBits>::new(),
                )
            },
            |(sat, models), b| {
                let mut sh = Shard {
                    raw: 0,
                    zc: 0,
                    sat: 0,
                    out: Vec::new(),
                };
                if !single_ok[b] {
                    return sh;
                }
                let pb = lit_prop(b as u16);
                let cb = cols_sub.col(b);
                let c_start = (b | 1) + 1;
                let mut pair_ok: Vec<u16> = Vec::new();
                for (c, &ok) in single_ok.iter().enumerate().skip(c_start) {
                    if !ok || lit_prop(c as u16) == pb {
                        continue;
                    }
                    let cc = cols_sub.col(c);
                    let mut hit = false;
                    for w in 0..nw {
                        if (cb[w] & cc[w]) != 0 {
                            hit = true;
                            break;
                        }
                    }
                    if hit {
                        pair_ok.push(c as u16);
                    }
                }
                let mut q = Vec::with_capacity(fixed_lits.len() + 3);
                let mut candidates = Vec::new();
                for (ci, &c) in pair_ok.iter().enumerate() {
                    q.clear();
                    q.extend_from_slice(fixed_lits);
                    q.extend([b as u16, c]);
                    candidates.clear();
                    let c = c as usize;
                    let cc = cols_sub.col(c);
                    let pc = lit_prop(c as u16);
                    for &d in &pair_ok[ci + 1..] {
                        let d = d as usize;
                        if lit_prop(d as u16) == pc || (d & !1) == (c & !1) {
                            continue;
                        }
                        let cd = cols_sub.col(d);
                        let mut cd_hit = false;
                        let mut bcd_hit = false;
                        for w in 0..nw {
                            let x = cc[w] & cd[w];
                            if x != 0 {
                                cd_hit = true;
                                if (x & cb[w]) != 0 {
                                    bcd_hit = true;
                                    break;
                                }
                            }
                        }
                        if !cd_hit || bcd_hit {
                            continue;
                        }
                        if !verify_rest(b, c, d) {
                            continue;
                        }
                        sh.raw += 1;
                        q.push(d as u16);
                        if filter.passes(cols_full, &q) {
                            candidates.push(d as u16);
                        }
                        q.pop();
                    }
                    sh.zc += candidates.len();
                    prune_last_signs(sat, n_props, &q, &mut candidates);
                    for &d in &candidates {
                        q.push(d);
                        if check_sat_cached(sat, models, n_props, &q) {
                            sh.sat += 1;
                            let mut sorted = q.clone();
                            sorted.sort_unstable();
                            if !excl.contains(&sorted) {
                                sh.out.push(sorted);
                            }
                        }
                        q.pop();
                    }
                }
                sh
            },
        )
        .collect();

    let mut stats = ArityStats::default();
    let mut out = Vec::new();
    for sh in shards {
        stats.raw_minimal += sh.raw;
        stats.passed_zero_compat += sh.zc;
        stats.sat += sh.sat;
        out.extend(sh.out);
    }
    out.sort_unstable();
    out.dedup();
    stats.after_excl = out.len();
    (stats, out)
}

/// Exact minimal 4-gap mining restricted to tuples containing at least one anchor literal in `anchors`.
pub fn mine_anchored_minimal_4(
    pool: &BuiltPool,
    anchors: &[u16],
    filter: &MineFilter,
) -> (ArityStats, Vec<Vec<u16>>) {
    let n_lits = 2 * pool.prop_ids.len();
    let cols_full = ProfileColumns::from_bitsets(n_lits, pool.profiles.iter().map(|p| &p.bits));
    let compiled = CompiledMineFilter::compile(pool, filter);
    let excl: FxHashSet<Vec<u16>> = pool.excluded_queries.iter().cloned().collect();
    let mut seen: FxHashSet<Vec<u16>> = FxHashSet::default();
    let mut stats = ArityStats::default();
    let mut all_q = Vec::new();
    let mut unique_anchors = anchors.to_vec();
    unique_anchors.sort_unstable();
    unique_anchors.dedup();

    for &a in &unique_anchors {
        if compiled.lit_excluded(a) {
            continue;
        }
        let p_a: Vec<&LitBits> = pool
            .profiles
            .iter()
            .filter_map(|p| p.bits.has(a as usize).then_some(&p.bits))
            .collect();
        if p_a.is_empty() {
            continue;
        }
        let cols_a = ProfileColumns::from_filtered_bitsets(n_lits, &p_a);
        let (st, qs) = mine_sub_triples(
            pool,
            &cols_full,
            &cols_a,
            &[a],
            &compiled,
            &excl,
            |b, c, d| cols_full.any_match3(b, c, d),
        );
        eprintln!(
            "  [mine k=4 anchor {}] p_a={} raw={} filt={} sat={} new_excl={}",
            crate::screen::format_lit(&pool.prop_ids, a),
            p_a.len(),
            st.raw_minimal,
            st.passed_zero_compat,
            st.sat,
            qs.len(),
        );
        stats.raw_minimal += st.raw_minimal;
        stats.passed_zero_compat += st.passed_zero_compat;
        stats.sat += st.sat;
        for q in qs {
            if seen.insert(q.clone()) {
                all_q.push(q);
            }
        }
    }
    all_q.sort_unstable();
    stats.after_excl = all_q.len();
    (stats, all_q)
}

/// Exact minimal 5-gap mining restricted to tuples containing at least one anchor pair `(a1, a2)`.
pub fn mine_anchored_minimal_5(
    pool: &BuiltPool,
    anchor_pairs: &[(u16, u16)],
    filter: &MineFilter,
) -> (ArityStats, Vec<Vec<u16>>) {
    let n_lits = 2 * pool.prop_ids.len();
    let cols_full = ProfileColumns::from_bitsets(n_lits, pool.profiles.iter().map(|p| &p.bits));
    let compiled = CompiledMineFilter::compile(pool, filter);
    let excl: FxHashSet<Vec<u16>> = pool.excluded_queries.iter().cloned().collect();
    let mut seen: FxHashSet<Vec<u16>> = FxHashSet::default();
    let mut stats = ArityStats::default();
    let mut all_q = Vec::new();
    let mut pairs: Vec<(u16, u16)> = anchor_pairs
        .iter()
        .filter(|&&(a, b)| lit_prop(a) != lit_prop(b))
        .map(|&(a, b)| (a.min(b), a.max(b)))
        .collect();
    pairs.sort_unstable();
    pairs.dedup();

    let mut single_cols: std::collections::HashMap<u16, ProfileColumns> =
        std::collections::HashMap::new();
    for &(a1, a2) in &pairs {
        if compiled.lit_excluded(a1) || compiled.lit_excluded(a2) {
            continue;
        }
        for &a in &[a1, a2] {
            single_cols.entry(a).or_insert_with(|| {
                let pa: Vec<&LitBits> = pool
                    .profiles
                    .iter()
                    .filter_map(|p| p.bits.has(a as usize).then_some(&p.bits))
                    .collect();
                ProfileColumns::from_filtered_bitsets(n_lits, &pa)
            });
        }
    }

    for &(a1, a2) in &pairs {
        if compiled.lit_excluded(a1) || compiled.lit_excluded(a2) {
            continue;
        }
        let p_a12: Vec<&LitBits> = pool
            .profiles
            .iter()
            .filter_map(|p| (p.bits.has(a1 as usize) && p.bits.has(a2 as usize)).then_some(&p.bits))
            .collect();
        if p_a12.is_empty() {
            continue;
        }
        let cols_a12 = ProfileColumns::from_filtered_bitsets(n_lits, &p_a12);
        let c1 = &single_cols[&a1];
        let c2 = &single_cols[&a2];
        let (st, qs) = mine_sub_triples(
            pool,
            &cols_full,
            &cols_a12,
            &[a1, a2],
            &compiled,
            &excl,
            |b, c, d| c1.any_match3(b, c, d) && c2.any_match3(b, c, d),
        );
        if st.raw_minimal > 0 || st.after_excl > 0 {
            eprintln!(
                "  [mine k=5 pair ({}, {})] p_12={} raw={} filt={} sat={} new_excl={}",
                crate::screen::format_lit(&pool.prop_ids, a1),
                crate::screen::format_lit(&pool.prop_ids, a2),
                p_a12.len(),
                st.raw_minimal,
                st.passed_zero_compat,
                st.sat,
                qs.len(),
            );
        }
        stats.raw_minimal += st.raw_minimal;
        stats.passed_zero_compat += st.passed_zero_compat;
        stats.sat += st.sat;
        for q in qs {
            if seen.insert(q.clone()) {
                all_q.push(q);
            }
        }
    }
    all_q.sort_unstable();
    stats.after_excl = all_q.len();
    (stats, all_q)
}

/// Exact minimal 6-gap mining restricted to tuples containing at least one anchor triple `(a1, a2, a3)`.
pub fn mine_anchored_minimal_6(
    pool: &BuiltPool,
    anchor_triples: &[(u16, u16, u16)],
    filter: &MineFilter,
) -> (ArityStats, Vec<Vec<u16>>) {
    let n_lits = 2 * pool.prop_ids.len();
    let cols_full = ProfileColumns::from_bitsets(n_lits, pool.profiles.iter().map(|p| &p.bits));
    let compiled = CompiledMineFilter::compile(pool, filter);
    let excl: FxHashSet<Vec<u16>> = pool.excluded_queries.iter().cloned().collect();
    let mut seen: FxHashSet<Vec<u16>> = FxHashSet::default();
    let mut stats = ArityStats::default();
    let mut all_q = Vec::new();

    let mut triples: Vec<(u16, u16, u16)> = anchor_triples
        .iter()
        .filter_map(|&(a, b, c)| {
            let mut v = [a, b, c];
            v.sort_unstable();
            if lit_prop(v[0]) == lit_prop(v[1])
                || lit_prop(v[1]) == lit_prop(v[2])
                || lit_prop(v[0]) == lit_prop(v[2])
            {
                None
            } else {
                Some((v[0], v[1], v[2]))
            }
        })
        .collect();
    triples.sort_unstable();
    triples.dedup();

    let mut pair_cols: std::collections::HashMap<(u16, u16), ProfileColumns> =
        std::collections::HashMap::new();
    for &(a1, a2, a3) in &triples {
        if compiled.lit_excluded(a1) || compiled.lit_excluded(a2) || compiled.lit_excluded(a3) {
            continue;
        }
        for &(x, y) in &[(a1, a2), (a1, a3), (a2, a3)] {
            pair_cols.entry((x, y)).or_insert_with(|| {
                let pxy: Vec<&LitBits> = pool
                    .profiles
                    .iter()
                    .filter_map(|p| {
                        (p.bits.has(x as usize) && p.bits.has(y as usize)).then_some(&p.bits)
                    })
                    .collect();
                ProfileColumns::from_filtered_bitsets(n_lits, &pxy)
            });
        }
    }

    for &(a1, a2, a3) in &triples {
        if compiled.lit_excluded(a1) || compiled.lit_excluded(a2) || compiled.lit_excluded(a3) {
            continue;
        }
        let p_123: Vec<&LitBits> = pool
            .profiles
            .iter()
            .filter_map(|p| {
                (p.bits.has(a1 as usize) && p.bits.has(a2 as usize) && p.bits.has(a3 as usize))
                    .then_some(&p.bits)
            })
            .collect();
        if p_123.is_empty() {
            continue;
        }
        let cols_123 = ProfileColumns::from_filtered_bitsets(n_lits, &p_123);
        let c12 = &pair_cols[&(a1, a2)];
        let c13 = &pair_cols[&(a1, a3)];
        let c23 = &pair_cols[&(a2, a3)];
        let (st, qs) = mine_sub_triples(
            pool,
            &cols_full,
            &cols_123,
            &[a1, a2, a3],
            &compiled,
            &excl,
            |b, c, d| c12.any_match3(b, c, d) && c13.any_match3(b, c, d) && c23.any_match3(b, c, d),
        );
        if st.raw_minimal > 0 || st.after_excl > 0 {
            eprintln!(
                "  [mine k=6 triple ({}, {}, {})] p_123={} raw={} filt={} sat={} new_excl={}",
                crate::screen::format_lit(&pool.prop_ids, a1),
                crate::screen::format_lit(&pool.prop_ids, a2),
                crate::screen::format_lit(&pool.prop_ids, a3),
                p_123.len(),
                st.raw_minimal,
                st.passed_zero_compat,
                st.sat,
                qs.len(),
            );
        }
        stats.raw_minimal += st.raw_minimal;
        stats.passed_zero_compat += st.passed_zero_compat;
        stats.sat += st.sat;
        for q in qs {
            if seen.insert(q.clone()) {
                all_q.push(q);
            }
        }
    }
    all_q.sort_unstable();
    stats.after_excl = all_q.len();
    (stats, all_q)
}

/// Combined variable-arity miner supporting `k = 2, 3` (full), `k = 4` (anchored), `k = 5` (double-anchored), and `k = 6` (triple-anchored).
pub fn mine_combined(
    pool: &BuiltPool,
    min_arity: usize,
    max_arity: usize,
    anchors: &[u16],
    anchor_pairs: &[(u16, u16)],
    anchor_triples: &[(u16, u16, u16)],
    filter: &MineFilter,
) -> MinedGaps {
    let n_props = pool.prop_ids.len();
    let mut by_arity = BTreeMap::new();
    let mut queries = Vec::new();

    if min_arity <= 3 {
        let m23 = mine_small(pool, max_arity.min(3), filter);
        for (k, st) in m23.by_arity {
            if k >= min_arity && k <= max_arity {
                by_arity.insert(k, st);
            }
        }
        for q in m23.queries {
            if (min_arity..=max_arity).contains(&q.len()) {
                queries.push(q);
            }
        }
    }
    if min_arity <= 4 && max_arity >= 4 && !anchors.is_empty() {
        let (st, qs) = mine_anchored_minimal_4(pool, anchors, filter);
        by_arity.insert(4, st);
        queries.extend(qs);
    }
    if min_arity <= 5 && max_arity >= 5 && !anchor_pairs.is_empty() {
        let (st, qs) = mine_anchored_minimal_5(pool, anchor_pairs, filter);
        by_arity.insert(5, st);
        queries.extend(qs);
    }
    if min_arity <= 6 && max_arity >= 6 && !anchor_triples.is_empty() {
        let (st, qs) = mine_anchored_minimal_6(pool, anchor_triples, filter);
        by_arity.insert(6, st);
        queries.extend(qs);
    }
    queries.sort_unstable();
    queries.dedup();

    MinedGaps {
        kb_fingerprint: pool.kb_fingerprint.clone(),
        pool_digest: pool.digest(),
        zero_shadow: pool.zero_shadow,
        n_props,
        n_profiles: pool.profiles.len(),
        by_arity,
        queries,
    }
}

/// Count unsigned properties and pairs at both selection stages. A change
/// of sign should not let a frequent mining anchor bypass the limit.
#[derive(Default)]
pub(crate) struct PropertyCounts {
    pub(crate) properties: FxHashMap<u16, usize>,
    pub(crate) pairs: FxHashMap<(u16, u16), usize>,
}

fn property_pairs(lits: &[u16]) -> impl Iterator<Item = (u16, u16)> + '_ {
    // Mined queries are in increasing property order.
    lits.iter()
        .enumerate()
        .flat_map(|(i, &a)| lits[i + 1..].iter().map(move |&b| (a / 2, b / 2)))
}

impl PropertyCounts {
    pub(crate) fn fits(&self, lits: &[u16], property_cap: usize, pair_cap: usize) -> bool {
        (property_cap == 0
            || lits
                .iter()
                .all(|&l| self.properties.get(&(l / 2)).copied().unwrap_or(0) < property_cap))
            && (pair_cap == 0
                || property_pairs(lits)
                    .all(|p| self.pairs.get(&p).copied().unwrap_or(0) < pair_cap))
    }

    pub(crate) fn add(&mut self, lits: &[u16]) {
        for &l in lits {
            *self.properties.entry(l / 2).or_default() += 1;
        }
        for pair in property_pairs(lits) {
            *self.pairs.entry(pair).or_default() += 1;
        }
    }
}

#[derive(Debug, Clone, Default, Serialize, Deserialize)]
pub struct ClosureFilter {
    /// Every listed literal must lie in the query's exact ZFC closure.
    pub require_closure_all: Vec<u16>,
    /// If non-empty, at least one listed literal must lie in the query's exact ZFC closure.
    pub require_closure_any: Vec<u16>,
    /// None of the listed literals may lie in the query's exact ZFC closure.
    pub exclude_closure_any: Vec<u16>,
    /// Collapse ZFC-equivalent queries with identical exact closure to one canonical representative.
    pub dedup_closures: bool,
    /// Exclude related questions before they can consume any ranking or diversity budget.
    #[serde(default)]
    pub holdout: Option<Holdout>,
    /// Limits applied before the expensive search. Zero disables a limit.
    #[serde(default)]
    pub property_cap: usize,
    #[serde(default)]
    pub pair_cap: usize,
}

#[derive(Debug, Clone, Default, Serialize, Deserialize)]
pub struct FilterMinedStats {
    pub input: usize,
    pub after_fast: usize,
    pub after_exact: usize,
    pub output: usize,
}

#[inline]
fn neg_count(q: &[u16]) -> usize {
    q.iter().filter(|&&l| (l & 1) == 1).count()
}

/// Filter mined queries by exact ZFC closure (with sound unit-propagation + single-literal SAT
/// pre-checks) and optionally deduplicate identical exact closures to one canonical representative.
/// For a limited screening budget, rank before deduplication so the strongest representative
/// of each closure competes for a place. The output is still in canonical literal order.
pub fn filter_mined(
    pool: &BuiltPool,
    mined: &MinedGaps,
    filter: &ClosureFilter,
    ranking: Option<(&CompiledScorer, usize)>,
) -> Result<(FilterMinedStats, MinedGaps), String> {
    let n_props = pool.prop_ids.len();
    let input = mined.queries.len();
    let done = std::sync::atomic::AtomicUsize::new(0);
    let t0 = std::time::Instant::now();

    enum Outcome {
        RejectedFast,
        RejectedExact,
        Kept(Vec<u16>, LitBits),
    }

    let outcomes: Vec<Outcome> = mined
        .queries
        .par_iter()
        .map_init(
            || solver_from_clauses(n_props, &pool.zfc_clauses),
            |sat, q| {
                let d = done.fetch_add(1, std::sync::atomic::Ordering::Relaxed) + 1;
                if d.is_multiple_of(250_000) {
                    eprintln!(
                        "  [filter-mined] progress {d}/{input} ({:.1}s)",
                        t0.elapsed().as_secs_f64()
                    );
                }
                if !filter.exclude_closure_any.is_empty() || !filter.require_closure_all.is_empty()
                {
                    let Some(ucls) = unit_closure(sat, n_props, q) else {
                        return Outcome::RejectedFast;
                    };
                    if filter
                        .exclude_closure_any
                        .iter()
                        .any(|&l| ucls.has(l as usize))
                    {
                        return Outcome::RejectedFast;
                    }
                    if !filter.require_closure_all.is_empty() {
                        let mut probe = Vec::with_capacity(q.len() + 1);
                        for &l in q {
                            probe.push(Lit(l as u32));
                        }
                        for &req in &filter.require_closure_all {
                            if ucls.has(req as usize) {
                                continue;
                            }
                            probe.push(Lit(lit_neg(req) as u32));
                            let sat_res = sat.solve(&probe);
                            probe.pop();
                            if matches!(sat_res, SolveResult::Sat) {
                                return Outcome::RejectedFast;
                            }
                        }
                    }
                }
                let Some(cl) = exact_closure(sat, n_props, q) else {
                    return Outcome::RejectedExact;
                };
                if !filter
                    .require_closure_all
                    .iter()
                    .all(|&l| cl.has(l as usize))
                {
                    return Outcome::RejectedExact;
                }
                if !filter.require_closure_any.is_empty()
                    && !filter
                        .require_closure_any
                        .iter()
                        .any(|&l| cl.has(l as usize))
                {
                    return Outcome::RejectedExact;
                }
                if filter
                    .exclude_closure_any
                    .iter()
                    .any(|&l| cl.has(l as usize))
                {
                    return Outcome::RejectedExact;
                }
                Outcome::Kept(q.clone(), cl)
            },
        )
        .collect();

    let mut after_fast = 0usize;
    let mut kept = Vec::new();
    for out in outcomes {
        match out {
            Outcome::RejectedFast => {}
            Outcome::RejectedExact => after_fast += 1,
            Outcome::Kept(q, cl) => {
                after_fast += 1;
                let score = ranking.map_or(0., |(model, _)| model.p_unsolved(&q, &cl));
                kept.push((score, q, cl));
            }
        }
    }

    let (after_exact, out) = shortlist(pool, mined, filter, ranking.map(|(_, n)| n), kept)?;
    let stats = FilterMinedStats {
        input,
        after_fast,
        after_exact,
        output: out.queries.len(),
    };
    Ok((stats, out))
}

/// Spend a fixed mining budget using only unit propagation as a proxy for
/// closure. Always start with a fresh solver for each worker, with no learned
/// clauses from a SAT search. Identical unit consequences imply equivalence,
/// but different ones can still have the same exact closure. The same
/// limitation applies to implications out of the candidates. Round only the
/// preliminary scores to millionths. This gives the canonical tie-breaker
/// precedence over floating-point noise when different signs have equal
/// fitted effects. Apply the exact filter, including the holdout, before
/// screening the survivors.
pub fn rank_units(
    pool: &BuiltPool,
    mined: &MinedGaps,
    filter: &ClosureFilter,
    scorer: &CompiledScorer,
    limit: usize,
) -> Result<MinedGaps, String> {
    if !filter.require_closure_all.is_empty()
        || !filter.require_closure_any.is_empty()
        || !filter.exclude_closure_any.is_empty()
        || filter.dedup_closures
    {
        return Err("use filter-mined for exact closure filters or deduplication".into());
    }
    let n = pool.prop_ids.len();
    let kept = mined
        .queries
        .par_iter()
        .map_init(
            || solver_from_clauses(n, &pool.zfc_clauses),
            |sat, q| {
                let units = unit_closure(sat, n, q)?;
                let priority = (1_000_000.0 * scorer.p_unsolved(q, &units)).round();
                Some((priority, q.clone(), units))
            },
        )
        .flatten()
        .collect();
    let filter = ClosureFilter {
        dedup_closures: true,
        ..filter.clone()
    };
    Ok(shortlist(pool, mined, &filter, Some(limit), kept)?.1)
}

fn shortlist(
    pool: &BuiltPool,
    mined: &MinedGaps,
    filter: &ClosureFilter,
    limit: Option<usize>,
    mut kept: Vec<(f64, Vec<u16>, LitBits)>,
) -> Result<(usize, MinedGaps), String> {
    if let Some(holdout) = &filter.holdout {
        let excluded = holdout.mask(pool, kept.iter().map(|(_, q, cl)| (q.as_slice(), cl)))?;
        kept = kept
            .into_iter()
            .zip(excluded)
            .filter_map(|(entry, skip)| (!skip).then_some(entry))
            .collect();
    }
    let eligible = kept.len();
    kept.sort_unstable_by(|(s, q, _), (t, r, _)| {
        t.total_cmp(s)
            .then_with(|| (q.len(), neg_count(q), q).cmp(&(r.len(), neg_count(r), r)))
    });
    kept.dedup_by(|a, b| a.1 == b.1);
    let mut seen = FxHashSet::default();
    let mut counts = PropertyCounts::default();
    let mut queries: Vec<_> = kept
        .into_iter()
        .filter_map(|(_, q, cl)| {
            // A lower-ranked representative of the same closure can still
            // fit when this one exceeds a cap. Only mark accepted closures.
            if !counts.fits(&q, filter.property_cap, filter.pair_cap)
                || (filter.dedup_closures && !seen.insert(cl.words))
            {
                return None;
            }
            if filter.property_cap != 0 || filter.pair_cap != 0 {
                counts.add(&q);
            }
            Some(q)
        })
        .take(limit.unwrap_or(usize::MAX))
        .collect();
    queries.sort_unstable();

    let mut by_arity = BTreeMap::new();
    for q in &queries {
        let st = by_arity.entry(q.len()).or_insert_with(ArityStats::default);
        st.raw_minimal += 1;
        st.passed_zero_compat += 1;
        st.sat += 1;
        st.after_excl += 1;
    }
    let out = MinedGaps {
        kb_fingerprint: mined.kb_fingerprint.clone(),
        pool_digest: mined.pool_digest.clone(),
        zero_shadow: mined.zero_shadow && pool.zero_shadow,
        n_props: mined.n_props,
        n_profiles: mined.n_profiles,
        by_arity,
        queries,
    };
    Ok((eligible, out))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::bitset::lit_code;
    use crate::pool::build_pool;
    use tbe_query_core::kb::{
        ImplicationDef, KnowledgeBase, PropForms, PropertyDef, SpaceDef, KB_VERSION,
    };

    #[test]
    fn last_sign_pruning_preserves_all_satisfiable_extensions() {
        // A and B imply C, which implies not-D. E is undetermined.
        let clauses = vec![vec![1, 3, 4], vec![5, 7]];
        let mut sat = solver_from_clauses(5, &clauses);
        for prefix in [vec![0, 2], vec![0, 2, 5], vec![1, 3], vec![2, 0]] {
            let mut candidates = vec![4, 5, 6, 7, 8, 9];
            let mut reference = solver_from_clauses(5, &clauses);
            let mut query = prefix.clone();
            let mut models = Vec::new();
            let expected: Vec<_> = candidates
                .iter()
                .copied()
                .filter(|&d| {
                    query.push(d);
                    let ok = check_sat_cached(&mut reference, &mut models, 5, &query);
                    query.pop();
                    ok
                })
                .collect();
            prune_last_signs(&mut sat, 5, &prefix, &mut candidates);
            assert_eq!(candidates, expected);
        }
    }

    #[test]
    fn saved_queries_require_distinct_in_range_properties_in_order() {
        let mut batch = MinedGaps {
            kb_fingerprint: String::new(),
            zero_shadow: true,
            n_props: 7,
            n_profiles: 0,
            by_arity: BTreeMap::new(),
            queries: vec![vec![1, 2], vec![0, 2, 4, 6, 9, 13]],
            pool_digest: String::new(),
        };
        batch.validate_queries().unwrap();
        for bad in [
            vec![],
            vec![1],
            vec![0, 1],
            vec![1, 1],
            vec![4, 3],
            vec![1, 14],
            vec![0, 2, 4, 6, 8, 10, 12],
        ] {
            batch.queries[1] = bad;
            assert!(batch.validate_queries().unwrap_err().contains("position 2"));
        }
    }

    fn make_prop(i: usize) -> PropertyDef {
        PropertyDef {
            id: format!("p{i}"),
            name: format!("p{i}"),
            aliases: vec![],
            role: "main".into(),
            lean: None,
            is_class: false,
            lean_invariant: None,
            lean_modules: vec![],
            forms: PropForms::default(),
        }
    }

    fn make_space(id: &str, pos: &[usize], neg: &[usize]) -> SpaceDef {
        SpaceDef {
            id: id.into(),
            name: id.into(),
            aliases: vec![],
            subject: id.into(),
            family: None,
            family_hypothesis: vec![],
            construction: None,
            requires: vec![],
            lean_type: Some("Unit".into()),
            lean_module: None,
            lean_modules: vec![],
            needs_shrink: false,
            simplicity_rank: 1,
            conditions: vec![],
            facts: vec![],
            pos_props: pos.to_vec(),
            neg_props: neg.to_vec(),
            independent_cases: vec![],
            cardinals: vec![],
        }
    }

    #[test]
    fn matches_brute_force_on_synthetic_kb() {
        let props: Vec<PropertyDef> = (0..6).map(make_prop).collect();
        let kb = KnowledgeBase {
            version: KB_VERSION,
            fingerprint: "mine-test".into(),
            properties: props,
            conditions: vec![],
            axioms: vec![],
            axiom_implications: vec![],
            consistency_regimes: vec![],
            operators: vec![],
            families: vec![],
            spaces: vec![
                make_space("s0", &[0, 1], &[2]),
                make_space("s1", &[0, 2], &[1]),
                make_space("s2", &[1, 2], &[0]),
                make_space("s3", &[3, 4], &[5]),
                make_space("s4", &[0, 3], &[4]),
            ],
            implications: vec![ImplicationDef {
                id: "i0".into(),
                name: "p0 & p1 -> ~p2".into(),
                axioms: vec![],
                conditions: vec![],
                hypotheses: vec![("p0".into(), true), ("p1".into(), true)],
                conclusion: Some(("p2".into(), false)),
                lean: None,
                lean_proof: None,
                lean_expr: None,
                lean_modules: vec![],
                is_induced: false,
            }],
            transfers: vec![],
            characterisations: vec![],
            cardinal_bridges: vec![],
            cardinal_rules: vec![],
            construction_cardinal_laws: vec![],
            relational_cardinal_laws: vec![],
            operator_relations: vec![],
            product_sum_comparisons: vec![],
            universal_relations: vec![],
            relational_transfers: vec![],
            concrete_relations: vec![],
            open_problems: vec![],
            problem_links: vec![],
        };
        let pool = build_pool(&kb, None, None, false).unwrap();
        let mined = mine_minimal_gaps(&pool, 3);
        let got3: Vec<Vec<u16>> = mined.queries.into_iter().filter(|q| q.len() == 3).collect();

        let cols = ProfileColumns::from_bitsets(12, pool.profiles.iter().map(|p| &p.bits));
        let mut sat = solver_from_clauses(6, &pool.zfc_clauses);
        let mut expected3 = Vec::new();
        for a in 0..12u16 {
            for b in ((a | 1) + 1)..12u16 {
                for c in ((b | 1) + 1)..12u16 {
                    let t = vec![a, b, c];
                    if cols.is_minimal_gap(&t) {
                        let assump: Vec<Lit> = t.iter().map(|&l| Lit(l as u32)).collect();
                        if matches!(sat.solve(&assump), SolveResult::Sat) {
                            expected3.push(t);
                        }
                    }
                }
            }
        }
        assert_eq!(got3, expected3);
        let forbidden = vec![lit_code(0, true), lit_code(1, true), lit_code(2, true)];
        assert!(!got3.contains(&forbidden));
    }

    #[test]
    fn anchored_minimal_4_and_5_match_brute_force() {
        let props: Vec<PropertyDef> = (0..6).map(make_prop).collect();
        // Create 5 spaces covering all 4-subsets of {0,1,2,3,4} (each missing one prop, negated).
        let spaces = vec![
            make_space("m0", &[1, 2, 3, 4], &[0]),
            make_space("m1", &[0, 2, 3, 4], &[1]),
            make_space("m2", &[0, 1, 3, 4], &[2]),
            make_space("m3", &[0, 1, 2, 4], &[3]),
            make_space("m4", &[0, 1, 2, 3], &[4]),
            // And make a minimal 4-gap on {0,1,2,5}: wait use separate anchor {5}? Just verify brute force!
            make_space("n0", &[0, 1, 5], &[2]),
        ];
        let kb = KnowledgeBase {
            version: KB_VERSION,
            fingerprint: "mine45-test".into(),
            properties: props,
            conditions: vec![],
            axioms: vec![],
            axiom_implications: vec![],
            consistency_regimes: vec![],
            operators: vec![],
            families: vec![],
            spaces,
            implications: vec![],
            transfers: vec![],
            characterisations: vec![],
            cardinal_bridges: vec![],
            cardinal_rules: vec![],
            construction_cardinal_laws: vec![],
            relational_cardinal_laws: vec![],
            operator_relations: vec![],
            product_sum_comparisons: vec![],
            universal_relations: vec![],
            relational_transfers: vec![],
            concrete_relations: vec![],
            open_problems: vec![],
            problem_links: vec![],
        };
        let pool = build_pool(&kb, None, None, false).unwrap();
        let cols = ProfileColumns::from_bitsets(12, pool.profiles.iter().map(|p| &p.bits));
        let a0 = lit_code(0, true);
        let a1 = lit_code(1, true);

        let no_filt = MineFilter::default();
        let (_st4, got4) = mine_anchored_minimal_4(&pool, &[a0], &no_filt);
        let mut exp4 = Vec::new();
        for x in 0..12u16 {
            for y in ((x | 1) + 1)..12u16 {
                for z in ((y | 1) + 1)..12u16 {
                    for w in ((z | 1) + 1)..12u16 {
                        let q = vec![x, y, z, w];
                        if q.contains(&a0) && cols.is_minimal_gap(&q) {
                            exp4.push(q);
                        }
                    }
                }
            }
        }
        assert_eq!(got4, exp4);

        let (_st5, got5) = mine_anchored_minimal_5(&pool, &[(a0, a1)], &no_filt);
        let mut exp5 = Vec::new();
        for x in 0..12u16 {
            for y in ((x | 1) + 1)..12u16 {
                for z in ((y | 1) + 1)..12u16 {
                    for w in ((z | 1) + 1)..12u16 {
                        for u in ((w | 1) + 1)..12u16 {
                            let q = vec![x, y, z, w, u];
                            if q.contains(&a0) && q.contains(&a1) && cols.is_minimal_gap(&q) {
                                exp5.push(q);
                            }
                        }
                    }
                }
            }
        }
        assert_eq!(got5, exp5);
        let target5 = vec![
            lit_code(0, true),
            lit_code(1, true),
            lit_code(2, true),
            lit_code(3, true),
            lit_code(4, true),
        ];
        assert!(got5.contains(&target5));
        assert!(!cols.has_explicit_compat(&target5));
        let zc_filt = MineFilter {
            zero_compat_min_cov: Some(0),
            zero_compat_named_min_cov: Some(0),
            no_named_1miss: true,
            no_any_1miss: true,
            exclude_props: vec![],
            exclude_lits: vec![],
        };
        let (_st5z, got5z) = mine_anchored_minimal_5(&pool, &[(a0, a1)], &zc_filt);
        // target5 has 5 profiles matching 4/5 literals, all negating the missing 5th, so NO 1-miss compat!
        assert!(got5z.contains(&target5));
    }

    #[test]
    fn anchored_minimal_6_and_exclusions_match_brute_force() {
        let props: Vec<PropertyDef> = (0..7).map(make_prop).collect();
        // 6 spaces covering all 5-subsets of {0,1,2,3,4,5}, each negating the missing 6th.
        let spaces = vec![
            make_space("m0", &[1, 2, 3, 4, 5], &[0]),
            make_space("m1", &[0, 2, 3, 4, 5], &[1]),
            make_space("m2", &[0, 1, 3, 4, 5], &[2]),
            make_space("m3", &[0, 1, 2, 4, 5], &[3]),
            make_space("m4", &[0, 1, 2, 3, 5], &[4]),
            make_space("m5", &[0, 1, 2, 3, 4], &[5]),
            make_space("n0", &[0, 1, 2, 6], &[3]),
        ];
        let kb = KnowledgeBase {
            version: KB_VERSION,
            fingerprint: "mine6-test".into(),
            properties: props,
            conditions: vec![],
            axioms: vec![],
            axiom_implications: vec![],
            consistency_regimes: vec![],
            operators: vec![],
            families: vec![],
            spaces,
            implications: vec![],
            transfers: vec![],
            characterisations: vec![],
            cardinal_bridges: vec![],
            cardinal_rules: vec![],
            construction_cardinal_laws: vec![],
            relational_cardinal_laws: vec![],
            operator_relations: vec![],
            product_sum_comparisons: vec![],
            universal_relations: vec![],
            relational_transfers: vec![],
            concrete_relations: vec![],
            open_problems: vec![],
            problem_links: vec![],
        };
        let pool = build_pool(&kb, None, None, false).unwrap();
        let cols = ProfileColumns::from_bitsets(14, pool.profiles.iter().map(|p| &p.bits));
        let (a0, a1, a2) = (lit_code(0, true), lit_code(1, true), lit_code(2, true));

        let no_filt = MineFilter::default();
        let (_st6, got6) = mine_anchored_minimal_6(&pool, &[(a0, a1, a2)], &no_filt);
        let mut exp6 = Vec::new();
        for x in 0..14u16 {
            for y in ((x | 1) + 1)..14u16 {
                for z in ((y | 1) + 1)..14u16 {
                    for w in ((z | 1) + 1)..14u16 {
                        for u in ((w | 1) + 1)..14u16 {
                            for v in ((u | 1) + 1)..14u16 {
                                let q = vec![x, y, z, w, u, v];
                                if q.contains(&a0)
                                    && q.contains(&a1)
                                    && q.contains(&a2)
                                    && cols.is_minimal_gap(&q)
                                {
                                    exp6.push(q);
                                }
                            }
                        }
                    }
                }
            }
        }
        assert_eq!(got6, exp6);
        let target6 = vec![
            lit_code(0, true),
            lit_code(1, true),
            lit_code(2, true),
            lit_code(3, true),
            lit_code(4, true),
            lit_code(5, true),
        ];
        assert!(got6.contains(&target6));

        let excl_prop_filt = MineFilter {
            exclude_props: vec![5],
            ..Default::default()
        };
        let (_st6p, got6p) = mine_anchored_minimal_6(&pool, &[(a0, a1, a2)], &excl_prop_filt);
        assert!(got6p.iter().all(|q| q.iter().all(|&l| lit_prop(l) != 5)));
        assert!(!got6p.contains(&target6));

        let excl_lit_filt = MineFilter {
            exclude_lits: vec![lit_code(5, true)],
            ..Default::default()
        };
        let (_st6l, got6l) = mine_anchored_minimal_6(&pool, &[(a0, a1, a2)], &excl_lit_filt);
        assert!(got6l.iter().all(|q| !q.contains(&lit_code(5, true))));
        assert!(!got6l.contains(&target6));
    }

    #[test]
    fn filter_mined_respects_closure_and_dedups_equivalents() {
        // p0 <-> p1 (both ZFC implications), p2 -> p3, p4 -> p5.
        let props: Vec<PropertyDef> = (0..6).map(make_prop).collect();
        let impls = vec![
            ImplicationDef {
                id: "e1".into(),
                name: "p0 -> p1".into(),
                axioms: vec![],
                conditions: vec![],
                hypotheses: vec![("p0".into(), true)],
                conclusion: Some(("p1".into(), true)),
                lean: None,
                lean_proof: None,
                lean_expr: None,
                lean_modules: vec![],
                is_induced: false,
            },
            ImplicationDef {
                id: "e2".into(),
                name: "p1 -> p0".into(),
                axioms: vec![],
                conditions: vec![],
                hypotheses: vec![("p1".into(), true)],
                conclusion: Some(("p0".into(), true)),
                lean: None,
                lean_proof: None,
                lean_expr: None,
                lean_modules: vec![],
                is_induced: false,
            },
            ImplicationDef {
                id: "r1".into(),
                name: "p2 -> p3".into(),
                axioms: vec![],
                conditions: vec![],
                hypotheses: vec![("p2".into(), true)],
                conclusion: Some(("p3".into(), true)),
                lean: None,
                lean_proof: None,
                lean_expr: None,
                lean_modules: vec![],
                is_induced: false,
            },
            ImplicationDef {
                id: "x1".into(),
                name: "p4 -> p5".into(),
                axioms: vec![],
                conditions: vec![],
                hypotheses: vec![("p4".into(), true)],
                conclusion: Some(("p5".into(), true)),
                lean: None,
                lean_proof: None,
                lean_expr: None,
                lean_modules: vec![],
                is_induced: false,
            },
        ];
        let kb = KnowledgeBase {
            version: KB_VERSION,
            fingerprint: "filter-mined-test".into(),
            properties: props,
            conditions: vec![],
            axioms: vec![],
            axiom_implications: vec![],
            consistency_regimes: vec![],
            operators: vec![],
            families: vec![],
            spaces: vec![],
            implications: impls,
            transfers: vec![],
            characterisations: vec![],
            cardinal_bridges: vec![],
            cardinal_rules: vec![],
            construction_cardinal_laws: vec![],
            relational_cardinal_laws: vec![],
            operator_relations: vec![],
            product_sum_comparisons: vec![],
            universal_relations: vec![],
            relational_transfers: vec![],
            concrete_relations: vec![],
            open_problems: vec![],
            problem_links: vec![],
        };
        let pool = build_pool(&kb, None, None, false).unwrap();
        let q_short = vec![lit_code(0, true), lit_code(2, true)]; // implies p1, p3
        let q_equiv_long = vec![lit_code(0, true), lit_code(1, true), lit_code(2, true)]; // same closure, longer
        let q_excluded = vec![lit_code(0, true), lit_code(2, true), lit_code(4, true)]; // implies p5 (excluded)
        let q_missing_req = vec![lit_code(0, true)]; // does not imply p3
        let mined = MinedGaps {
            kb_fingerprint: pool.kb_fingerprint.clone(),
            pool_digest: pool.digest(),
            zero_shadow: true,
            n_props: 6,
            n_profiles: 0,
            by_arity: BTreeMap::new(),
            queries: vec![q_missing_req, q_short.clone(), q_equiv_long, q_excluded],
        };
        let filter = ClosureFilter {
            require_closure_all: vec![lit_code(3, true)],
            require_closure_any: vec![lit_code(1, true)],
            exclude_closure_any: vec![lit_code(5, true)],
            dedup_closures: true,
            ..Default::default()
        };
        let (stats, out) = filter_mined(&pool, &mined, &filter, None).unwrap();
        assert_eq!(stats.input, 4);
        assert_eq!(stats.after_exact, 2);
        assert_eq!(stats.output, 1);
        assert_eq!(out.queries, vec![q_short]);

        // The raw +p1 distinguishes the longer query, despite identical exact closures.
        let model =
            serde_json::from_str(r#"{"strict_solve":{"intercept":0,"weights":{"r:+p1":-1}}}"#)
                .unwrap();
        let scorer = CompiledScorer::compile(&model, &pool.prop_ids).unwrap();
        let (_, ranked) = filter_mined(&pool, &mined, &filter, Some((&scorer, 1))).unwrap();
        assert_eq!(ranked.queries, vec![mined.queries[2].clone()]);
        let (_, limited) =
            filter_mined(&pool, &mined, &ClosureFilter::default(), Some((&scorer, 2))).unwrap();
        assert_eq!(
            limited.queries,
            vec![mined.queries[0].clone(), mined.queries[2].clone()]
        );

        // A different query takes the p1 slot. The equivalent, shorter
        // representative without p1 is still eligible for the second slot.
        let unrelated = vec![lit_code(1, true), lit_code(5, true)];
        let batch = MinedGaps {
            queries: vec![
                unrelated.clone(),
                mined.queries[1].clone(),
                mined.queries[2].clone(),
            ],
            ..mined.clone()
        };
        let caps = ClosureFilter {
            property_cap: 1,
            dedup_closures: true,
            ..Default::default()
        };
        let (_, out) = filter_mined(&pool, &batch, &caps, Some((&scorer, 2))).unwrap();
        assert_eq!(
            out.queries,
            vec![mined.queries[1].clone(), unrelated.clone()]
        );

        // Removing the winner first frees both the p1 slot and the ranking
        // budget for the higher-scoring of the two equivalent candidates.
        let held = ClosureFilter {
            holdout: Some(Holdout::Incomparable {
                incomparable_to: vec![unrelated],
            }),
            ..caps
        };
        let (stats, out) = filter_mined(&pool, &batch, &held, Some((&scorer, 1))).unwrap();
        assert_eq!(stats.after_exact, 2);
        assert_eq!(out.queries, vec![mined.queries[2].clone()]);

        let caps = ClosureFilter {
            pair_cap: 1,
            ..Default::default()
        };
        let (_, filtered) = filter_mined(&pool, &mined, &caps, Some((&scorer, 4))).unwrap();
        assert_eq!(filtered.queries, limited.queries);

        assert!(rank_units(&pool, &mined, &filter, &scorer, 2).is_err());
        let preview = rank_units(&pool, &mined, &caps, &scorer, 4).unwrap();
        assert_eq!(preview.queries, filtered.queries);

        // A tiny fitted preference for the longer representative breaks
        // the tie in exact ranking only. The preview uses canonical order.
        let near_tie =
            serde_json::from_str(r#"{"strict_solve":{"intercept":0,"weights":{"r:+p1":-1e-10}}}"#)
                .unwrap();
        let weak = CompiledScorer::compile(&near_tie, &pool.prop_ids).unwrap();
        let pair = MinedGaps {
            queries: mined.queries[1..=2].to_vec(),
            ..mined.clone()
        };
        let preview = rank_units(&pool, &pair, &ClosureFilter::default(), &weak, 1).unwrap();
        assert_eq!(preview.queries, vec![pair.queries[0].clone()]);
        let (_, exact) = filter_mined(&pool, &pair, &filter, Some((&weak, 1))).unwrap();
        assert_eq!(exact.queries, vec![pair.queries[1].clone()]);

        // p0 implies p3 by cases on p2. The preliminary pass cannot see
        // this, so only exact filtering detects the link to the holdout.
        let mut pool = pool;
        pool.zfc_clauses = vec![vec![1, 4, 6], vec![1, 5, 6]];
        let batch = MinedGaps {
            queries: vec![vec![0, 2], vec![2, 6], vec![2, 8]],
            pool_digest: pool.digest(),
            ..mined
        };
        let test = ClosureFilter {
            holdout: Some(Holdout::Incomparable {
                incomparable_to: vec![vec![2, 6]],
            }),
            ..Default::default()
        };
        let preview = rank_units(&pool, &batch, &test, &scorer, 3).unwrap();
        assert_eq!(preview.queries, vec![vec![0, 2], vec![2, 8]]);
        let (_, exact) = filter_mined(&pool, &preview, &test, None).unwrap();
        assert_eq!(exact.queries, vec![vec![2, 8]]);
    }
}
