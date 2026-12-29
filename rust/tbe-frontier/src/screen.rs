//! Multi-stage parallel screening, operator-image SAT contradiction detection,
//! UNSAT-core theorem-opportunity clustering, and near-witness profiling.

use crate::bitset::{lit_neg, LitBits, ProfileColumns};
use crate::mine::MinedGaps;
use crate::ops::OperatorBank;
use crate::pool::{close_cond_bits, exact_closure, solver_from_clauses, BuiltPool};
use rayon::prelude::*;
use rustc_hash::{FxHashMap, FxHashSet};
use serde::{Deserialize, Serialize};
use tbe_query_core::kb::{KbIndex, KnowledgeBase};
use tbe_query_core::sat::{Lit, SatSolver, SolveResult};
use tbe_query_core::{QueryEngine, QueryResult, SearchBudget};

pub const DEFAULT_FIXED_BASE_SPACES: &[&str] = &[
    "empty-space",
    "one-point-space",
    "sierpinski-space",
    "two-point-indiscrete",
    "three-point-discrete",
    "discrete-naturals",
    "cofinite-naturals",
    "rationals",
    "real-line",
    "sorgenfrey-line",
    "unit-interval",
    "plane",
    "plane-two-origins",
    "two-branch-line",
    "real-branching-line",
    "circle",
    "sphere",
    "torus",
    "real-projective-plane",
    "klein-bottle",
    "cantor-set",
    "knaster-kuratowski-fan",
    "omega-one",
    "long-ray",
];

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ScreenConfig {
    pub run_operator_sweep: bool,
    pub run_query_screen: bool,
    pub query_depth: usize,
    pub query_max_nodes: usize,
    pub query_max_candidates: usize,
    pub query_max_prover_nodes: usize,
    pub query_timeout_ms: u64,
    pub deep_depth: usize,
    pub deep_max_nodes: usize,
    pub deep_max_candidates: usize,
    pub deep_max_prover_nodes: usize,
    pub deep_timeout_ms: u64,
    pub fixed_base_spaces: Vec<String>,
    pub max_binary_named_pairs: usize,
}

impl Default for ScreenConfig {
    fn default() -> Self {
        Self {
            run_operator_sweep: true,
            run_query_screen: true,
            query_depth: 2,
            query_max_nodes: 256,
            query_max_candidates: 120,
            query_max_prover_nodes: 2000,
            query_timeout_ms: 4000,
            deep_depth: 4,
            deep_max_nodes: 4096,
            deep_max_candidates: 1500,
            deep_max_prover_nodes: 12000,
            deep_timeout_ms: 10000,
            fixed_base_spaces: DEFAULT_FIXED_BASE_SPACES
                .iter()
                .map(|s| (*s).to_string())
                .collect(),
            max_binary_named_pairs: 2_000_000,
        }
    }
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ScreenedTriple {
    pub lits: Vec<u16>,
    pub closure: LitBits,
    pub cond_bits: u64,
    pub op_contradiction: bool,
    pub op_contradiction_op: Option<String>,
    /// Max coverage of any jointly SAT-compatible pool profile (`-1` if none).
    pub max_compat_cov: i16,
    /// Max coverage of any jointly SAT-compatible named profile (`-1` if none).
    pub max_compat_named_cov: i16,
    /// Count of named profiles matching (k-1)/k literals, not contradicting the last, and jointly SAT-compatible.
    pub compat_named_1miss: u32,
    /// Count of all pool profiles (named or derived) matching (k-1)/k literals, not contradicting the last, and jointly SAT-compatible.
    #[serde(default)]
    pub compat_any_1miss: u32,
    /// Count of named profiles matching (k-2)/k literals, not contradicting the other 2, and jointly SAT-compatible.
    pub compat_named_2miss: u32,
    /// Total distinct pool profiles matching at least one (k-1)-subset.
    #[serde(default)]
    pub near_witness_count: u32,
    /// Minimum number of pool profiles matching any single (k-1)-subset.
    #[serde(default)]
    pub min_subset_witnesses: u32,
    /// Indices into `pool.profiles` for narrow near-witnesses ((k-1)/k match & non-contradicting; fallback to broad_near).
    pub narrow_near: Vec<u32>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct TheoremOpportunity {
    pub op_id: String,
    pub core_lits: Vec<String>,
    pub count: usize,
    pub sample_triples: Vec<String>,
}

#[derive(Debug, Clone, Default, Serialize, Deserialize)]
pub struct ScreenSummary {
    pub input_triples: usize,
    pub op_sweep_removed: usize,
    pub query_yes: usize,
    pub query_no: usize,
    pub query_independent: usize,
    pub query_conditional: usize,
    pub query_impact_linked: usize,
    pub query_incomplete: usize,
    pub query_error: usize,
    pub query_clean: usize,
    pub op_contradictions: usize,
    pub distinct_theorem_opportunities: usize,
    pub zero_compat_named: usize,
    pub zero_compat_any: usize,
    pub one_miss_named_zero: usize,
    pub surviving_triples: usize,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ScreenedReserve {
    pub kb_fingerprint: String,
    pub zero_shadow: bool,
    pub prop_ids: Vec<String>,
    pub summary: ScreenSummary,
    pub triples: Vec<ScreenedTriple>,
    pub theorem_opportunities: Vec<TheoremOpportunity>,
    pub pool_digest: String,
}

impl ScreenedReserve {
    /// The graph uses positional indices. Two reserves from the same KB can
    /// have the same length and still have entirely different edges.
    pub fn digest(&self) -> [u8; 32] {
        let mut hash = blake3::Hasher::new();
        hash.update(self.pool_digest.as_bytes());
        bincode::serialize_into(&mut hash, &self.triples).expect("hashing an in-memory reserve");
        *hash.finalize().as_bytes()
    }
}

pub fn format_lit(prop_ids: &[String], lit: u16) -> String {
    let p = &prop_ids[(lit >> 1) as usize];
    if (lit & 1) == 0 {
        p.clone()
    } else {
        format!("~{p}")
    }
}

pub fn format_query(prop_ids: &[String], lits: &[u16]) -> String {
    let body = lits
        .iter()
        .map(|&l| format!("{}(x)", format_lit(prop_ids, l)))
        .collect::<Vec<_>>()
        .join(" & ");
    format!("exists(x, {body})")
}

/// True iff `QueryResult` is a completely clean, unlinked, unconditional `Unknown`.
pub fn is_clean_unknown(res: &QueryResult) -> (&'static str, bool) {
    match res {
        QueryResult::Yes { .. } => ("yes", false),
        QueryResult::No { .. } => ("no", false),
        QueryResult::Independent { .. } => ("independent", false),
        QueryResult::Unknown {
            conditional,
            conditional_matches,
            conditional_incomplete,
            matches_incomplete,
            impact,
            ..
        } => {
            if *conditional_incomplete || *matches_incomplete || impact.incomplete {
                ("incomplete", false)
            } else if !conditional.is_empty() || !conditional_matches.is_empty() {
                ("conditional", false)
            } else if !impact.if_yes.is_empty() || !impact.if_no.is_empty() {
                ("impact", false)
            } else {
                ("clean", true)
            }
        }
    }
}

/// Check one variable-arity query with a `QueryEngine` at the given budget.
pub fn query_triple_clean(
    engine: &QueryEngine,
    prop_ids: &[String],
    tri: &[u16],
    budget: SearchBudget,
) -> (&'static str, bool) {
    let q = format_query(prop_ids, tri);
    match engine.run(&q, budget, true) {
        Ok(res) => is_clean_unknown(&res),
        Err(_) => ("error", false),
    }
}

fn check_profile_joint_sat(sat: &mut SatSolver, prof: &LitBits, tri: &[u16]) -> bool {
    let mut assump: Vec<Lit> = Vec::with_capacity(prof.count_ones() as usize + tri.len());
    for l in prof.iter_ones() {
        assump.push(Lit(l as u32));
    }
    for &l in tri {
        assump.push(Lit(l as u32));
    }
    matches!(sat.solve(&assump), SolveResult::Sat)
}

/// Represents one operator program checked in Stage 4 (grouped parallel SAT templates).
enum OpProgram {
    Unary(usize),
    BinarySelf(usize),
    BinaryRightFixed(usize, usize),
    BinaryLeftFixed(usize, usize),
}

/// Apply each unary operator to the pool and each binary operator to pairs of
/// named profiles. Deliver one set per unary operator or binary left input.
/// Collect only a limited number of parallel results before passing them on.
fn visit_operator_outputs(
    pool: &BuiltPool,
    op_bank: &OperatorBank,
    max_binary_named_pairs: Option<usize>,
    mut consume: impl FnMut(FxHashSet<LitBits>) -> usize,
) {
    let t0 = std::time::Instant::now();
    let named_indices: Vec<usize> = pool
        .profiles
        .iter()
        .enumerate()
        .filter_map(|(i, p)| p.is_named.then_some(i))
        .collect();

    let mut count = 0;
    let unary: Vec<_> = op_bank.ops.iter().filter(|op| op.arity == 1).collect();
    for group in unary.chunks(8) {
        let unary_outputs: Vec<FxHashSet<LitBits>> = group
            .par_iter()
            .map_init(
                || op_bank.new_scratch(),
                |scratch, op| {
                    let mut seen_in: FxHashSet<(Vec<u64>, u64)> = FxHashSet::default();
                    let mut outs: FxHashSet<LitBits> = FxHashSet::default();
                    for prof in &pool.profiles {
                        let proj = op.project(&prof.bits, 1);
                        let cm = prof.cond_bits & op.cond_masks[1];
                        if !seen_in.insert((proj, cm)) {
                            continue;
                        }
                        if op_bank
                            .forward_unit_into(op, &prof.bits, prof.cond_bits, None, 0, scratch)
                            .is_some()
                        {
                            outs.insert(scratch.out.clone());
                        }
                    }
                    outs
                },
            )
            .collect();
        for part in unary_outputs {
            count = consume(part);
        }
    }

    // Profiles are ordered by coverage. Without a cap we visit every distinct pair of inputs.
    let per_side_cap = max_binary_named_pairs
        .map(|cap| ((cap as f64).sqrt() as usize).max(64))
        .unwrap_or(named_indices.len());
    for op in op_bank.ops.iter().filter(|op| op.arity == 2) {
        let mut sigs1: FxHashSet<(Vec<u64>, u64)> = FxHashSet::default();
        let mut reps1: Vec<usize> = Vec::new();
        let mut sigs2: FxHashSet<(Vec<u64>, u64)> = FxHashSet::default();
        let mut reps2: Vec<usize> = Vec::new();
        for &pi in &named_indices {
            let prof = &pool.profiles[pi];
            if reps1.len() < per_side_cap
                && sigs1.insert((op.project(&prof.bits, 1), prof.cond_bits & op.cond_masks[1]))
            {
                reps1.push(pi);
            }
            if reps2.len() < per_side_cap
                && sigs2.insert((op.project(&prof.bits, 2), prof.cond_bits & op.cond_masks[2]))
            {
                reps2.push(pi);
            }
            if reps1.len() >= per_side_cap && reps2.len() >= per_side_cap {
                break;
            }
        }
        // Bound peak memory when the two sides have thousands of signatures.
        for chunk in reps1.chunks(128) {
            let partial_outs: Vec<FxHashSet<LitBits>> = chunk
                .par_iter()
                .map_init(
                    || op_bank.new_scratch(),
                    |scratch, &i1| {
                        let p1 = &pool.profiles[i1];
                        let mut outs: FxHashSet<LitBits> = FxHashSet::default();
                        for &i2 in &reps2 {
                            let p2 = &pool.profiles[i2];
                            if op_bank
                                .forward_unit_into(
                                    op,
                                    &p1.bits,
                                    p1.cond_bits,
                                    Some(&p2.bits),
                                    p2.cond_bits,
                                    scratch,
                                )
                                .is_some()
                            {
                                outs.insert(scratch.out.clone());
                            }
                        }
                        outs
                    },
                )
                .collect();
            for part in partial_outs {
                count = consume(part);
            }
        }
        eprintln!(
            "  [operators] {}: {} x {} inputs, {count} outputs so far ({:.1}s)",
            op.id,
            reps1.len(),
            reps2.len(),
            t0.elapsed().as_secs_f64()
        );
    }
}

fn operator_outputs(
    pool: &BuiltPool,
    op_bank: &OperatorBank,
    max_binary_named_pairs: Option<usize>,
) -> FxHashSet<LitBits> {
    let mut all_outputs = FxHashSet::default();
    visit_operator_outputs(pool, op_bank, max_binary_named_pairs, |part| {
        all_outputs.extend(part);
        all_outputs.len()
    });
    all_outputs
}

/// Build a reusable index for callers that need random access to all images.
pub fn operator_columns(
    pool: &BuiltPool,
    op_bank: &OperatorBank,
    max_binary_named_pairs: Option<usize>,
) -> ProfileColumns {
    let images = operator_outputs(pool, op_bank, max_binary_named_pairs);
    ProfileColumns::from_bitsets(2 * pool.prop_ids.len(), &images)
}

/// Filter several searches in a single sweep, returning the number of distinct
/// images. A question survives the union iff it survives every block.
pub fn sweep_operators(
    pool: &BuiltPool,
    op_bank: &OperatorBank,
    max_binary_named_pairs: Option<usize>,
    batches: &mut [&mut Vec<Vec<u16>>],
) -> usize {
    let images = operator_outputs(pool, op_bank, max_binary_named_pairs);
    filter_output_blocks(2 * pool.prop_ids.len(), images.iter(), batches);
    images.len()
}

// At 394 predicates this bounds the extra column matrix to about 6 MiB,
// even when there are millions of distinct images in the set.
const OUTPUT_BLOCK: usize = 65_536;

/// Sweep all named pairs without keeping a global set of images. Repeated
/// witnesses across blocks can affect the count, but never the survivors.
pub fn stream_operators(
    pool: &BuiltPool,
    op_bank: &OperatorBank,
    batches: &mut [&mut Vec<Vec<u16>>],
) -> usize {
    stream_with_limit(pool, op_bank, batches, OUTPUT_BLOCK)
}

fn stream_with_limit(
    pool: &BuiltPool,
    op_bank: &OperatorBank,
    batches: &mut [&mut Vec<Vec<u16>>],
    limit: usize,
) -> usize {
    let n_lits = 2 * pool.prop_ids.len();
    let mut pending = FxHashSet::default();
    let mut count = 0;
    visit_operator_outputs(pool, op_bank, None, |part| {
        for image in part {
            if pending.insert(image) {
                count += 1;
                if pending.len() == limit {
                    filter_output_blocks(n_lits, pending.iter(), batches);
                    pending.clear();
                }
            }
        }
        count
    });
    filter_output_blocks(n_lits, pending.iter(), batches);
    count
}

fn filter_output_blocks<'a>(
    n_lits: usize,
    mut images: impl ExactSizeIterator<Item = &'a LitBits>,
    batches: &mut [&mut Vec<Vec<u16>>],
) {
    while images.len() != 0 && batches.iter().any(|batch| !batch.is_empty()) {
        let columns = ProfileColumns::from_bitsets(n_lits, images.by_ref().take(OUTPUT_BLOCK));
        for batch in batches.iter_mut() {
            filter_witnessed(batch, &columns);
        }
    }
}

/// Remove questions with a direct witness among the computed operator images.
pub fn filter_witnessed(queries: &mut Vec<Vec<u16>>, outputs: &ProfileColumns) {
    *queries = std::mem::take(queries)
        .into_par_iter()
        .filter(|q| !outputs.any_match_slice(q))
        .collect();
}

/// Screen mined triples through operator sweep, `QueryEngine`, exact closure,
/// grouped cached operator-image SAT contradiction detection, and near-witness profiling.
pub fn screen_triples(
    kb: &KnowledgeBase,
    pool: &BuiltPool,
    mined: &MinedGaps,
    cfg: &ScreenConfig,
) -> ScreenedReserve {
    let kb_index = KbIndex::build(kb.clone());
    let op_bank = OperatorBank::build(&kb_index, pool, &cfg.fixed_base_spaces);
    let n_props = pool.prop_ids.len();
    let n_lits = 2 * n_props;

    let mut summary = ScreenSummary {
        input_triples: mined.queries.len(),
        ..Default::default()
    };

    // Stage 1: Operator transfer witness sweep (unary over all profiles, binary over named profiles).
    let mut alive: Vec<Vec<u16>> = mined.queries.clone();
    if cfg.run_operator_sweep && !alive.is_empty() && !op_bank.ops.is_empty() {
        let t0 = std::time::Instant::now();
        let before = alive.len();
        let outputs = sweep_operators(
            pool,
            &op_bank,
            Some(cfg.max_binary_named_pairs),
            &mut [&mut alive],
        );
        summary.op_sweep_removed = before - alive.len();
        eprintln!(
            "  [screen 1/4] op sweep ({outputs} unique outputs) removed {} ({} left) in {:.1}s",
            summary.op_sweep_removed,
            alive.len(),
            t0.elapsed().as_secs_f64()
        );
    }

    // Stage 2: Parallel in-process QueryEngine screening.
    if cfg.run_query_screen && !alive.is_empty() {
        let t0 = std::time::Instant::now();
        let engine = QueryEngine::from_kb(kb.clone());
        let budget = SearchBudget {
            max_construction_depth: cfg.query_depth,
            max_construction_nodes: cfg.query_max_nodes,
            max_candidates_per_var: cfg.query_max_candidates,
            max_prover_nodes: cfg.query_max_prover_nodes,
            timeout_ms: cfg.query_timeout_ms,
            max_witnesses: Some(1),
            include_partial: false,
        };
        let done = std::sync::atomic::AtomicUsize::new(0);
        let total = alive.len();
        let verdicts: Vec<(&'static str, bool)> = alive
            .par_iter()
            .map(|tri| {
                let res = query_triple_clean(&engine, &pool.prop_ids, tri, budget);
                let d = done.fetch_add(1, std::sync::atomic::Ordering::Relaxed) + 1;
                if d.is_multiple_of(10_000) || d == total {
                    let secs = t0.elapsed().as_secs_f64().max(0.001);
                    let rate = d as f64 / secs;
                    let eta = (total - d) as f64 / rate;
                    eprintln!(
                        "  [screen 2/4] query progress {d}/{total} ({secs:.1}s, {rate:.0} q/s, eta {eta:.0}s)"
                    );
                }
                res
            })
            .collect();
        let mut next_alive = Vec::with_capacity(alive.len());
        for (tri, (label, clean)) in alive.into_iter().zip(verdicts) {
            match label {
                "yes" => summary.query_yes += 1,
                "no" => summary.query_no += 1,
                "independent" => summary.query_independent += 1,
                "conditional" => summary.query_conditional += 1,
                "impact" => summary.query_impact_linked += 1,
                "incomplete" => summary.query_incomplete += 1,
                "error" => summary.query_error += 1,
                "clean" => summary.query_clean += 1,
                _ => {}
            }
            if clean {
                next_alive.push(tri);
            }
        }
        alive = next_alive;
        eprintln!(
            "  [screen 2/4] query screen done: {} clean in {:.1}s",
            alive.len(),
            t0.elapsed().as_secs_f64()
        );
    } else {
        summary.query_clean = alive.len();
    }

    // Stage 3: Exact SAT closure + deduplicate identical closures for Stage 4.
    let t3 = std::time::Instant::now();
    let closures: Vec<(LitBits, u64)> = alive
        .par_iter()
        .map_init(
            || solver_from_clauses(n_props, &pool.zfc_clauses),
            |sat, tri| {
                let cl = exact_closure(sat, n_props, tri).unwrap_or_else(|| {
                    let mut b = LitBits::new(n_lits);
                    for &l in tri {
                        b.set(l as usize);
                    }
                    b
                });
                let cond_bits = close_cond_bits(
                    &cl,
                    0,
                    &pool.cond_triggers,
                    pool.nontrivial_cond_idx,
                    pool.nonempty_cond_idx,
                );
                (cl, cond_bits)
            },
        )
        .collect();

    let mut rep_map: FxHashMap<(&[u64], u64), usize> = FxHashMap::default();
    let mut rep_of = vec![0usize; alive.len()];
    let mut reps: Vec<usize> = Vec::new();
    for (i, (cl, cb)) in closures.iter().enumerate() {
        let key = (cl.words.as_slice(), *cb);
        if let Some(&r) = rep_map.get(&key) {
            rep_of[i] = r;
        } else {
            let r = reps.len();
            rep_map.insert(key, r);
            reps.push(i);
            rep_of[i] = r;
        }
    }
    eprintln!(
        "  [screen 3/4] exact closures: {} triples -> {} unique reps in {:.1}s",
        alive.len(),
        reps.len(),
        t3.elapsed().as_secs_f64()
    );

    // Stage 4: Operator-image SAT contradiction screen grouped by operator program,
    // caching by projected input signature and reusing ONE SatSolver template per (program, cond_mask).
    let t4 = std::time::Instant::now();
    let mut programs: Vec<OpProgram> = Vec::new();
    for (oi, op) in op_bank.ops.iter().enumerate() {
        if op.arity == 1 {
            programs.push(OpProgram::Unary(oi));
        } else if op.arity == 2 {
            programs.push(OpProgram::BinarySelf(oi));
            for &bi in &op_bank.fixed_base_indices {
                programs.push(OpProgram::BinaryRightFixed(oi, bi));
                programs.push(OpProgram::BinaryLeftFixed(oi, bi));
            }
        }
    }

    let rep_hits: Vec<Vec<(usize, String, Vec<u16>)>> = programs
        .par_iter()
        .map(|prog| {
            let (oi, tag_name) = match *prog {
                OpProgram::Unary(oi) => (oi, op_bank.ops[oi].id.clone()),
                OpProgram::BinarySelf(oi) => (oi, format!("{}(x,x)", op_bank.ops[oi].id)),
                OpProgram::BinaryRightFixed(oi, bi) => (
                    oi,
                    format!("{}(x,{})", op_bank.ops[oi].id, pool.profiles[bi].id),
                ),
                OpProgram::BinaryLeftFixed(oi, bi) => (
                    oi,
                    format!("{}({},x)", op_bank.ops[oi].id, pool.profiles[bi].id),
                ),
            };
            let op = &op_bank.ops[oi];
            // Cache solvers by (arg1_cond_masked, arg2_cond_masked) and results by (input_proj, c1, c2).
            let mut solvers: FxHashMap<(u64, u64), SatSolver> = FxHashMap::default();
            let variable_role = match *prog {
                OpProgram::BinarySelf(_) => 0,
                OpProgram::BinaryLeftFixed(_, _) => 2,
                _ => 1,
            };
            type Signature = (Vec<u64>, u64, u64);
            let mut sig_cache: FxHashMap<Signature, Result<(), Vec<u16>>> = FxHashMap::default();
            let mut found = Vec::new();

            for (ri, &ti) in reps.iter().enumerate() {
                let (ref cl, cb) = closures[ti];
                let (c1, c2) = match *prog {
                    OpProgram::Unary(_) => (cb & op.cond_masks[1], 0),
                    OpProgram::BinarySelf(_) => (cb & op.cond_masks[1], cb & op.cond_masks[2]),
                    OpProgram::BinaryRightFixed(_, bi) => (
                        cb & op.cond_masks[1],
                        pool.profiles[bi].cond_bits & op.cond_masks[2],
                    ),
                    OpProgram::BinaryLeftFixed(_, bi) => (
                        pool.profiles[bi].cond_bits & op.cond_masks[1],
                        cb & op.cond_masks[2],
                    ),
                };
                let key = (op.project(cl, variable_role), c1, c2);
                let verdict = if let Some(cached) = sig_cache.get(&key) {
                    cached.clone()
                } else {
                    let sat = solvers.entry((c1, c2)).or_insert_with(|| match *prog {
                        OpProgram::BinarySelf(_) => op_bank.build_self_op_sat_template(op, c1, c2),
                        _ => op_bank.build_op_sat_template(op, c1, c2),
                    });
                    let res = match *prog {
                        OpProgram::Unary(_) | OpProgram::BinarySelf(_) => {
                            OperatorBank::check_image_sat_with_solver(sat, n_props, cl, None)
                        }
                        OpProgram::BinaryRightFixed(_, bi) => {
                            OperatorBank::check_image_sat_with_solver(
                                sat,
                                n_props,
                                cl,
                                Some(&pool.profiles[bi].bits),
                            )
                        }
                        OpProgram::BinaryLeftFixed(_, bi) => {
                            // Note: arg1 is fixed base, arg2 is x -> report full core if UNSAT.
                            let mut assump = Vec::new();
                            for lc in pool.profiles[bi].bits.iter_ones() {
                                assump.push(Lit::from_signed((lc >> 1) + n_props, (lc & 1) == 0));
                            }
                            for lc in cl.iter_ones() {
                                assump
                                    .push(Lit::from_signed((lc >> 1) + 2 * n_props, (lc & 1) == 0));
                            }
                            match sat.solve(&assump) {
                                SolveResult::Sat => Ok(()),
                                SolveResult::Unsat(core) => {
                                    let mut clits: Vec<u16> = core
                                        .into_iter()
                                        .filter(|l| l.var() >= 2 * n_props && l.var() < 3 * n_props)
                                        .map(|l| {
                                            crate::bitset::lit_code(
                                                l.var() - 2 * n_props,
                                                l.is_pos(),
                                            )
                                        })
                                        .collect();
                                    clits.sort_unstable();
                                    clits.dedup();
                                    Err(clits)
                                }
                            }
                        }
                    };
                    sig_cache.insert(key, res.clone());
                    res
                };
                if let Err(core) = verdict {
                    found.push((ri, tag_name.clone(), core));
                }
            }
            found
        })
        .collect();

    let mut rep_contras: Vec<Vec<(String, Vec<u16>)>> = vec![Vec::new(); reps.len()];
    for fv in rep_hits {
        for (ri, tag, core) in fv {
            rep_contras[ri].push((tag, core));
        }
    }
    eprintln!(
        "  [screen 4/4] operator-image SAT screen done ({} programs) in {:.1}s",
        programs.len(),
        t4.elapsed().as_secs_f64()
    );

    // Stage 5: Compatibility, 1-miss / 2-miss named counts, and narrow near-witnesses.
    let t5 = std::time::Instant::now();
    let cols = ProfileColumns::from_bitsets(n_lits, pool.profiles.iter().map(|p| &p.bits));
    let all_profiles = &pool.profiles;
    let triples: Vec<ScreenedTriple> = alive
        .into_par_iter()
        .zip(closures.into_par_iter())
        .enumerate()
        .map_init(
            || solver_from_clauses(n_props, &pool.zfc_clauses),
            |sat, (idx, (tri, (cl, cond_bits)))| {
                let ri = rep_of[idx];
                let op_contra_op = rep_contras[ri].first().map(|(tag, _)| tag.clone());

                let has_explicit = cols.has_explicit_compat(&tri);
                let mut max_compat_cov: i16 = -1;
                let mut max_compat_named_cov: i16 = -1;
                if has_explicit {
                    for prof in all_profiles {
                        if (max_compat_cov >= 0) && (max_compat_named_cov >= 0) {
                            break;
                        }
                        if prof.bits.contradicts_slice(&tri) {
                            continue;
                        }
                        if max_compat_cov >= 0 && !prof.is_named {
                            continue;
                        }
                        if check_profile_joint_sat(sat, &prof.bits, &tri) {
                            if max_compat_cov < 0 {
                                max_compat_cov = prof.coverage as i16;
                            }
                            if prof.is_named && max_compat_named_cov < 0 {
                                max_compat_named_cov = prof.coverage as i16;
                            }
                        }
                    }
                }

                let mut broad_near: Vec<u32> = Vec::new();
                let mut narrow_near: Vec<u32> = Vec::new();
                let mut compat_named_1miss = 0u32;
                let mut compat_any_1miss = 0u32;
                let mut seen_sub1: FxHashSet<u32> = FxHashSet::default();
                let mut min_subset_witnesses = u32::MAX;
                let k = tri.len();
                let mut sub = Vec::with_capacity(k);
                for drop_i in 0..k {
                    sub.clear();
                    for (j, &l) in tri.iter().enumerate() {
                        if j != drop_i {
                            sub.push(l);
                        }
                    }
                    let missing = tri[drop_i];
                    let miss_neg = lit_neg(missing) as usize;
                    let matches = cols.matching_indices(&sub);
                    let mlen = matches.len() as u32;
                    if mlen < min_subset_witnesses {
                        min_subset_witnesses = mlen;
                    }
                    for pi in matches {
                        if !seen_sub1.insert(pi) {
                            continue;
                        }
                        broad_near.push(pi);
                        if has_explicit {
                            let prof = &all_profiles[pi as usize];
                            if !prof.bits.has(miss_neg) {
                                narrow_near.push(pi);
                                if check_profile_joint_sat(sat, &prof.bits, &tri) {
                                    compat_any_1miss += 1;
                                    if prof.is_named {
                                        compat_named_1miss += 1;
                                    }
                                }
                            }
                        }
                    }
                }
                if min_subset_witnesses == u32::MAX {
                    min_subset_witnesses = 0;
                }
                let near_witness_count = broad_near.len() as u32;
                if narrow_near.is_empty() {
                    narrow_near = broad_near;
                }
                narrow_near.sort_unstable();

                let mut compat_named_2miss = 0u32;
                if has_explicit && k >= 2 {
                    let mut seen_sub2: FxHashSet<u32> = FxHashSet::default();
                    for d1 in 0..k {
                        for d2 in (d1 + 1)..k {
                            sub.clear();
                            for (j, &l) in tri.iter().enumerate() {
                                if j != d1 && j != d2 {
                                    sub.push(l);
                                }
                            }
                            if sub.is_empty() {
                                continue;
                            }
                            for pi in cols.matching_indices(&sub) {
                                if !seen_sub2.insert(pi) || seen_sub1.contains(&pi) {
                                    continue;
                                }
                                let prof = &all_profiles[pi as usize];
                                if prof.is_named
                                    && !prof.bits.contradicts_slice(&tri)
                                    && check_profile_joint_sat(sat, &prof.bits, &tri)
                                {
                                    compat_named_2miss += 1;
                                }
                            }
                        }
                    }
                }

                ScreenedTriple {
                    lits: tri,
                    closure: cl,
                    cond_bits,
                    op_contradiction: op_contra_op.is_some(),
                    op_contradiction_op: op_contra_op,
                    max_compat_cov,
                    max_compat_named_cov,
                    compat_named_1miss,
                    compat_any_1miss,
                    compat_named_2miss,
                    near_witness_count,
                    min_subset_witnesses,
                    narrow_near,
                }
            },
        )
        .collect();
    eprintln!(
        "  [screen 5] near-witness/coverage profiling done in {:.1}s",
        t5.elapsed().as_secs_f64()
    );

    let mut opp_map: FxHashMap<(String, Vec<u16>), (usize, Vec<String>)> = FxHashMap::default();
    for (idx, item) in triples.iter().enumerate() {
        if item.op_contradiction {
            summary.op_contradictions += 1;
        }
        if item.max_compat_named_cov < 0 {
            summary.zero_compat_named += 1;
        }
        if item.max_compat_cov < 0 {
            summary.zero_compat_any += 1;
        }
        if item.compat_named_1miss == 0 {
            summary.one_miss_named_zero += 1;
        }
        let qstr = format_query(&pool.prop_ids, &item.lits);
        for (op_id, core) in &rep_contras[rep_of[idx]] {
            let entry = opp_map
                .entry((op_id.clone(), core.clone()))
                .or_insert_with(|| (0, Vec::new()));
            entry.0 += 1;
            if entry.1.len() < 5 {
                entry.1.push(qstr.clone());
            }
        }
    }

    let mut theorem_opportunities: Vec<TheoremOpportunity> = opp_map
        .into_iter()
        .map(
            |((op_id, core), (count, sample_triples))| TheoremOpportunity {
                op_id,
                core_lits: core
                    .into_iter()
                    .map(|l| format_lit(&pool.prop_ids, l))
                    .collect(),
                count,
                sample_triples,
            },
        )
        .collect();
    theorem_opportunities.sort_by(|a, b| b.count.cmp(&a.count).then_with(|| a.op_id.cmp(&b.op_id)));
    summary.distinct_theorem_opportunities = theorem_opportunities.len();
    summary.surviving_triples = triples.len();

    ScreenedReserve {
        kb_fingerprint: pool.kb_fingerprint.clone(),
        pool_digest: pool.digest(),
        zero_shadow: pool.zero_shadow && mined.zero_shadow && pool.kb_fingerprint == kb.fingerprint,
        prop_ids: pool.prop_ids.clone(),
        summary,
        triples,
        theorem_opportunities,
    }
}

/// Merge multiple `ScreenedReserve`s built against the same KB, pool, and shadow mode.
/// Deduplicates queries by sorted literal slice and recomputes surviving summary counts.
pub fn merge_reserves(reserves: &[ScreenedReserve]) -> Result<ScreenedReserve, String> {
    let first = reserves
        .first()
        .ok_or_else(|| "merge_reserves requires at least one reserve".to_string())?;
    let kb_fingerprint = first.kb_fingerprint.clone();
    let zero_shadow = first.zero_shadow;
    let prop_ids = first.prop_ids.clone();

    let mut summary = ScreenSummary::default();
    let mut triples: Vec<ScreenedTriple> = Vec::new();
    let mut seen: FxHashMap<Vec<u16>, usize> = FxHashMap::default();
    let mut opps: FxHashMap<(String, Vec<String>), (usize, Vec<String>)> = FxHashMap::default();

    for (idx, r) in reserves.iter().enumerate() {
        if r.kb_fingerprint != kb_fingerprint {
            return Err(format!(
                "reserve {idx} kb_fingerprint mismatch: {} != {kb_fingerprint}",
                r.kb_fingerprint
            ));
        }
        if r.pool_digest != first.pool_digest {
            return Err(format!("reserve {idx} pool digest mismatch"));
        }
        if r.zero_shadow != zero_shadow {
            return Err(format!(
                "reserve {idx} zero_shadow mismatch: {} != {zero_shadow}",
                r.zero_shadow
            ));
        }
        if r.prop_ids != prop_ids {
            return Err(format!(
                "reserve {idx} prop_ids mismatch (len {} != {})",
                r.prop_ids.len(),
                prop_ids.len()
            ));
        }
        summary.input_triples += r.summary.input_triples;
        summary.op_sweep_removed += r.summary.op_sweep_removed;
        summary.query_yes += r.summary.query_yes;
        summary.query_no += r.summary.query_no;
        summary.query_independent += r.summary.query_independent;
        summary.query_conditional += r.summary.query_conditional;
        summary.query_impact_linked += r.summary.query_impact_linked;
        summary.query_incomplete += r.summary.query_incomplete;
        summary.query_error += r.summary.query_error;
        summary.query_clean += r.summary.query_clean;

        for t in &r.triples {
            let mut key = t.lits.clone();
            key.sort_unstable();
            if let Some(&pos) = seen.get(&key) {
                if !triples[pos].op_contradiction && t.op_contradiction {
                    triples[pos] = t.clone();
                }
            } else {
                let pos = triples.len();
                seen.insert(key, pos);
                let mut tc = t.clone();
                tc.lits.sort_unstable();
                triples.push(tc);
            }
        }

        for opp in &r.theorem_opportunities {
            let key = (opp.op_id.clone(), opp.core_lits.clone());
            let entry = opps.entry(key).or_insert_with(|| (0, Vec::new()));
            entry.0 += opp.count;
            for s in &opp.sample_triples {
                if entry.1.len() < 8 && !entry.1.contains(s) {
                    entry.1.push(s.clone());
                }
            }
        }
    }

    summary.op_contradictions = triples.iter().filter(|t| t.op_contradiction).count();
    summary.zero_compat_named = triples
        .iter()
        .filter(|t| t.max_compat_named_cov < 0)
        .count();
    summary.zero_compat_any = triples.iter().filter(|t| t.max_compat_cov < 0).count();
    summary.one_miss_named_zero = triples.iter().filter(|t| t.compat_named_1miss == 0).count();
    summary.surviving_triples = triples.len();

    let mut theorem_opportunities: Vec<TheoremOpportunity> = opps
        .into_iter()
        .map(
            |((op_id, core_lits), (count, sample_triples))| TheoremOpportunity {
                op_id,
                core_lits,
                count,
                sample_triples,
            },
        )
        .collect();
    theorem_opportunities.sort_by(|a, b| {
        b.count
            .cmp(&a.count)
            .then_with(|| a.op_id.cmp(&b.op_id))
            .then_with(|| a.core_lits.cmp(&b.core_lits))
    });
    summary.distinct_theorem_opportunities = theorem_opportunities.len();

    Ok(ScreenedReserve {
        kb_fingerprint,
        pool_digest: first.pool_digest.clone(),
        zero_shadow,
        prop_ids,
        summary,
        triples,
        theorem_opportunities,
    })
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::bitset::lit_code;
    use crate::pool::build_pool;
    use tbe_query_core::kb::{
        ImplicationDef, KnowledgeBase, OperatorDef, PropForms, PropertyDef, SpaceDef,
        TransferClause, TransferDef, TransferLit, KB_VERSION,
    };

    #[test]
    fn conditional_match_excludes_an_otherwise_unknown_query() {
        // Witness collection and the axiom sweep are separate searches.
        let mut row = serde_json::json!({
            "status": "unknown", "canonical_query": "exists(x, a(x) & b(x))",
            "base_axioms": [], "conditional": [], "note": "",
            "impact": {"if_yes": [], "if_no": []}
        });
        let verdict = |row| is_clean_unknown(&serde_json::from_value(row).unwrap());
        assert_eq!(verdict(row.clone()), ("clean", true));
        row["conditional_matches"] = serde_json::json!([{
            "assignments": [["x", "s"]], "axioms": ["ch"]
        }]);
        assert_eq!(verdict(row), ("conditional", false));
    }

    fn quotient_test_kb() -> KnowledgeBase {
        let props: Vec<PropertyDef> = ["a", "b", "c", "d"]
            .into_iter()
            .map(|id| PropertyDef {
                id: id.into(),
                name: id.into(),
                aliases: vec![],
                role: "main".into(),
                lean: None,
                is_class: false,
                lean_invariant: None,
                lean_modules: vec![],
                forms: PropForms::default(),
            })
            .collect();
        let make_space = |id: &str, pos: &[usize], neg: &[usize]| SpaceDef {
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
        };
        KnowledgeBase {
            version: KB_VERSION,
            fingerprint: "op-contra-test".into(),
            properties: props,
            conditions: vec![],
            axioms: vec![],
            axiom_implications: vec![],
            consistency_regimes: vec![],
            operators: vec![OperatorDef {
                id: "quot".into(),
                name: "quot".into(),
                arity: 1,
                stub: false,
                lean: Some("id".into()),
                lean_modules: vec![],
                notation: None,
                phrase: None,
            }],
            families: vec![],
            spaces: vec![
                make_space("s0", &[0, 1], &[]),
                make_space("s1", &[0, 2], &[]),
                make_space("s2", &[1, 2], &[]),
            ],
            implications: vec![ImplicationDef {
                id: "imp0".into(),
                name: "c -> ~d".into(),
                axioms: vec![],
                conditions: vec![],
                hypotheses: vec![("c".into(), true)],
                conclusion: Some(("d".into(), false)),
                lean: None,
                lean_proof: None,
                lean_expr: None,
                lean_modules: vec![],
                is_induced: false,
            }],
            transfers: vec![
                TransferDef {
                    exchange: None,
                    id: "t1".into(),
                    name: "a -> quot c".into(),
                    operator: "quot".into(),
                    axioms: vec![],
                    rule: None,
                    rule_property: None,
                    conditions: vec![],
                    clauses: vec![TransferClause {
                        literals: vec![
                            TransferLit {
                                role: "arg1".into(),
                                property: "a".into(),
                                positive: false,
                            },
                            TransferLit {
                                role: "result".into(),
                                property: "c".into(),
                                positive: true,
                            },
                        ],
                        conditions: vec![],
                        lean: None,
                    }],
                    lean: None,
                    lean_proof: None,
                    lean_expr: None,
                    forward_lean_expr: None,
                    lean_modules: vec![],
                    hypothetical: false,
                },
                TransferDef {
                    exchange: None,
                    id: "t2".into(),
                    name: "b -> quot d".into(),
                    operator: "quot".into(),
                    axioms: vec![],
                    rule: None,
                    rule_property: None,
                    conditions: vec![],
                    clauses: vec![TransferClause {
                        literals: vec![
                            TransferLit {
                                role: "arg1".into(),
                                property: "b".into(),
                                positive: false,
                            },
                            TransferLit {
                                role: "result".into(),
                                property: "d".into(),
                                positive: true,
                            },
                        ],
                        conditions: vec![],
                        lean: None,
                    }],
                    lean: None,
                    lean_proof: None,
                    lean_expr: None,
                    forward_lean_expr: None,
                    lean_modules: vec![],
                    hypothetical: false,
                },
            ],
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
        }
    }

    #[test]
    fn deduplicated_space_remains_available_as_a_fixed_argument() {
        let mut kb = quotient_test_kb();
        let mut alias = kb.spaces[0].clone();
        alias.id = "another-name".into();
        alias.name = "Another name".into();
        kb.spaces.push(alias);
        let pool = build_pool(&kb, None, None, false).unwrap();
        assert_eq!(pool.profiles.len(), 3);
        let bases = ["another-name".into(), "s0".into()];
        let bank = OperatorBank::build(&KbIndex::build(kb), &pool, &bases);
        assert_eq!(bank.fixed_base_indices.len(), 1);
        assert_eq!(pool.profiles[bank.fixed_base_indices[0]].id, "s0");
    }

    #[test]
    fn detects_operator_image_contradiction_and_clusters_core() {
        let kb = quotient_test_kb();
        let pool = build_pool(&kb, None, None, false).unwrap();
        let mut by_arity = std::collections::BTreeMap::new();
        by_arity.insert(
            3,
            crate::mine::ArityStats {
                raw_minimal: 1,
                passed_zero_compat: 1,
                sat: 1,
                after_excl: 1,
            },
        );
        let mined = MinedGaps {
            kb_fingerprint: pool.kb_fingerprint.clone(),
            pool_digest: pool.digest(),
            zero_shadow: true,
            n_props: 4,
            n_profiles: pool.profiles.len(),
            by_arity,
            queries: vec![vec![
                lit_code(0, true),
                lit_code(1, true),
                lit_code(2, true),
            ]],
        };
        let cfg = ScreenConfig {
            run_operator_sweep: false,
            run_query_screen: false,
            ..Default::default()
        };
        let res = screen_triples(&kb, &pool, &mined, &cfg);
        assert_eq!(res.summary.op_contradictions, 1);
        assert_eq!(res.theorem_opportunities.len(), 1);
        assert_eq!(res.theorem_opportunities[0].op_id, "quot");
        assert_eq!(res.theorem_opportunities[0].core_lits, vec!["a", "b"]);
    }

    #[test]
    fn grouped_graph_images_keep_both_input_roles_and_conditions() {
        let mut kb = quotient_test_kb();
        kb.implications.clear();
        kb.operators[0].arity = 2;
        // a in the first position forces c, b in the second forces d.
        kb.transfers[1].clauses[0].literals[0].role = "arg2".into();
        let pool = build_pool(&kb, None, None, false).unwrap();
        let mined = MinedGaps {
            kb_fingerprint: pool.kb_fingerprint.clone(),
            pool_digest: pool.digest(),
            zero_shadow: true,
            n_props: 4,
            n_profiles: pool.profiles.len(),
            by_arity: Default::default(),
            queries: vec![
                vec![0, 4],
                vec![0, 5],
                vec![2, 4],
                vec![4, 6],
                vec![1, 2],
                vec![1, 4],
                vec![0, 2],
            ],
        };
        let cfg = ScreenConfig {
            run_operator_sweep: false,
            run_query_screen: false,
            ..Default::default()
        };
        let reserve = screen_triples(&kb, &pool, &mined, &cfg);
        let edges =
            |fixed: &[String]| crate::dag::build_dag(&kb, &pool, &reserve, fixed).direct_edge_count;
        // Only a AND b reaches c AND d on the diagonal. Fixing s1 (a,c)
        // or s2 (b,c) gives the two additional b or a questions respectively.
        assert_eq!(edges(&[]), 1);
        assert_eq!(edges(&["s1".into()]), 3);
        assert_eq!(edges(&["s2".into()]), 3);
        assert_eq!(edges(&["s1".into(), "s2".into()]), 5);

        // The two a questions agree on every input property read by the
        // operator. Only one has the added guard, triggered here by c.
        kb.conditions.push(tbe_query_core::kb::ConditionDef {
            id: "nonempty".into(),
            lean: "Nonempty".into(),
            is_class: false,
            forms: PropForms::default(),
            implied_by: vec![("c".into(), true)],
            implied_by_proof: None,
            lean_modules: vec![],
        });
        kb.transfers[0]
            .conditions
            .push(("arg1".into(), "nonempty".into()));
        let pool = build_pool(&kb, None, None, false).unwrap();
        let mined = MinedGaps {
            pool_digest: pool.digest(),
            ..mined
        };
        let reserve = screen_triples(&kb, &pool, &mined, &cfg);
        let graph = crate::dag::build_dag(&kb, &pool, &reserve, &["s2".into()]);
        assert_eq!(graph.direct_edge_count, 1);
    }

    #[test]
    fn operator_cache_distinguishes_unknown_from_negated_and_preserved_conditions() {
        let mut kb = quotient_test_kb();
        // quot(a) implies c, quot(b) implies d, and c implies not d.
        // Guard the first rule by nonemptiness of the result, inherited
        // from a nontrivial argument. Neither condition occurs on an input.
        for id in ["nonempty", "nontrivial"] {
            kb.conditions.push(tbe_query_core::kb::ConditionDef {
                id: id.into(),
                lean: id.into(),
                is_class: false,
                forms: PropForms::default(),
                implied_by: if id == "nontrivial" {
                    vec![("a".into(), true)]
                } else {
                    vec![]
                },
                implied_by_proof: None,
                lean_modules: vec![],
            });
        }
        kb.transfers[0]
            .conditions
            .push(("result".into(), "nonempty".into()));
        let mut pool = build_pool(&kb, None, None, false).unwrap();
        pool.op_cond_transfers.push(("quot".into(), 1, 1));
        let cfg = ScreenConfig {
            run_operator_sweep: false,
            run_query_screen: false,
            ..Default::default()
        };
        let mut mined = MinedGaps {
            kb_fingerprint: pool.kb_fingerprint.clone(),
            pool_digest: pool.digest(),
            zero_shadow: true,
            n_props: 4,
            n_profiles: pool.profiles.len(),
            by_arity: Default::default(),
            queries: vec![vec![0, 2, 4], vec![0, 4], vec![0, 3, 4]],
        };
        // Only +a, +b, +c forces a contradiction. A cached result for b
        // unknown must not be used for +b (or vice versa).
        for _ in 0..2 {
            let res = screen_triples(&kb, &pool, &mined, &cfg);
            assert_eq!(res.summary.op_contradictions, 1);
            for t in &res.triples {
                assert_eq!(t.op_contradiction, t.lits.contains(&2));
            }
            mined.queries.reverse();
        }
    }

    #[test]
    fn sweep_keeps_arguments_separate_and_reuses_output_columns() {
        let mut kb = quotient_test_kb();
        // Only s1 has a and only s2 has b. The result has c from
        // its first argument and d from its second.
        kb.spaces.remove(0);
        kb.implications.clear();
        kb.operators[0].arity = 2;
        kb.transfers[1].clauses[0].literals[0].role = "arg2".into();
        let pool = build_pool(&kb, None, None, false).unwrap();
        let bank = OperatorBank::build(&KbIndex::build(kb), &pool, &[]);
        let images = operator_columns(&pool, &bank, None);
        assert_eq!(images.n_profiles, 4);
        let mut batch = vec![vec![0, 2], vec![4, 6], vec![4, 7]];
        let mut second = vec![vec![4, 6]];
        let n = sweep_operators(&pool, &bank, None, &mut [&mut batch, &mut second]);
        assert_eq!(n, images.n_profiles);
        assert_eq!(batch, vec![vec![0, 2], vec![4, 7]]);
        assert!(second.is_empty());
        for limit in [1, 2, 3, OUTPUT_BLOCK] {
            let mut a = vec![vec![0, 2], vec![4, 6], vec![4, 7]];
            let mut b = vec![vec![4, 6]];
            let count = stream_with_limit(&pool, &bank, &mut [&mut a, &mut b], limit);
            assert!(count >= n);
            assert_eq!(a, batch);
            assert_eq!(b, second);
        }
    }

    #[test]
    fn streaming_repeated_unary_images_changes_only_the_count() {
        let mut kb = quotient_test_kb();
        kb.implications.clear();
        let pool = build_pool(&kb, None, None, false).unwrap();
        let mut bank = OperatorBank::build(&KbIndex::build(kb), &pool, &[]);
        // Generate the same images again, even across parallel groups.
        bank.ops = vec![bank.ops[0].clone(); 11];
        let mut full = vec![vec![0, 2], vec![4, 6], vec![4, 7]];
        let mut streamed = full.clone();
        let unique = sweep_operators(&pool, &bank, None, &mut [&mut full]);
        let total = stream_with_limit(&pool, &bank, &mut [&mut streamed], 1);
        assert_eq!(total, 11 * unique);
        assert_eq!(full, vec![vec![0, 2], vec![4, 7]]);
        assert_eq!(streamed, full);
    }

    #[test]
    fn sweep_reuses_full_and_partial_blocks_without_reordering_survivors() {
        let mut first = LitBits::new(8);
        first.set(0);
        first.set(2);
        let mut last = LitBits::new(8);
        last.set(4);
        last.set(6);
        let mut rows = vec![&first; OUTPUT_BLOCK];
        rows.push(&last);
        let mut a = vec![vec![2, 4], vec![0, 2], vec![0, 6], vec![4, 6]];
        let mut b = vec![vec![4, 6], vec![0, 2], vec![0, 4]];
        let mut full = a.clone();
        filter_witnessed(&mut full, &ProfileColumns::from_filtered_bitsets(8, &rows));
        filter_output_blocks(8, rows.into_iter(), &mut [&mut a, &mut b]);
        assert_eq!(a, full);
        assert_eq!(a, vec![vec![2, 4], vec![0, 6]]);
        assert_eq!(b, vec![vec![0, 4]]);
    }

    #[test]
    fn merge_reserves_dedups_and_merges_opps() {
        let mk_triple = |lits: Vec<u16>, op_contra: bool, max_cov: i16| ScreenedTriple {
            lits,
            closure: LitBits::new(4),
            cond_bits: 0,
            op_contradiction: op_contra,
            op_contradiction_op: op_contra.then(|| "op".into()),
            max_compat_cov: max_cov,
            max_compat_named_cov: max_cov,
            compat_named_1miss: 0,
            compat_any_1miss: 0,
            compat_named_2miss: 0,
            near_witness_count: 0,
            min_subset_witnesses: 0,
            narrow_near: vec![],
        };
        let r1 = ScreenedReserve {
            kb_fingerprint: "fp".into(),
            pool_digest: "test-pool".into(),
            zero_shadow: true,
            prop_ids: vec!["a".into(), "b".into()],
            summary: ScreenSummary::default(),
            triples: vec![
                mk_triple(vec![2, 0], false, -1),
                mk_triple(vec![0, 1], false, 5),
            ],
            theorem_opportunities: vec![TheoremOpportunity {
                op_id: "op".into(),
                core_lits: vec!["a".into()],
                count: 2,
                sample_triples: vec!["t1".into()],
            }],
        };
        let r2 = ScreenedReserve {
            kb_fingerprint: "fp".into(),
            pool_digest: "test-pool".into(),
            zero_shadow: true,
            prop_ids: vec!["a".into(), "b".into()],
            summary: ScreenSummary::default(),
            triples: vec![
                mk_triple(vec![0, 2], true, -1),
                mk_triple(vec![2, 3], false, -1),
            ],
            theorem_opportunities: vec![TheoremOpportunity {
                op_id: "op".into(),
                core_lits: vec!["a".into()],
                count: 3,
                sample_triples: vec!["t1".into(), "t2".into()],
            }],
        };
        let merged = merge_reserves(&[r1, r2]).unwrap();
        assert_eq!(merged.summary.surviving_triples, 3);
        assert_eq!(merged.summary.op_contradictions, 1);
        assert_eq!(merged.summary.zero_compat_named, 2);
        assert_eq!(merged.summary.one_miss_named_zero, 3);
        assert_eq!(merged.theorem_opportunities.len(), 1);
        assert_eq!(merged.theorem_opportunities[0].count, 5);
        assert_eq!(
            merged.theorem_opportunities[0].sample_triples,
            vec!["t1", "t2"]
        );
        let mut r_bad = merged.clone();
        r_bad.pool_digest = "another-pool".into();
        assert!(merge_reserves(&[merged.clone(), r_bad]).is_err());
        let mut r_bad = merged.clone();
        r_bad.zero_shadow = false;
        assert!(merge_reserves(&[merged, r_bad]).is_err());
    }
}
