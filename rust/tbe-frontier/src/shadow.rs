//! Quarantined shadow-theory overlays (unverified rules and informal spaces).
//!
//! Shadow entries are strictly tagged (`shadow-rule-*`, `shadow-space-*`), never
//! written to `content/` or `lean/`, and validated against the verified library.

use crate::pool::ClosedProfile;
use serde::{Deserialize, Serialize};
use tbe_query_core::kb::{ImplicationDef, KbIndex, KnowledgeBase, SpaceDef, SpaceFact};
use tbe_query_core::sat::{Lit, SatSolver, SolveResult};

#[derive(Debug, Clone, Default, Serialize, Deserialize)]
pub struct ShadowOverlay {
    #[serde(default)]
    pub rules: Vec<ShadowRule>,
    #[serde(default)]
    pub spaces: Vec<ShadowSpace>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ShadowRule {
    pub id: String,
    #[serde(default)]
    pub group: String,
    #[serde(default)]
    pub name: String,
    #[serde(default = "default_draft_status")]
    pub status: String,
    pub hypotheses: Vec<(String, bool)>,
    pub conclusion: (String, bool),
    #[serde(default)]
    pub source: String,
    #[serde(default)]
    pub rationale: String,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ShadowSpace {
    pub id: String,
    #[serde(default)]
    pub name: String,
    #[serde(default = "default_draft_status")]
    pub status: String,
    pub facts: Vec<(String, bool)>,
    #[serde(default)]
    pub extra: Vec<(String, bool)>,
    #[serde(default)]
    pub source: String,
    #[serde(default)]
    pub rationale: String,
}

fn default_draft_status() -> String {
    "draft".to_string()
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct RuleValidation {
    pub id: String,
    pub group: String,
    pub name: String,
    pub status: String,
    pub unknown_properties: Vec<String>,
    pub already_implied: bool,
    pub contradicting_profiles: Vec<String>,
    pub consistent_with_verified: bool,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SpaceValidation {
    pub id: String,
    pub name: String,
    pub status: String,
    pub unknown_properties: Vec<String>,
    pub already_witnessed_by: Option<String>,
    pub consistent_with_verified_zfc: bool,
    pub verified_unsat_core: Vec<String>,
    pub consistent_with_shadow_zfc: bool,
    pub shadow_unsat_core: Vec<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ShadowValidationReport {
    pub kb_fingerprint: String,
    pub total_rules: usize,
    pub rules_valid_new: usize,
    pub rules_already_implied: usize,
    pub rules_contradicted: usize,
    pub rules_unknown_prop: usize,
    pub total_spaces: usize,
    pub spaces_valid_new: usize,
    pub spaces_already_witnessed: usize,
    pub spaces_inconsistent_verified: usize,
    pub spaces_inconsistent_shadow: usize,
    pub spaces_unknown_prop: usize,
    pub rules: Vec<RuleValidation>,
    pub spaces: Vec<SpaceValidation>,
}

/// Signed premises and an optional conclusion. A missing conclusion denotes a contradiction.
pub type IndexedRule = (Vec<(usize, bool)>, Option<(usize, bool)>);

/// Build an unconditional ZFC `SatSolver` over `0..n_props` from `kb_index`, optionally
/// appending shadow rules (for checking mutual consistency).
pub fn build_zfc_prop_solver(kb_index: &KbIndex, extra_rules: &[IndexedRule]) -> SatSolver {
    let n_props = kb_index.kb.properties.len();
    let mut sat = SatSolver::new();
    sat.ensure_vars(n_props);
    for ci in &kb_index.compiled_implications {
        if !ci.axioms.is_empty() || ci.has_conditions {
            continue;
        }
        let lits: Vec<Lit> = ci
            .clause
            .iter()
            .filter(|&&(off, _)| off < n_props)
            .map(|&(off, pos)| Lit::from_signed(off, pos))
            .collect();
        if !lits.is_empty() {
            sat.add_clause(lits);
        }
    }
    for (hyps, concl) in extra_rules {
        let mut lits: Vec<Lit> = hyps
            .iter()
            .map(|&(pi, pos)| Lit::from_signed(pi, !pos))
            .collect();
        if let Some((pi, pos)) = *concl {
            lits.push(Lit::from_signed(pi, pos));
        }
        sat.add_clause(lits);
    }
    sat
}

fn fmt_lit(kb_index: &KbIndex, lit: Lit) -> String {
    let pid = kb_index
        .kb
        .properties
        .get(lit.var())
        .map(|p| p.id.as_str())
        .unwrap_or("?");
    if lit.is_pos() {
        pid.to_string()
    } else {
        format!("~{pid}")
    }
}

/// Convert a Codex-style `codex_shadow_seed.json` or native `ShadowOverlay` JSON string.
pub fn load_overlay_json(text: &str) -> Result<ShadowOverlay, String> {
    if let Ok(ov) = serde_json::from_str::<ShadowOverlay>(text) {
        return Ok(ov);
    }
    Err("Failed to parse shadow overlay JSON".to_string())
}

/// Validate every rule and space in `overlay` against the verified KB and its closed profiles.
pub fn validate_overlay(
    kb_index: &KbIndex,
    verified_profiles: &[ClosedProfile],
    overlay: &ShadowOverlay,
    include_extra: bool,
) -> ShadowValidationReport {
    let n_props = kb_index.kb.properties.len();
    let mut base_sat = build_zfc_prop_solver(kb_index, &[]);

    let mut rule_reports = Vec::with_capacity(overlay.rules.len());
    let mut valid_extra_clauses: Vec<IndexedRule> = Vec::new();

    let mut rules_valid_new = 0usize;
    let mut rules_already_implied = 0usize;
    let mut rules_contradicted = 0usize;
    let mut rules_unknown_prop = 0usize;

    for r in &overlay.rules {
        let mut unknown = Vec::new();
        let mut hyps_idx = Vec::new();
        for (p, pos) in &r.hypotheses {
            match kb_index.prop_idx.get(p) {
                Some(&pi) => hyps_idx.push((pi, *pos)),
                None => unknown.push(p.clone()),
            }
        }
        let concl_idx = match kb_index.prop_idx.get(&r.conclusion.0) {
            Some(&pi) => Some((pi, r.conclusion.1)),
            None => {
                unknown.push(r.conclusion.0.clone());
                None
            }
        };
        if !unknown.is_empty() || concl_idx.is_none() {
            unknown.sort();
            unknown.dedup();
            rules_unknown_prop += 1;
            rule_reports.push(RuleValidation {
                id: r.id.clone(),
                group: r.group.clone(),
                name: r.name.clone(),
                status: r.status.clone(),
                unknown_properties: unknown,
                already_implied: false,
                contradicting_profiles: Vec::new(),
                consistent_with_verified: false,
            });
            continue;
        }
        let concl = concl_idx.unwrap();
        let mut check_assump: Vec<Lit> = hyps_idx
            .iter()
            .map(|&(pi, pos)| Lit::from_signed(pi, pos))
            .collect();
        check_assump.push(Lit::from_signed(concl.0, !concl.1));
        let already_implied = matches!(base_sat.solve(&check_assump), SolveResult::Unsat(_));

        let mut contradicting = Vec::new();
        for prof in verified_profiles {
            if prof.is_shadow {
                continue;
            }
            let hyps_hold = hyps_idx
                .iter()
                .all(|&(pi, pos)| prof.bits.has(Lit::from_signed(pi, pos).0 as usize));
            let concl_false = prof
                .bits
                .has(Lit::from_signed(concl.0, !concl.1).0 as usize);
            if hyps_hold && concl_false {
                contradicting.push(prof.id.clone());
            }
        }
        let consistent = contradicting.is_empty();
        if already_implied {
            rules_already_implied += 1;
        } else if !consistent {
            rules_contradicted += 1;
        } else {
            rules_valid_new += 1;
            valid_extra_clauses.push((hyps_idx, Some(concl)));
        }
        rule_reports.push(RuleValidation {
            id: r.id.clone(),
            group: r.group.clone(),
            name: r.name.clone(),
            status: r.status.clone(),
            unknown_properties: Vec::new(),
            already_implied,
            contradicting_profiles: contradicting,
            consistent_with_verified: consistent,
        });
    }

    let mut shadow_sat = build_zfc_prop_solver(kb_index, &valid_extra_clauses);
    let mut space_reports = Vec::with_capacity(overlay.spaces.len());
    let mut spaces_valid_new = 0usize;
    let mut spaces_already_witnessed = 0usize;
    let mut spaces_inconsistent_verified = 0usize;
    let mut spaces_inconsistent_shadow = 0usize;
    let mut spaces_unknown_prop = 0usize;

    for sp in &overlay.spaces {
        let mut unknown = Vec::new();
        let mut fact_lits = Vec::new();
        let mut seen = vec![None::<bool>; n_props];
        let iter = sp.facts.iter().chain(if include_extra {
            sp.extra.iter()
        } else {
            [].iter()
        });
        for (p, pos) in iter {
            match kb_index.prop_idx.get(p) {
                Some(&pi) => {
                    if let Some(prev) = seen[pi] {
                        if prev != *pos {
                            fact_lits.push(Lit::from_signed(pi, *pos));
                        }
                    } else {
                        seen[pi] = Some(*pos);
                        fact_lits.push(Lit::from_signed(pi, *pos));
                    }
                }
                None => unknown.push(p.clone()),
            }
        }
        if !unknown.is_empty() {
            unknown.sort();
            unknown.dedup();
            spaces_unknown_prop += 1;
            space_reports.push(SpaceValidation {
                id: sp.id.clone(),
                name: sp.name.clone(),
                status: sp.status.clone(),
                unknown_properties: unknown,
                already_witnessed_by: None,
                consistent_with_verified_zfc: false,
                verified_unsat_core: Vec::new(),
                consistent_with_shadow_zfc: false,
                shadow_unsat_core: Vec::new(),
            });
            continue;
        }

        // Check if an existing verified profile already satisfies all facts (without extra).
        let core_fact_lits: Vec<usize> = sp
            .facts
            .iter()
            .filter_map(|(p, pos)| {
                kb_index
                    .prop_idx
                    .get(p)
                    .map(|&pi| Lit::from_signed(pi, *pos).0 as usize)
            })
            .collect();
        let already_witnessed_by = verified_profiles
            .iter()
            .find(|prof| !prof.is_shadow && core_fact_lits.iter().all(|&l| prof.bits.has(l)))
            .map(|prof| prof.id.clone());

        let (cons_v, core_v) = match base_sat.solve(&fact_lits) {
            SolveResult::Sat => (true, Vec::new()),
            SolveResult::Unsat(core) => (
                false,
                core.into_iter().map(|l| fmt_lit(kb_index, l)).collect(),
            ),
        };
        let (cons_s, core_s) = match shadow_sat.solve(&fact_lits) {
            SolveResult::Sat => (true, Vec::new()),
            SolveResult::Unsat(core) => (
                false,
                core.into_iter().map(|l| fmt_lit(kb_index, l)).collect(),
            ),
        };
        if !cons_v {
            spaces_inconsistent_verified += 1;
        } else if !cons_s {
            spaces_inconsistent_shadow += 1;
        } else if already_witnessed_by.is_some() {
            spaces_already_witnessed += 1;
        } else {
            spaces_valid_new += 1;
        }
        space_reports.push(SpaceValidation {
            id: sp.id.clone(),
            name: sp.name.clone(),
            status: sp.status.clone(),
            unknown_properties: Vec::new(),
            already_witnessed_by,
            consistent_with_verified_zfc: cons_v,
            verified_unsat_core: core_v,
            consistent_with_shadow_zfc: cons_s,
            shadow_unsat_core: core_s,
        });
    }

    ShadowValidationReport {
        kb_fingerprint: kb_index.kb.fingerprint.clone(),
        total_rules: overlay.rules.len(),
        rules_valid_new,
        rules_already_implied,
        rules_contradicted,
        rules_unknown_prop,
        total_spaces: overlay.spaces.len(),
        spaces_valid_new,
        spaces_already_witnessed,
        spaces_inconsistent_verified,
        spaces_inconsistent_shadow,
        spaces_unknown_prop,
        rules: rule_reports,
        spaces: space_reports,
    }
}

/// Produce a quarantined augmented `KnowledgeBase` with shadow rules & spaces tagged clearly.
pub fn augment_kb(
    kb: &KnowledgeBase,
    overlay: &ShadowOverlay,
    include_extra: bool,
) -> KnowledgeBase {
    let mut out = kb.clone();
    let prop_idx: std::collections::HashMap<&str, usize> = out
        .properties
        .iter()
        .enumerate()
        .map(|(i, p)| (p.id.as_str(), i))
        .collect();

    for r in &overlay.rules {
        if r.hypotheses
            .iter()
            .any(|(p, _)| !prop_idx.contains_key(p.as_str()))
            || !prop_idx.contains_key(r.conclusion.0.as_str())
        {
            continue;
        }
        out.implications.push(ImplicationDef {
            id: format!("shadow-rule-{}", r.id),
            name: format!(
                "[SHADOW] {}",
                if r.name.is_empty() { &r.id } else { &r.name }
            ),
            axioms: Vec::new(),
            conditions: Vec::new(),
            hypotheses: r.hypotheses.clone(),
            conclusion: Some(r.conclusion.clone()),
            lean: None,
            lean_proof: None,
            lean_expr: None,
            lean_modules: Vec::new(),
            is_induced: false,
        });
    }

    for sp in &overlay.spaces {
        let mut facts = Vec::new();
        let mut pos_props = Vec::new();
        let mut neg_props = Vec::new();
        let iter = sp.facts.iter().chain(if include_extra {
            sp.extra.iter()
        } else {
            [].iter()
        });
        let mut ok = true;
        for (p, val) in iter {
            let Some(&pi) = prop_idx.get(p.as_str()) else {
                ok = false;
                break;
            };
            facts.push(SpaceFact {
                property: p.clone(),
                value: *val,
                lean: None,
                lean_proof: None,
                lean_expr: None,
                lean_modules: Vec::new(),
                direct: true,
                from_family: None,
            });
            if *val {
                pos_props.push(pi);
            } else {
                neg_props.push(pi);
            }
        }
        if !ok {
            continue;
        }
        pos_props.sort_unstable();
        pos_props.dedup();
        neg_props.sort_unstable();
        neg_props.dedup();
        out.spaces.push(SpaceDef {
            id: format!("shadow-space-{}", sp.id),
            name: format!(
                "[SHADOW] {}",
                if sp.name.is_empty() { &sp.id } else { &sp.name }
            ),
            aliases: Vec::new(),
            subject: format!("[SHADOW] {}", sp.name),
            family: None,
            family_hypothesis: Vec::new(),
            construction: None,
            requires: Vec::new(),
            lean_type: None,
            lean_module: None,
            lean_modules: Vec::new(),
            needs_shrink: false,
            simplicity_rank: 1,
            conditions: Vec::new(),
            facts,
            pos_props,
            neg_props,
            independent_cases: Vec::new(),
            cardinals: Vec::new(),
        });
    }

    let mut hasher = blake3::Hasher::new();
    hasher.update(out.fingerprint.as_bytes());
    hasher.update(b":shadow:");
    if let Ok(bytes) = serde_json::to_vec(overlay) {
        hasher.update(&bytes);
    }
    hasher.update(&[u8::from(include_extra)]);
    out.fingerprint = hasher.finalize().to_hex()[..16].to_string();
    out
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::bitset::{lit_code, LitBits};
    use tbe_query_core::kb::{KnowledgeBase, PropForms, PropertyDef, KB_VERSION};

    fn synthetic_kb() -> KnowledgeBase {
        let props = ["a", "b", "c", "d"]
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
        KnowledgeBase {
            version: KB_VERSION,
            fingerprint: "syn0".into(),
            properties: props,
            conditions: vec![],
            axioms: vec![],
            axiom_implications: vec![],
            consistency_regimes: vec![],
            operators: vec![],
            families: vec![],
            spaces: vec![],
            implications: vec![ImplicationDef {
                id: "imp1".into(),
                name: "a -> b".into(),
                axioms: vec![],
                conditions: vec![],
                hypotheses: vec![("a".into(), true)],
                conclusion: Some(("b".into(), true)),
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
        }
    }

    #[test]
    fn validates_implied_contradicted_and_inconsistent_shadow_entries() {
        let kb = synthetic_kb();
        let idx = KbIndex::build(kb.clone());
        let mut pbits = LitBits::new(8);
        pbits.set(lit_code(0, true) as usize);
        pbits.set(lit_code(1, true) as usize);
        pbits.set(lit_code(2, false) as usize);
        let prof = ClosedProfile {
            id: "s0".into(),
            is_named: true,
            is_shadow: false,
            bits: pbits,
            cond_bits: 0,
            coverage: 3,
        };
        let ov = ShadowOverlay {
            rules: vec![
                ShadowRule {
                    id: "r_implied".into(),
                    group: "g".into(),
                    name: "a -> b".into(),
                    status: "draft".into(),
                    hypotheses: vec![("a".into(), true)],
                    conclusion: ("b".into(), true),
                    source: "".into(),
                    rationale: "".into(),
                },
                ShadowRule {
                    id: "r_contra".into(),
                    group: "g".into(),
                    name: "a -> c".into(),
                    status: "draft".into(),
                    hypotheses: vec![("a".into(), true)],
                    conclusion: ("c".into(), true),
                    source: "".into(),
                    rationale: "".into(),
                },
                ShadowRule {
                    id: "r_new".into(),
                    group: "g".into(),
                    name: "b -> d".into(),
                    status: "draft".into(),
                    hypotheses: vec![("b".into(), true)],
                    conclusion: ("d".into(), true),
                    source: "".into(),
                    rationale: "".into(),
                },
            ],
            spaces: vec![
                ShadowSpace {
                    id: "sp_bad".into(),
                    name: "a and ~b".into(),
                    status: "draft".into(),
                    facts: vec![("a".into(), true), ("b".into(), false)],
                    extra: vec![],
                    source: "".into(),
                    rationale: "".into(),
                },
                ShadowSpace {
                    id: "sp_wit".into(),
                    name: "a and ~c".into(),
                    status: "draft".into(),
                    facts: vec![("a".into(), true), ("c".into(), false)],
                    extra: vec![],
                    source: "".into(),
                    rationale: "".into(),
                },
                ShadowSpace {
                    id: "sp_new".into(),
                    name: "c and ~d".into(),
                    status: "draft".into(),
                    facts: vec![("c".into(), true), ("d".into(), false)],
                    extra: vec![],
                    source: "".into(),
                    rationale: "".into(),
                },
            ],
        };
        let rep = validate_overlay(&idx, &[prof], &ov, true);
        assert_eq!(rep.rules_already_implied, 1);
        assert_eq!(rep.rules_contradicted, 1);
        assert_eq!(rep.rules_valid_new, 1);
        assert_eq!(rep.spaces_inconsistent_verified, 1);
        assert_eq!(rep.spaces_already_witnessed, 1);
        assert_eq!(rep.spaces_valid_new, 1);
    }
}
