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

use crate::propagate::{ClauseSet, ABSENT};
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

/// A ground clause: its theorem and its literals (role, property, value).
#[derive(Clone, Debug)]
pub struct GroundClause {
    pub tid: u32,
    pub lits: Vec<(u32, u32, bool)>,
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
    pub clauses: Vec<GroundClause>,
    /// per key: its (role, property)
    pub keys: Vec<(u32, u32)>,
    /// per `role * n_props + property`: its key, or `u32::MAX`
    pub key_of: Vec<u32>,
    pub n_props: usize,
    /// the conditional clauses, in clause order, with their sources (`u32::MAX` for one that is
    /// never there: its theorem's status is still checked where it would apply)
    pub conditional: Vec<(u32, Source)>,
    /// per argument: the index of its role
    pub arg_roles: Vec<u32>,
    /// [`Theory::generation`] when the grounding was made
    pub generation: u64,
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
        let mut clauses: Vec<GroundClause> = Vec::new();
        let mut conditional: Vec<(u32, Source)> = Vec::new();

        let mut push = |tid: u32, status: i8, lits: Option<Vec<(u32, u32, bool)>>, source: Option<Source>| {
            let Some(lits) = lits else {
                // a clause that is never there, but whose theorem is still looked at
                conditional.push((u32::MAX, source.expect("only a conditional clause is left out")));
                return;
            };
            for &(role, prop, value) in &lits {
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
                conditional.push((clauses.len() as u32, source));
            }
            clause_status.push(if source.is_some() { ABSENT } else { status });
            clause_tid_rank.push(self.tid_rank[tid as usize]);
            clause_deferred.push(self.tid_deferred[tid as usize]);
            clauses.push(GroundClause { tid, lits });
        };

        let induced: &[Implication] = if req.induced { &self.induced } else { &[] };
        for (i, t, is_induced) in self
            .implications
            .iter()
            .enumerate()
            .map(|(i, t)| (i, t, false))
            .chain(induced.iter().enumerate().map(|(i, t)| (i, t, true)))
        {
            // (a theorem of unknown status is an error where it applies: see `present`)
            let always = t.axioms.is_empty()
                && t.conditions.is_empty()
                && t.status >= 0
                && !(is_induced && !t.spaces.is_empty());
            let source = if always {
                None
            } else if is_induced {
                Some(Source::Induced(i as u32))
            } else {
                Some(Source::Implication(i as u32))
            };
            push(t.tid, t.status, Some(t.lits.iter().map(|&(p, v)| (0, p, v)).collect()), source);
        }
        if let Some(op) = req.operator {
            let mut push_transfer = |i: usize, t: &Transfer| {
                for cl in &t.clauses {
                    let source = (cl.needs_conditions || !t.axioms.is_empty())
                        .then_some(Source::Transfer(i as u32, cl.needs_conditions));
                    // a clause naming an argument the construction does not have is left out
                    let lits: Option<Vec<_>> = cl
                        .lits
                        .iter()
                        .map(|&(role, prop, value)| match role {
                            0 => Some((0, prop, value)),
                            _ => req.arg_roles.get(role as usize - 1).map(|&r| (r, prop, value)),
                        })
                        .collect();
                    if lits.is_some() || cl.needs_conditions {
                        push(t.tid, t.status, lits, source);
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
        Grounding {
            clause_set,
            clauses,
            keys,
            key_of,
            n_props,
            conditional,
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
        (0..g.clauses.len() as u32)
            .filter(|&j| {
                g.conditional.iter().all(|&(c, _)| c != j) || present.iter().any(|&(c, _)| c == j)
            })
            .map(|j| g.clauses[j as usize].tid)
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
}
