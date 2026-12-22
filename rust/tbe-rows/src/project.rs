//! Ad-hoc property-set SAT projection and exact projected `#SAT` model counting in pure Rust.

use std::collections::{BTreeMap, BTreeSet, HashMap, HashSet};

use batsat::{lbool, BasicSolver, Lit, SolverInterface, Var};

use crate::snapshot::{SpaceProfile, TheoryData};
use crate::table::{RowInput, RowStatus, StudyTable};

#[inline]
fn to_batsat_lit(vars: &[Var], signed: i32) -> Lit {
    let idx = (signed.unsigned_abs() as usize) - 1;
    Lit::new(vars[idx], signed > 0)
}

fn build_solver(num_vars: usize, clauses: &[Vec<i32>]) -> (BasicSolver, Vec<Var>) {
    let mut solver = BasicSolver::default();
    let mut vars = Vec::with_capacity(num_vars);
    for _ in 0..num_vars {
        vars.push(solver.new_var_default());
    }
    let mut buf = Vec::new();
    for cl in clauses {
        buf.clear();
        for &l in cl {
            buf.push(to_batsat_lit(&vars, l));
        }
        solver.add_clause_reuse(&mut buf);
    }
    (solver, vars)
}

/// Project the canonical ZFC + conditional theory onto an arbitrary `(properties, ambient)` set,
/// returning a full first-class `StudyTable` with ZFC witnesses, conditional witnesses,
/// conditional refutations, and independence classified accurately.
pub fn project_study(
    theory: &TheoryData,
    properties: &[String],
    ambient: &[String],
    candidate_limit: usize,
) -> Result<StudyTable, String> {
    if properties.is_empty() {
        return Err("project_study requires at least one property".into());
    }
    let prop_to_id: HashMap<&str, usize> = theory
        .properties
        .iter()
        .enumerate()
        .map(|(i, p)| (p.as_str(), i))
        .collect();

    let mut prop_ids = Vec::with_capacity(properties.len());
    let mut seen_props = HashSet::new();
    for p in properties {
        let &pid = prop_to_id
            .get(p.as_str())
            .ok_or_else(|| format!("unknown canonical property {p:?}"))?;
        if !seen_props.insert(pid) {
            return Err(format!("duplicate property {p:?}"));
        }
        prop_ids.push(pid);
    }

    let mut amb_ids = Vec::with_capacity(ambient.len());
    for a in ambient {
        let &aid = prop_to_id
            .get(a.as_str())
            .ok_or_else(|| format!("unknown ambient property {a:?}"))?;
        if seen_props.contains(&aid) {
            return Err(format!("ambient property {a:?} is also in properties"));
        }
        amb_ids.push(aid);
    }

    let num_vars = theory.properties.len() + theory.conditions.len();
    let mut base_clauses = theory.zfc_clauses.clone();
    for &aid in &amb_ids {
        base_clauses.push(vec![(aid as i32) + 1]);
    }

    // 1. Enumerate ZFC-consistent projections via blocking clauses.
    let (mut solver, vars) = build_solver(num_vars, &base_clauses);
    let mut patterns: Vec<String> = Vec::new();
    let mut block = Vec::with_capacity(prop_ids.len());
    while solver.solve_limited(&[]) == lbool::TRUE {
        let mut pat = String::with_capacity(prop_ids.len());
        block.clear();
        for &pid in &prop_ids {
            let val = solver.value_var(vars[pid]) == lbool::TRUE;
            pat.push(if val { '1' } else { '0' });
            block.push(Lit::new(vars[pid], !val));
        }
        patterns.push(pat);
        if patterns.len() > candidate_limit {
            return Err(format!(
                "projected candidate count exceeded limit {candidate_limit}; \
                 use count_projected() for exact counting or add ambient/filter constraints"
            ));
        }
        solver.add_clause_reuse(&mut block);
    }
    patterns.sort();

    // Helper: match a space profile against ambient + all target properties.
    let match_profile = |sp: &SpaceProfile| -> Option<String> {
        for &aid in &amb_ids {
            if sp.pos_props.binary_search(&(aid as u32)).is_err() {
                return None;
            }
        }
        let mut pat = String::with_capacity(prop_ids.len());
        for &pid in &prop_ids {
            let u = pid as u32;
            if sp.pos_props.binary_search(&u).is_ok() {
                pat.push('1');
            } else if sp.neg_props.binary_search(&u).is_ok() {
                pat.push('0');
            } else {
                return None;
            }
        }
        Some(pat)
    };

    // 2. Match ZFC witnesses.
    let mut zfc_wit: HashMap<String, String> = HashMap::new();
    for sp in &theory.zfc_spaces {
        if let Some(pat) = match_profile(sp) {
            zfc_wit.entry(pat).or_insert_with(|| sp.name.clone());
        }
    }

    // 3. Match conditional witnesses per consistent axiom context.
    let mut cond_wit: HashMap<String, Vec<(u32, String)>> = HashMap::new();
    for (cid, sp) in &theory.cond_spaces {
        if let Some(pat) = match_profile(sp) {
            let entry = cond_wit.entry(pat).or_default();
            if !entry.iter().any(|(c, _)| c == cid) {
                entry.push((*cid, sp.name.clone()));
            }
        }
    }

    // 4. Conditional refutations per consistent axiom context via incremental SAT.
    let mut clauses_by_ctx: BTreeMap<u32, Vec<(String, Vec<i32>)>> = BTreeMap::new();
    for (cid, tid, cl) in &theory.cond_clauses {
        clauses_by_ctx
            .entry(*cid)
            .or_default()
            .push((tid.clone(), cl.clone()));
    }

    let mut cond_ref: HashMap<String, Vec<(u32, String)>> = HashMap::new();
    let mut assumptions = Vec::with_capacity(prop_ids.len());
    for (cid, ctx_clauses) in clauses_by_ctx {
        let mut combined = base_clauses.clone();
        for (_, cl) in &ctx_clauses {
            combined.push(cl.clone());
        }
        let (mut csolver, cvars) = build_solver(num_vars, &combined);
        let label = if ctx_clauses.len() == 1 {
            ctx_clauses[0].0.clone()
        } else {
            format!("ctx:{}", theory.axiom_contexts[cid as usize].join("+"))
        };
        for pat in &patterns {
            if zfc_wit.contains_key(pat) {
                continue;
            }
            assumptions.clear();
            for (&pid, &b) in prop_ids.iter().zip(pat.as_bytes()) {
                assumptions.push(Lit::new(cvars[pid], b == b'1'));
            }
            if csolver.solve_limited(&assumptions) == lbool::FALSE {
                cond_ref
                    .entry(pat.clone())
                    .or_default()
                    .push((cid, label.clone()));
            }
        }
    }

    // 5. Assemble RowInputs with exact 5-way status partition.
    let mut rows = Vec::with_capacity(patterns.len());
    for pat in patterns {
        if let Some(rec) = zfc_wit.remove(&pat) {
            rows.push(RowInput {
                pattern: pat,
                status: RowStatus::ZfcWitness,
                open_problems: vec![],
                witness_ctx_ids: vec![],
                refute_ctx_ids: vec![],
                zfc_recipe: Some(rec),
                cond_witnesses: vec![],
                cond_refutations: vec![],
                pending_on: vec![],
            });
            continue;
        }
        let cw = cond_wit.remove(&pat).unwrap_or_default();
        let cr = cond_ref.remove(&pat).unwrap_or_default();
        let status = match (!cw.is_empty(), !cr.is_empty()) {
            (true, true) => RowStatus::Independent,
            (true, false) => RowStatus::CondWitnessOnly,
            (false, true) => RowStatus::CondRefutedOnly,
            (false, false) => RowStatus::Unresolved,
        };
        let witness_ctx_ids = cw.iter().map(|(c, _)| *c).collect();
        let refute_ctx_ids = cr.iter().map(|(c, _)| *c).collect();
        rows.push(RowInput {
            pattern: pat,
            status,
            open_problems: vec![],
            witness_ctx_ids,
            refute_ctx_ids,
            zfc_recipe: None,
            cond_witnesses: cw,
            cond_refutations: cr,
            pending_on: vec![],
        });
    }

    let id = format!("projected({})", properties.join(","));
    StudyTable::build(
        id.clone(),
        id,
        "projected".into(),
        properties.to_vec(),
        ambient.to_vec(),
        999,
        false,
        true,
        theory.axiom_contexts.clone(),
        rows,
    )
}

// ---------------------------------------------------------------------------
// Exact projected `#SAT` model counter (sharpSAT/Cachet style, ported from modelcount.py)

type Clause = Vec<i32>;

struct SharpSat {
    project: HashSet<i32>,
    cache: HashMap<Vec<Clause>, u128>,
    pub nodes: usize,
    pub cache_hits: usize,
    pub sat_calls: usize,
}

impl SharpSat {
    fn new(project: HashSet<i32>) -> Self {
        Self {
            project,
            cache: HashMap::new(),
            nodes: 0,
            cache_hits: 0,
            sat_calls: 0,
        }
    }

    fn propagate(mut clauses: Vec<Clause>, assigned: &mut HashSet<i32>) -> Option<Vec<Clause>> {
        loop {
            let mut new_units: HashSet<i32> = HashSet::new();
            for c in &clauses {
                if c.is_empty() {
                    return None;
                }
                if c.len() == 1 {
                    let l = c[0];
                    if new_units.contains(&-l) {
                        return None;
                    }
                    new_units.insert(l);
                }
            }
            if new_units.is_empty() {
                return Some(clauses);
            }
            assigned.extend(new_units.iter().copied());
            let mut next = Vec::with_capacity(clauses.len());
            for c in clauses {
                if c.iter().any(|l| new_units.contains(l)) {
                    continue;
                }
                let reduced: Clause = c
                    .into_iter()
                    .filter(|l| !new_units.contains(&-l))
                    .collect();
                if reduced.is_empty() {
                    return None;
                }
                next.push(reduced);
            }
            clauses = next;
        }
    }

    fn components(clauses: Vec<Clause>) -> Vec<Vec<Clause>> {
        let mut parent: HashMap<i32, i32> = HashMap::new();
        fn find(parent: &mut HashMap<i32, i32>, mut x: i32) -> i32 {
            let mut root = x;
            while let Some(&p) = parent.get(&root) {
                if p == root {
                    break;
                }
                root = p;
            }
            parent.entry(root).or_insert(root);
            while let Some(&p) = parent.get(&x) {
                if p == root {
                    break;
                }
                parent.insert(x, root);
                x = p;
            }
            root
        }

        for c in &clauses {
            let a = find(&mut parent, c[0].abs());
            for &l in &c[1..] {
                let b = find(&mut parent, l.abs());
                if a != b {
                    parent.insert(b, a);
                }
            }
        }
        let mut groups: HashMap<i32, Vec<Clause>> = HashMap::new();
        for c in clauses {
            let r = find(&mut parent, c[0].abs());
            groups.entry(r).or_default().push(c);
        }
        groups.into_values().collect()
    }

    fn is_sat(&mut self, comp: &[Clause]) -> bool {
        self.sat_calls += 1;
        // Remap variables densely for batsat.
        let mut var_map: HashMap<i32, Var> = HashMap::new();
        let mut solver = BasicSolver::default();
        let mut buf = Vec::new();
        for c in comp {
            buf.clear();
            for &l in c {
                let v = *var_map
                    .entry(l.abs())
                    .or_insert_with(|| solver.new_var_default());
                buf.push(Lit::new(v, l > 0));
            }
            solver.add_clause_reuse(&mut buf);
        }
        solver.solve_limited(&[]) == lbool::TRUE
    }

    fn count(&mut self, clauses: Vec<Clause>, vars: &BTreeSet<i32>) -> u128 {
        let mut assigned = HashSet::new();
        let clauses = match Self::propagate(clauses, &mut assigned) {
            Some(c) => c,
            None => return 0,
        };
        let mut present: HashSet<i32> = HashSet::new();
        for c in &clauses {
            for &l in c {
                present.insert(l.abs());
            }
        }
        let assigned_vars: HashSet<i32> = assigned.iter().map(|l| l.abs()).collect();
        let mut free_proj = 0u32;
        for &v in vars {
            if !present.contains(&v) && !assigned_vars.contains(&v) && self.project.contains(&v) {
                free_proj += 1;
            }
        }
        let mut total = 1u128 << free_proj;
        for comp in Self::components(clauses) {
            let n = self.count_component(comp);
            if n == 0 {
                return 0;
            }
            total = total.saturating_mul(n);
        }
        total
    }

    fn count_component(&mut self, mut comp: Vec<Clause>) -> u128 {
        for c in &mut comp {
            c.sort_unstable();
            c.dedup();
        }
        comp.sort();
        comp.dedup();
        if let Some(&cached) = self.cache.get(&comp) {
            self.cache_hits += 1;
            return cached;
        }
        self.nodes += 1;

        let mut occ: HashMap<i32, usize> = HashMap::new();
        let mut comp_vars: BTreeSet<i32> = BTreeSet::new();
        for c in &comp {
            for &l in c {
                let v = l.abs();
                comp_vars.insert(v);
                if self.project.contains(&v) {
                    *occ.entry(v).or_insert(0) += 1;
                }
            }
        }

        let res = if occ.is_empty() {
            if self.is_sat(&comp) {
                1
            } else {
                0
            }
        } else {
            let (&branch_v, _) = occ
                .iter()
                .max_by(|(v1, c1), (v2, c2)| c1.cmp(c2).then_with(|| v2.cmp(v1)))
                .unwrap();
            let mut pos_c = comp.clone();
            pos_c.push(vec![branch_v]);
            let n_pos = self.count(pos_c, &comp_vars);

            let mut neg_c = comp.clone();
            neg_c.push(vec![-branch_v]);
            let n_neg = self.count(neg_c, &comp_vars);

            n_pos.saturating_add(n_neg)
        };
        self.cache.insert(comp, res);
        res
    }
}

/// Exact count of distinct ZFC-consistent rows over `properties` under `ambient` + optional
/// signed `assumptions` (`(prop_name, value)`), using projected `#SAT`.
pub fn count_projected(
    theory: &TheoryData,
    properties: &[String],
    ambient: &[String],
    assumptions: &[(String, bool)],
) -> Result<(u128, usize, usize, usize), String> {
    let prop_to_id: HashMap<&str, i32> = theory
        .properties
        .iter()
        .enumerate()
        .map(|(i, p)| (p.as_str(), (i as i32) + 1))
        .collect();

    let mut project = HashSet::with_capacity(properties.len());
    for p in properties {
        let &v = prop_to_id
            .get(p.as_str())
            .ok_or_else(|| format!("unknown canonical property {p:?}"))?;
        project.insert(v);
    }

    let mut clauses: Vec<Clause> = theory
        .zfc_clauses
        .iter()
        .filter(|c| {
            // Drop tautologies (l and -l in same clause).
            !c.iter().any(|l| c.contains(&-l))
        })
        .cloned()
        .collect();

    for a in ambient {
        let &v = prop_to_id
            .get(a.as_str())
            .ok_or_else(|| format!("unknown ambient property {a:?}"))?;
        clauses.push(vec![v]);
    }
    for (p, val) in assumptions {
        let &v = prop_to_id
            .get(p.as_str())
            .ok_or_else(|| format!("unknown property {p:?} in assumptions"))?;
        clauses.push(vec![if *val { v } else { -v }]);
    }

    let num_vars = (theory.properties.len() + theory.conditions.len()) as i32;
    let all_vars: BTreeSet<i32> = (1..=num_vars).collect();
    let mut counter = SharpSat::new(project);
    let n = counter.count(clauses, &all_vars);
    Ok((n, counter.nodes, counter.cache_hits, counter.sat_calls))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_batsat_signs_and_projection() {
        // p0 => p1 (clause: [-1, 2]), p2 free; under ambient none:
        // (p0, p1) in {(0,0), (0,1), (1,1)} x p2 in {0,1} => 6 candidates.
        // Under cond ctx 0: ~p0 | ~p2 (clause: [-1, -3]) => refutes 111.
        let theory = TheoryData {
            properties: vec!["p0".into(), "p1".into(), "p2".into()],
            conditions: vec![],
            zfc_clauses: vec![vec![-1, 2]],
            axiom_contexts: vec![vec!["ax".into()], vec!["~ax".into()]],
            cond_clauses: vec![(0, "thm-ref".into(), vec![-1, -3])],
            zfc_spaces: vec![SpaceProfile {
                name: "s000".into(),
                pos_props: vec![],
                neg_props: vec![0, 1, 2],
            }],
            cond_spaces: vec![(
                1,
                SpaceProfile {
                    name: "s111".into(),
                    pos_props: vec![0, 1, 2],
                    neg_props: vec![],
                },
            )],
        };

        let table = project_study(&theory, &["p0".into(), "p1".into(), "p2".into()], &[], 100).unwrap();
        assert_eq!(table.num_rows, 6);
        assert_eq!(table.status_preset("zfc_witness").unwrap().count(), 1);
        assert_eq!(table.status_preset("independent").unwrap().count(), 1); // 111 witnessed under ~ax, refuted under ax!
        assert_eq!(table.status_preset("unresolved").unwrap().count(), 4);

        let (cnt, _, _, _) = count_projected(&theory, &["p0".into(), "p1".into(), "p2".into()], &[], &[]).unwrap();
        assert_eq!(cnt, 6);
        let (cnt_p0, _, _, _) =
            count_projected(&theory, &["p0".into(), "p1".into(), "p2".into()], &[], &[("p0".into(), true)]).unwrap();
        assert_eq!(cnt_p0, 2); // 110, 111
    }
}
