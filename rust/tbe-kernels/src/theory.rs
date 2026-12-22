//! The theorems of a content, numbered once, and their grounding for one kind of subject.
//!
//! This is the part of `content._combine` that the Python reference does for every new
//! combination of axioms, operator, argument roles and established side conditions: choosing the
//! theorems that apply (`Content.implications`, `induced_implications`, `Content.transfers`),
//! turning them into ground clauses (`_implication_ground_with_est`,
//! `_transfer_ground_with_est`) and numbering those for [`crate::propagate::ClauseSet`].
//!
//! Here it is done in two steps, because those combinations are many (hundreds in a build) and
//! differ in a few clauses of some twenty thousand. [`Theory::ground`] numbers, once for each
//! kind of subject (an operator and the roles of its arguments), every clause there can be, in
//! the reference's order: the implications in content order, the induced implications, then the
//! operator's transfer theorems. The clauses of a theorem with axioms or side conditions, and of
//! an induced implication that lists spaces, are *conditional*: absent unless a propagation is
//! told they are there. [`Theory::present`] says, for the axioms in force, the side conditions
//! established and the subject, which of them are there and with which statuses; the propagation
//! ([`ClauseSet::propagate_with`]) then gives what the reference's clauses give, since an absent
//! clause takes no part and the others keep their order.
//!
//! Statuses are ranks as in [`crate::propagate`]; a negative rank is a status outside the known
//! ones.

use crate::propagate::{ClauseSet, Present, ABSENT};
use rustc_hash::FxHashMap;

/// An implication: a clause about one space, with its side conditions.
#[derive(Clone, Debug)]
pub struct Implication {
    /// index into [`Theory::tids`]
    pub tid: u32,
    pub axioms: Vec<String>,
    pub status: i8,
    /// (role, condition id); an implication with a role on a condition never applies
    pub conditions: Vec<(Option<String>, String)>,
    /// (property, value)
    pub lits: Vec<(u32, bool)>,
    /// for an induced implication: the spaces its characterisation lists
    pub spaces: Vec<String>,
}

/// One clause of a transfer theorem. A literal's role is 0 for the result and `k` for `argk`.
#[derive(Clone, Debug)]
pub struct TransferClause {
    pub needs_conditions: bool,
    pub lits: Vec<(u32, u32, bool)>,
}

#[derive(Clone, Debug)]
pub struct Transfer {
    pub tid: u32,
    pub operator: String,
    pub axioms: Vec<String>,
    pub status: i8,
    /// (role name: `result` or `argN`, condition id)
    pub conditions: Vec<(Option<String>, String)>,
    pub clauses: Vec<TransferClause>,
}

/// The theorems of a content.
#[derive(Clone, Debug, Default)]
pub struct Theory {
    pub n_props: usize,
    pub prop_secondary: Vec<bool>,
    /// per property: its position in the canonical order (unlisted: the list's length)
    pub prop_pos: Vec<u32>,
    /// per property: the rank of its id among all property ids
    pub prop_rank: Vec<u32>,
    /// theorem ids (those of implications, transfers and characterisations)
    pub tids: Vec<String>,
    /// per theorem id: its rank among all theorem ids
    pub tid_rank: Vec<u32>,
    /// per theorem id: whether it is a characterisation (its induced clauses are deferred)
    pub tid_deferred: Vec<bool>,
    pub has_deferred: bool,
    pub implications: Vec<Implication>,
    pub induced: Vec<Implication>,
    pub transfers: Vec<Transfer>,
    /// optional index from operator id to indices into `transfers`
    pub transfers_by_op: FxHashMap<String, Vec<usize>>,
    /// changed whenever the theorems are (a [`Grounding`] indexes them)
    pub generation: u64,
}

/// What [`Theory::ground`] is asked for: the kind of subject, as far as it decides which
/// clauses there can be and what they are about.
pub struct GroundRequest<'a> {
    pub operator: Option<&'a str>,
    /// per argument: the index of its role in `roles` (role 0 is the result)
    pub arg_roles: &'a [u32],
    /// how many roles there are (the result and the distinct arguments)
    pub n_roles: usize,
    /// whether the induced implications apply
    pub induced: bool,
}

/// What [`Theory::present`] is asked for: what decides which of a grounding's conditional
/// clauses apply to a subject, and with which statuses.
pub struct PresentRequest<'a> {
    /// the axiom literals in force (already closed under axiom implications)
    pub axioms: &'a [String],
    /// per role: the side conditions established for its subject, with status ranks; `None` if
    /// the role has none to consult (an argument when there is no operator)
    pub established: &'a [Option<FxHashMap<String, i8>>],
    /// the subject, when it is a space id: induced implications listing it are left out
    pub base: Option<&'a str>,
}

/// Where a conditional clause comes from.
#[derive(Clone, Copy, Debug)]
pub enum Source {
    /// an implication (index into [`Theory::implications`])
    Implication(u32),
    /// an induced implication (index into [`Theory::induced`])
    Induced(u32),
    /// a clause of a transfer theorem (index into [`Theory::transfers`]) and whether the clause
    /// needs the theorem's side conditions
    Transfer(u32, bool),
}

/// The clauses of one kind of subject, numbered for propagation. Those of a theorem that
/// applies to every such subject with the same status are there always; the others (of a
/// theorem with axioms or side conditions, of an induced implication that lists spaces) are
/// `conditional`: absent ([`crate::propagate::ABSENT`]) unless a propagation is told otherwise
/// ([`Theory::present`], [`ClauseSet::propagate_with`]).
#[derive(Clone, Debug)]
pub struct Grounding {
    pub clause_set: ClauseSet,
    /// per clause: its theorem id index into [`Theory::tids`]
    pub clause_tid: Vec<u32>,
    /// per key: its (role, property)
    pub keys: Vec<(u32, u32)>,
    /// per `role * n_props + property`: its key, or `u32::MAX`
    pub key_of: Vec<u32>,
    pub n_props: usize,
    /// the conditional clauses, in clause order, with their sources (`u32::MAX` for one that is
    /// never there: its theorem's status is still checked where it would apply)
    pub conditional: Vec<(u32, Source)>,
    /// precomputed `Present` with all unconditional ZFC induced clauses active (fast path for
    /// [`Theory::present_fast`], leaving `clause_set.base` untouched for direct `propagate`).
    pub default_induced_base: Option<Present>,
    /// for each space listed in any unconditional ZFC induced clause: the clause indices to turn off
    pub default_induced_excluded: FxHashMap<String, Vec<u32>>,
    /// count of unconditional ZFC induced clauses enabled in `default_induced_base`
    pub default_induced_count: usize,
    /// subset of `conditional` NOT covered by `default_induced_base` (only axiom/condition-gated
    /// or negative-status clauses, typically ~100 instead of ~22,000)
    pub dynamic_conditional: Vec<(u32, Source)>,
    /// per argument: the index of its role
    pub arg_roles: Vec<u32>,
    /// [`Theory::generation`] when the grounding was made
    pub generation: u64,
}

impl Grounding {
    /// Number of ground clauses in this grounding.
    #[inline]
    pub fn num_clauses(&self) -> usize {
        self.clause_tid.len()
    }

    /// Literals of clause `j` as `(role, property, value)`.
    #[inline]
    pub fn clause_lits(&self, j: usize) -> impl ExactSizeIterator<Item = (u32, u32, bool)> + '_ {
        self.clause_set.clause_lits_raw(j).iter().map(|&packed| {
            let (role, prop) = self.keys[(packed >> 1) as usize];
            (role, prop, packed & 1 != 0)
        })
    }
}

/// A status rank outside the known statuses was needed to weaken a clause's status.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct UnknownTheoremStatus(pub String);

fn subset(axioms: &[String], allowed: &[String]) -> bool {
    axioms.iter().all(|a| allowed.iter().any(|b| b == a))
}

impl Theory {
    /// Rank the ids (as Python sorts strings: by code point, which is UTF-8 byte order).
    pub fn rank(ids: &[String]) -> Vec<u32> {
        let mut order: Vec<u32> = (0..ids.len() as u32).collect();
        order.sort_by(|&a, &b| ids[a as usize].cmp(&ids[b as usize]));
        let mut rank = vec![0u32; ids.len()];
        let mut r = 0u32;
        for (i, &at) in order.iter().enumerate() {
            if i > 0 && ids[order[i - 1] as usize] != ids[at as usize] {
                r += 1;
            }
            rank[at as usize] = r;
        }
        rank
    }

    fn implication_status(
        &self,
        t: &Implication,
        est: &FxHashMap<String, i8>,
    ) -> Result<Option<i8>, UnknownTheoremStatus> {
        let mut weakest: Option<i8> = None;
        for (role, cid) in &t.conditions {
            if role.is_some() {
                return Ok(None);
            }
            match est.get(cid) {
                None => return Ok(None),
                Some(&st) => weakest = Some(weakest.map_or(st, |w| w.min(st))),
            }
        }
        if t.status < 0 {
            return Err(UnknownTheoremStatus(self.tids[t.tid as usize].clone()));
        }
        Ok(Some(weakest.map_or(t.status, |w| w.min(t.status))))
    }

    /// The clauses there can be for such a subject, numbered: the implications in content
    /// order, the induced implications, then the operator's transfer theorems.
    pub fn ground(&self, req: &GroundRequest<'_>) -> Grounding {
        let n_props = self.n_props;
        let mut key_of = vec![u32::MAX; req.n_roles * n_props];
        let mut keys: Vec<(u32, u32)> = Vec::new();
        let mut clause_start: Vec<u32> = vec![0];
        let mut lit_key: Vec<u32> = Vec::new();
        let mut lit_val: Vec<bool> = Vec::new();
        let mut clause_status: Vec<i8> = Vec::new();
        let mut clause_tid_rank: Vec<u32> = Vec::new();
        let mut clause_deferred: Vec<bool> = Vec::new();
        let mut clause_tid: Vec<u32> = Vec::new();
        let mut conditional: Vec<(u32, Source)> = Vec::new();

        let induced: &[Implication] = if req.induced { &self.induced } else { &[] };
        let est_clauses = self.implications.len() + induced.len();
        clause_start.reserve(est_clauses + 1);
        lit_key.reserve(est_clauses * 3);
        lit_val.reserve(est_clauses * 3);
        clause_status.reserve(est_clauses);
        clause_tid_rank.reserve(est_clauses);
        clause_deferred.reserve(est_clauses);
        clause_tid.reserve(est_clauses);

        let mut push_imp = |tid: u32, status: i8, lits: &[(u32, bool)], source: Option<Source>| {
            for &(prop, value) in lits {
                let at = prop as usize;
                let mut k = key_of[at];
                if k == u32::MAX {
                    k = keys.len() as u32;
                    key_of[at] = k;
                    keys.push((0, prop));
                }
                lit_key.push(k);
                lit_val.push(value);
            }
            clause_start.push(lit_key.len() as u32);
            if let Some(source) = source {
                conditional.push((clause_tid.len() as u32, source));
            }
            clause_status.push(if source.is_some() { ABSENT } else { status });
            clause_tid_rank.push(self.tid_rank[tid as usize]);
            clause_deferred.push(self.tid_deferred[tid as usize]);
            clause_tid.push(tid);
        };

        for (i, t) in self.implications.iter().enumerate() {
            let always = t.axioms.is_empty() && t.conditions.is_empty() && t.status >= 0;
            let source = (!always).then_some(Source::Implication(i as u32));
            push_imp(t.tid, t.status, &t.lits, source);
        }
        for (i, t) in induced.iter().enumerate() {
            let always =
                t.axioms.is_empty() && t.conditions.is_empty() && t.status >= 0 && t.spaces.is_empty();
            let source = (!always).then_some(Source::Induced(i as u32));
            push_imp(t.tid, t.status, &t.lits, source);
        }
        let mut lits_buf: Vec<(u32, u32, bool)> = Vec::new();
        if let Some(op) = req.operator {
            let mut push_transfer = |i: usize, t: &Transfer| {
                for cl in &t.clauses {
                    let source = (cl.needs_conditions || !t.axioms.is_empty())
                        .then_some(Source::Transfer(i as u32, cl.needs_conditions));
                    lits_buf.clear();
                    let mut complete = true;
                    for &(role, prop, value) in &cl.lits {
                        if role == 0 {
                            lits_buf.push((0, prop, value));
                        } else if let Some(&r) = req.arg_roles.get(role as usize - 1) {
                            lits_buf.push((r, prop, value));
                        } else {
                            complete = false;
                            break;
                        }
                    }
                    if complete {
                        for &(role, prop, value) in &lits_buf {
                            let at = role as usize * n_props + prop as usize;
                            let mut k = key_of[at];
                            if k == u32::MAX {
                                k = keys.len() as u32;
                                key_of[at] = k;
                                keys.push((role, prop));
                            }
                            lit_key.push(k);
                            lit_val.push(value);
                        }
                        clause_start.push(lit_key.len() as u32);
                        if let Some(source) = source {
                            conditional.push((clause_tid.len() as u32, source));
                        }
                        clause_status.push(if source.is_some() { ABSENT } else { t.status });
                        clause_tid_rank.push(self.tid_rank[t.tid as usize]);
                        clause_deferred.push(self.tid_deferred[t.tid as usize]);
                        clause_tid.push(t.tid);
                    } else if cl.needs_conditions {
                        conditional.push((u32::MAX, source.expect("only a conditional clause is left out")));
                    }
                }
            };
            if !self.transfers_by_op.is_empty() {
                if let Some(idxs) = self.transfers_by_op.get(op) {
                    for &i in idxs {
                        push_transfer(i, &self.transfers[i]);
                    }
                }
            } else {
                for (i, t) in self.transfers.iter().enumerate() {
                    if t.operator == op {
                        push_transfer(i, t);
                    }
                }
            }
        }
        let clause_set = ClauseSet::new(
            keys.len(),
            keys.iter().map(|&(_, p)| self.prop_secondary[p as usize]).collect(),
            keys.iter().map(|&(_, p)| self.prop_pos[p as usize]).collect(),
            keys.iter().map(|&(_, p)| self.prop_rank[p as usize]).collect(),
            keys.iter().map(|&(r, _)| r).collect(),
            clause_start,
            lit_key,
            lit_val,
            clause_status,
            clause_tid_rank,
            clause_deferred,
            self.has_deferred,
        )
        .expect("the clauses are numbered consistently");
        let mut default_induced_entries: Vec<(u32, i8)> = Vec::new();
        let mut default_induced_excluded: FxHashMap<String, Vec<u32>> = FxHashMap::default();
        let mut dynamic_conditional: Vec<(u32, Source)> = Vec::new();
        for &(j, source) in &conditional {
            if let Source::Induced(i) = source {
                let t = &self.induced[i as usize];
                if t.axioms.is_empty() && t.conditions.is_empty() && t.status >= 0 {
                    default_induced_entries.push((j, t.status));
                    for sp in &t.spaces {
                        let list = default_induced_excluded.entry(sp.clone()).or_default();
                        if list.last() != Some(&j) {
                            list.push(j);
                        }
                    }
                    continue;
                }
            }
            dynamic_conditional.push((j, source));
        }
        let default_induced_count = default_induced_entries.len();
        let default_induced_base = (!default_induced_entries.is_empty())
            .then(|| clause_set.present(&default_induced_entries));
        Grounding {
            clause_set,
            clause_tid,
            keys,
            key_of,
            n_props,
            conditional,
            default_induced_base,
            default_induced_excluded,
            default_induced_count,
            dynamic_conditional,
            arg_roles: req.arg_roles.to_vec(),
            generation: self.generation,
        }
    }

    /// Ground an operator request by extending a pre-built base grounding (`operator = None`,
    /// `n_roles = 1`, same `induced` and `generation`), avoiding rebuilding the base implications.
    pub fn ground_from_base(&self, base: &Grounding, req: &GroundRequest<'_>) -> Grounding {
        assert_eq!(base.generation, self.generation, "base grounding is of another theory");
        let Some(op) = req.operator else {
            if req.n_roles == 1 && req.arg_roles.is_empty() {
                return base.clone();
            }
            let mut g = base.clone();
            g.key_of.resize(req.n_roles * self.n_props, u32::MAX);
            g.arg_roles = req.arg_roles.to_vec();
            return g;
        };
        let n_props = self.n_props;
        let mut key_of = vec![u32::MAX; req.n_roles * n_props];
        let copy_len = base.key_of.len().min(key_of.len());
        key_of[..copy_len].copy_from_slice(&base.key_of[..copy_len]);
        let mut keys = base.keys.clone();
        let mut extra_key_secondary: Vec<bool> = Vec::new();
        let mut extra_key_pos: Vec<u32> = Vec::new();
        let mut extra_key_prop_rank: Vec<u32> = Vec::new();
        let mut extra_key_role: Vec<u32> = Vec::new();

        let mut clause_tid = base.clause_tid.clone();
        let mut conditional = base.conditional.clone();
        let mut dynamic_conditional = base.dynamic_conditional.clone();
        let mut extra_clause_lens: Vec<u32> = Vec::new();
        let mut extra_lit: Vec<u32> = Vec::new();
        let mut extra_status: Vec<i8> = Vec::new();
        let mut extra_tid_rank: Vec<u32> = Vec::new();
        let mut extra_deferred: Vec<bool> = Vec::new();

        let mut lits_buf: Vec<(u32, u32, bool)> = Vec::new();
        let mut push_transfer = |i: usize, t: &Transfer| {
            for cl in &t.clauses {
                let source = (cl.needs_conditions || !t.axioms.is_empty())
                    .then_some(Source::Transfer(i as u32, cl.needs_conditions));
                lits_buf.clear();
                let mut complete = true;
                for &(role, prop, value) in &cl.lits {
                    if role == 0 {
                        lits_buf.push((0, prop, value));
                    } else if let Some(&r) = req.arg_roles.get(role as usize - 1) {
                        lits_buf.push((r, prop, value));
                    } else {
                        complete = false;
                        break;
                    }
                }
                if complete {
                    for &(role, prop, value) in &lits_buf {
                        let at = role as usize * n_props + prop as usize;
                        let mut k = key_of[at];
                        if k == u32::MAX {
                            k = keys.len() as u32;
                            key_of[at] = k;
                            keys.push((role, prop));
                            extra_key_secondary.push(self.prop_secondary[prop as usize]);
                            extra_key_pos.push(self.prop_pos[prop as usize]);
                            extra_key_prop_rank.push(self.prop_rank[prop as usize]);
                            extra_key_role.push(role);
                        }
                        extra_lit.push(2 * k + value as u32);
                    }
                    extra_clause_lens.push(lits_buf.len() as u32);
                    if let Some(source) = source {
                        let entry = (clause_tid.len() as u32, source);
                        conditional.push(entry);
                        dynamic_conditional.push(entry);
                    }
                    extra_status.push(if source.is_some() { ABSENT } else { t.status });
                    extra_tid_rank.push(self.tid_rank[t.tid as usize]);
                    extra_deferred.push(self.tid_deferred[t.tid as usize]);
                    clause_tid.push(t.tid);
                } else if cl.needs_conditions {
                    let entry = (u32::MAX, source.expect("only a conditional clause is left out"));
                    conditional.push(entry);
                    dynamic_conditional.push(entry);
                }
            }
        };
        if !self.transfers_by_op.is_empty() {
            if let Some(idxs) = self.transfers_by_op.get(op) {
                for &i in idxs {
                    push_transfer(i, &self.transfers[i]);
                }
            }
        } else {
            for (i, t) in self.transfers.iter().enumerate() {
                if t.operator == op {
                    push_transfer(i, t);
                }
            }
        }

        let clause_set = base
            .clause_set
            .extend_clauses(
                &extra_key_secondary,
                &extra_key_pos,
                &extra_key_prop_rank,
                &extra_key_role,
                &extra_clause_lens,
                &extra_lit,
                &extra_status,
                &extra_tid_rank,
                &extra_deferred,
            )
            .expect("extended clauses are numbered consistently");
        let default_induced_base = base
            .default_induced_base
            .as_ref()
            .map(|p| clause_set.extend_present(p));
        Grounding {
            clause_set,
            clause_tid,
            keys,
            key_of,
            n_props,
            conditional,
            default_induced_base,
            default_induced_excluded: base.default_induced_excluded.clone(),
            default_induced_count: base.default_induced_count,
            dynamic_conditional,
            arg_roles: req.arg_roles.to_vec(),
            generation: self.generation,
        }
    }

    /// The conditional clauses of `g` (a grounding of this theory as it is now) that apply to a
    /// subject, with their statuses, in clause order: what [`ClauseSet::propagate_with`] takes.
    pub fn present(
        &self,
        g: &Grounding,
        req: &PresentRequest<'_>,
    ) -> Result<Vec<(u32, i8)>, UnknownTheoremStatus> {
        assert_eq!(g.generation, self.generation, "the grounding is of another theory");
        let empty = FxHashMap::default();
        let est_r = req.established.first().and_then(|e| e.as_ref()).unwrap_or(&empty);
        let mut out = Vec::new();
        // (the clauses of a transfer theorem are together: its side conditions are read once)
        let mut transfer: Option<(u32, Option<i8>)> = None;
        let no_axioms = req.axioms.is_empty();
        for &(j, source) in &g.conditional {
            match source {
                Source::Implication(i) | Source::Induced(i) => {
                    let is_induced = matches!(source, Source::Induced(_));
                    let t = if is_induced { &self.induced[i as usize] } else { &self.implications[i as usize] };
                    if (no_axioms && !t.axioms.is_empty()) || (!no_axioms && !subset(&t.axioms, req.axioms)) {
                        continue;
                    }
                    if is_induced {
                        if let Some(base) = req.base {
                            if t.spaces.iter().any(|s| s == base) {
                                continue;
                            }
                        }
                    }
                    if let Some(status) = self.implication_status(t, est_r)? {
                        out.push((j, status));
                    }
                }
                Source::Transfer(i, needs_conditions) => {
                    let t = &self.transfers[i as usize];
                    if (no_axioms && !t.axioms.is_empty()) || (!no_axioms && !subset(&t.axioms, req.axioms)) {
                        continue;
                    }
                    if !needs_conditions {
                        out.push((j, t.status));
                        continue;
                    }
                    let cs = match transfer {
                        Some((at, cs)) if at == i => cs,
                        _ => {
                            let cs = self.transfer_conditions(t, &g.arg_roles, req.established);
                            transfer = Some((i, cs));
                            cs
                        }
                    };
                    if let Some(w) = cs {
                        if t.status < 0 {
                            return Err(UnknownTheoremStatus(self.tids[t.tid as usize].clone()));
                        }
                        if j != u32::MAX {
                            out.push((j, w.min(t.status)));
                        }
                    }
                }
            }
        }
        Ok(out)
    }

    /// Fast equivalent of `(self.present(g, req)?.len(), g.clause_set.present(&self.present(g, req)?))`
    /// that starts from `g.default_induced_base` and only inspects `g.dynamic_conditional` plus the
    /// space-excluded induced clauses for `req.base`.
    pub fn present_fast(
        &self,
        g: &Grounding,
        req: &PresentRequest<'_>,
    ) -> Result<(usize, Present), UnknownTheoremStatus> {
        assert_eq!(g.generation, self.generation, "the grounding is of another theory");
        let empty = FxHashMap::default();
        let est_r = req.established.first().and_then(|e| e.as_ref()).unwrap_or(&empty);
        let mut dyn_present = Vec::new();
        let mut transfer: Option<(u32, Option<i8>)> = None;
        let no_axioms = req.axioms.is_empty();
        for &(j, source) in &g.dynamic_conditional {
            match source {
                Source::Implication(i) | Source::Induced(i) => {
                    let is_induced = matches!(source, Source::Induced(_));
                    let t = if is_induced { &self.induced[i as usize] } else { &self.implications[i as usize] };
                    if (no_axioms && !t.axioms.is_empty()) || (!no_axioms && !subset(&t.axioms, req.axioms)) {
                        continue;
                    }
                    if is_induced {
                        if let Some(base) = req.base {
                            if t.spaces.iter().any(|s| s == base) {
                                continue;
                            }
                        }
                    }
                    if let Some(status) = self.implication_status(t, est_r)? {
                        dyn_present.push((j, status));
                    }
                }
                Source::Transfer(i, needs_conditions) => {
                    let t = &self.transfers[i as usize];
                    if (no_axioms && !t.axioms.is_empty()) || (!no_axioms && !subset(&t.axioms, req.axioms)) {
                        continue;
                    }
                    if !needs_conditions {
                        dyn_present.push((j, t.status));
                        continue;
                    }
                    let cs = match transfer {
                        Some((at, cs)) if at == i => cs,
                        _ => {
                            let cs = self.transfer_conditions(t, &g.arg_roles, req.established);
                            transfer = Some((i, cs));
                            cs
                        }
                    };
                    if let Some(w) = cs {
                        if t.status < 0 {
                            return Err(UnknownTheoremStatus(self.tids[t.tid as usize].clone()));
                        }
                        if j != u32::MAX {
                            dyn_present.push((j, w.min(t.status)));
                        }
                    }
                }
            }
        }
        let excl: &[u32] = req
            .base
            .and_then(|b| g.default_induced_excluded.get(b))
            .map(Vec::as_slice)
            .unwrap_or(&[]);
        let base_present = g
            .default_induced_base
            .as_ref()
            .unwrap_or_else(|| g.clause_set.base_present());
        let present = g.clause_set.present_from(base_present, &dyn_present, excl);
        let n_present = g.default_induced_count - excl.len() + dyn_present.len();
        Ok((n_present, present))
    }

    /// The weakest status of a transfer theorem's side conditions, if all are established.
    fn transfer_conditions(
        &self,
        t: &Transfer,
        arg_roles: &[u32],
        established: &[Option<FxHashMap<String, i8>>],
    ) -> Option<i8> {
        let mut cs = i8::MAX;
        for (role, cid) in &t.conditions {
            let role_idx = match role.as_deref() {
                Some("result") => Some(0u32),
                Some(r) => r
                    .strip_prefix("arg")
                    .and_then(|k| k.parse::<usize>().ok())
                    .and_then(|k| k.checked_sub(1))
                    .and_then(|k| arg_roles.get(k).copied()),
                None => None,
            };
            let st = role_idx
                .and_then(|r| established.get(r as usize))
                .and_then(|e| e.as_ref())
                .and_then(|e| e.get(cid).copied())?;
            cs = cs.min(st);
        }
        Some(cs)
    }
}

/// The properties to which two rows both give a value, and not the same one, in order: each row
/// has, per property, 1 (true), 0 (false) or a negative number (no value). This is where an
/// axiom and its negation decide a property differently (`content._row_cases`).
pub fn differing(a: &[i8], b: &[i8]) -> Vec<u32> {
    a.iter()
        .zip(b)
        .enumerate()
        .filter(|&(_, (&x, &y))| x >= 0 && y >= 0 && x != y)
        .map(|(i, _)| i as u32)
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn differing_needs_both_values() {
        assert_eq!(differing(&[1, 0, -1, 1, 0], &[0, 0, 1, -1, 1]), vec![0, 4]);
    }

    fn theory() -> Theory {
        let tids: Vec<String> = ["t-b", "t-a", "x-prod", "char"].iter().map(|s| s.to_string()).collect();
        Theory {
            n_props: 3,
            prop_secondary: vec![false; 3],
            prop_pos: vec![0, 1, 2],
            prop_rank: vec![0, 1, 2],
            tid_rank: Theory::rank(&tids),
            tid_deferred: vec![false, false, false, true],
            tids,
            has_deferred: true,
            implications: vec![
                // p0 => p1
                Implication {
                    tid: 0,
                    axioms: vec![],
                    status: 2,
                    conditions: vec![],
                    lits: vec![(0, false), (1, true)],
                    spaces: vec![],
                },
                // under ch, with condition c: p1 => p2
                Implication {
                    tid: 1,
                    axioms: vec!["ch".into()],
                    status: 2,
                    conditions: vec![(None, "c".into())],
                    lits: vec![(1, false), (2, true)],
                    spaces: vec![],
                },
            ],
            induced: vec![Implication {
                tid: 3,
                axioms: vec![],
                status: 1,
                conditions: vec![],
                lits: vec![(2, false), (0, true)],
                spaces: vec!["s".into()],
            }],
            generation: 0,
            transfers_by_op: FxHashMap::default(),
            transfers: vec![Transfer {
                tid: 2,
                operator: "product".into(),
                axioms: vec![],
                status: 2,
                conditions: vec![(Some("arg2".into()), "c".into())],
                clauses: vec![
                    TransferClause {
                        needs_conditions: false,
                        lits: vec![(1, 0, false), (2, 0, false), (0, 0, true)],
                    },
                    TransferClause {
                        needs_conditions: true,
                        lits: vec![(0, 0, false), (1, 0, true)],
                    },
                ],
            }],
        }
    }

    #[test]
    fn ranks_follow_string_order() {
        let ids: Vec<String> = ["b", "a", "b", "c"].iter().map(|s| s.to_string()).collect();
        assert_eq!(Theory::rank(&ids), vec![1, 0, 1, 2]);
    }

    /// The theorems of the clauses that are there for a subject, in order.
    fn applied(th: &Theory, g: &Grounding, req: &PresentRequest<'_>) -> Vec<u32> {
        let present = th.present(g, req).unwrap();
        (0..g.num_clauses() as u32)
            .filter(|&j| {
                g.conditional.iter().all(|&(c, _)| c != j) || present.iter().any(|&(c, _)| c == j)
            })
            .map(|j| g.clause_tid[j as usize])
            .collect()
    }

    #[test]
    fn selects_by_axioms_conditions_and_subject() {
        let th = theory();
        let none: Vec<Option<FxHashMap<String, i8>>> = vec![Some(FxHashMap::default())];
        let g = th.ground(&GroundRequest { operator: None, arg_roles: &[], n_roles: 1, induced: true });
        // only the unconditional ZFC implication: the induced one lists the subject
        let req = PresentRequest { axioms: &[], established: &none, base: Some("s") };
        assert_eq!(applied(&th, &g, &req), vec![0]);
        let p = g.clause_set.propagate(&[(g.key_of[0], true, 2), (g.key_of[2], true, 2)], &[0]).unwrap();
        assert_eq!(p.derived.len(), 1);
        let mut est = FxHashMap::default();
        est.insert("c".to_string(), 1i8);
        let with = vec![Some(est)];
        let ax = vec!["ch".to_string()];
        let req = PresentRequest { axioms: &ax, established: &with, base: Some("other") };
        assert_eq!(applied(&th, &g, &req), vec![0, 1, 3]);
        // the conditional implication takes the weaker status of its condition
        let present = th.present(&g, &req).unwrap();
        let p = g.clause_set.propagate_with(&[(g.key_of[1], true, 2)], &[0], &present).unwrap();
        assert!(p.derived.iter().any(|&(k, v, st, _)| g.keys[k as usize] == (0, 2) && v && st == 1));
        // ... and without it, it is not there
        let p = g.clause_set.propagate(&[(g.key_of[1], true, 2)], &[0]).unwrap();
        assert!(p.derived.is_empty());
    }

    #[test]
    fn grounds_transfers_with_conditions() {
        let th = theory();
        let mut est = FxHashMap::default();
        est.insert("c".to_string(), 2i8);
        let established = vec![Some(FxHashMap::default()), Some(FxHashMap::default()), Some(est)];
        let g = th.ground(&GroundRequest { operator: Some("product"), arg_roles: &[1, 2], n_roles: 3, induced: false });
        let req = PresentRequest { axioms: &[], established: &established, base: None };
        assert_eq!(applied(&th, &g, &req).len(), 3);
        // without the condition on the second argument, the conditional clause is left out
        let bare = vec![Some(FxHashMap::default()), Some(FxHashMap::default()), Some(FxHashMap::default())];
        let req = PresentRequest { axioms: &[], established: &bare, base: None };
        assert_eq!(applied(&th, &g, &req).len(), 2);
        // a clause naming an argument the construction does not have is left out
        let g = th.ground(&GroundRequest { operator: Some("product"), arg_roles: &[1], n_roles: 2, induced: false });
        let req = PresentRequest { axioms: &[], established: &bare[..2], base: None };
        assert_eq!(applied(&th, &g, &req).len(), 1);
    }

    #[test]
    fn present_fast_matches_present_and_ground_from_base() {
        let th = theory();
        let g_base = th.ground(&GroundRequest { operator: None, arg_roles: &[], n_roles: 1, induced: true });
        let g_prod = th.ground_from_base(
            &g_base,
            &GroundRequest { operator: Some("product"), arg_roles: &[1, 2], n_roles: 3, induced: true },
        );
        let mut est = FxHashMap::default();
        est.insert("c".to_string(), 1i8);
        for base_sp in [None, Some("s"), Some("other")] {
            for ax in [vec![], vec!["ch".to_string()]] {
                let est1 = vec![Some(est.clone())];
                let req1 = PresentRequest { axioms: &ax, established: &est1, base: base_sp };
                let slow = th.present(&g_base, &req1).unwrap();
                let slow_p = g_base.clause_set.present(&slow);
                let (fast_n, fast_p) = th.present_fast(&g_base, &req1).unwrap();
                assert_eq!(fast_n, slow.len());
                let p_slow = g_base.clause_set.propagate_present(&[(g_base.key_of[0], true, 2), (g_base.key_of[2], true, 2)], &[0], &slow_p).unwrap();
                let p_fast = g_base.clause_set.propagate_present(&[(g_base.key_of[0], true, 2), (g_base.key_of[2], true, 2)], &[0], &fast_p).unwrap();
                assert_eq!(p_fast, p_slow);

                let est3 = vec![Some(est.clone()), Some(FxHashMap::default()), Some(est.clone())];
                let req3 = PresentRequest { axioms: &ax, established: &est3, base: base_sp };
                let slow3 = th.present(&g_prod, &req3).unwrap();
                let slow3_p = g_prod.clause_set.present(&slow3);
                let (fast3_n, fast3_p) = th.present_fast(&g_prod, &req3).unwrap();
                assert_eq!(fast3_n, slow3.len());
                let r_slow = g_prod.clause_set.propagate_present(&[(g_prod.key_of[0], true, 2)], &[0, 1, 2], &slow3_p).unwrap();
                let r_fast = g_prod.clause_set.propagate_present(&[(g_prod.key_of[0], true, 2)], &[0, 1, 2], &fast3_p).unwrap();
                assert_eq!(r_fast, r_slow);
            }
        }
    }
}
