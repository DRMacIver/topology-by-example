//! Parallel dynamic-width bitset minimal-gap miner (pairs & triples).

use crate::bitset::{lit_prop, LitBits, ProfileColumns};
use crate::pool::{solver_from_clauses, BuiltPool};
use rayon::prelude::*;
use rustc_hash::FxHashSet;
use serde::{Deserialize, Serialize};
use tbe_query_core::sat::{Lit, SatSolver, SolveResult};

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct MinedGaps {
    pub kb_fingerprint: String,
    pub zero_shadow: bool,
    pub n_props: usize,
    pub n_profiles: usize,
    pub raw_minimal_2: usize,
    pub raw_minimal_3: usize,
    pub sat_2: usize,
    pub sat_3: usize,
    pub after_excl_2: usize,
    pub after_excl_3: usize,
    pub pairs: Vec<[u16; 2]>,
    pub triples: Vec<[u16; 3]>,
}

fn check_sat_cached(
    sat: &mut SatSolver,
    models: &mut Vec<LitBits>,
    n_props: usize,
    lits: &[u16],
) -> bool {
    // Check cached witness models in O(1) words before calling CDCL.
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
            // Cap per-thread model cache to stay fast and memory-light.
            if models.len() < 4096 {
                models.push(bits);
            }
            true
        }
    }
}

/// Enumerate all minimal SAT-consistent gaps of arity 2 (and arity 3 when `max_arity >= 3`).
pub fn mine_minimal_gaps(pool: &BuiltPool, max_arity: usize) -> MinedGaps {
    let n_props = pool.prop_ids.len();
    let n_lits = 2 * n_props;
    let cols = ProfileColumns::from_bitsets(n_lits, pool.profiles.iter().map(|p| &p.bits));
    let excl2: FxHashSet<[u16; 2]> = pool.excluded_pairs.iter().copied().collect();
    let excl3: FxHashSet<[u16; 3]> = pool.excluded_triples.iter().copied().collect();

    // Precompute which literals have at least one matching profile.
    let single_ok: Vec<bool> = (0..n_lits).map(|l| cols.any_match1(l)).collect();

    struct Shard {
        raw2: usize,
        raw3: usize,
        sat2: usize,
        sat3: usize,
        pairs: Vec<[u16; 2]>,
        triples: Vec<[u16; 3]>,
    }

    let shards: Vec<Shard> = (0..n_lits)
        .into_par_iter()
        .map_init(
            || (solver_from_clauses(n_props, &pool.zfc_clauses), Vec::<LitBits>::new()),
            |(sat, models), a| {
                let mut sh = Shard {
                    raw2: 0,
                    raw3: 0,
                    sat2: 0,
                    sat3: 0,
                    pairs: Vec::new(),
                    triples: Vec::new(),
                };
                if !single_ok[a] {
                    return sh;
                }
                let pa = lit_prop(a as u16);
                let ca = cols.col(a);
                let b_start = (a | 1) + 1;
                let nw = cols.n_words;

                // Track matching pairs (a, b) using a compact vector for fast inner triple loop.
                let mut pair_ok: Vec<u16> = Vec::new();
                for b in b_start..n_lits {
                    if !single_ok[b] || lit_prop(b as u16) == pa {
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
                        // Minimal pair gap: both singletons exist, pair does not.
                        sh.raw2 += 1;
                        let p = [a as u16, b as u16];
                        if check_sat_cached(sat, models, n_props, &p) {
                            sh.sat2 += 1;
                            if !excl2.contains(&p) {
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

                // For triples (a, b, c) to be minimal: (a, b), (a, c), (b, c) must ALL have witnesses,
                // and (a, b, c) must have NONE.
                let pair_ok_len = pair_ok.len();
                for bi in 0..pair_ok_len {
                    let b = pair_ok[bi] as usize;
                    let cb = cols.col(b);
                    let b_prop = lit_prop(b as u16);
                    for ci in (bi + 1)..pair_ok_len {
                        let c = pair_ok[ci] as usize;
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
                            let t = [a as u16, b as u16, c as u16];
                            if check_sat_cached(sat, models, n_props, &t) {
                                sh.sat3 += 1;
                                if !excl3.contains(&t) {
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

    let mut raw_minimal_2 = 0usize;
    let mut raw_minimal_3 = 0usize;
    let mut sat_2 = 0usize;
    let mut sat_3 = 0usize;
    let mut pairs = Vec::new();
    let mut triples = Vec::new();
    for sh in shards {
        raw_minimal_2 += sh.raw2;
        raw_minimal_3 += sh.raw3;
        sat_2 += sh.sat2;
        sat_3 += sh.sat3;
        pairs.extend(sh.pairs);
        triples.extend(sh.triples);
    }
    pairs.sort_unstable();
    triples.sort_unstable();

    MinedGaps {
        kb_fingerprint: pool.kb_fingerprint.clone(),
        zero_shadow: pool.zero_shadow,
        n_props,
        n_profiles: pool.profiles.len(),
        raw_minimal_2,
        raw_minimal_3,
        sat_2,
        sat_3,
        after_excl_2: pairs.len(),
        after_excl_3: triples.len(),
        pairs,
        triples,
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::bitset::lit_code;
    use crate::pool::build_pool;
    use tbe_query_core::kb::{ImplicationDef, KnowledgeBase, PropForms, PropertyDef, SpaceDef, KB_VERSION};

    #[test]
    fn matches_brute_force_on_synthetic_kb() {
        let props: Vec<PropertyDef> = (0..6)
            .map(|i| PropertyDef {
                id: format!("p{i}"),
                name: format!("p{i}"),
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
            universal_relations: vec![],
            relational_transfers: vec![],
            concrete_relations: vec![],
            open_problems: vec![],
            problem_links: vec![],
        };
        let pool = build_pool(&kb, None, None, false).unwrap();
        let mined = mine_minimal_gaps(&pool, 3);

        // Brute force check on triples.
        let cols = ProfileColumns::from_bitsets(12, pool.profiles.iter().map(|p| &p.bits));
        let mut sat = solver_from_clauses(6, &pool.zfc_clauses);
        let mut expected3 = Vec::new();
        for a in 0..12u16 {
            for b in ((a | 1) + 1)..12u16 {
                for c in ((b | 1) + 1)..12u16 {
                    let t = [a, b, c];
                    if cols.is_minimal_gap(&t) {
                        let assump: Vec<Lit> = t.iter().map(|&l| Lit(l as u32)).collect();
                        if matches!(sat.solve(&assump), SolveResult::Sat) {
                            expected3.push(t);
                        }
                    }
                }
            }
        }
        assert_eq!(mined.triples, expected3);
        // (p0, p1, p2) is excluded by implication i0, so must not appear.
        let forbidden = [lit_code(0, true), lit_code(1, true), lit_code(2, true)];
        assert!(!mined.triples.contains(&forbidden));
    }
}
