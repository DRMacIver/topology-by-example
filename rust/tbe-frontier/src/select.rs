//! Diversity-aware portfolio selection, 4x MinHash bucket caps, cone/near cosine scoring,
//! pairwise edge verification, and parameter sweeps.

use crate::bitset::{LitBits, ProfileColumns};
use crate::dag::{antichain_for_mask, ReachabilityDag};
use crate::mine::PropertyCounts;
use crate::pool::{checked_gap_closure, solver_from_clauses, BuiltPool, Holdout};
use crate::score::CompiledScorer;
use crate::screen::{query_triple_clean, ScreenedReserve, ScreenedTriple};
use rayon::prelude::*;
use rustc_hash::{FxHashMap, FxHashSet};
use serde::{Deserialize, Serialize};
use std::collections::BTreeMap;
use std::path::Path;
use tbe_query_core::kb::KnowledgeBase;
use tbe_query_core::{QueryEngine, SearchBudget};

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum AntichainMode {
    Sink,
    Source,
    None,
    /// Exchange components of a maximum antichain for higher scoring alternatives.
    Ranked,
    /// Take the highest scores that fit the caps and remain incomparable
    /// with all earlier choices, without committing to a maximum antichain.
    Greedy,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SelectConfig {
    pub target_n: usize,
    pub antichain_mode: AntichainMode,
    /// Minimum compatible profile coverage percentage to veto (101 = disabled).
    pub cov_threshold_pct: u16,
    /// Optional hard cap on `max_compat_cov` (e.g. `Some(-1)` keeps ONLY zero-compat items).
    #[serde(default)]
    pub max_compat_cov: Option<i16>,
    /// Optional hard cap on `max_compat_named_cov` (e.g. `Some(-1)` keeps ONLY zero-named-compat items).
    #[serde(default)]
    pub max_compat_named_cov: Option<i16>,
    /// Optional hard cap on `compat_named_1miss` (e.g. `Some(0)` vetoes all 1-fact-away items).
    pub max_compat_named_1miss: Option<u32>,
    /// Optional list of literals (`p` or `~p`) that MUST ALL lie in the item's exact ZFC closure.
    #[serde(default)]
    pub require_closure_all: Vec<String>,
    /// Optional list of literals (`p` or `~p`) where AT LEAST ONE must lie in the item's exact ZFC closure.
    #[serde(default)]
    pub require_closure_any: Vec<String>,
    /// Optional list of literals (`p` or `~p`) NONE of which may lie in the item's exact ZFC closure.
    #[serde(default)]
    pub exclude_closure_any: Vec<String>,
    /// Optional inclusive arity bounds.
    #[serde(default)]
    pub min_arity: Option<usize>,
    #[serde(default)]
    pub max_arity: Option<usize>,
    /// Hard cap per MinHash bucket (`0` = unlimited).
    pub bucket_cap: usize,
    /// Limit concentrations around individual properties, pairs and triples,
    /// ignoring signs. Each limit is optional (`0` = unlimited).
    #[serde(default)]
    pub property_cap: usize,
    #[serde(default)]
    pub pair_cap: usize,
    #[serde(default)]
    pub triple_cap: usize,
    /// Limit questions that become identical after removing a single signed
    /// condition from each, whichever position it occupies (`0` = unlimited).
    #[serde(default)]
    pub face_cap: usize,
    /// Allow only one question on each set of properties, irrespective of signs.
    #[serde(default)]
    pub distinct_property_sets: bool,
    /// Inclusive percentage cap on the Jaccard similarity of any two near-witness sets.
    #[serde(default)]
    pub max_near_jaccard_pct: Option<u8>,
    /// Bound how many questions one space can witness by partitioning the
    /// questions into groups of mutually contradictory closures.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub max_witness_groups: Option<usize>,
    pub tournament_k: usize,
    pub w_near: f64,
    pub w_cone: f64,
    pub w_1miss: f64,
    #[serde(default)]
    pub w_2miss: f64,
    #[serde(default)]
    pub w_any_1miss: f64,
    #[serde(default)]
    pub w_near_count: f64,
    #[serde(default)]
    pub tiered_1miss: bool,
    /// Optional path to a sparse L2-LogReg solve-probability JSON model.
    #[serde(default)]
    pub model_json: Option<String>,
    /// Optional pre-antichain lower bound on calibrated `P(strict_unsolved)`.
    #[serde(default)]
    pub min_p_unsolved: Option<f64>,
    /// Optional greedy tournament priority weight for `P(strict_unsolved)` (higher = harder first).
    #[serde(default)]
    pub w_p_unsolved: f64,
    /// Withhold whole equivalence classes used to train the selector, including during backfill.
    #[serde(default)]
    pub held_out_components: Vec<u32>,
    pub seed: u64,
}

impl Default for SelectConfig {
    fn default() -> Self {
        Self {
            target_n: 10_000,
            antichain_mode: AntichainMode::Sink,
            cov_threshold_pct: 101,
            max_compat_cov: None,
            max_compat_named_cov: None,
            max_compat_named_1miss: None,
            require_closure_all: Vec::new(),
            require_closure_any: Vec::new(),
            exclude_closure_any: Vec::new(),
            min_arity: None,
            max_arity: None,
            bucket_cap: 10,
            property_cap: 0,
            pair_cap: 0,
            triple_cap: 0,
            face_cap: 0,
            distinct_property_sets: false,
            max_near_jaccard_pct: None,
            max_witness_groups: None,
            tournament_k: 3,
            w_near: 1.0,
            w_cone: 1.0,
            w_1miss: 0.0,
            w_2miss: 0.0,
            w_any_1miss: 0.0,
            w_near_count: 0.0,
            tiered_1miss: false,
            model_json: None,
            min_p_unsolved: None,
            w_p_unsolved: 0.0,
            held_out_components: Vec::new(),
            seed: 42,
        }
    }
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct PortfolioItem {
    pub order_rank: usize,
    pub reserve_index: usize,
    pub component: u32,
    pub lits: Vec<u16>,
    pub max_compat_cov: i16,
    pub max_compat_named_cov: i16,
    pub compat_named_1miss: u32,
    #[serde(default)]
    pub compat_any_1miss: u32,
    pub compat_named_2miss: u32,
    #[serde(default)]
    pub p_strict_unsolved: Option<f64>,
    /// Private selection certificate, preserved by the release shuffle.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub witness_group: Option<usize>,
    pub buckets: [u32; 4],
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SelectionMetrics {
    pub eligible_triples: usize,
    pub eligible_sccs: usize,
    pub antichain_width: usize,
    pub selected: usize,
    pub distinct_sccs: usize,
    pub comparable_pairs: usize,
    pub max_bucket: usize,
    pub prop_coverage: usize,
    #[serde(default)]
    pub property_set_count: usize,
    pub max_prop_freq: usize,
    pub max_pair_freq: usize,
    #[serde(default)]
    pub max_triple_freq: usize,
    #[serde(default)]
    pub max_face_freq: usize,
    pub pct_zero_1miss_named: f64,
    #[serde(default)]
    pub pct_zero_compat_any: f64,
    pub pct_cov_ge_95: f64,
    pub pct_cov_ge_98: f64,
    #[serde(default)]
    pub arity_counts: BTreeMap<usize, usize>,
    pub mean_near_jaccard: f64,
    pub p90_near_jaccard: f64,
    #[serde(default)]
    pub mean_p_strict_unsolved: Option<f64>,
    #[serde(default)]
    pub min_p_strict_unsolved: Option<f64>,
    #[serde(default)]
    pub mean_p_ver_unres: Option<f64>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SelectedPortfolio {
    pub kb_fingerprint: String,
    pub pool_digest: String,
    pub zero_shadow: bool,
    pub config: SelectConfig,
    pub metrics: SelectionMetrics,
    pub items: Vec<PortfolioItem>,
}

/// Withhold each excluded question and the other members of its SCC.
pub fn hold_out(
    pool: &BuiltPool,
    reserve: &ScreenedReserve,
    dag: &ReachabilityDag,
    holdout: &Holdout,
) -> Result<Vec<u32>, String> {
    let mask = holdout.mask(
        pool,
        reserve
            .triples
            .iter()
            .map(|t| (t.lits.as_slice(), &t.closure)),
    )?;
    let mut components: Vec<_> = mask
        .into_iter()
        .zip(&dag.comp_of)
        .filter_map(|(exclude, &c)| exclude.then_some(c))
        .collect();
    components.sort_unstable();
    components.dedup();
    Ok(components)
}

// The literals in a screened question are in increasing property order.
fn unsigned_triples(lits: &[u16]) -> impl Iterator<Item = [u16; 3]> + '_ {
    lits.iter().enumerate().flat_map(move |(i, &a)| {
        let rest = &lits[i + 1..];
        rest.iter()
            .enumerate()
            .flat_map(move |(j, &b)| rest[j + 1..].iter().map(move |&c| [a / 2, b / 2, c / 2]))
    })
}

fn signed_faces(lits: &[u16]) -> impl Iterator<Item = Vec<u16>> + '_ {
    (0..lits.len()).map(|i| [&lits[..i], &lits[i + 1..]].concat())
}

/// A space can witness at most one question in each group. A larger
/// partition than necessary is harmless, but may reject more candidates.
#[derive(Default)]
struct WitnessGroups<'a> {
    groups: Vec<Vec<&'a LitBits>>,
    membership: FxHashMap<&'a [u16], usize>,
}

impl<'a> WitnessGroups<'a> {
    fn first_fit(&self, t: &ScreenedTriple) -> usize {
        self.groups
            .iter()
            .position(|group| group.iter().all(|c| c.conflicts_with(&t.closure)))
            .unwrap_or(self.groups.len())
    }

    fn record(&mut self, t: &'a ScreenedTriple, group: usize) {
        if group >= self.groups.len() {
            self.groups.resize_with(group + 1, Vec::new);
        }
        self.groups[group].push(&t.closure);
        self.membership.insert(&t.lits, group);
    }

    fn assign(&mut self, cfg: &SelectConfig, t: &'a ScreenedTriple) {
        if let Some(limit) = cfg.max_witness_groups {
            let group = self.first_fit(t);
            debug_assert!(group < limit);
            self.record(t, group);
        }
    }

    /// The final order differs from selection order. Check the actual
    /// partition rather than running a new first-fit pass in that order.
    fn restore(
        &mut self,
        cfg: &SelectConfig,
        t: &'a ScreenedTriple,
        group: Option<usize>,
    ) -> Result<(), String> {
        match (cfg.max_witness_groups, group) {
            (None, None) => Ok(()),
            (Some(limit), Some(i)) if i < limit && i < cfg.target_n => {
                if self
                    .groups
                    .get(i)
                    .is_some_and(|g| g.iter().any(|c| !c.conflicts_with(&t.closure)))
                {
                    return Err("witness group contains two closures without opposite signs".into());
                }
                self.record(t, i);
                Ok(())
            }
            _ => Err("invalid or missing witness group".into()),
        }
    }
}

/// Use the same limits during the tournament, backfill and final verification.
/// Distinct near-witness sets can still share the same mining anchors.
#[derive(Default)]
struct Occupancy<'a> {
    bands: [FxHashMap<u32, usize>; 4],
    anchors: PropertyCounts,
    triples: FxHashMap<[u16; 3], usize>,
    faces: FxHashMap<Vec<u16>, usize>,
    property_sets: FxHashSet<Vec<u16>>,
    near_by_size: BTreeMap<usize, Vec<&'a [u32]>>,
    witnesses: WitnessGroups<'a>,
}

fn property_set(lits: &[u16]) -> Vec<u16> {
    let mut ids: Vec<_> = lits.iter().map(|l| l / 2).collect();
    ids.sort_unstable();
    ids
}

impl<'a> Occupancy<'a> {
    fn fits(&self, cfg: &SelectConfig, t: &ScreenedTriple, buckets: &[u32; 4]) -> bool {
        (cfg.bucket_cap == 0
            || self
                .bands
                .iter()
                .zip(buckets)
                .all(|(counts, b)| counts.get(b).copied().unwrap_or(0) < cfg.bucket_cap))
            && self.anchors.fits(&t.lits, cfg.property_cap, cfg.pair_cap)
            && (cfg.triple_cap == 0
                || unsigned_triples(&t.lits)
                    .all(|key| self.triples.get(&key).copied().unwrap_or(0) < cfg.triple_cap))
            && (cfg.face_cap == 0
                || signed_faces(&t.lits)
                    .all(|key| self.faces.get(&key).copied().unwrap_or(0) < cfg.face_cap))
            && (!cfg.distinct_property_sets || !self.property_sets.contains(&property_set(&t.lits)))
            && cfg
                .max_near_jaccard_pct
                .is_none_or(|pct| self.near_fits(&t.narrow_near, pct as usize))
            && cfg.max_witness_groups.is_none_or(|limit| {
                self.witnesses.groups.len() < limit || self.witnesses.first_fit(t) < limit
            })
    }

    fn near_fits(&self, near: &[u32], pct: usize) -> bool {
        let m = near.len();
        if m == 0 || pct == 100 {
            return true;
        }
        // Jaccard is at most min(m,n)/max(m,n). Only visit lengths that
        // can exceed the cap, then test the exact intersection of sorted sets.
        for (&n, peers) in self.near_by_size.range((pct * m / 100 + 1)..) {
            if 100 * m <= pct * n {
                break;
            }
            // 100*i > pct*(m+n-i) iff the intersection i reaches this size.
            let needed = pct * (m + n) / (100 + pct) + 1;
            if peers
                .iter()
                .any(|other| intersection_at_least(near, other, needed))
            {
                return false;
            }
        }
        true
    }

    fn add(&mut self, t: &'a ScreenedTriple, buckets: &[u32; 4]) {
        for (counts, &b) in self.bands.iter_mut().zip(buckets) {
            *counts.entry(b).or_default() += 1;
        }
        self.anchors.add(&t.lits);
        for key in unsigned_triples(&t.lits) {
            *self.triples.entry(key).or_default() += 1;
        }
        for key in signed_faces(&t.lits) {
            *self.faces.entry(key).or_default() += 1;
        }
        self.property_sets.insert(property_set(&t.lits));
        self.near_by_size
            .entry(t.narrow_near.len())
            .or_default()
            .push(&t.narrow_near);
    }
}

/// Check the selected rows themselves. Stored metrics are descriptive and cannot
/// stand in for the pool, graph, or the actual questions after backfill.
pub fn verify_portfolio(
    pool: &BuiltPool,
    reserve: &ScreenedReserve,
    dag: &ReachabilityDag,
    pf: &SelectedPortfolio,
) -> Result<(), String> {
    check_inputs(pool, reserve, dag)?;
    let cfg = &pf.config;
    if pf.kb_fingerprint != pool.kb_fingerprint
        || pf.pool_digest != reserve.pool_digest
        || pf.zero_shadow != dag.zero_shadow
    {
        return Err("portfolio provenance mismatch".into());
    }
    if pf.items.is_empty() || pf.items.len() != cfg.target_n {
        return Err(format!(
            "expected {} questions, got {}",
            cfg.target_n,
            pf.items.len()
        ));
    }
    let n = pool.prop_ids.len();
    let cols = ProfileColumns::from_bitsets(2 * n, pool.profiles.iter().map(|p| &p.bits));
    let (scores, _) = load_scores_for_cfg(pool, reserve, cfg)?;
    let (mask, _, _) = build_eligible_mask_with_scores(reserve, dag, cfg, scores.as_deref());
    let buckets = compute_minhash_buckets(reserve, pool.profiles.len(), cfg.seed);
    let mut occupancy = Occupancy::default();
    let mut components = Vec::with_capacity(pf.items.len());
    for (rank, item) in pf.items.iter().enumerate() {
        let i = item.reserve_index;
        let t = reserve.triples.get(i).ok_or("invalid reserve index")?;
        if item.order_rank != rank + 1
            || !mask[i]
            || item.lits != t.lits
            || item.component != dag.comp_of[i]
            || item.max_compat_cov != t.max_compat_cov
            || item.max_compat_named_cov != t.max_compat_named_cov
            || item.compat_named_1miss != t.compat_named_1miss
            || item.compat_any_1miss != t.compat_any_1miss
            || item.compat_named_2miss != t.compat_named_2miss
            || item.buckets != buckets[i]
            || t.op_contradiction
        {
            return Err(format!(
                "ineligible or mismatched item at rank {}",
                rank + 1
            ));
        }
        if item.p_strict_unsolved.is_some() != scores.is_some() {
            return Err(format!(
                "model score missing or unexpected at rank {}",
                rank + 1
            ));
        }
        if let Some(ps) = &scores {
            if item
                .p_strict_unsolved
                .is_none_or(|p| (ps[i] - p).abs() > 1e-12)
            {
                return Err(format!("model score mismatch at rank {}", rank + 1));
            }
        }
        if !occupancy.fits(cfg, t, &buckets[i]) {
            return Err(format!("diversity cap exceeded at rank {}", rank + 1));
        }
        occupancy.witnesses.restore(cfg, t, item.witness_group)?;
        occupancy.add(t, &buckets[i]);
        components.push(item.component);
    }
    if count_comparable_pairs(dag, &components) != 0 {
        return Err("portfolio contains comparable questions".into());
    }
    pf.items.par_iter().try_for_each_init(
        || solver_from_clauses(n, &pool.zfc_clauses),
        |sat, item| {
            let q = &item.lits;
            if checked_gap_closure(pool, &cols, sat, q).as_ref()
                != Some(&reserve.triples[item.reserve_index].closure)
            {
                return Err(format!(
                    "failed gap or closure check at rank {}",
                    item.order_rank
                ));
            }
            Ok(())
        },
    )
}

#[inline]
fn splitmix64(mut x: u64) -> u64 {
    x = x.wrapping_add(0x9e37_79b9_7f4a_7c15);
    x = (x ^ (x >> 30)).wrapping_mul(0xbf58_476d_1ce4_e5b9);
    x = (x ^ (x >> 27)).wrapping_mul(0x94d0_49bb_1331_11eb);
    x ^ (x >> 31)
}

/// Dynamic 4-band MinHash buckets (each band = pair of 32-bit hashes) over `narrow_near`.
pub fn compute_minhash_buckets(
    reserve: &ScreenedReserve,
    n_profiles: usize,
    seed: u64,
) -> Vec<[u32; 4]> {
    let n = reserve.triples.len();
    let mut out = vec![[0u32; 4]; n];
    // Use eight distinct salts so no two bands share a hash.
    let salts = [(11, 19), (13, 21), (15, 23), (17, 25)];
    for (band, (a, b)) in salts.into_iter().enumerate() {
        let s1 = splitmix64(seed.wrapping_add(a));
        let s2 = splitmix64(seed.wrapping_add(b));
        let h1: Vec<u32> = (0..n_profiles)
            .map(|i| splitmix64(s1 ^ (i as u64)) as u32)
            .collect();
        let h2: Vec<u32> = (0..n_profiles)
            .map(|i| splitmix64(s2 ^ (i as u64)) as u32)
            .collect();
        let mut dict: FxHashMap<u64, u32> = FxHashMap::default();
        for (ti, item) in reserve.triples.iter().enumerate() {
            if item.narrow_near.is_empty() {
                // An empty set has no minimum. Give each such question its own bucket.
                out[ti][band] = u32::MAX - (ti as u32);
                continue;
            }
            let mut m1 = u32::MAX;
            let mut m2 = u32::MAX;
            for &pi in &item.narrow_near {
                let idx = pi as usize;
                if idx < n_profiles {
                    if h1[idx] < m1 {
                        m1 = h1[idx];
                    }
                    if h2[idx] < m2 {
                        m2 = h2[idx];
                    }
                }
            }
            let key = ((m1 as u64) << 32) | (m2 as u64);
            let next_id = dict.len() as u32;
            let bid = *dict.entry(key).or_insert(next_id);
            out[ti][band] = bid;
        }
    }
    out
}

/// Deterministic Fisher-Yates shuffle using SplitMix64.
pub fn shuffle_indices(indices: &mut [usize], seed: u64) {
    let mut state = splitmix64(seed ^ 0x517c_c1b7_2722_0a95);
    for i in (1..indices.len()).rev() {
        state = splitmix64(state);
        let j = (state as usize) % (i + 1);
        indices.swap(i, j);
    }
}

/// Count unordered comparable pairs among selected SCCs in the DAG.
pub fn count_comparable_pairs(dag: &ReachabilityDag, sccs: &[u32]) -> usize {
    let mut counts: FxHashMap<u32, usize> = FxHashMap::default();
    for &c in sccs {
        *counts.entry(c).or_insert(0) += 1;
    }
    let mut pairs = 0usize;
    for (&u, &cu) in &counts {
        if cu > 1 {
            pairs += cu * (cu - 1) / 2;
        }
        let uu = u as usize;
        for &v in &dag.down_indices[dag.down_indptr[uu]..dag.down_indptr[uu + 1]] {
            if let Some(&cv) = counts.get(&v) {
                pairs += cu * cv;
            }
        }
    }
    pairs
}

/// A replacement must preserve the antichain even for a portfolio selected
/// without a precomputed antichain, or one with a different set of survivors.
fn comparable_to_any(dag: &ReachabilityDag, c: u32, used: &FxHashSet<u32>) -> bool {
    let i = c as usize;
    let down = &dag.down_indices[dag.down_indptr[i]..dag.down_indptr[i + 1]];
    let up = &dag.up_indices[dag.up_indptr[i]..dag.up_indptr[i + 1]];
    used.contains(&c) || down.iter().chain(up).any(|v| used.contains(v))
}

fn intersection_at_least(mut a: &[u32], mut b: &[u32], mut needed: usize) -> bool {
    while needed > 0 {
        if a.len() < needed || b.len() < needed {
            return false;
        }
        match a[0].cmp(&b[0]) {
            std::cmp::Ordering::Less => a = &a[1..],
            std::cmp::Ordering::Greater => b = &b[1..],
            std::cmp::Ordering::Equal => {
                needed -= 1;
                a = &a[1..];
                b = &b[1..];
            }
        }
    }
    true
}

fn near_jaccard(a: &[u32], b: &[u32]) -> f64 {
    if a.is_empty() && b.is_empty() {
        return 0.0;
    }
    let (mut i, mut j, mut inter) = (0usize, 0usize, 0usize);
    while i < a.len() && j < b.len() {
        if a[i] == b[j] {
            inter += 1;
            i += 1;
            j += 1;
        } else if a[i] < b[j] {
            i += 1;
        } else {
            j += 1;
        }
    }
    let uni = a.len() + b.len() - inter;
    if uni == 0 {
        0.0
    } else {
        inter as f64 / uni as f64
    }
}

fn score_metrics(
    selected: &[usize],
    p_strict_unsol: Option<&[f64]>,
    p_ver_unres: Option<&[f64]>,
) -> (Option<f64>, Option<f64>, Option<f64>) {
    if selected.is_empty() {
        return (None, None, None);
    }
    let (mean_s, min_s) = match p_strict_unsol {
        Some(ps) => {
            let mut sum = 0.0;
            let mut mn = f64::INFINITY;
            for &i in selected {
                let v = ps[i];
                sum += v;
                if v < mn {
                    mn = v;
                }
            }
            (Some(sum / selected.len() as f64), Some(mn))
        }
        None => (None, None),
    };
    let mean_v = p_ver_unres.map(|pv| {
        let sum: f64 = selected.iter().map(|&i| pv[i]).sum();
        sum / selected.len() as f64
    });
    (mean_s, min_s, mean_v)
}

fn check_inputs(
    pool: &BuiltPool,
    reserve: &ScreenedReserve,
    dag: &ReachabilityDag,
) -> Result<(), String> {
    if reserve.prop_ids != pool.prop_ids
        || reserve.kb_fingerprint != pool.kb_fingerprint
        || reserve.pool_digest != pool.digest()
        || dag.kb_fingerprint != pool.kb_fingerprint
        || dag.n_triples != reserve.triples.len()
        || dag.reserve_digest != reserve.digest()
        || dag.zero_shadow != (pool.zero_shadow && reserve.zero_shadow)
    {
        return Err("pool, reserve and graph do not match".into());
    }
    Ok(())
}

type Scores = (Option<Vec<f64>>, Option<Vec<f64>>);

fn prefer_scores(cfg: &SelectConfig) -> bool {
    cfg.w_p_unsolved > 0.0
        || matches!(
            cfg.antichain_mode,
            AntichainMode::Ranked | AntichainMode::Greedy
        )
}

fn load_scores_for_cfg(
    pool: &BuiltPool,
    reserve: &ScreenedReserve,
    cfg: &SelectConfig,
) -> Result<Scores, String> {
    if cfg.max_near_jaccard_pct.is_some_and(|p| p > 100) {
        return Err("near-witness Jaccard cap must be between 0 and 100".into());
    }
    if cfg.max_witness_groups == Some(0) {
        return Err("--max-witness-groups must be positive".into());
    }
    if [
        cfg.w_near,
        cfg.w_cone,
        cfg.w_1miss,
        cfg.w_2miss,
        cfg.w_any_1miss,
        cfg.w_near_count,
    ]
    .iter()
    .any(|w| !w.is_finite())
    {
        return Err("non-finite selection weight".into());
    }
    if cfg
        .min_p_unsolved
        .is_some_and(|p| !(0.0..=1.0).contains(&p))
        || !cfg.w_p_unsolved.is_finite()
        || cfg.w_p_unsolved < 0.0
    {
        return Err("invalid probability threshold or priority weight".into());
    }
    for list in [
        &cfg.require_closure_all,
        &cfg.require_closure_any,
        &cfg.exclude_closure_any,
    ] {
        if parse_lit_codes(&reserve.prop_ids, list).len() != list.len() {
            return Err(format!("unknown property in closure filter {list:?}"));
        }
    }
    if cfg.antichain_mode == AntichainMode::Greedy && cfg.tiered_1miss {
        return Err("greedy score order conflicts with tiering by one-miss counts".into());
    }
    match cfg.model_json.as_deref() {
        Some(p) => {
            let scorer = CompiledScorer::from_json_file(Path::new(p), pool)?;
            let (ps, pv) = scorer.score_all(&reserve.triples);
            Ok((Some(ps), pv))
        }
        None if cfg.min_p_unsolved.is_some() || prefer_scores(cfg) => {
            Err("probability filtering and scoring require --model-json".into())
        }
        None => Ok((None, None)),
    }
}

/// Compute diagnostic metrics for a chosen set of reserve indices.
pub fn compute_metrics(
    reserve: &ScreenedReserve,
    dag: &ReachabilityDag,
    selected: &[usize],
    buckets: &[[u32; 4]],
    (eligible_triples, eligible_sccs): (usize, usize),
    antichain_width: usize,
    seed: u64,
) -> SelectionMetrics {
    let n_props = reserve.prop_ids.len();
    let sccs: Vec<u32> = selected.iter().map(|&i| dag.comp_of[i]).collect();
    let distinct_sccs = sccs.iter().copied().collect::<FxHashSet<_>>().len();
    let comparable_pairs = count_comparable_pairs(dag, &sccs);

    let mut counts = Occupancy::default();
    let mut arity_counts: BTreeMap<usize, usize> = BTreeMap::new();
    let mut zero_1miss = 0usize;
    let mut zero_compat_any = 0usize;
    let mut ge95 = 0usize;
    let mut ge98 = 0usize;
    for &i in selected {
        let t = &reserve.triples[i];
        *arity_counts.entry(t.lits.len()).or_insert(0) += 1;
        counts.add(t, &buckets[i]);
        if t.compat_named_1miss == 0 {
            zero_1miss += 1;
        }
        if t.max_compat_cov < 0 {
            zero_compat_any += 1;
        }
        if t.max_compat_cov >= 0 && (t.max_compat_cov as usize) * 100 >= 95 * n_props {
            ge95 += 1;
        }
        if t.max_compat_cov >= 0 && (t.max_compat_cov as usize) * 100 >= 98 * n_props {
            ge98 += 1;
        }
    }
    let prop_coverage = counts.anchors.properties.len();
    let max_bucket = counts
        .bands
        .iter()
        .flat_map(|band| band.values())
        .copied()
        .max()
        .unwrap_or(0);
    let max_prop_freq = counts
        .anchors
        .properties
        .values()
        .copied()
        .max()
        .unwrap_or(0);
    let max_pair_freq = counts.anchors.pairs.values().copied().max().unwrap_or(0);
    let max_triple_freq = counts.triples.values().copied().max().unwrap_or(0);
    let max_face_freq = counts.faces.values().copied().max().unwrap_or(0);

    // Sample up to 25,000 random pairs for near-witness Jaccard distribution.
    let mut jacc = Vec::new();
    if selected.len() >= 2 {
        let samples = 25_000usize.min(selected.len() * (selected.len() - 1) / 2);
        let mut st = splitmix64(seed ^ 0x1234_5678_9abc_def0);
        for _ in 0..samples {
            st = splitmix64(st);
            let a = (st as usize) % selected.len();
            st = splitmix64(st);
            let mut b = (st as usize) % (selected.len() - 1);
            if b >= a {
                b += 1;
            }
            jacc.push(near_jaccard(
                &reserve.triples[selected[a]].narrow_near,
                &reserve.triples[selected[b]].narrow_near,
            ));
        }
    }
    let mean_near_jaccard = if jacc.is_empty() {
        0.0
    } else {
        jacc.iter().sum::<f64>() / jacc.len() as f64
    };
    jacc.sort_by(|a, b| a.partial_cmp(b).unwrap_or(std::cmp::Ordering::Equal));
    let p90_near_jaccard = if jacc.is_empty() {
        0.0
    } else {
        jacc[(jacc.len() * 9 / 10).min(jacc.len() - 1)]
    };

    let denom = selected.len().max(1) as f64;
    SelectionMetrics {
        eligible_triples,
        eligible_sccs,
        antichain_width,
        selected: selected.len(),
        distinct_sccs,
        comparable_pairs,
        max_bucket,
        prop_coverage,
        property_set_count: counts.property_sets.len(),
        max_prop_freq,
        max_pair_freq,
        max_triple_freq,
        max_face_freq,
        pct_zero_1miss_named: 100.0 * zero_1miss as f64 / denom,
        pct_zero_compat_any: 100.0 * zero_compat_any as f64 / denom,
        pct_cov_ge_95: 100.0 * ge95 as f64 / denom,
        pct_cov_ge_98: 100.0 * ge98 as f64 / denom,
        arity_counts,
        mean_near_jaccard,
        p90_near_jaccard,
        mean_p_strict_unsolved: None,
        min_p_strict_unsolved: None,
        mean_p_ver_unres: None,
    }
}

/// Improve a maximum antichain by exchanging one component at a time.
/// A candidate can replace its sole comparable member, in either direction.
/// This preserves cardinality and incomparability. Its score must be strictly
/// higher, so the sum increases at each step and the finite search terminates.
/// The result is locally optimal for these exchanges before diversity limits.
fn improve_antichain(
    dag: &ReachabilityDag,
    eligible: &[bool],
    scores: &[f64],
    members: &[u32],
) -> Vec<u32> {
    let mut best = vec![f64::NEG_INFINITY; dag.n_sccs];
    for (i, &use_it) in eligible.iter().enumerate() {
        if use_it && !dag.excluded[i] {
            let c = dag.comp_of[i] as usize;
            best[c] = best[c].max(scores[i]);
        }
    }
    let mut chosen = vec![false; dag.n_sccs];
    for &c in members {
        chosen[c as usize] = true;
    }
    let mut order: Vec<_> = (0..dag.n_sccs).filter(|&c| best[c].is_finite()).collect();
    order.sort_by(|&a, &b| best[b].total_cmp(&best[a]));
    loop {
        let mut changed = false;
        for &c in &order {
            if chosen[c] {
                continue;
            }
            let down = &dag.down_indices[dag.down_indptr[c]..dag.down_indptr[c + 1]];
            let up = &dag.up_indices[dag.up_indptr[c]..dag.up_indptr[c + 1]];
            let mut conflicts = down
                .iter()
                .chain(up)
                .map(|&v| v as usize)
                .filter(|&v| chosen[v]);
            if let Some(other) = conflicts.next() {
                if best[c] > best[other] && conflicts.next().is_none() {
                    chosen[other] = false;
                    chosen[c] = true;
                    changed = true;
                }
            }
        }
        if !changed {
            break;
        }
    }
    chosen
        .iter()
        .enumerate()
        .filter_map(|(i, &yes)| yes.then_some(i as u32))
        .collect()
}

/// Use the same component choices for the initial selection and backfill.
/// Optional tiers prioritise zero, then one, then more named near misses.
fn component_tiers(
    reserve: &ScreenedReserve,
    dag: &ReachabilityDag,
    mask: &[bool],
    cfg: &SelectConfig,
    scores: Option<&[f64]>,
) -> Vec<Vec<u32>> {
    let antichain = |allowed: &[bool]| {
        let sink = cfg.antichain_mode != AntichainMode::Source;
        let cert = antichain_for_mask(dag, allowed, sink);
        if cfg.antichain_mode == AntichainMode::Ranked {
            improve_antichain(
                dag,
                allowed,
                scores.expect("ranked mode requires scores"),
                &cert.antichain,
            )
        } else {
            cert.antichain
        }
    };
    if !cfg.tiered_1miss {
        return vec![antichain(mask)];
    }
    let n = reserve.triples.len();
    let mut tiers: Vec<Vec<u32>> = Vec::new();
    let mut forbidden: Vec<bool> = vec![false; dag.n_sccs];

    let mark_cone = |sccs: &[u32], forb: &mut [bool]| {
        for &u in sccs {
            let uu = u as usize;
            forb[uu] = true;
            for &v in &dag.down_indices[dag.down_indptr[uu]..dag.down_indptr[uu + 1]] {
                forb[v as usize] = true;
            }
            for &v in &dag.up_indices[dag.up_indptr[uu]..dag.up_indptr[uu + 1]] {
                forb[v as usize] = true;
            }
        }
    };

    // Tier 0: compat_named_1miss == 0.
    let m0: Vec<bool> = (0..n)
        .map(|i| mask[i] && reserve.triples[i].compat_named_1miss == 0)
        .collect();
    let first = antichain(&m0);
    mark_cone(&first, &mut forbidden);
    let mut total = first.len();
    tiers.push(first);

    // Tier 1: incomparable compat_named_1miss == 1.
    if cfg.max_compat_named_1miss.is_none_or(|m| m >= 1) {
        let m1: Vec<bool> = (0..n)
            .map(|i| {
                mask[i]
                    && reserve.triples[i].compat_named_1miss == 1
                    && !forbidden[dag.comp_of[i] as usize]
            })
            .collect();
        let second = antichain(&m1);
        mark_cone(&second, &mut forbidden);
        total += second.len();
        tiers.push(second);
    }

    // Tier 2: incomparable residual (>= 2) only if needed to reach target_n.
    if total < cfg.target_n && cfg.max_compat_named_1miss.is_none_or(|m| m >= 2) {
        let m2: Vec<bool> = (0..n)
            .map(|i| mask[i] && !forbidden[dag.comp_of[i] as usize])
            .collect();
        tiers.push(antichain(&m2));
    }

    tiers
}

fn parse_lit_codes(prop_ids: &[String], raw: &[String]) -> Vec<u16> {
    let idx: FxHashMap<&str, usize> = prop_ids
        .iter()
        .enumerate()
        .map(|(i, p)| (p.as_str(), i))
        .collect();
    raw.iter()
        .filter_map(|s| {
            let (pos, name) = if let Some(rest) = s.strip_prefix('~') {
                (false, rest.trim())
            } else {
                (true, s.trim())
            };
            idx.get(name).map(|&pi| crate::bitset::lit_code(pi, pos))
        })
        .collect()
}

/// Shared eligibility filter for both `select_portfolio` and `deep_verify_and_backfill`.
pub fn build_eligible_mask(
    pool: &BuiltPool,
    reserve: &ScreenedReserve,
    dag: &ReachabilityDag,
    cfg: &SelectConfig,
) -> Result<(Vec<bool>, usize, usize), String> {
    let (ps, _) = load_scores_for_cfg(pool, reserve, cfg)?;
    Ok(build_eligible_mask_with_scores(
        reserve,
        dag,
        cfg,
        ps.as_deref(),
    ))
}

fn build_eligible_mask_with_scores(
    reserve: &ScreenedReserve,
    dag: &ReachabilityDag,
    cfg: &SelectConfig,
    p_unsolved: Option<&[f64]>,
) -> (Vec<bool>, usize, usize) {
    let n = reserve.triples.len();
    let n_props = reserve.prop_ids.len();
    let req_all = parse_lit_codes(&reserve.prop_ids, &cfg.require_closure_all);
    let req_any = parse_lit_codes(&reserve.prop_ids, &cfg.require_closure_any);
    let excl_any = parse_lit_codes(&reserve.prop_ids, &cfg.exclude_closure_any);
    let mut mask = vec![false; n];
    let mut eligible_triples = 0usize;
    let mut scc_seen = vec![false; dag.n_sccs];
    let held_out: FxHashSet<u32> = cfg.held_out_components.iter().copied().collect();
    for (i, t) in reserve.triples.iter().enumerate() {
        if dag.excluded[i] || held_out.contains(&dag.comp_of[i]) {
            continue;
        }
        if let Some(min_p) = cfg.min_p_unsolved {
            if let Some(ps) = p_unsolved {
                if ps[i] < min_p {
                    continue;
                }
            }
        }
        let k = t.lits.len();
        if let Some(min_k) = cfg.min_arity {
            if k < min_k {
                continue;
            }
        }
        if let Some(max_k) = cfg.max_arity {
            if k > max_k {
                continue;
            }
        }
        if cfg.cov_threshold_pct <= 100
            && t.max_compat_cov >= 0
            && (t.max_compat_cov as u32) * 100 >= (cfg.cov_threshold_pct as u32) * (n_props as u32)
        {
            continue;
        }
        if let Some(mc) = cfg.max_compat_cov {
            if t.max_compat_cov > mc {
                continue;
            }
        }
        if let Some(mnc) = cfg.max_compat_named_cov {
            if t.max_compat_named_cov > mnc {
                continue;
            }
        }
        if let Some(cap1) = cfg.max_compat_named_1miss {
            if t.compat_named_1miss > cap1 {
                continue;
            }
        }
        if !req_all.is_empty() && !req_all.iter().all(|&l| t.closure.has(l as usize)) {
            continue;
        }
        if !req_any.is_empty() && !req_any.iter().any(|&l| t.closure.has(l as usize)) {
            continue;
        }
        if !excl_any.is_empty() && excl_any.iter().any(|&l| t.closure.has(l as usize)) {
            continue;
        }
        mask[i] = true;
        eligible_triples += 1;
        scc_seen[dag.comp_of[i] as usize] = true;
    }
    let eligible_sccs = scc_seen.iter().filter(|&&b| b).count();
    (mask, eligible_triples, eligible_sccs)
}

/// Keep the shuffled order of components, breaking ties within a component by
/// the calibrated score when requested. This is shared by ordinary and tiered selection.
fn representatives(
    dag: &ReachabilityDag,
    order: impl IntoIterator<Item = usize>,
    scores: Option<&[f64]>,
) -> Vec<usize> {
    let mut positions = FxHashMap::default();
    let mut picked = Vec::new();
    for idx in order {
        let pos = positions.entry(dag.comp_of[idx]).or_insert_with(|| {
            picked.push(idx);
            picked.len() - 1
        });
        if scores.is_some_and(|ps| ps[idx] > ps[picked[*pos]]) {
            picked[*pos] = idx;
        }
    }
    picked
}

/// Order by decreasing probability, breaking ties at nine decimal places
/// by reserve index. This avoids making a selection depend on rounding
/// error in theoretically equal scores.
fn greedy_order(indices: &mut [usize], scores: &[f64]) {
    indices.sort_unstable_by_key(|&i| (std::cmp::Reverse((1e9 * scores[i]).round() as u32), i));
}

/// Select a diverse portfolio using an optional Dilworth maximum antichain,
/// narrow near-witness cosine, upstream/downstream cone cosine, 1-miss/2-miss penalties, and 4x MinHash caps.
pub fn select_portfolio<'a>(
    pool: &BuiltPool,
    reserve: &'a ScreenedReserve,
    dag: &ReachabilityDag,
    cfg: &SelectConfig,
) -> Result<SelectedPortfolio, String> {
    check_inputs(pool, reserve, dag)?;
    let n = reserve.triples.len();
    let buckets = compute_minhash_buckets(reserve, pool.profiles.len(), cfg.seed);
    let (p_strict_unsol, p_ver_unres) = load_scores_for_cfg(pool, reserve, cfg)?;
    let (mask, eligible_triples, eligible_sccs) =
        build_eligible_mask_with_scores(reserve, dag, cfg, p_strict_unsol.as_deref());

    let preference = p_strict_unsol.as_deref().filter(|_| prefer_scores(cfg));
    let greedy = cfg.antichain_mode == AntichainMode::Greedy;
    let (tier_candidates, antichain_width): (Vec<Vec<usize>>, usize) = match cfg.antichain_mode {
        AntichainMode::None => {
            let mut order: Vec<usize> = (0..n).filter(|&i| mask[i]).collect();
            shuffle_indices(&mut order, cfg.seed);
            (vec![order], eligible_sccs)
        }
        AntichainMode::Greedy => {
            let scores = preference.expect("greedy order requires scores");
            let mut order: Vec<usize> = (0..n).filter(|&i| mask[i]).collect();
            // Keep alternatives available if the best representative hits a cap.
            greedy_order(&mut order, scores);
            let width = antichain_for_mask(dag, &mask, true).antichain.len();
            (vec![order], width)
        }
        _ => {
            let tier_sccs = component_tiers(reserve, dag, &mask, cfg, preference);
            if cfg.tiered_1miss {
                let width: usize = tier_sccs.iter().map(|v| v.len()).sum();
                let mut tcands: Vec<Vec<usize>> = Vec::with_capacity(tier_sccs.len());
                for (ti, sccs) in tier_sccs.iter().enumerate() {
                    let allow: FxHashSet<u32> = sccs.iter().copied().collect();
                    let mut order: Vec<usize> = (0..n)
                        .filter(|&i| {
                            mask[i]
                                && allow.contains(&dag.comp_of[i])
                                && match ti {
                                    0 => reserve.triples[i].compat_named_1miss == 0,
                                    1 => reserve.triples[i].compat_named_1miss == 1,
                                    _ => true,
                                }
                        })
                        .collect();
                    shuffle_indices(&mut order, cfg.seed.wrapping_add((ti as u64) * 7919));
                    let cands = representatives(dag, order, preference);
                    tcands.push(cands);
                }
                (tcands, width)
            } else {
                let allow: FxHashSet<u32> = tier_sccs.into_iter().flatten().collect();
                let w = allow.len();
                let mut order: Vec<usize> = (0..n).filter(|&i| mask[i]).collect();
                shuffle_indices(&mut order, cfg.seed);
                let allowed = order
                    .into_iter()
                    .filter(|&idx| allow.contains(&dag.comp_of[idx]));
                let cands = representatives(dag, allowed, preference);
                (vec![cands], w)
            }
        }
    };

    // Greedy tournament selector.
    let mut near_w = vec![0.0f64; pool.profiles.len()];
    let mut down_w = vec![0.0f64; dag.n_sccs];
    let mut up_w = vec![0.0f64; dag.n_sccs];
    let mut counts = Occupancy::default();
    let fits = |idx: usize, used: &Occupancy| used.fits(cfg, &reserve.triples[idx], &buckets[idx]);

    let score = |idx: usize, nw: &[f64], dw: &[f64], uw: &[f64]| -> f64 {
        let t = &reserve.triples[idx];
        let mut s = 0.0;
        if cfg.w_near != 0.0 && !t.narrow_near.is_empty() {
            let h = 1.0 / (t.narrow_near.len() as f64).sqrt();
            let mut dot = 0.0;
            for &pi in &t.narrow_near {
                if let Some(&v) = nw.get(pi as usize) {
                    dot += v;
                }
            }
            s += cfg.w_near * dot * h;
        }
        if cfg.w_cone != 0.0 {
            let c = dag.comp_of[idx] as usize;
            let ds = &dag.down_indices[dag.down_indptr[c]..dag.down_indptr[c + 1]];
            let us = &dag.up_indices[dag.up_indptr[c]..dag.up_indptr[c + 1]];
            let z = 1.0 / (1.0 + ds.len() as f64 + us.len() as f64).sqrt();
            let mut dot = 0.0;
            for &v in ds {
                dot += dw[v as usize];
            }
            for &v in us {
                dot += uw[v as usize];
            }
            s += cfg.w_cone * dot * z;
        }
        if cfg.w_1miss != 0.0 {
            s += cfg.w_1miss * (1.0 + t.compat_named_1miss as f64).ln();
        }
        if cfg.w_2miss != 0.0 {
            s += cfg.w_2miss * (1.0 + t.compat_named_2miss as f64).ln();
        }
        if cfg.w_any_1miss != 0.0 {
            s += cfg.w_any_1miss * (1.0 + t.compat_any_1miss as f64).ln();
        }
        if cfg.w_near_count != 0.0 {
            s += cfg.w_near_count * (1.0 + t.near_witness_count as f64).ln();
        }
        if cfg.w_p_unsolved != 0.0 {
            if let Some(ps) = p_strict_unsol.as_deref() {
                s -= cfg.w_p_unsolved * ps[idx];
            }
        }
        s
    };

    let commit =
        |idx: usize, nw: &mut [f64], dw: &mut [f64], uw: &mut [f64], used: &mut Occupancy<'a>| {
            let t = &reserve.triples[idx];
            if cfg.w_near != 0.0 && !t.narrow_near.is_empty() {
                let h = 1.0 / (t.narrow_near.len() as f64).sqrt();
                for &pi in &t.narrow_near {
                    if let Some(v) = nw.get_mut(pi as usize) {
                        *v += h;
                    }
                }
            }
            if cfg.w_cone != 0.0 {
                let c = dag.comp_of[idx] as usize;
                let ds = &dag.down_indices[dag.down_indptr[c]..dag.down_indptr[c + 1]];
                let us = &dag.up_indices[dag.up_indptr[c]..dag.up_indptr[c + 1]];
                let z = 1.0 / (1.0 + ds.len() as f64 + us.len() as f64).sqrt();
                for &v in ds {
                    dw[v as usize] += z;
                }
                for &v in us {
                    uw[v as usize] += z;
                }
            }
            used.witnesses.assign(cfg, t);
            used.add(t, &buckets[idx]);
        };

    // In greedy mode the sorted sequence is final. Each singleton batch
    // is accepted immediately or discarded, so there are no deferred items.
    let k = if greedy { 1 } else { cfg.tournament_k.max(1) };
    let mut occupied = FxHashSet::default();
    // Width measurements may request more questions than the reserve holds.
    let mut selected = Vec::with_capacity(cfg.target_n.min(reserve.triples.len()));
    let mut deferred_tiers: Vec<Vec<usize>> = Vec::with_capacity(tier_candidates.len());

    for candidates in &tier_candidates {
        let mut deferred = Vec::new();
        let mut batch = Vec::with_capacity(k.min(candidates.len()));
        let mut off = 0usize;

        while selected.len() < cfg.target_n {
            while off < candidates.len() && batch.len() < k {
                let idx = candidates[off];
                off += 1;
                if fits(idx, &counts)
                    && (!greedy || !comparable_to_any(dag, dag.comp_of[idx], &occupied))
                {
                    batch.push(idx);
                }
            }
            if batch.is_empty() {
                break;
            }
            let mut best_pos = 0usize;
            let mut best_score = f64::INFINITY;
            for (pos, &idx) in batch.iter().enumerate() {
                let sc = score(idx, &near_w, &down_w, &up_w);
                if sc < best_score {
                    best_score = sc;
                    best_pos = pos;
                }
            }
            let chosen = batch.swap_remove(best_pos);
            deferred.append(&mut batch);
            commit(chosen, &mut near_w, &mut down_w, &mut up_w, &mut counts);
            if greedy {
                occupied.insert(dag.comp_of[chosen]);
            }
            selected.push(chosen);
        }
        deferred_tiers.push(deferred);
    }

    // Second pass over deferred candidates in tier order respecting bucket caps.
    for mut deferred in deferred_tiers {
        if cfg.w_p_unsolved > 0.0 {
            if let Some(ps) = p_strict_unsol.as_deref() {
                deferred.sort_by(|&a, &b| ps[b].total_cmp(&ps[a]));
            }
        }
        for idx in deferred {
            if selected.len() >= cfg.target_n {
                break;
            }
            if fits(idx, &counts) {
                commit(idx, &mut near_w, &mut down_w, &mut up_w, &mut counts);
                selected.push(idx);
            }
        }
    }

    let mut metrics = compute_metrics(
        reserve,
        dag,
        &selected,
        &buckets,
        (eligible_triples, eligible_sccs),
        antichain_width,
        cfg.seed,
    );
    let (mean_ps, min_ps, mean_pv) =
        score_metrics(&selected, p_strict_unsol.as_deref(), p_ver_unres.as_deref());
    metrics.mean_p_strict_unsolved = mean_ps;
    metrics.min_p_strict_unsolved = min_ps;
    metrics.mean_p_ver_unres = mean_pv;
    let items: Vec<PortfolioItem> = selected
        .into_iter()
        .enumerate()
        .map(|(rank, idx)| {
            let t = &reserve.triples[idx];
            PortfolioItem {
                order_rank: rank + 1,
                reserve_index: idx,
                component: dag.comp_of[idx],
                lits: t.lits.clone(),
                max_compat_cov: t.max_compat_cov,
                max_compat_named_cov: t.max_compat_named_cov,
                compat_named_1miss: t.compat_named_1miss,
                compat_any_1miss: t.compat_any_1miss,
                compat_named_2miss: t.compat_named_2miss,
                p_strict_unsolved: p_strict_unsol.as_ref().map(|ps| ps[idx]),
                witness_group: counts.witnesses.membership.get(t.lits.as_slice()).copied(),
                buckets: buckets[idx],
            }
        })
        .collect();

    Ok(SelectedPortfolio {
        kb_fingerprint: pool.kb_fingerprint.clone(),
        pool_digest: reserve.pool_digest.clone(),
        zero_shadow: pool.zero_shadow && reserve.zero_shadow && dag.zero_shadow,
        config: cfg.clone(),
        metrics,
        items,
    })
}

/// Deep-verify every item in `portfolio` using `QueryEngine` at deep budget, replacing any
/// non-clean item with an unused eligible item inside the same antichain and MinHash bucket caps.
pub fn deep_verify_and_backfill(
    kb: &KnowledgeBase,
    pool: &BuiltPool,
    reserve: &ScreenedReserve,
    dag: &ReachabilityDag,
    portfolio: &mut SelectedPortfolio,
    deep_budget: SearchBudget,
) -> Result<usize, String> {
    if kb.fingerprint != pool.kb_fingerprint {
        return Err("knowledge base does not match pool".into());
    }
    verify_portfolio(pool, reserve, dag, portfolio)?;
    let engine = QueryEngine::from_kb(kb.clone());
    let cfg = &portfolio.config;
    let buckets = compute_minhash_buckets(reserve, pool.profiles.len(), cfg.seed);

    let start = std::time::Instant::now();
    let counter = std::sync::atomic::AtomicUsize::new(0);
    let verdicts: Vec<bool> = portfolio
        .items
        .par_iter()
        .map(|it| {
            let clean = query_triple_clean(&engine, &reserve.prop_ids, &it.lits, deep_budget).1;
            let count = counter.fetch_add(1, std::sync::atomic::Ordering::Relaxed) + 1;
            if count.is_multiple_of(500) {
                eprintln!(
                    "  deep-verify {count}/{} ({:.1}s)",
                    portfolio.items.len(),
                    start.elapsed().as_secs_f64()
                );
            }
            clean
        })
        .collect();

    // A deep answer can transfer to another formulation even if the bounded
    // search misses it there. Keep replacements incomparable with rejected
    // questions as well as the retained ones, including on later attempts.
    let mut tried: FxHashSet<u32> = portfolio.items.iter().map(|it| it.component).collect();
    let mut kept: Vec<usize> = Vec::new();
    let mut counts = Occupancy::default();
    for (it, clean) in portfolio.items.iter().zip(verdicts) {
        if clean {
            let i = it.reserve_index;
            counts
                .witnesses
                .restore(cfg, &reserve.triples[i], it.witness_group)?;
            counts.add(&reserve.triples[i], &buckets[i]);
            kept.push(it.reserve_index);
        }
    }
    let replaced_count = portfolio.items.len() - kept.len();

    let (p_strict_unsol, p_ver_unres) = load_scores_for_cfg(pool, reserve, cfg)?;
    let (mask, eligible_triples, eligible_sccs) =
        build_eligible_mask_with_scores(reserve, dag, cfg, p_strict_unsol.as_deref());
    let (tier_allows, width): (Option<Vec<FxHashSet<u32>>>, usize) = match cfg.antichain_mode {
        AntichainMode::None => (None, eligible_sccs),
        AntichainMode::Greedy => (None, antichain_for_mask(dag, &mask, true).antichain.len()),
        _ => {
            let tiers = component_tiers(reserve, dag, &mask, cfg, p_strict_unsol.as_deref());
            let width = tiers.iter().map(Vec::len).sum();
            let sets = tiers.into_iter().map(|v| v.into_iter().collect()).collect();
            (Some(sets), width)
        }
    };

    let backfill_orders: Vec<Vec<usize>> = match &tier_allows {
        None => {
            let mut order: Vec<usize> = (0..reserve.triples.len())
                .filter(|&i| mask[i] && !tried.contains(&dag.comp_of[i]))
                .collect();
            if cfg.antichain_mode != AntichainMode::Greedy {
                shuffle_indices(&mut order, cfg.seed.wrapping_add(99991));
            }
            vec![order]
        }
        Some(sets) => sets
            .iter()
            .enumerate()
            .map(|(ti, allow)| {
                let mut order: Vec<usize> = (0..reserve.triples.len())
                    .filter(|&i| {
                        mask[i]
                            && !tried.contains(&dag.comp_of[i])
                            && allow.contains(&dag.comp_of[i])
                            && if cfg.tiered_1miss {
                                match ti {
                                    0 => reserve.triples[i].compat_named_1miss == 0,
                                    1 => reserve.triples[i].compat_named_1miss == 1,
                                    _ => true,
                                }
                            } else {
                                true
                            }
                    })
                    .collect();
                shuffle_indices(
                    &mut order,
                    cfg.seed
                        .wrapping_add(99991)
                        .wrapping_add((ti as u64) * 7919),
                );
                order
            })
            .collect(),
    };

    eprintln!("  deep-verify replacing {replaced_count} items");
    for mut order in backfill_orders {
        if let Some(ps) = p_strict_unsol.as_deref().filter(|_| prefer_scores(cfg)) {
            if cfg.antichain_mode == AntichainMode::Greedy {
                greedy_order(&mut order, ps);
            } else {
                order.sort_by(|&a, &b| ps[b].total_cmp(&ps[a]));
            }
        }
        for idx in order {
            if kept.len() >= cfg.target_n {
                break;
            }
            let c = dag.comp_of[idx];
            if comparable_to_any(dag, c, &tried) {
                continue;
            }
            if !counts.fits(cfg, &reserve.triples[idx], &buckets[idx]) {
                continue;
            }
            tried.insert(c);
            if !query_triple_clean(
                &engine,
                &reserve.prop_ids,
                &reserve.triples[idx].lits,
                deep_budget,
            )
            .1
            {
                continue;
            }
            kept.push(idx);
            counts.witnesses.assign(cfg, &reserve.triples[idx]);
            counts.add(&reserve.triples[idx], &buckets[idx]);
        }
    }

    // Even without replacements the tournament and score-sorted second pass
    // have different distributions. Shuffle before assigning release ranks so
    // that prefixes sample the whole portfolio.
    shuffle_indices(&mut kept, cfg.seed.wrapping_add(314159));

    let mut metrics = compute_metrics(
        reserve,
        dag,
        &kept,
        &buckets,
        (eligible_triples, eligible_sccs),
        width,
        cfg.seed,
    );
    let (mean_ps, min_ps, mean_pv) =
        score_metrics(&kept, p_strict_unsol.as_deref(), p_ver_unres.as_deref());
    metrics.mean_p_strict_unsolved = mean_ps;
    metrics.min_p_strict_unsolved = min_ps;
    metrics.mean_p_ver_unres = mean_pv;
    portfolio.metrics = metrics;
    portfolio.items = kept
        .into_iter()
        .enumerate()
        .map(|(rank, idx)| {
            let t = &reserve.triples[idx];
            PortfolioItem {
                order_rank: rank + 1,
                reserve_index: idx,
                component: dag.comp_of[idx],
                lits: t.lits.clone(),
                max_compat_cov: t.max_compat_cov,
                max_compat_named_cov: t.max_compat_named_cov,
                compat_named_1miss: t.compat_named_1miss,
                compat_any_1miss: t.compat_any_1miss,
                compat_named_2miss: t.compat_named_2miss,
                p_strict_unsolved: p_strict_unsol.as_ref().map(|ps| ps[idx]),
                witness_group: counts.witnesses.membership.get(t.lits.as_slice()).copied(),
                buckets: buckets[idx],
            }
        })
        .collect();
    verify_portfolio(pool, reserve, dag, portfolio)?;
    Ok(replaced_count)
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SweepRow {
    pub label: String,
    pub antichain_mode: AntichainMode,
    pub cov_threshold_pct: u16,
    pub max_compat_named_1miss: Option<u32>,
    pub bucket_cap: usize,
    pub property_cap: usize,
    pub pair_cap: usize,
    #[serde(default)]
    pub triple_cap: usize,
    #[serde(default)]
    pub face_cap: usize,
    #[serde(default)]
    pub distinct_property_sets: bool,
    #[serde(default)]
    pub max_near_jaccard_pct: Option<u8>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub max_witness_groups: Option<usize>,
    pub w_cone: f64,
    pub w_1miss: f64,
    #[serde(default)]
    pub w_2miss: f64,
    #[serde(default)]
    pub w_any_1miss: f64,
    #[serde(default)]
    pub tiered_1miss: bool,
    pub seed: u64,
    #[serde(flatten)]
    pub metrics: SelectionMetrics,
}

pub fn run_sweep(
    pool: &BuiltPool,
    reserve: &ScreenedReserve,
    dag: &ReachabilityDag,
    configs: &[(String, SelectConfig)],
) -> Result<Vec<SweepRow>, String> {
    configs
        .par_iter()
        .map(|(label, cfg)| {
            let sel = select_portfolio(pool, reserve, dag, cfg)?;
            Ok(SweepRow {
                label: label.clone(),
                antichain_mode: cfg.antichain_mode,
                cov_threshold_pct: cfg.cov_threshold_pct,
                max_compat_named_1miss: cfg.max_compat_named_1miss,
                bucket_cap: cfg.bucket_cap,
                property_cap: cfg.property_cap,
                pair_cap: cfg.pair_cap,
                triple_cap: cfg.triple_cap,
                face_cap: cfg.face_cap,
                distinct_property_sets: cfg.distinct_property_sets,
                max_near_jaccard_pct: cfg.max_near_jaccard_pct,
                max_witness_groups: cfg.max_witness_groups,
                w_cone: cfg.w_cone,
                w_1miss: cfg.w_1miss,
                w_2miss: cfg.w_2miss,
                w_any_1miss: cfg.w_any_1miss,
                tiered_1miss: cfg.tiered_1miss,
                seed: cfg.seed,
                metrics: sel.metrics,
            })
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::bitset::LitBits;
    use crate::dag::AntichainCertificate;
    use crate::pool::exact_closure;
    use crate::screen::ScreenSummary;

    fn dummy_pool_reserve_dag(
        n: usize,
        one_miss: &[u32],
        edges: &[(usize, usize)],
    ) -> (BuiltPool, ScreenedReserve, ReachabilityDag) {
        let prop_ids: Vec<String> = (0..6).map(|i| format!("p{i}")).collect();
        let pool = BuiltPool {
            prop_ids: prop_ids.clone(),
            cond_ids: vec![],
            kb_fingerprint: "test".into(),
            zero_shadow: true,
            shadow_rule_ids: vec![],
            shadow_space_ids: vec![],
            zfc_clauses: vec![],
            profiles: vec![],
            excluded_queries: vec![],
            cond_triggers: vec![],
            op_cond_transfers: vec![],
            nontrivial_cond_idx: None,
            nonempty_cond_idx: None,
            raw_profile_count: 0,
            inconsistent_skipped: vec![],
            named_indices: BTreeMap::new(),
        };
        let triples: Vec<ScreenedTriple> = (0..n)
            .map(|i| ScreenedTriple {
                lits: vec![(i % 3) as u16 * 2, ((i + 1) % 3) as u16 * 2 + 2, 10],
                closure: LitBits::new(12),
                cond_bits: 0,
                op_contradiction: false,
                op_contradiction_op: None,
                max_compat_cov: 3,
                max_compat_named_cov: 3,
                compat_named_1miss: one_miss[i],
                compat_any_1miss: one_miss[i],
                compat_named_2miss: 0,
                near_witness_count: 0,
                min_subset_witnesses: 0,
                narrow_near: vec![],
            })
            .collect();
        let reserve = ScreenedReserve {
            kb_fingerprint: "test".into(),
            pool_digest: pool.digest(),
            zero_shadow: true,
            prop_ids,
            summary: ScreenSummary::default(),
            triples,
            theorem_opportunities: vec![],
        };
        let mut down: Vec<Vec<u32>> = vec![vec![]; n];
        let mut up: Vec<Vec<u32>> = vec![vec![]; n];
        for &(u, v) in edges {
            down[u].push(v as u32);
            up[v].push(u as u32);
        }
        let mut down_indptr = vec![0usize];
        let mut down_indices = Vec::new();
        for adj in &down {
            down_indices.extend_from_slice(adj);
            down_indptr.push(down_indices.len());
        }
        let mut up_indptr = vec![0usize];
        let mut up_indices = Vec::new();
        for adj in &up {
            up_indices.extend_from_slice(adj);
            up_indptr.push(up_indices.len());
        }
        let comp_of: Vec<u32> = (0..n).map(|i| i as u32).collect();
        let empty_cert = AntichainCertificate {
            components: vec![],
            antichain: vec![],
            next_index: vec![],
            sink_oriented: true,
        };
        let dag = ReachabilityDag {
            reserve_digest: reserve.digest(),
            kb_fingerprint: "test".into(),
            zero_shadow: true,
            n_triples: n,
            n_sccs: n,
            max_scc_size: 1,
            comp_of,
            excluded: vec![false; n],
            direct_edge_count: edges.len(),
            down_indptr,
            down_indices,
            up_indptr,
            up_indices,
            full_width: n,
            full_sink_cert: empty_cert.clone(),
            full_source_cert: empty_cert,
        };
        (pool, reserve, dag)
    }

    #[test]
    fn backfill_skips_retained_components_and_comparable_candidates() {
        let (_, _, dag) = dummy_pool_reserve_dag(4, &[0; 4], &[(0, 1), (1, 2)]);
        let used = FxHashSet::from_iter([1]);
        assert!(comparable_to_any(&dag, 0, &used));
        assert!(comparable_to_any(&dag, 1, &used));
        assert!(comparable_to_any(&dag, 2, &used));
        assert!(!comparable_to_any(&dag, 3, &used));
    }

    #[test]
    fn changing_supplemental_evidence_invalidates_the_reserve_and_graph() {
        let (mut pool, mut reserve, dag) = dummy_pool_reserve_dag(2, &[0, 1], &[]);
        check_inputs(&pool, &reserve, &dag).unwrap();
        pool.op_cond_transfers.push(("op".into(), 0, 0));
        assert!(check_inputs(&pool, &reserve, &dag).is_err());
        reserve.pool_digest = pool.digest();
        assert!(check_inputs(&pool, &reserve, &dag).is_err());
    }

    #[test]
    fn mistakes_in_model_and_graph_inputs_are_rejected() {
        let (pool, mut reserve, dag) = dummy_pool_reserve_dag(2, &[0, 1], &[]);
        let cfg = SelectConfig {
            min_p_unsolved: Some(0.25),
            ..Default::default()
        };
        assert!(select_portfolio(&pool, &reserve, &dag, &cfg).is_err());
        let cfg = SelectConfig {
            require_closure_all: vec!["typo".into()],
            ..Default::default()
        };
        assert!(select_portfolio(&pool, &reserve, &dag, &cfg).is_err());
        reserve.triples.swap(0, 1);
        assert!(select_portfolio(&pool, &reserve, &dag, &SelectConfig::default()).is_err());
    }

    #[test]
    fn holdout_excludes_equivalent_literals_and_their_whole_component() {
        let (mut pool, mut reserve, mut dag) = dummy_pool_reserve_dag(3, &[0, 0, 0], &[]);
        // p0 and p1 are equivalent, so p0 & p2 and p1 & p2 have the same closure.
        pool.zfc_clauses = vec![vec![1, 2], vec![0, 3]];
        reserve.pool_digest = pool.digest();
        let mut sat = solver_from_clauses(6, &pool.zfc_clauses);
        reserve.triples[0].lits = vec![2, 4];
        reserve.triples[0].closure = exact_closure(&mut sat, 6, &[2, 4]).unwrap();
        dag.reserve_digest = reserve.digest();
        dag.comp_of = vec![0, 0, 1];
        let holdout = Holdout::Equivalent(vec![vec![0, 4]]);
        let hold = hold_out(&pool, &reserve, &dag, &holdout).unwrap();
        assert_eq!(hold, vec![0]);
        let cfg = SelectConfig {
            held_out_components: hold,
            ..Default::default()
        };
        let (mask, n, _) = build_eligible_mask(&pool, &reserve, &dag, &cfg).unwrap();
        assert_eq!(mask, vec![false, false, true]);
        assert_eq!(n, 1);
        let conflict = Holdout::Equivalent(vec![vec![0, 3]]);
        assert!(hold_out(&pool, &reserve, &dag, &conflict).is_err());
    }

    #[test]
    fn optional_holdout_comparison_detects_implications_in_both_directions() {
        let (mut pool, mut reserve, mut dag) = dummy_pool_reserve_dag(4, &[0; 4], &[]);
        // p0 implies p1. Relative to p0 AND p2, the four candidates are
        // stronger, weaker (using the implication), incomparable and equal.
        pool.zfc_clauses = vec![vec![1, 2]];
        let mut sat = solver_from_clauses(6, &pool.zfc_clauses);
        for (t, q) in
            reserve
                .triples
                .iter_mut()
                .zip([vec![0, 4, 6], vec![2, 4], vec![0, 6], vec![0, 4]])
        {
            t.closure = exact_closure(&mut sat, 6, &q).unwrap();
            t.lits = q;
        }
        dag.comp_of = vec![0, 1, 2, 3];
        let exact: Holdout = serde_json::from_str("[[0,4]]").unwrap();
        assert_eq!(hold_out(&pool, &reserve, &dag, &exact).unwrap(), vec![3]);
        let strict: Holdout = serde_json::from_str(r#"{"incomparable_to":[[0,4]]}"#).unwrap();
        assert_eq!(
            hold_out(&pool, &reserve, &dag, &strict).unwrap(),
            vec![0, 1, 3]
        );
        // The public repeat is equivalent to the last item. Its weaker
        // relative (item 1) remains eligible. A separate pilot rules out
        // items 0 and 2, since both force p3.
        let mixed: Holdout =
            serde_json::from_str(r#"{"incomparable_to":[[6]],"exclude_equivalent":[[0,2,4]]}"#)
                .unwrap();
        assert_eq!(mixed.question_count(), 2);
        assert_eq!(
            hold_out(&pool, &reserve, &dag, &mixed).unwrap(),
            vec![0, 2, 3]
        );
        // Allowing a development question keeps the exact signed set, while
        // both implication directions and alternative formulations stay out.
        let policy = |protected, historical, forms| Holdout::Mixed {
            incomparable_to: protected,
            exclude_equivalent: historical,
            only_as_written: vec![forms],
        };
        let original = vec![0, 4];
        let equivalent = vec![0, 2, 4];
        for (policy, withheld) in [
            (policy(vec![], vec![], original.clone()), vec![0, 1]),
            (policy(vec![], vec![], equivalent.clone()), vec![0, 1, 3]),
            (
                policy(vec![vec![4]], vec![], original.clone()),
                vec![0, 1, 3],
            ),
            (policy(vec![], vec![equivalent], original), vec![0, 1, 3]),
        ] {
            assert_eq!(hold_out(&pool, &reserve, &dag, &policy).unwrap(), withheld);
        }
        for bad in [
            r#"{"incomparable_to":[[6]],"exclude_equivalent":[[0,1]]}"#,
            r#"{"incomparable_to":[[0,1]],"exclude_equivalent":[[6]]}"#,
            r#"{"incomparable_to":[],"exclude_equivalent":[],"only_as_written":[[0,1]]}"#,
        ] {
            let invalid: Holdout = serde_json::from_str(bad).unwrap();
            assert!(hold_out(&pool, &reserve, &dag, &invalid).is_err());
        }
        assert!(serde_json::from_str::<Holdout>(
            r#"{"incomparable_to":[[6]],"exclude_equivalents":[[0,4]]}"#
        )
        .is_err());
        assert!(serde_json::from_str::<Holdout>(r#"{"incomparable_to":[],"typo":1}"#).is_err());
        reserve.triples[0].lits = vec![u16::MAX];
        assert!(hold_out(&pool, &reserve, &dag, &strict).is_err());
    }

    #[test]
    fn witness_groups_survive_permutations_and_member_removal() {
        let (pool, mut reserve, mut dag) = dummy_pool_reserve_dag(4, &[0; 4], &[]);
        // Each pair conflicts internally, with no conflicts across pairs.
        for (t, q) in reserve
            .triples
            .iter_mut()
            .zip([[0, 4, 6], [1, 4, 8], [2, 4, 10], [3, 6, 8]])
        {
            t.lits = q.to_vec();
            for v in q {
                t.closure.set(v as usize);
            }
        }
        dag.reserve_digest = reserve.digest();
        let mut cfg = SelectConfig {
            target_n: 4,
            tournament_k: 4,
            max_witness_groups: Some(1),
            ..Default::default()
        };
        let sel = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
        assert_eq!(sel.items.len(), 2);
        assert!(sel.items.iter().all(|t| t.witness_group == Some(0)));
        assert_eq!(
            sel.items[0].reserve_index / 2,
            sel.items[1].reserve_index / 2
        );
        cfg.max_witness_groups = Some(2);
        let mut sel = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
        assert_eq!(sel.items.len(), 4);
        sel.items.sort_by_key(|i| i.reserve_index);
        let mut kept = WitnessGroups::default();
        for i in [3, 1, 0] {
            kept.restore(&cfg, &reserve.triples[i], sel.items[i].witness_group)
                .unwrap();
        }
        let t = &reserve.triples[2];
        assert!(kept.restore(&cfg, t, None).is_err());
        assert!(kept.restore(&cfg, t, Some(usize::MAX)).is_err());
        assert!(kept.restore(&cfg, t, sel.items[0].witness_group).is_err());
        kept.assign(&cfg, t);
        assert_eq!(
            kept.membership.get(t.lits.as_slice()).copied(),
            sel.items[3].witness_group
        );
    }

    #[test]
    fn frequency_caps_ignore_signs_and_apply_to_deferred_candidates() {
        let (pool, mut reserve, mut dag) = dummy_pool_reserve_dag(4, &[0; 4], &[]);
        for (t, q) in reserve
            .triples
            .iter_mut()
            .zip([[0, 2, 4], [1, 3, 6], [0, 8, 10], [2, 9, 11]])
        {
            t.lits = q.to_vec();
        }
        dag.reserve_digest = reserve.digest();
        let mut cfg = SelectConfig {
            target_n: 4,
            tournament_k: 4,
            pair_cap: 1,
            ..Default::default()
        };
        let chosen = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
        assert_eq!(chosen.items.len(), 2);
        assert_eq!(chosen.metrics.max_pair_freq, 1);
        cfg.pair_cap = 0;
        cfg.property_cap = 1;
        let chosen = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
        assert_eq!(chosen.items.len(), 1);
        assert_eq!(chosen.metrics.max_prop_freq, 1);
    }

    #[test]
    fn repeated_triples_ignore_signs_but_faces_retain_them() {
        let (pool, mut reserve, mut dag) = dummy_pool_reserve_dag(3, &[0; 3], &[]);
        // Removing the first or the last literal gives the same signed face
        // of the first two questions. All three share p1, p2, p4.
        for (t, q) in reserve
            .triples
            .iter_mut()
            .zip([[0, 2, 4, 8], [2, 4, 8, 10], [3, 5, 6, 9]])
        {
            t.lits = q.to_vec();
        }
        dag.reserve_digest = reserve.digest();
        let mut cfg = SelectConfig {
            target_n: 3,
            tournament_k: 3,
            ..Default::default()
        };
        let mut all = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
        assert_eq!(all.items.len(), 3);
        assert_eq!(all.metrics.max_triple_freq, 3);
        assert_eq!(all.metrics.max_face_freq, 2);
        cfg.face_cap = 1;
        let faces = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
        assert_eq!(faces.items.len(), 2);
        assert_eq!(faces.metrics.max_face_freq, 1);
        assert_eq!(faces.metrics.max_triple_freq, 2);
        cfg.face_cap = 0;
        cfg.triple_cap = 1;
        let triples = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
        assert_eq!(triples.items.len(), 1);
        assert_eq!(triples.metrics.max_triple_freq, 1);
        // Verification must recalculate both counts, even with stale metrics.
        all.metrics = triples.metrics;
        for (face, triple) in [(1, 0), (0, 2)] {
            all.config.face_cap = face;
            all.config.triple_cap = triple;
            assert!(verify_portfolio(&pool, &reserve, &dag, &all)
                .unwrap_err()
                .contains("diversity cap exceeded"));
        }
    }

    #[test]
    fn large_width_requests_allocate_only_for_available_candidates() {
        let (pool, reserve, dag) = dummy_pool_reserve_dag(3, &[0; 3], &[]);
        let cfg = SelectConfig {
            target_n: usize::MAX,
            tournament_k: usize::MAX,
            ..Default::default()
        };
        let result = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
        assert_eq!(result.items.len(), 3);
    }

    #[test]
    fn sign_variants_share_a_property_set_even_across_tournaments() {
        let (pool, mut reserve, mut dag) = dummy_pool_reserve_dag(3, &[0; 3], &[]);
        reserve.triples[0].lits = vec![0, 2, 4];
        reserve.triples[1].lits = vec![1, 3, 4];
        reserve.triples[2].lits = vec![1, 3, 6];
        dag.reserve_digest = reserve.digest();
        let mut cfg = SelectConfig {
            target_n: 3,
            ..Default::default()
        };
        let mut all = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
        assert_eq!(all.items.len(), 3);
        assert_eq!(all.metrics.property_set_count, 2);
        all.config.distinct_property_sets = true;
        assert!(verify_portfolio(&pool, &reserve, &dag, &all)
            .unwrap_err()
            .contains("diversity cap"));

        cfg.distinct_property_sets = true;
        for k in [1, 3] {
            cfg.tournament_k = k;
            let chosen = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
            assert_eq!(chosen.items.len(), 2);
            assert_eq!(chosen.metrics.property_set_count, 2);
        }
    }

    #[test]
    fn exact_near_cap_matches_set_arithmetic_including_boundaries() {
        let subsets: Vec<Vec<u32>> = (0..64)
            .map(|mask| (0..6).filter(|i| mask & (1 << i) != 0).collect())
            .collect();
        for a in &subsets {
            let mut counts = Occupancy::default();
            counts.near_by_size.insert(a.len(), vec![a]);
            for b in &subsets {
                let common = a.iter().filter(|i| b.contains(i)).count();
                let union = a.len() + b.len() - common;
                for pct in [0, 1, 20, 33, 50, 66, 75, 80, 90, 95, 99, 100] {
                    assert_eq!(
                        counts.near_fits(b, pct),
                        100 * common <= pct * union,
                        "{a:?} {b:?} at {pct}%"
                    );
                }
            }
        }
    }

    #[test]
    fn near_cap_applies_to_selection_deferred_candidates_and_verification() {
        let (pool, mut reserve, mut dag) = dummy_pool_reserve_dag(3, &[0; 3], &[]);
        reserve.triples[0].narrow_near = vec![0, 1, 2, 3];
        reserve.triples[1].narrow_near = vec![0, 1, 2];
        reserve.triples[2].narrow_near = vec![2, 3, 4, 5];
        dag.reserve_digest = reserve.digest();
        let mut cfg = SelectConfig {
            target_n: 3,
            bucket_cap: 0,
            max_near_jaccard_pct: Some(75),
            ..Default::default()
        };
        let mut all = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
        assert_eq!(all.items.len(), 3);
        all.config.max_near_jaccard_pct = Some(74);
        assert!(verify_portfolio(&pool, &reserve, &dag, &all)
            .unwrap_err()
            .contains("diversity cap"));
        cfg.max_near_jaccard_pct = Some(74);
        for k in [1, 3] {
            cfg.tournament_k = k;
            let sel = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
            assert_eq!(sel.items.len(), 2);
            assert!(sel.items.iter().any(|it| it.reserve_index == 2));
        }
    }

    #[test]
    fn empty_narrow_near_never_collides_in_bucket_cap() {
        let one_miss = vec![0u32; 25];
        let (pool, reserve, dag) = dummy_pool_reserve_dag(25, &one_miss, &[]);
        let cfg = SelectConfig {
            target_n: 25,
            antichain_mode: AntichainMode::Source,
            bucket_cap: 10,
            ..Default::default()
        };
        let sel = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
        assert_eq!(sel.items.len(), 25);
        assert_eq!(sel.metrics.max_bucket, 1);
    }

    #[test]
    fn tiered_1miss_prioritizes_zero_miss_and_preserves_incomparability() {
        // Nodes 0,1 are 0-miss; nodes 2,3,4 are 1-miss where 2 -> 0 and 1 -> 3 (comparable with 0-miss),
        // while 4 is incomparable with 0 and 1. Node 5 is 2-miss and incomparable with 0,1,4.
        let one_miss = vec![0, 0, 1, 1, 1, 2];
        let edges = vec![(2, 0), (1, 3)];
        let (pool, reserve, dag) = dummy_pool_reserve_dag(6, &one_miss, &edges);
        let cfg = SelectConfig {
            target_n: 4,
            antichain_mode: AntichainMode::Source,
            tiered_1miss: true,
            bucket_cap: 10,
            ..Default::default()
        };
        let sel = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
        let mut chosen: Vec<usize> = sel.items.iter().map(|it| it.reserve_index).collect();
        chosen.sort_unstable();
        assert_eq!(chosen, vec![0, 1, 4, 5]);
        assert_eq!(sel.metrics.comparable_pairs, 0);
        assert!((sel.metrics.pct_zero_1miss_named - 50.0).abs() < 1e-9);
    }

    #[test]
    fn exclude_closure_any_filters_derived_literals() {
        let one_miss = vec![0u32; 4];
        let (pool, mut reserve, mut dag) = dummy_pool_reserve_dag(4, &one_miss, &[]);
        // Force literal 0 (p0) into closures of indices 1 and 3 only.
        reserve.triples[1].closure.set(0);
        reserve.triples[3].closure.set(0);
        dag.reserve_digest = reserve.digest();
        let cfg = SelectConfig {
            target_n: 4,
            antichain_mode: AntichainMode::None,
            exclude_closure_any: vec!["p0".into()],
            bucket_cap: 10,
            ..Default::default()
        };
        let sel = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
        let mut chosen: Vec<usize> = sel.items.iter().map(|it| it.reserve_index).collect();
        chosen.sort_unstable();
        assert_eq!(chosen, vec![0, 2]);
    }

    #[test]
    fn higher_scores_can_replace_one_comparable_member_but_never_two() {
        let (pool, reserve, dag) = dummy_pool_reserve_dag(4, &[0; 4], &[(0, 2), (0, 3), (1, 3)]);
        let scores = [0.9, 0.8, 0.1, 0.2];
        // The best component conflicts with both sinks. After 1 replaces
        // 3, a second pass can exchange 2 for 0 without reducing width.
        let improved = improve_antichain(&dag, &[true; 4], &scores, &[2, 3]);
        assert_eq!(improved, vec![0, 1]);
        assert_eq!(count_comparable_pairs(&dag, &improved), 0);
        let restricted = [true, false, true, true];
        assert_eq!(
            improve_antichain(&dag, &restricted, &scores, &[2, 3]),
            vec![2, 3]
        );
        assert_eq!(
            improve_antichain(&dag, &[true; 4], &[0.5; 4], &[2, 3]),
            vec![2, 3]
        );
        let cfg = SelectConfig {
            antichain_mode: AntichainMode::Ranked,
            ..Default::default()
        };
        assert!(select_portfolio(&pool, &reserve, &dag, &cfg)
            .unwrap_err()
            .contains("--model-json"));
        let mut greedy = SelectConfig {
            antichain_mode: AntichainMode::Greedy,
            ..cfg.clone()
        };
        assert!(select_portfolio(&pool, &reserve, &dag, &greedy)
            .unwrap_err()
            .contains("--model-json"));
        greedy.tiered_1miss = true;
        assert!(select_portfolio(&pool, &reserve, &dag, &greedy)
            .unwrap_err()
            .contains("tiering"));
        let mut order = [2, 1, 0];
        greedy_order(&mut order, &[0.25, 0.75, 0.75 + 1e-14]);
        assert_eq!(order, [1, 2, 0]);
        let tiers = component_tiers(&reserve, &dag, &[true; 4], &cfg, Some(&scores));
        assert_eq!(tiers, vec![improved]);
    }

    #[test]
    fn min_p_unsolved_filters_pre_antichain_and_prefers_harder_scc_rep() {
        let one_miss = vec![0u32; 4];
        // Put triples 0 and 1 in SCC 0; triples 2 and 3 in SCC 1 and SCC 2.
        // Add an edge 2 -> 0 so filtering out triple 2 lets SCC 0 stay in the antichain,
        // and inside SCC 0 verify that the higher p_strict_unsolved triple (1) is picked.
        let (pool, mut reserve, mut dag) = dummy_pool_reserve_dag(4, &one_miss, &[]);
        dag.comp_of = vec![0, 0, 1, 2];
        dag.n_sccs = 3;
        dag.down_indptr = vec![0, 0, 1, 1];
        dag.down_indices = vec![0];
        dag.up_indptr = vec![0, 1, 1, 1];
        dag.up_indices = vec![1];
        // Feature mapping: p0 in closure lowers P(strict_solve) (raises P(strict_unsolved));
        // p1 in closure raises P(strict_solve) (lowers P(strict_unsolved)).
        reserve.triples[0].closure.set(0); // p0: medium-hard (0.5)
        reserve.triples[1].closure.set(0);
        reserve.triples[1].closure.set(2); // p0 & p1: hardest (p_unsol ~ 0.88)
        reserve.triples[2].closure.set(4); // p2: easiest (p_unsol ~ 0.12) — filtered out by min_p=0.4
        reserve.triples[3].closure.set(0); // p0: medium-hard (0.5)

        dag.reserve_digest = reserve.digest();
        let tmp_model = std::env::temp_dir().join(format!(
            "tbe_frontier_test_model_{}.json",
            std::process::id()
        ));
        let model_json = serde_json::json!({
            "numeric_features": [],
            "numeric_means": [],
            "numeric_stds": [],
            "strict_solve": {
                "intercept": 0.0,
                "weights": {
                    "c:+p1": -2.0,
                    "c:+p2": 2.0
                }
            }
        });
        std::fs::write(&tmp_model, model_json.to_string()).unwrap();

        let cfg = SelectConfig {
            target_n: 4,
            antichain_mode: AntichainMode::Sink,
            model_json: Some(tmp_model.to_string_lossy().into_owned()),
            min_p_unsolved: Some(0.4),
            w_p_unsolved: 2.0,
            bucket_cap: 10,
            seed: 7,
            ..Default::default()
        };
        let sel = select_portfolio(&pool, &reserve, &dag, &cfg).unwrap();
        let ranked = SelectConfig {
            antichain_mode: AntichainMode::Ranked,
            w_p_unsolved: 0.0,
            min_p_unsolved: None,
            ..cfg.clone()
        };
        let result = select_portfolio(&pool, &reserve, &dag, &ranked).unwrap();
        let mut chosen: Vec<_> = result.items.iter().map(|it| it.reserve_index).collect();
        chosen.sort_unstable();
        assert_eq!(chosen, vec![1, 3]);
        assert_eq!(result.metrics.antichain_width, 2);
        assert_eq!(result.metrics.comparable_pairs, 0);
        let greedy = SelectConfig {
            antichain_mode: AntichainMode::Greedy,
            tournament_k: usize::MAX,
            ..ranked
        };
        let chosen = select_portfolio(&pool, &reserve, &dag, &greedy).unwrap();
        assert_eq!(
            chosen
                .items
                .iter()
                .map(|it| it.reserve_index)
                .collect::<Vec<_>>(),
            vec![1, 3]
        );
        assert_eq!(chosen.metrics.antichain_width, 2);
        // Component 0 has the highest score and now rules out *both*
        // alternatives. A maximum antichain would have to omit it.
        dag.down_indptr = vec![0, 0, 1, 2];
        dag.down_indices = vec![0, 0];
        dag.up_indptr = vec![0, 2, 2, 2];
        dag.up_indices = vec![1, 2];
        let chosen = select_portfolio(&pool, &reserve, &dag, &greedy).unwrap();
        assert_eq!(chosen.metrics.antichain_width, 2);
        assert_eq!(chosen.items.len(), 1);
        assert_eq!(chosen.items[0].reserve_index, 1);
        assert_eq!(chosen.metrics.comparable_pairs, 0);
        let _ = std::fs::remove_file(&tmp_model);

        let mut chosen: Vec<usize> = sel.items.iter().map(|it| it.reserve_index).collect();
        chosen.sort_unstable();
        // Triple 2 filtered out pre-antichain; SCC 0 chooses triple 1 (harder than triple 0); SCC 2 chooses triple 3.
        assert_eq!(chosen, vec![1, 3]);
        assert_eq!(sel.metrics.eligible_sccs, 2);
        assert_eq!(sel.metrics.antichain_width, 2);
        assert!(sel.metrics.min_p_strict_unsolved.unwrap() >= 0.4);
    }
}
