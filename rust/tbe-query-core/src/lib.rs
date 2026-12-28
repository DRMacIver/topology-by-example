//! Core library for the Topology by Example query language and reasoning engine.

pub mod ast;
pub mod cardinal;
pub mod cube_pool;
pub mod env;
mod image;
pub mod impact;
pub mod kb;
pub mod maps;
pub mod parser;
pub mod proof;
pub mod prover;
pub mod relation;
pub mod research;
pub mod sat;
pub mod search;

pub use ast::Query;
pub use kb::{KbIndex, KnowledgeBase, KB_VERSION};
pub use parser::{parse_query, ParseError};
pub use prover::{evaluate_query, QueryResult, WitnessMatch};
pub use research::{
    EvaluatedProfile, HypotheticalTransferSpec, PartialMatch, PartialMatchesReport,
    ProfileEnumerationReport, Recipe, SufficientConditionSet, SufficientConditionsReport,
    WitnessedProfileEntry,
};
pub use search::SearchBudget;

/// High-level query engine holding an indexed compiled `KnowledgeBase`.
pub struct QueryEngine {
    pub index: KbIndex,
}

impl QueryEngine {
    pub fn from_kb(kb: KnowledgeBase) -> Self {
        Self {
            index: KbIndex::build(kb),
        }
    }

    pub fn from_json(json: &str) -> Result<Self, serde_json::Error> {
        let kb: KnowledgeBase = serde_json::from_str(json)?;
        Ok(Self::from_kb(kb))
    }

    pub fn parse(&self, input: &str) -> Result<Query, ParseError> {
        parse_query(input, &self.index)
    }

    pub fn run(&self, input: &str, budget: SearchBudget, sweep_axioms: bool) -> Result<QueryResult, String> {
        let query = self.parse(input).map_err(|e| e.to_string())?;
        evaluate_query(&query, &self.index, budget, sweep_axioms)
    }

    /// True if this engine includes any temporary hypothetical transfer laws.
    pub fn has_hypothetical_transfers(&self) -> bool {
        self.index.kb.transfers.iter().any(|t| t.hypothetical)
    }

    /// Fork this engine with temporary hypothetical transfer laws (and auto-registered temporary
    /// operators if needed). The original engine is untouched; hypothetical coverage is tracked
    /// and reported separately from verified coverage.
    pub fn with_hypothetical_transfers(
        &self,
        specs: &[HypotheticalTransferSpec],
    ) -> Result<Self, String> {
        let index = research::fork_kb_with_hypotheticals(&self.index, specs)?;
        Ok(Self { index })
    }

    /// Resolve a slice of property ids/aliases to indices for profile projection.
    fn resolve_prop_slice(&self, properties: Option<&[String]>) -> Result<Option<Vec<usize>>, String> {
        let Some(props) = properties else {
            return Ok(None);
        };
        let mut out = Vec::with_capacity(props.len());
        for raw in props {
            let (pid, pos) = self
                .index
                .resolve_property(raw.trim())
                .ok_or_else(|| format!("unknown property `{raw}`"))?;
            if !pos {
                return Err(format!("expected unsigned property name, got `{raw}`"));
            }
            let &pi = self
                .index
                .prop_idx
                .get(&pid)
                .ok_or_else(|| format!("unknown property `{raw}`"))?;
            out.push(pi);
        }
        Ok(Some(out))
    }

    /// Direct signed property profile of a named space (without parsing a textual query).
    pub fn space_profile(
        &self,
        space_id: &str,
        axioms: &[String],
        properties: Option<&[String]>,
    ) -> Result<EvaluatedProfile, String> {
        self.eval_recipe(&Recipe::Named(space_id.to_string()), axioms, properties)
    }

    /// Evaluate a single construction recipe directly (without parsing a textual query).
    pub fn eval_recipe(
        &self,
        recipe: &Recipe,
        axioms: &[String],
        properties: Option<&[String]>,
    ) -> Result<EvaluatedProfile, String> {
        let ax = env::close_axioms(&self.index, axioms)?;
        let props = self.resolve_prop_slice(properties)?;
        research::eval_recipe_profile(&self.index, recipe, &ax, props.as_deref())
    }

    /// Batch-evaluate many construction recipes against the compiled theory.
    pub fn eval_recipes_batch(
        &self,
        recipes: &[Recipe],
        axioms: &[String],
        properties: Option<&[String]>,
    ) -> Result<Vec<EvaluatedProfile>, String> {
        let ax = env::close_axioms(&self.index, axioms)?;
        let props = self.resolve_prop_slice(properties)?;
        let mut out = Vec::with_capacity(recipes.len());
        for r in recipes {
            out.push(research::eval_recipe_profile(
                &self.index,
                r,
                &ax,
                props.as_deref(),
            )?);
        }
        Ok(out)
    }

    /// Compute all incomparable minimal sufficient conditions on `operator`'s argument(s) that
    /// establish `targets` on `operator(...)`, plus concrete example witness arguments.
    pub fn sufficient_conditions(
        &self,
        operator: &str,
        targets: &[String],
        axioms: &[String],
        max_witnesses: usize,
    ) -> Result<SufficientConditionsReport, String> {
        research::find_sufficient_conditions(&self.index, operator, targets, axioms, max_witnesses)
    }

    /// Find spaces (and optionally unary constructions) that come closest to satisfying `targets`,
    /// returning exact satisfied / unknown / contradicted breakdowns, consistency with unknowns,
    /// minimal missing facts, and missing transfer law suggestions.
    #[allow(clippy::too_many_arguments)]
    pub fn partial_matches(
        &self,
        targets: &[String],
        axioms: &[String],
        max_contradicted: usize,
        max_unknown: Option<usize>,
        limit: usize,
        include_constructions: bool,
    ) -> Result<PartialMatchesReport, String> {
        self.partial_matches_within(
            targets,
            axioms,
            max_contradicted,
            max_unknown,
            limit,
            include_constructions,
            search::Deadline::from_ms(0),
        )
    }

    /// [`Self::partial_matches`], which stops trying constructions once `deadline` has passed and
    /// reports the best matches found by then.
    #[allow(clippy::too_many_arguments)]
    pub fn partial_matches_within(
        &self,
        targets: &[String],
        axioms: &[String],
        max_contradicted: usize,
        max_unknown: Option<usize>,
        limit: usize,
        include_constructions: bool,
        deadline: search::Deadline,
    ) -> Result<PartialMatchesReport, String> {
        research::find_partial_matches(
            &self.index,
            targets,
            axioms,
            max_contradicted,
            max_unknown,
            limit,
            include_constructions,
            deadline,
        )
    }

    /// Enumerate all witnessed property profiles (verified + strictly separated hypothetical
    /// coverage) and consistent unwitnessed property profiles over `properties`.
    #[allow(clippy::too_many_arguments)]
    pub fn enumerate_profiles(
        &self,
        properties: &[String],
        axioms: &[String],
        operators: Option<&[String]>,
        max_depth: usize,
        exclude_masks: &[(String, String)],
        exclude_open_problems: bool,
        enumerate_unwitnessed: bool,
        max_unwitnessed: usize,
        timeout_ms: u64,
    ) -> Result<ProfileEnumerationReport, String> {
        research::enumerate_profiles(
            &self.index,
            properties,
            axioms,
            operators,
            max_depth,
            exclude_masks,
            exclude_open_problems,
            enumerate_unwitnessed,
            max_unwitnessed,
            timeout_ms,
        )
    }

    /// Inspect a property, space, axiom, family, or operator by canonical id or alias.
    pub fn describe(&self, name: &str) -> Result<serde_json::Value, String> {
        let kb = &self.index.kb;
        let norm = kb::norm_key(name.trim());

        if let Some(pid) = self
            .index
            .prop_idx
            .contains_key(name.trim())
            .then(|| name.trim().to_string())
            .or_else(|| self.index.prop_aliases.get(&norm).map(|(id, _)| id.clone()))
        {
            let pi = self.index.prop_idx[&pid];
            let p = &kb.properties[pi];
            let mut imps_from = Vec::new();
            let mut imps_to = Vec::new();
            for t in &kb.implications {
                if !t.axioms.is_empty() {
                    continue;
                }
                if t.hypotheses.len() == 1 && t.hypotheses[0] == (pid.clone(), true) {
                    if let Some((ref cp, cv)) = t.conclusion {
                        imps_from.push(if cv { cp.clone() } else { format!("~{cp}") });
                    }
                }
                if let Some((ref cp, true)) = t.conclusion {
                    if cp == &pid && t.hypotheses.len() == 1 && t.hypotheses[0].1 {
                        imps_to.push(t.hypotheses[0].0.clone());
                    }
                }
            }
            imps_from.sort();
            imps_from.dedup();
            imps_to.sort();
            imps_to.dedup();

            let mut yes_spaces: Vec<&str> = Vec::new();
            let mut no_spaces: Vec<&str> = Vec::new();
            for (si, sp) in kb.spaces.iter().enumerate() {
                if !sp.requires.is_empty() {
                    continue;
                }
                let bit = 1u64 << (pi % 64);
                if (self.index.space_pos_bits[si][pi / 64] & bit) != 0 {
                    yes_spaces.push(sp.id.as_str());
                } else if (self.index.space_neg_bits[si][pi / 64] & bit) != 0 {
                    no_spaces.push(sp.id.as_str());
                }
            }
            let count_yes = yes_spaces.len();
            let count_no = no_spaces.len();
            yes_spaces.sort_by_key(|s| (s.len(), *s));
            no_spaces.sort_by_key(|s| (s.len(), *s));
            yes_spaces.truncate(8);
            no_spaces.truncate(8);

            return Ok(serde_json::json!({
                "kind": "property",
                "id": p.id,
                "name": p.name,
                "aliases": p.aliases,
                "role": p.role,
                "lean": p.lean,
                "predicate": p.forms.predicate,
                "negation": p.forms.negation,
                "implies": imps_from,
                "implied_by": imps_to,
                "count_yes": count_yes,
                "count_no": count_no,
                "example_spaces_yes": yes_spaces,
                "example_spaces_no": no_spaces,
            }));
        }

        if let Some(sid) = self
            .index
            .space_idx
            .contains_key(name.trim())
            .then(|| name.trim().to_string())
            .or_else(|| self.index.space_aliases.get(&norm).cloned())
        {
            let si = self.index.space_idx[&sid];
            let sp = &kb.spaces[si];
            let mut true_props = Vec::new();
            let mut false_props = Vec::new();
            for (pi, prop) in kb.properties.iter().enumerate() {
                let bit = 1u64 << (pi % 64);
                if (self.index.space_pos_bits[si][pi / 64] & bit) != 0 {
                    true_props.push(prop.id.as_str());
                } else if (self.index.space_neg_bits[si][pi / 64] & bit) != 0 {
                    false_props.push(prop.id.as_str());
                }
            }
            let direct_facts: Vec<(&str, bool)> = sp
                .facts
                .iter()
                .map(|f| (f.property.as_str(), f.value))
                .collect();
            let cardinals: Vec<String> = sp
                .cardinals
                .iter()
                .map(|c| format!("{} {} {}", c.left, c.op, c.right))
                .collect();
            let ind_cases: Vec<serde_json::Value> = sp
                .independent_cases
                .iter()
                .map(|ic| {
                    serde_json::json!({
                        "property": ic.property,
                        "value": ic.value,
                        "axioms": ic.axioms,
                    })
                })
                .collect();
            return Ok(serde_json::json!({
                "kind": "space",
                "id": sp.id,
                "name": sp.name,
                "aliases": sp.aliases,
                "subject": sp.subject,
                "family": sp.family,
                "requires": sp.requires,
                "lean_type": sp.lean_type,
                "lean_module": sp.lean_module,
                "cardinals": cardinals,
                "direct_facts": direct_facts,
                "true_properties": true_props,
                "false_properties": false_props,
                "independent_cases": ind_cases,
            }));
        }

        if let Some(aid) = self
            .index
            .axiom_idx
            .contains_key(name.trim())
            .then(|| name.trim().to_string())
            .or_else(|| self.index.axiom_aliases.get(&norm).cloned())
        {
            let ax = &kb.axioms[self.index.axiom_idx[&aid]];
            let enables_spaces: Vec<&str> = kb
                .spaces
                .iter()
                .filter(|s| s.requires.contains(&aid))
                .map(|s| s.id.as_str())
                .collect();
            let enables_theorems: Vec<&str> = kb
                .implications
                .iter()
                .filter(|t| t.axioms.contains(&aid))
                .map(|t| t.id.as_str())
                .collect();
            return Ok(serde_json::json!({
                "kind": "axiom",
                "id": ax.id,
                "name": ax.name,
                "abbreviation": ax.abbreviation,
                "lean": ax.lean,
                "consistent_pos": ax.consistent_pos,
                "consistent_neg": ax.consistent_neg,
                "enables_spaces": enables_spaces,
                "enables_theorems": enables_theorems,
            }));
        }

        if let Some(fid) = self
            .index
            .family_idx
            .contains_key(name.trim())
            .then(|| name.trim().to_string())
            .or_else(|| self.index.family_aliases.get(&norm).cloned())
        {
            let fam = &kb.families[self.index.family_idx[&fid]];
            let members: Vec<&str> = kb
                .spaces
                .iter()
                .filter(|s| s.family.as_deref() == Some(fid.as_str()))
                .map(|s| s.id.as_str())
                .collect();
            return Ok(serde_json::json!({
                "kind": "family",
                "id": fam.id,
                "name": fam.name,
                "aliases": fam.aliases,
                "parameters": fam.parameters,
                "member_spaces": members,
            }));
        }

        if let Some(oid) = self
            .index
            .op_idx
            .contains_key(name.trim())
            .then(|| name.trim().to_string())
            .or_else(|| self.index.op_aliases.get(&norm).cloned())
        {
            let op = &kb.operators[self.index.op_idx[&oid]];
            let transfer_count = kb.transfers.iter().filter(|t| t.operator == oid).count();
            return Ok(serde_json::json!({
                "kind": "operator",
                "id": op.id,
                "name": op.name,
                "arity": op.arity,
                "lean": op.lean,
                "transfer_count": transfer_count,
            }));
        }

        let suggestions = self.search_symbols(name, 5);
        Err(format!("unknown symbol `{name}`; closest matches: {suggestions}"))
    }

    /// Substring search across properties, spaces, axioms, families, and operators.
    pub fn search_symbols(&self, query: &str, limit: usize) -> serde_json::Value {
        let q = query.trim().to_lowercase();
        let kb = &self.index.kb;
        let mut hits: Vec<(u8, usize, serde_json::Value)> = Vec::new();

        let score = |id: &str, name: &str, aliases: &[String]| -> Option<u8> {
            let il = id.to_lowercase();
            let nl = name.to_lowercase();
            if il == q || nl == q {
                Some(0)
            } else if il.starts_with(&q) || nl.starts_with(&q) {
                Some(1)
            } else if il.contains(&q)
                || nl.contains(&q)
                || aliases.iter().any(|a| a.to_lowercase().contains(&q))
            {
                Some(2)
            } else {
                None
            }
        };

        for p in &kb.properties {
            if let Some(s) = score(&p.id, &p.name, &p.aliases) {
                hits.push((
                    s,
                    p.id.len(),
                    serde_json::json!({
                        "kind": "property",
                        "id": p.id,
                        "name": p.name,
                        "summary": p.lean.as_deref().unwrap_or(&p.forms.predicate),
                    }),
                ));
            }
        }
        for sp in &kb.spaces {
            if let Some(s) = score(&sp.id, &sp.name, &sp.aliases) {
                hits.push((
                    s,
                    sp.id.len(),
                    serde_json::json!({
                        "kind": "space",
                        "id": sp.id,
                        "name": sp.name,
                        "summary": sp.lean_type.as_deref().unwrap_or(&sp.subject),
                    }),
                ));
            }
        }
        for ax in &kb.axioms {
            if let Some(s) = score(&ax.id, &ax.name, &[ax.abbreviation.clone()]) {
                hits.push((
                    s,
                    ax.id.len(),
                    serde_json::json!({
                        "kind": "axiom",
                        "id": ax.id,
                        "name": ax.name,
                        "summary": ax.abbreviation,
                    }),
                ));
            }
        }
        for f in &kb.families {
            if let Some(s) = score(&f.id, &f.name, &f.aliases) {
                hits.push((
                    s,
                    f.id.len(),
                    serde_json::json!({
                        "kind": "family",
                        "id": f.id,
                        "name": f.name,
                        "summary": f.parameters,
                    }),
                ));
            }
        }
        for op in &kb.operators {
            if let Some(s) = score(&op.id, &op.name, &[]) {
                hits.push((
                    s,
                    op.id.len(),
                    serde_json::json!({
                        "kind": "operator",
                        "id": op.id,
                        "name": op.name,
                        "summary": op.lean.as_deref().unwrap_or(""),
                    }),
                ));
            }
        }

        hits.sort_by_key(|(s, len, _)| (*s, *len));
        let out: Vec<serde_json::Value> = hits.into_iter().take(limit).map(|(_, _, v)| v).collect();
        serde_json::Value::Array(out)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::ast::{EmbedQuals, MapQuals};
    use crate::kb::*;

    pub(crate) fn sample_kb() -> KnowledgeBase {
        let prop = |id: &str, pred: &str, neg: &str, lean: &str| PropertyDef {
            id: id.to_string(),
            name: id.to_string(),
            aliases: vec![],
            role: "main".to_string(),
            lean: Some(lean.to_string()),
            is_class: true,
            lean_invariant: Some(format!("{id}_invariant")),
            lean_modules: vec![],
            forms: PropForms {
                predicate: pred.to_string(),
                negation: neg.to_string(),
                plural: pred.to_string(),
                plural_negation: neg.to_string(),
                adjective: Some(id.to_string()),
                noun: None,
            },
        };
        let sf = |property: &str, value: bool, lean: &str| SpaceFact {
            property: property.to_string(),
            value,
            lean: Some(lean.to_string()),
            lean_proof: None,
            lean_expr: Some(lean.to_string()),
            lean_modules: vec![],
            direct: true,
            from_family: None,
        };
        KnowledgeBase {
            version: KB_VERSION,
            fingerprint: "test".to_string(),
            properties: vec![
                prop("compact", "is compact", "is not compact", "CompactSpace X"),
                prop("t2", "is Hausdorff", "is not Hausdorff", "T2Space X"),
                prop("normal", "is normal", "is not normal", "NormalSpace X"),
                prop("metrizable", "is metrizable", "is not metrizable", "TopologicalSpace.MetrizableSpace X"),
                prop("connected", "is connected", "is not connected", "ConnectedSpace X"),
                prop("biconnected", "is biconnected", "is not biconnected", "BiconnectedSpace X"),
                prop("countable", "is countable", "is not countable", "Countable X"),
                prop("second-countable", "is second countable", "is not second countable", "SecondCountableTopology X"),
                prop("linearly-orderable", "is linearly orderable", "is not linearly orderable", "LinearlyOrderable X"),
                prop("suborderable", "is suborderable", "is not suborderable", "Suborderable X"),
            ],
            conditions: vec![ConditionDef {
                id: "nonempty".to_string(),
                lean: "Nonempty X".to_string(),
                is_class: true,
                forms: PropForms::default(),
                implied_by: vec![],
                implied_by_proof: None,
                lean_modules: vec![],
            }],
            axioms: vec![AxiomDef {
                id: "ch".to_string(),
                name: "Continuum Hypothesis".to_string(),
                abbreviation: "CH".to_string(),
                negation: Some("~CH".to_string()),
                lean: Some("Cardinal.continuum = Cardinal.aleph 1".to_string()),
                lean_modules: vec![],
                consistent_pos: true,
                consistent_neg: true,
            }],
            axiom_implications: vec![],
            consistency_regimes: vec![],
            operators: vec![
                OperatorDef {
                    id: "sum".to_string(),
                    name: "Disjoint sum".to_string(),
                    arity: 2,
                    lean: Some("{arg1} ⊕ {arg2}".to_string()),
                    lean_modules: vec![],
                    notation: None,
                    phrase: Some("the disjoint sum of {arg1} and {arg2}".to_string()),
                    stub: false,
                },
                OperatorDef {
                    id: "product".to_string(),
                    name: "Product".to_string(),
                    arity: 2,
                    lean: Some("{arg1} × {arg2}".to_string()),
                    lean_modules: vec![],
                    notation: None,
                    phrase: Some("the product of {arg1} and {arg2}".to_string()),
                    stub: false,
                },
            ],
            families: vec![FamilyDef {
                id: "discrete-spaces".to_string(),
                name: "Discrete spaces".to_string(),
                aliases: vec!["discrete".to_string()],
                parameters: "a set X".to_string(),
                conditions: vec![],
                values: vec![FamilyValueDef {
                    id: "metrizable".to_string(),
                    property: Some("metrizable".to_string()),
                    condition: None,
                    value: true,
                    when: vec![],
                    lean: Some("discrete_metrizable".to_string()),
                    lean_proof: None,
                }],
                lean_binders: None,
                lean_space: None,
                lean_module: None,
                subject: "a discrete space".to_string(),
                parametric_kind: Some("discrete".to_string()),
            }],
            spaces: vec![
                SpaceDef {
                    id: "unit-interval".to_string(),
                    name: "Unit interval".to_string(),
                    aliases: vec!["I".to_string()],
                    subject: "the unit interval".to_string(),
                    family: None,
                    family_hypothesis: vec![],
                    construction: None,
                    requires: vec![],
                    lean_type: Some("Set.Icc (0 : ℝ) 1".to_string()),
                    lean_module: Some("TopologyByExample.Spaces.UnitInterval".to_string()),
                    lean_modules: vec![],
                    needs_shrink: false,
                    simplicity_rank: 9,
                    conditions: vec![],
                    facts: vec![
                        sf("compact", true, "inferInstance"),
                        sf("t2", true, "inferInstance"),
                        sf("connected", true, "inferInstance"),
                        sf("metrizable", true, "inferInstance"),
                        sf("countable", false, "not_countable_Icc"),
                    ],
                    pos_props: vec![],
                    neg_props: vec![],
                    independent_cases: vec![],
                    cardinals: vec![SpaceCardinalFact {
                        left: "size".to_string(),
                        op: "=".to_string(),
                        right: "c".to_string(),
                        lean: "mk_Icc".to_string(),
                        lean_modules: vec![],
                    }],
                },
                SpaceDef {
                    id: "omega-one".to_string(),
                    name: "First uncountable ordinal".to_string(),
                    aliases: vec!["omega_1".to_string()],
                    subject: "the first uncountable ordinal".to_string(),
                    family: None,
                    family_hypothesis: vec![],
                    construction: None,
                    requires: vec![],
                    lean_type: Some("Set.Iio Ordinal.omega1".to_string()),
                    lean_module: Some("TopologyByExample.Spaces.OpenOrdinalOmegaOne".to_string()),
                    lean_modules: vec![],
                    needs_shrink: true,
                    simplicity_rank: 21,
                    conditions: vec![],
                    facts: vec![
                        sf("compact", false, "not_compact_omega1"),
                        sf("t2", true, "inferInstance"),
                        sf("metrizable", false, "not_metrizable_omega1"),
                        sf("countable", false, "not_countable_omega1"),
                        sf("linearly-orderable", true, "inferInstance"),
                    ],
                    pos_props: vec![],
                    neg_props: vec![],
                    independent_cases: vec![],
                    cardinals: vec![SpaceCardinalFact {
                        left: "size".to_string(),
                        op: "=".to_string(),
                        right: "aleph1".to_string(),
                        lean: "mk_omega1".to_string(),
                        lean_modules: vec![],
                    }],
                },
                SpaceDef {
                    id: "discrete-two".to_string(),
                    name: "Two-point discrete space".to_string(),
                    aliases: vec![],
                    subject: "the two-point discrete space".to_string(),
                    family: Some("discrete-spaces".to_string()),
                    family_hypothesis: vec![],
                    construction: None,
                    requires: vec![],
                    lean_type: Some("Bool".to_string()),
                    lean_module: None,
                    lean_modules: vec![],
                    needs_shrink: false,
                    simplicity_rank: 3,
                    conditions: vec![],
                    facts: vec![
                        sf("compact", true, "inferInstance"),
                        sf("connected", false, "not_connected_bool"),
                        sf("metrizable", true, "inferInstance"),
                    ],
                    pos_props: vec![],
                    neg_props: vec![],
                    independent_cases: vec![],
                    cardinals: vec![],
                },
            ],
            implications: vec![
                ImplicationDef {
                    id: "compact-t2-implies-normal".to_string(),
                    name: "Every compact Hausdorff space is normal".to_string(),
                    axioms: vec![],
                    conditions: vec![],
                    hypotheses: vec![("compact".to_string(), true), ("t2".to_string(), true)],
                    conclusion: Some(("normal".to_string(), true)),
                    lean: Some("normalSpace_of_compactSpace_t2Space".to_string()),
                    lean_proof: None,
                    lean_expr: Some("normalSpace_of_compactSpace_t2Space".to_string()),
                    lean_modules: vec![],
                    is_induced: false,
                },
                ImplicationDef {
                    id: "lots-implies-suborderable".to_string(),
                    name: "Every linearly orderable space is suborderable".to_string(),
                    axioms: vec![],
                    conditions: vec![],
                    hypotheses: vec![("linearly-orderable".to_string(), true)],
                    conclusion: Some(("suborderable".to_string(), true)),
                    lean: Some("suborderable_of_linearlyOrderable".to_string()),
                    lean_proof: None,
                    lean_expr: Some("suborderable_of_linearlyOrderable".to_string()),
                    lean_modules: vec![],
                    is_induced: false,
                },
                ImplicationDef {
                    id: "no-uncountable-suborderable-biconnected".to_string(),
                    name: "No uncountable suborderable space is biconnected".to_string(),
                    axioms: vec![],
                    conditions: vec![],
                    hypotheses: vec![
                        ("countable".to_string(), false),
                        ("suborderable".to_string(), true),
                        ("biconnected".to_string(), true),
                    ],
                    conclusion: None,
                    lean: Some("not_biconnected_of_uncountable_suborderable".to_string()),
                    lean_proof: None,
                    lean_expr: Some("not_biconnected_of_uncountable_suborderable".to_string()),
                    lean_modules: vec![],
                    is_induced: false,
                },
            ],
            transfers: vec![],
            characterisations: vec![],
            cardinal_bridges: vec![CardinalBridgeDef {
                property: "countable".to_string(),
                left: "size".to_string(),
                op: "<=".to_string(),
                right: "aleph0".to_string(),
                lean: "Cardinal.mk_le_aleph0_iff".to_string(),
                lean_modules: vec![],
                domain: None,
            }],
            cardinal_rules: vec![],
            construction_cardinal_laws: vec![],
            relational_cardinal_laws: vec![],
            operator_relations: vec![
                OperatorRelationDef {
                    id: "sum-inl-clopen-embedding".to_string(),
                    operator: "sum".to_string(),
                    relation: "embeds".to_string(),
                    arg_index: 0,
                    embed_quals: EmbedQuals::CLOPEN,
                    map_quals: MapQuals::CONTINUOUS,
                    lean_embed_expr: "Topology.IsOpenEmbedding.isEmbedding isOpenEmbedding_inl"
                        .to_string(),
                    lean_qualified_proof: None,
                    embed_guard: None,
                    lean_closed_proof: Some(
                        "⟨Sum.inl, Topology.IsClosedEmbedding.inl⟩".to_string(),
                    ),
                    lean_open_proof: Some("⟨Sum.inl, Topology.IsOpenEmbedding.inl⟩".to_string()),
                    lean_clopen_proof: Some(
                        "⟨Sum.inl, Topology.IsClosedEmbedding.inl, Topology.IsOpenEmbedding.inl⟩"
                            .to_string(),
                    ),
                    lean_bare_proof: Some(
                        "⟨Sum.inl, Topology.IsOpenEmbedding.inl.isEmbedding⟩".to_string(),
                    ),
                    lean_module: String::new(),
                    desc: "clopen summand embedding (left)".to_string(),
                },
                OperatorRelationDef {
                    id: "sum-inr-clopen-embedding".to_string(),
                    operator: "sum".to_string(),
                    relation: "embeds".to_string(),
                    arg_index: 1,
                    embed_quals: EmbedQuals::CLOPEN,
                    map_quals: MapQuals::CONTINUOUS,
                    lean_embed_expr: "Topology.IsOpenEmbedding.isEmbedding isOpenEmbedding_inr"
                        .to_string(),
                    lean_qualified_proof: None,
                    embed_guard: None,
                    lean_closed_proof: Some(
                        "⟨Sum.inr, Topology.IsClosedEmbedding.inr⟩".to_string(),
                    ),
                    lean_open_proof: Some("⟨Sum.inr, Topology.IsOpenEmbedding.inr⟩".to_string()),
                    lean_clopen_proof: Some(
                        "⟨Sum.inr, Topology.IsClosedEmbedding.inr, Topology.IsOpenEmbedding.inr⟩"
                            .to_string(),
                    ),
                    lean_bare_proof: Some(
                        "⟨Sum.inr, Topology.IsOpenEmbedding.inr.isEmbedding⟩".to_string(),
                    ),
                    lean_module: String::new(),
                    desc: "clopen summand embedding (right)".to_string(),
                },
            ],
            product_sum_comparisons: vec![],
            universal_relations: vec![],
            relational_transfers: vec![
                RelationalPropTransfer {
                    id: "hereditary-metrizable".to_string(),
                    relation: "embeds".to_string(),
                    embedding_forward: false,
                    embed_quals: EmbedQuals::BARE,
                    map_quals: MapQuals::CONTINUOUS,
                    premise_prop: "metrizable".to_string(),
                    conclusion_prop: "metrizable".to_string(),
                    guards: vec![],
                    lean_term: "hf.metrizableSpace".to_string(),
                    lean_module: "Mathlib.Topology.Metrizable.Basic".to_string(),
                },
                RelationalPropTransfer {
                    id: "hereditary-suborderable".to_string(),
                    relation: "embeds".to_string(),
                    embedding_forward: false,
                    embed_quals: EmbedQuals::BARE,
                    map_quals: MapQuals::CONTINUOUS,
                    premise_prop: "suborderable".to_string(),
                    conclusion_prop: "suborderable".to_string(),
                    guards: vec![],
                    lean_term: "suborderable_of_isEmbedding hf".to_string(),
                    lean_module: "TopologyByExample.Theorems.Order".to_string(),
                },
            ],
            concrete_relations: vec![],
            open_problems: vec![],
            problem_links: vec![],
        }
    }

    #[test]
    fn test_existential_witness() {
        let engine = QueryEngine::from_kb(sample_kb());
        let res = engine
            .run("exists(x, connected(x) & compact(x))", SearchBudget::default(), false)
            .unwrap();
        assert!(matches!(res, QueryResult::Yes { .. }), "got {res:?}");
    }

    #[test]
    fn test_candidate_search_stops_on_falsified_implication() {
        let engine = QueryEngine::from_kb(sample_kb());
        let env = env::DpllEnv::new(&engine.index, Default::default());
        let candidates = |input| {
            let query = engine.parse(input).unwrap();
            let ast::Formula::Quant { var, body, .. } = query.formula else {
                panic!("expected an existential query");
            };
            search::generate_space_candidates(
                &env,
                &var,
                &body.to_nnf(),
                &["z".to_string()],
                &[],
                &engine.index,
                SearchBudget::default(),
                search::Deadline::from_ms(0),
                None,
            )
            .unwrap()
        };
        // A bound variable normally gets tried even without a named match.
        // Here the three distinct literals already falsify compact ∧ T₂ → normal.
        assert!(!candidates("exists(x, compact(x) & t2(x))").is_empty());
        assert!(candidates("exists(x, compact(x) & t2(x) & ~normal(x))").is_empty());
    }

    #[test]
    fn test_universal_theorem_yes() {
        let engine = QueryEngine::from_kb(sample_kb());
        let res = engine
            .run(
                "forall(x, compact(x) & t2(x) -> normal(x))",
                SearchBudget::default(),
                false,
            )
            .unwrap();
        assert!(matches!(res, QueryResult::Yes { .. }), "got {res:?}");
    }

    #[test]
    fn test_multi_space_relational_refutation() {
        let engine = QueryEngine::from_kb(sample_kb());
        let res = engine
            .run(
                "exists(x, y, ~countable(x) & second-countable(x) & biconnected(x) & ~metrizable(y) & linearly-orderable(y) & embeds(x, y))",
                SearchBudget::default(),
                false,
            )
            .unwrap();
        assert!(matches!(res, QueryResult::No { .. }), "got {res:?}");
    }

    #[test]
    fn dense_embeddings_propagate_in_the_declared_direction() {
        let mut kb = sample_kb();
        let mut rule = kb.relational_transfers[0].clone();
        let mut legacy = serde_json::to_value(&rule).unwrap();
        legacy.as_object_mut().unwrap().remove("embedding_forward");
        let decoded: RelationalPropTransfer = serde_json::from_value(legacy).unwrap();
        assert_eq!(decoded.endpoints("sub", "ambient"), ("ambient", "sub"));
        rule.id = "dense-connected".into();
        rule.embedding_forward = true;
        rule.embed_quals = EmbedQuals::DENSE;
        rule.premise_prop = "connected".into();
        rule.conclusion_prop = "connected".into();
        rule.lean_module = "Mathlib.Topology.Connected.Basic".into();
        rule.lean_term = "hdense.preconnectedSpace hf.continuous".into();
        kb.relational_transfers.push(rule);
        let engine = QueryEngine::from_kb(kb);
        let proves = |s| matches!(
            engine.run(s, SearchBudget::default(), false).unwrap(),
            QueryResult::Yes { .. }
        );
        assert!(proves("forall(x, y, (embeds(dense, x, y) & connected(x)) -> connected(y))"));
        assert!(!proves("forall(x, y, (embeds(dense, x, y) & connected(y)) -> connected(x))"));
        assert!(!proves("forall(x, y, (embeds(x, y) & connected(x)) -> connected(y))"));
    }

    #[test]
    fn test_exists_forall_non_embeddable() {
        let engine = QueryEngine::from_kb(sample_kb());
        let res = engine
            .run(
                "exists(x, ~countable(x) & forall(y, metrizable(y) -> ~embeds(x, y)))",
                SearchBudget::default(),
                false,
            )
            .unwrap();
        assert!(matches!(res, QueryResult::Yes { .. }), "got {res:?}");
    }

    #[test]
    fn test_forall_exists_larger_closed_extension() {
        let engine = QueryEngine::from_kb(sample_kb());
        let res = engine
            .run(
                "forall(x, exists(y, embeds(closed, x, y) & |y| > |x|))",
                SearchBudget::default(),
                false,
            )
            .unwrap();
        assert!(matches!(res, QueryResult::Yes { .. }), "got {res:?}");
    }

    #[test]
    fn test_cardinal_axiom_ch_sweep() {
        let engine = QueryEngine::from_kb(sample_kb());
        // `|omega_1| < |I|` is independent of ZFC (false under CH, true under ~CH)!
        let res = engine
            .run("|omega_1| < |I|", SearchBudget::default(), true)
            .unwrap();
        assert!(matches!(res, QueryResult::Independent { .. }), "got {res:?}");
    }

    #[test]
    fn test_universal_power_candidates_filtered_by_required_props() {
        let mut kb = sample_kb();
        kb.spaces.push(SpaceDef {
            id: "sierpinski-space".to_string(),
            name: "Sierpinski space".to_string(),
            aliases: vec![],
            subject: "the Sierpinski space".to_string(),
            family: None,
            family_hypothesis: vec![],
            construction: None,
            requires: vec![],
            lean_type: Some("Sierpinski".to_string()),
            lean_module: None,
            lean_modules: vec![],
            needs_shrink: false,
            simplicity_rank: 4,
            conditions: vec![],
            facts: vec![
                SpaceFact {
                    property: "compact".to_string(),
                    value: true,
                    lean: Some("inferInstance".to_string()),
                    lean_proof: None,
                    lean_expr: Some("inferInstance".to_string()),
                    lean_modules: vec![],
                    direct: true,
                    from_family: None,
                },
                SpaceFact {
                    property: "t2".to_string(),
                    value: false,
                    lean: Some("not_t2_sierpinski".to_string()),
                    lean_proof: None,
                    lean_expr: Some("not_t2_sierpinski".to_string()),
                    lean_modules: vec![],
                    direct: true,
                    from_family: None,
                },
            ],
            pos_props: vec![],
            neg_props: vec![],
            independent_cases: vec![],
            cardinals: vec![],
        });
        kb.relational_transfers.push(RelationalPropTransfer {
            id: "hereditary-t2".to_string(),
            relation: "embeds".to_string(),
            embedding_forward: false,
            embed_quals: EmbedQuals::BARE,
            map_quals: MapQuals::CONTINUOUS,
            premise_prop: "t2".to_string(),
            conclusion_prop: "t2".to_string(),
            guards: vec![],
            lean_term: "hf.t2Space".to_string(),
            lean_module: "Mathlib.Topology.Separation.Hausdorff".to_string(),
        });
        kb.universal_relations.push(UniversalRelationLaw {
            id: "universal-alexandroff-cube".to_string(),
            relation: "embeds".to_string(),
            embed_quals: EmbedQuals::BARE,
            map_quals: MapQuals::CONTINUOUS,
            universal_space: UniversalSpacePattern::Power {
                base: "named:sierpinski-space".to_string(),
            },
            required_props: vec![],
            required_conds: vec![],
            card_func: Some("weight".to_string()),
            card_bound: Some("exp".to_string()),
            lean_term: "alexandroffCube".to_string(),
            lean_module: String::new(),
            theorem_id: None,
            desc: "Alexandroff cube".to_string(),
        });
        kb.universal_relations.push(UniversalRelationLaw {
            id: "universal-tychonoff-cube".to_string(),
            relation: "embeds".to_string(),
            embed_quals: EmbedQuals::BARE,
            map_quals: MapQuals::CONTINUOUS,
            universal_space: UniversalSpacePattern::Power {
                base: "named:unit-interval".to_string(),
            },
            required_props: vec![],
            required_conds: vec![],
            card_func: Some("weight".to_string()),
            card_bound: Some("exp".to_string()),
            lean_term: "tychonoffCube".to_string(),
            lean_module: String::new(),
            theorem_id: None,
            desc: "Tychonoff cube".to_string(),
        });

        let engine = QueryEngine::from_kb(kb);
        let env = env::DpllEnv::new(&engine.index, Default::default());
        let budget = SearchBudget {
            max_candidates_per_var: 3,
            ..Default::default()
        };

        // Concrete bounds: non-Hausdorff Sierpinski cubes must be rejected rather than
        // filling the 3-candidate cap ahead of Tychonoff cubes.
        let q1 = engine
            .parse(
                "exists(x, compact(x) & t2(x) & forall(y, (weight(y) <= aleph_1 & weight(y) <= c & weight(y) <= 2^c) -> embeds(y, x)))",
            )
            .unwrap();
        let ast::Formula::Quant { var, body, .. } = q1.formula else {
            panic!("expected existential query");
        };
        let cands1 = search::generate_space_candidates(
            &env,
            &var,
            &body.to_nnf(),
            &[],
            &[],
            &engine.index,
            budget,
            search::Deadline::from_ms(0),
            None,
        )
        .unwrap();
        assert!(
            matches!(
                cands1.first(),
                Some(ast::SpaceExpr::Power { base, .. })
                    if matches!(base.as_ref(), ast::SpaceExpr::Named { id } if id == "unit-interval")
            ),
            "expected unit-interval power first, got {cands1:?}"
        );
        assert!(
            !cands1.iter().any(|c| matches!(
                c,
                ast::SpaceExpr::Power { base, .. }
                    if matches!(base.as_ref(), ast::SpaceExpr::Named { id } if id == "sierpinski-space")
            )),
            "expected non-Hausdorff Sierpinski cubes to be filtered out, got {cands1:?}"
        );

        // Parametric cardinal variable `k`: `unit-interval^k` proves `compact & t2`
        // unconditionally, so it must rank ahead of `sierpinski-space^k`.
        let q2 = engine
            .parse(
                "forall(k : card, exists(x, compact(x) & t2(x) & forall(y, (weight(y) <= k & weight(y) <= 2^k) -> embeds(y, x))))",
            )
            .unwrap();
        let ast::Formula::Quant { body: inner, .. } = q2.formula else {
            panic!("expected forall query");
        };
        let ast::Formula::Quant { var, body, .. } = *inner else {
            panic!("expected inner existential query");
        };
        let cands2 = search::generate_space_candidates(
            &env,
            &var,
            &body.to_nnf(),
            &[],
            &["k".to_string()],
            &engine.index,
            budget,
            search::Deadline::from_ms(0),
            None,
        )
        .unwrap();
        assert!(
            matches!(
                cands2.first(),
                Some(ast::SpaceExpr::Power { base, exp })
                    if matches!(base.as_ref(), ast::SpaceExpr::Named { id } if id == "unit-interval")
                        && matches!(exp.as_ref(), ast::CardExpr::Var { name } if name == "k")
            ),
            "expected unit-interval^k ranked first, got {cands2:?}"
        );
    }

    #[test]
    fn test_impact_reports_when_the_deadline_cut_it_short() {
        let mut kb = sample_kb();
        kb.open_problems.push(OpenProblemDef {
            id: "TEST-OP-1".to_string(),
            title: "A compact connected biconnected space".to_string(),
            kind: "existence".to_string(),
            facts: vec![
                ("compact".to_string(), true),
                ("connected".to_string(), true),
                ("biconnected".to_string(), true),
            ],
            carrier: None,
            counterexample: false,
            necessary_only: false,
            resolved: None,
            domain: String::new(),
            tier: String::new(),
        });
        let engine = QueryEngine::from_kb(kb);
        let expired = search::Deadline::from_ms(1);
        while !expired.is_expired() {
            std::thread::sleep(std::time::Duration::from_millis(1));
        }
        let impact = |input: &str, deadline| {
            let query = engine.parse(input).unwrap();
            impact::analyze_impact(&query.formula, &engine.index, &Default::default(), deadline)
        };
        let ids = |side: &[impact::ResolvedOpenProblem]| -> Vec<String> {
            side.iter().map(|p| p.id.clone()).collect()
        };

        // Excluding compact biconnected spaces refutes the open problem, on the NO side of the
        // existential query and on the YES side of its negation.
        let exists = "exists(x, compact(x) & biconnected(x))";
        let forall = "forall(x, compact(x) -> ~biconnected(x))";
        let full = impact(exists, search::Deadline::from_ms(0));
        assert!(!full.incomplete);
        assert_eq!(ids(&full.if_no), ["TEST-OP-1"]);
        let cut = impact(exists, expired);
        assert!(cut.incomplete);
        assert!(cut.if_no.is_empty());

        let full = impact(forall, search::Deadline::from_ms(0));
        assert!(!full.incomplete);
        assert_eq!(ids(&full.if_yes), ["TEST-OP-1"]);
        let cut = impact(forall, expired);
        assert!(cut.incomplete);
        assert!(cut.if_yes.is_empty());

        // The flag reaches the query result and its JSON.
        let res = engine
            .run(exists, SearchBudget { timeout_ms: 0, ..SearchBudget::default() }, false)
            .unwrap();
        let json = serde_json::to_value(&res).unwrap();
        assert_eq!(json["status"], "unknown");
        assert_eq!(json["impact"]["incomplete"], false);
        assert_eq!(json["impact"]["if_no"][0]["id"], "TEST-OP-1");
        assert_eq!(serde_json::to_value(&cut).unwrap()["incomplete"], true);
    }

    /// `sample_kb` with a biconnected space for each given axiom, which it needs to exist.
    fn sample_kb_with_conditional_spaces(axioms: &[(&str, &str)]) -> KnowledgeBase {
        let mut kb = sample_kb();
        for (id, axiom) in axioms {
            let mut sp = kb.spaces[0].clone();
            sp.id = id.to_string();
            sp.name = id.to_string();
            sp.aliases = vec![];
            sp.requires = vec![axiom.to_string()];
            sp.simplicity_rank = 30;
            let mut fact = sp.facts[0].clone();
            fact.property = "biconnected".to_string();
            sp.facts.push(fact);
            kb.spaces.push(sp);
        }
        kb
    }

    const BOTH: [(&str, &str); 2] = [("ch-space", "ch"), ("not-ch-space", "~ch")];

    /// Add the theorem that `axiom` rules out biconnected spaces.
    fn forbid_biconnected(kb: &mut KnowledgeBase, axiom: &str) {
        let mut law = kb.implications[2].clone();
        law.id = "no-biconnected".to_string();
        law.axioms = vec![axiom.to_string()];
        law.hypotheses = vec![("biconnected".to_string(), true)];
        kb.implications.push(law);
    }

    const ALL_MATCHES: SearchBudget = SearchBudget {
        max_construction_depth: 0,
        max_construction_nodes: 0,
        max_candidates_per_var: 120,
        max_prover_nodes: 2000,
        timeout_ms: 0,
        max_witnesses: Some(200),
        include_partial: true,
    };

    /// Stop `input` at every deadline check in turn, and check that whatever differs from the full
    /// answer is marked. Returns the full answer and the distinct cut answers, as JSON.
    fn cut_everywhere(
        engine: &QueryEngine,
        input: &str,
    ) -> (serde_json::Value, Vec<serde_json::Value>) {
        const LISTS: [&str; 5] =
            ["matches", "conditional_matches", "partial_matches", "yes_matches", "no_matches"];
        let query = engine.parse(input).unwrap();
        let run = |deadline| {
            prover::evaluate_query_within(&query, &engine.index, ALL_MATCHES, true, deadline)
                .map(|res| serde_json::to_value(&res).unwrap())
        };
        let ample = 1_000_000;
        let deadline = search::Deadline::after_checks(ample);
        let full = run(deadline).unwrap();
        let used = ample - deadline.checks_left();
        assert!(used > 0);
        assert_eq!(full["matches_incomplete"], false, "{input}");
        assert_ne!(full["conditional_incomplete"], true, "{input}");

        let mut cuts = Vec::new();
        for checks in 0..used {
            let Ok(cut) = run(search::Deadline::after_checks(checks)) else {
                continue;
            };
            let context = format!("{input} stopped after {checks} checks: {cut}");
            if cut["conditional_incomplete"] != true {
                assert_eq!(cut["status"], full["status"], "{context}");
                assert_eq!(cut["conditional"], full["conditional"], "{context}");
            }
            if cut["status"] == full["status"] && cut["matches_incomplete"] != true {
                for list in LISTS {
                    assert_eq!(cut[list], full[list], "{list}: {context}");
                }
            }
            if !cuts.contains(&cut) {
                cuts.push(cut);
            }
        }
        (full, cuts)
    }

    #[test]
    fn test_sweep_reports_when_the_deadline_cut_it_short() {
        let engine = QueryEngine::from_kb(sample_kb_with_conditional_spaces(&BOTH));

        // An independent answer that the deadline turned into an unknown one says so.
        let (full, cuts) = cut_everywhere(&engine, "|omega_1| < |I|");
        assert_eq!(full["status"], "independent");
        assert!(cuts
            .iter()
            .any(|c| c["status"] == "unknown" && c["conditional_incomplete"] == true));

        // Likewise for a lost conditional answer.
        let (full, cuts) = cut_everywhere(&engine, "exists(x, compact(x) & biconnected(x))");
        assert_eq!(full["status"], "unknown");
        assert_eq!(full["conditional"].as_array().unwrap().len(), 1);
        assert!(cuts.iter().any(|c| c["conditional"].as_array().unwrap().is_empty()
            && c["conditional_incomplete"] == true));
        // Every requirement is a property, so the examples are looked up and never cut.
        assert_eq!(full["conditional_matches"].as_array().unwrap().len(), 2);
        assert!(cuts.iter().all(|c| c["matches_incomplete"] == false));

        // Nothing is swept, so nothing was cut.
        let query = engine.parse("|omega_1| < |I|").unwrap();
        let res = evaluate_query(&query, &engine.index, ALL_MATCHES, false).unwrap();
        assert_eq!(serde_json::to_value(&res).unwrap()["conditional_incomplete"], false);
    }

    #[test]
    fn test_sweep_reports_a_cut_of_either_side_alone() {
        let conditional_on_ch = sample_kb_with_conditional_spaces(&BOTH[..1]);
        let mut refuted_under_ch = sample_kb();
        forbid_biconnected(&mut refuted_under_ch, "ch");
        let exists = "exists(x, compact(x) & biconnected(x))";
        let forall = "forall(x, compact(x) -> ~biconnected(x))";
        for (kb, input, answer) in [
            (conditional_on_ch.clone(), exists, "yes"),
            (conditional_on_ch, forall, "no"),
            (refuted_under_ch.clone(), exists, "no"),
            (refuted_under_ch, forall, "yes"),
        ] {
            let (full, cuts) = cut_everywhere(&QueryEngine::from_kb(kb), input);
            assert_eq!(full["status"], "unknown");
            assert_eq!(full["conditional"].as_array().unwrap().len(), 1);
            assert_eq!(full["conditional"][0]["answer"], answer);
            assert!(cuts.iter().any(|c| c["conditional_incomplete"] == true));
        }
    }

    #[test]
    fn test_matches_report_when_the_deadline_cut_them_short() {
        let engine = QueryEngine::from_kb(sample_kb_with_conditional_spaces(&BOTH));
        let shorter = |full: &serde_json::Value, cuts: &[serde_json::Value], list: &str| {
            let len = |v: &serde_json::Value| v[list].as_array().map_or(0, Vec::len);
            assert!(len(full) > 0, "{list}: {full}");
            assert!(
                cuts.iter().any(|c| len(c) < len(full) && c["matches_incomplete"] == true),
                "{list} was never cut: {cuts:?}"
            );
        };

        let (full, cuts) = cut_everywhere(&engine, "exists(x, t2(x) & |x| >= c)");
        assert_eq!(full["status"], "yes");
        shorter(&full, &cuts, "matches");
        shorter(&full, &cuts, "conditional_matches");

        let (full, cuts) = cut_everywhere(&engine, "exists(x, y, connected(x) & embeds(x, y))");
        assert_eq!(full["status"], "yes");
        shorter(&full, &cuts, "matches");

        let (full, cuts) =
            cut_everywhere(&engine, "exists(x, biconnected(x) & t2(x) & |x| >= c)");
        assert_eq!(full["status"], "unknown");
        shorter(&full, &cuts, "conditional_matches");

        let (full, cuts) = cut_everywhere(
            &engine,
            "exists(x, second-countable(x) & ~connected(x) & t2(x) & |x| >= c)",
        );
        assert_eq!(full["status"], "unknown");
        shorter(&full, &cuts, "partial_matches");

        let mut kb = sample_kb_with_conditional_spaces(&BOTH[..1]);
        forbid_biconnected(&mut kb, "~ch");
        let (full, cuts) = cut_everywhere(
            &QueryEngine::from_kb(kb),
            "exists(x, biconnected(x) & t2(x) & |x| >= c)",
        );
        assert_eq!(full["status"], "independent");
        shorter(&full, &cuts, "yes_matches");

        // For two variables only `matches` is collected, and an unknown answer does not have it.
        let (full, cuts) = cut_everywhere(
            &engine,
            "exists(x, y, second-countable(x) & ~connected(x) & t2(x) & |x| >= c & embeds(x, y))",
        );
        assert_eq!(full["status"], "unknown");
        assert!(cuts.iter().all(|c| c["matches_incomplete"] == false));
    }

    #[test]
    fn test_no_verdict_is_lost_silently_in_a_search_for_candidates() {
        let mut kb = sample_kb();
        for (op, needs, gives) in [
            ("double", "t2", vec![("second-countable", true), ("t2", false)]),
            ("cone", "second-countable", vec![("biconnected", true)]),
        ] {
            let mut def = kb.operators[0].clone();
            def.id = op.to_string();
            def.arity = 1;
            def.lean = Some(format!("{op} {{arg1}}"));
            kb.operators.push(def);
            let lit = |role: &str, property: &str, positive| TransferLit {
                role: role.to_string(),
                property: property.to_string(),
                positive,
            };
            kb.transfers.push(TransferDef {
                id: format!("{op}-of-{needs}"),
                name: String::new(),
                operator: op.to_string(),
                axioms: vec![],
                rule: None,
                rule_property: None,
                conditions: vec![],
                clauses: gives
                    .into_iter()
                    .map(|(property, value)| TransferClause {
                        literals: vec![lit("arg1", needs, false), lit("result", property, value)],
                        conditions: vec![],
                        lean: Some(format!("{op}_{needs}")),
                    })
                    .collect(),
                lean: Some(format!("{op}_{needs}")),
                lean_proof: None,
                lean_expr: None,
                exchange: None,
                forward_lean_expr: None,
                lean_modules: vec![],
                hypothetical: false,
            });
        }
        let engine = QueryEngine::from_kb(kb);
        for input in [
            // Every named space is Hausdorff, so only a construction such as double(I) can be x.
            "exists(x, biconnected(cone(x)) & ~t2(x))",
            // No seed space is noncompact, so every member comes from the candidate search.
            "exists(f : family, forall(x in f, ~compact(x) & t2(x)) & ~metrizable(prod(f)))",
        ] {
            let query = engine.parse(input).unwrap();
            let run = |deadline| {
                let budget = SearchBudget::default();
                prover::evaluate_query_within(&query, &engine.index, budget, false, deadline)
            };
            let ample = 1_000_000;
            let deadline = search::Deadline::after_checks(ample);
            assert!(matches!(run(deadline).unwrap(), QueryResult::Yes { .. }), "{input}");
            for checks in 0..ample - deadline.checks_left() {
                // Either a time-out or the full answer.
                if let Ok(cut) = run(search::Deadline::after_checks(checks)) {
                    assert!(matches!(cut, QueryResult::Yes { .. }), "{input}: {checks} checks");
                }
            }
        }
    }

    #[test]
    fn test_a_time_out_in_a_family_member_search_is_an_error() {
        // No seed space is noncompact, so every member comes from the candidate search.
        let exists = "exists(f : family, forall(x in f, ~compact(x) & t2(x)) & ~metrizable(prod(f)))";
        let forall = "forall(f : family, forall(x in f, ~compact(x) & t2(x)) -> metrizable(prod(f)))";
        let engine = QueryEngine::from_kb(sample_kb());
        for input in [exists, forall] {
            let query = engine.parse(input).unwrap();
            let run = |deadline| {
                let budget = SearchBudget::default();
                prover::evaluate_query_within(&query, &engine.index, budget, false, deadline)
            };
            let ample = 1_000_000;
            let deadline = search::Deadline::after_checks(ample);
            let full = run(deadline).unwrap();
            assert_eq!(matches!(full, QueryResult::Yes { .. }), input == exists, "{input}");
            assert_eq!(matches!(full, QueryResult::No { .. }), input == forall, "{input}");
            let used = ample - deadline.checks_left();
            assert!(used > 0);
            for checks in 0..used {
                let cut = run(search::Deadline::after_checks(checks));
                let Err(message) = cut else {
                    panic!("{input} stopped after {checks} checks: {cut:?}");
                };
                assert!(message.starts_with("query timed out after"), "{message}");
            }
        }
    }

    #[test]
    fn test_ordinary_limits_do_not_mark_the_matches_incomplete() {
        let mut kb = sample_kb();
        for i in 0..150 {
            let mut sp = kb.spaces[0].clone();
            sp.id = format!("interval-{i}");
            sp.aliases = vec![];
            kb.spaces.push(sp);
        }
        let engine = QueryEngine::from_kb(kb);
        let run = |input: &str, max_witnesses| {
            let budget = SearchBudget { max_witnesses: Some(max_witnesses), ..ALL_MATCHES };
            serde_json::to_value(engine.run(input, budget, true).unwrap()).unwrap()
        };
        // Enough examples found, for one variable and for two.
        for input in ["exists(x, t2(x) & |x| >= c)", "exists(x, y, connected(x) & embeds(x, y))"] {
            let res = run(input, 2);
            assert_eq!(res["matches"].as_array().unwrap().len(), 2);
            assert_eq!(res["matches_incomplete"], false);
        }
        // The cap of 120 checked spaces.
        let res = run("exists(x, t2(x) & |x| >= c)", 500);
        assert!(res["matches"].as_array().unwrap().len() <= 120);
        assert_eq!(res["matches_incomplete"], false);
    }
}
