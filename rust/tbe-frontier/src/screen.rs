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
    "unit-interval",
    "plane",
    "circle",
    "sphere",
    "torus",
    "cantor-set",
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
    pub lits: [u16; 3],
    pub closure: LitBits,
    pub cond_bits: u64,
    pub op_contradiction: bool,
    pub op_contradiction_op: Option<String>,
    /// Max coverage of any jointly SAT-compatible pool profile (`-1` if none).
    pub max_compat_cov: i16,
    /// Max coverage of any jointly SAT-compatible named profile (`-1` if none).
    pub max_compat_named_cov: i16,
    /// Count of named profiles matching 2/3 literals, not contradicting the 3rd, and jointly SAT-compatible.
    pub compat_named_1miss: u32,
    /// Count of all pool profiles (named or derived) matching 2/3 literals, not contradicting the 3rd, and jointly SAT-compatible.
    #[serde(default)]
    pub compat_any_1miss: u32,
    /// Count of named profiles matching 1/3 literals, not contradicting the other 2, and jointly SAT-compatible.
    pub compat_named_2miss: u32,
    /// Indices into `pool.profiles` for narrow near-witnesses (2/3 match & non-contradicting; fallback to all 2/3).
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
}

pub fn format_lit(prop_ids: &[String], lit: u16) -> String {
    let p = &prop_ids[(lit >> 1) as usize];
    if (lit & 1) == 0 {
        p.clone()
    } else {
        format!("~{p}")
    }
}

pub fn format_query(prop_ids: &[String], tri: [u16; 3]) -> String {
    format!(
        "exists(x, {}(x) & {}(x) & {}(x))",
        format_lit(prop_ids, tri[0]),
        format_lit(prop_ids, tri[1]),
        format_lit(prop_ids, tri[2]),
    )
}

/// True iff `QueryResult` is a completely clean, unlinked, unconditional `Unknown`.
pub fn is_clean_unknown(res: &QueryResult) -> (&'static str, bool) {
    match res {
        QueryResult::Yes { .. } => ("yes", false),
        QueryResult::No { .. } => ("no", false),
        QueryResult::Independent { .. } => ("independent", false),
        QueryResult::Unknown {
            conditional,
            conditional_incomplete,
            matches_incomplete,
            impact,
            ..
        } => {
            if *conditional_incomplete || *matches_incomplete || impact.incomplete {
                ("incomplete", false)
            } else if !conditional.is_empty() {
                ("conditional", false)
            } else if !impact.if_yes.is_empty() || !impact.if_no.is_empty() {
                ("impact", false)
            } else {
                ("clean", true)
            }
        }
    }
}

/// Check one triple with a `QueryEngine` at the given budget.
pub fn query_triple_clean(
    engine: &QueryEngine,
    prop_ids: &[String],
    tri: [u16; 3],
    budget: SearchBudget,
) -> (&'static str, bool) {
    let q = format_query(prop_ids, tri);
    match engine.run(&q, budget, true) {
        Ok(res) => is_clean_unknown(&res),
        Err(_) => ("error", false),
    }
}

fn check_profile_joint_sat(sat: &mut SatSolver, prof: &LitBits, tri: [u16; 3]) -> bool {
    let mut assump: Vec<Lit> = Vec::with_capacity(prof.count_ones() as usize + 3);
    for l in prof.iter_ones() {
        assump.push(Lit(l as u32));
    }
    for &l in &tri {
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
        input_triples: mined.triples.len(),
        ..Default::default()
    };

    // Stage 1: Operator transfer witness sweep (unary over all profiles, binary over named profiles).
    let mut alive: Vec<[u16; 3]> = mined.triples.clone();
    if cfg.run_operator_sweep && !alive.is_empty() && !op_bank.ops.is_empty() {
        let t0 = std::time::Instant::now();
        let mut freqs = vec![0usize; n_lits];
        for t in &alive {
            for &l in t {
                freqs[l as usize] += 1;
            }
        }
        let tidx = OperatorBank::index_triples(n_lits, &alive, &freqs);
        let named_indices: Vec<usize> = pool
            .profiles
            .iter()
            .enumerate()
            .filter_map(|(i, p)| p.is_named.then_some(i))
            .collect();

        // Unary sweep over all profiles (deduped by input signature, zero-alloc scratch).
        let unary_outputs: Vec<FxHashSet<LitBits>> = op_bank
            .ops
            .iter()
            .filter(|op| op.arity == 1)
            .collect::<Vec<_>>()
            .into_par_iter()
            .map_init(
                || op_bank.new_scratch(),
                |scratch, op| {
                    let mut seen_in: FxHashSet<(Vec<u16>, u64)> = FxHashSet::default();
                    let mut outs: FxHashSet<LitBits> = FxHashSet::default();
                    for prof in &pool.profiles {
                        let proj: Vec<u16> = op
                            .input_lits
                            .iter()
                            .copied()
                            .filter(|&l| prof.bits.has(l as usize))
                            .collect();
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

        // Binary sweep over ordered pairs of highest-coverage distinct projections (parallelized across reps1).
        let per_side_cap = ((cfg.max_binary_named_pairs as f64).sqrt() as usize).max(64);
        let mut all_outputs: FxHashSet<LitBits> = FxHashSet::default();
        for s in unary_outputs {
            all_outputs.extend(s);
        }
        for op in op_bank.ops.iter().filter(|op| op.arity == 2) {
            let mut sigs1: FxHashSet<(Vec<u16>, u64)> = FxHashSet::default();
            let mut reps1: Vec<usize> = Vec::new();
            let mut sigs2: FxHashSet<(Vec<u16>, u64)> = FxHashSet::default();
            let mut reps2: Vec<usize> = Vec::new();
            for &pi in &named_indices {
                let prof = &pool.profiles[pi];
                let proj: Vec<u16> = op
                    .input_lits
                    .iter()
                    .copied()
                    .filter(|&l| prof.bits.has(l as usize))
                    .collect();
                if reps1.len() < per_side_cap && sigs1.insert((proj.clone(), prof.cond_bits & op.cond_masks[1])) {
                    reps1.push(pi);
                }
                if reps2.len() < per_side_cap && sigs2.insert((proj, prof.cond_bits & op.cond_masks[2])) {
                    reps2.push(pi);
                }
                if reps1.len() >= per_side_cap && reps2.len() >= per_side_cap {
                    break;
                }
            }
            let partial_outs: Vec<FxHashSet<LitBits>> = reps1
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
            for s in partial_outs {
                all_outputs.extend(s);
            }
        }
        let n_unique_outs = all_outputs.len();
        let out_vec: Vec<LitBits> = all_outputs.into_iter().collect();
        let hit_chunks: Vec<Vec<u32>> = out_vec
            .par_chunks(1024)
            .map(|chunk| {
                let mut hits = Vec::new();
                for out in chunk {
                    tidx.lookup(out, &mut hits);
                }
                hits.sort_unstable();
                hits.dedup();
                hits
            })
            .collect();

        let mut killed = vec![false; alive.len()];
        for hv in hit_chunks {
            for idx in hv {
                killed[idx as usize] = true;
            }
        }
        let before = alive.len();
        alive = alive
            .into_iter()
            .enumerate()
            .filter_map(|(i, t)| (!killed[i]).then_some(t))
            .collect();
        summary.op_sweep_removed = before - alive.len();
        eprintln!(
            "  [screen 1/4] op sweep ({n_unique_outs} unique outputs) removed {} ({} left) in {:.1}s",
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
            .map(|&tri| {
                let res = query_triple_clean(&engine, &pool.prop_ids, tri, budget);
                let d = done.fetch_add(1, std::sync::atomic::Ordering::Relaxed) + 1;
                if d % 10_000 == 0 || d == total {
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
            |sat, &tri| {
                let cl = exact_closure(sat, n_props, &tri).unwrap_or_else(|| {
                    let mut b = LitBits::new(n_lits);
                    for &l in &tri {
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
            let mut sig_cache: FxHashMap<(Vec<u16>, u64, u64), Result<(), Vec<u16>>> =
                FxHashMap::default();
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
                let proj: Vec<u16> = op
                    .input_lits
                    .iter()
                    .copied()
                    .filter(|&l| cl.has(l as usize))
                    .collect();
                let key = (proj, c1, c2);
                let verdict = if let Some(cached) = sig_cache.get(&key) {
                    cached.clone()
                } else {
                    let sat = solvers
                        .entry((c1, c2))
                        .or_insert_with(|| op_bank.build_op_sat_template(op, c1, c2));
                    let res = match *prog {
                        OpProgram::Unary(_) => {
                            OperatorBank::check_image_sat_with_solver(sat, n_props, cl, None)
                        }
                        OpProgram::BinarySelf(_) => {
                            OperatorBank::check_image_sat_with_solver(sat, n_props, cl, Some(cl))
                        }
                        OpProgram::BinaryRightFixed(_, bi) => OperatorBank::check_image_sat_with_solver(
                            sat,
                            n_props,
                            cl,
                            Some(&pool.profiles[bi].bits),
                        ),
                        OpProgram::BinaryLeftFixed(_, bi) => {
                            // Note: arg1 is fixed base, arg2 is x -> report full core if UNSAT.
                            let mut assump = Vec::new();
                            for lc in pool.profiles[bi].bits.iter_ones() {
                                assump.push(Lit::from_signed((lc >> 1) + n_props, (lc & 1) == 0));
                            }
                            for lc in cl.iter_ones() {
                                assump.push(Lit::from_signed((lc >> 1) + 2 * n_props, (lc & 1) == 0));
                            }
                            match sat.solve(&assump) {
                                SolveResult::Sat => Ok(()),
                                SolveResult::Unsat(core) => {
                                    let mut clits: Vec<u16> = core
                                        .into_iter()
                                        .filter(|l| l.var() >= 2 * n_props && l.var() < 3 * n_props)
                                        .map(|l| crate::bitset::lit_code(l.var() - 2 * n_props, l.is_pos()))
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

                let mut max_compat_cov: i16 = -1;
                let mut max_compat_named_cov: i16 = -1;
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
                    if check_profile_joint_sat(sat, &prof.bits, tri) {
                        if max_compat_cov < 0 {
                            max_compat_cov = prof.coverage as i16;
                        }
                        if prof.is_named && max_compat_named_cov < 0 {
                            max_compat_named_cov = prof.coverage as i16;
                        }
                    }
                }

                let mut broad_near: Vec<u32> = Vec::new();
                let mut narrow_near: Vec<u32> = Vec::new();
                let mut compat_named_1miss = 0u32;
                let mut compat_any_1miss = 0u32;
                let mut seen_pair: FxHashSet<u32> = FxHashSet::default();
                let pairs = [
                    (tri[0], tri[1], tri[2]),
                    (tri[0], tri[2], tri[1]),
                    (tri[1], tri[2], tri[0]),
                ];
                for (a, b, missing) in pairs {
                    let miss_neg = lit_neg(missing) as usize;
                    for pi in cols.matching_indices(&[a, b]) {
                        if !seen_pair.insert(pi) {
                            continue;
                        }
                        broad_near.push(pi);
                        let prof = &all_profiles[pi as usize];
                        if !prof.bits.has(miss_neg) {
                            narrow_near.push(pi);
                            if check_profile_joint_sat(sat, &prof.bits, tri) {
                                compat_any_1miss += 1;
                                if prof.is_named {
                                    compat_named_1miss += 1;
                                }
                            }
                        }
                    }
                }
                if narrow_near.is_empty() {
                    narrow_near = broad_near;
                }
                narrow_near.sort_unstable();

                let mut compat_named_2miss = 0u32;
                let mut seen_single: FxHashSet<u32> = FxHashSet::default();
                for &l in &tri {
                    for pi in cols.matching_indices(&[l]) {
                        if !seen_single.insert(pi) || seen_pair.contains(&pi) {
                            continue;
                        }
                        let prof = &all_profiles[pi as usize];
                        if prof.is_named
                            && !prof.bits.contradicts_slice(&tri)
                            && check_profile_joint_sat(sat, &prof.bits, tri)
                        {
                            compat_named_2miss += 1;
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
        let qstr = format_query(&pool.prop_ids, item.lits);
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
        .map(|((op_id, core), (count, sample_triples))| TheoremOpportunity {
            op_id,
            core_lits: core.into_iter().map(|l| format_lit(&pool.prop_ids, l)).collect(),
            count,
            sample_triples,
        })
        .collect();
    theorem_opportunities.sort_by(|a, b| b.count.cmp(&a.count).then_with(|| a.op_id.cmp(&b.op_id)));
    summary.distinct_theorem_opportunities = theorem_opportunities.len();
    summary.surviving_triples = triples.len();

    ScreenedReserve {
        kb_fingerprint: pool.kb_fingerprint.clone(),
        zero_shadow: pool.zero_shadow,
        prop_ids: pool.prop_ids.clone(),
        summary,
        triples,
        theorem_opportunities,
    }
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
    fn detects_operator_image_contradiction_and_clusters_core() {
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
        let kb = KnowledgeBase {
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
                    id: "t1".into(),
                    name: "a -> quot c".into(),
                    operator: "quot".into(),
                    axioms: vec![],
                    rule: None,
                    rule_property: None,
                    conditions: vec![],
                    clauses: vec![TransferClause {
                        literals: vec![
                            TransferLit { role: "arg1".into(), property: "a".into(), positive: false },
                            TransferLit { role: "result".into(), property: "c".into(), positive: true },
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
                    id: "t2".into(),
                    name: "b -> quot d".into(),
                    operator: "quot".into(),
                    axioms: vec![],
                    rule: None,
                    rule_property: None,
                    conditions: vec![],
                    clauses: vec![TransferClause {
                        literals: vec![
                            TransferLit { role: "arg1".into(), property: "b".into(), positive: false },
                            TransferLit { role: "result".into(), property: "d".into(), positive: true },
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
            universal_relations: vec![],
            relational_transfers: vec![],
            concrete_relations: vec![],
            open_problems: vec![],
            problem_links: vec![],
        };
        let pool = build_pool(&kb, None, None, false).unwrap();
        let mined = MinedGaps {
            kb_fingerprint: pool.kb_fingerprint.clone(),
            zero_shadow: true,
            n_props: 4,
            n_profiles: pool.profiles.len(),
            raw_minimal_2: 0,
            raw_minimal_3: 1,
            sat_2: 0,
            sat_3: 1,
            after_excl_2: 0,
            after_excl_3: 1,
            pairs: vec![],
            triples: vec![[lit_code(0, true), lit_code(1, true), lit_code(2, true)]],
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
}
