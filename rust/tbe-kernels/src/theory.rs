//! The theorems of a content, numbered once, and their grounding for one kind of subject.
//!
//! This is the part of `content._combine` that used to run in Python for every new combination
//! of axioms, operator, argument roles and established side conditions: choosing the theorems
//! that apply (`Content.implications`, `induced_implications`, `Content.transfers`), turning them
//! into ground clauses (`_implication_ground_with_est`, `_transfer_ground_with_est`) and numbering
//! those for [`crate::propagate::ClauseSet`]. The clauses come out in the same order as there:
//! the implications in content order, the induced implications, then the operator's transfer
//! theorems.
//!
//! Statuses are ranks as in [`crate::propagate`]; a negative rank is a status outside the known
//! ones.

use crate::propagate::ClauseSet;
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
}

/// What [`Theory::ground`] is asked for.
pub struct GroundRequest<'a> {
    /// the axiom literals in force (already closed under axiom implications)
    pub axioms: &'a [String],
    pub operator: Option<&'a str>,
    /// per argument: the index of its role in `roles` (role 0 is the result)
    pub arg_roles: &'a [u32],
    /// how many roles there are (the result and the distinct arguments)
    pub n_roles: usize,
    /// per role: the side conditions established for its subject, with status ranks; `None` if
    /// the role has none to consult (an argument when there is no operator)
    pub established: &'a [Option<FxHashMap<String, i8>>],
    /// whether the induced implications apply
    pub induced: bool,
    /// the subject, when it is a space id: induced implications listing it are left out
    pub base: Option<&'a str>,
}

/// A ground clause: its theorem and its literals (role, property, value).
#[derive(Clone, Debug)]
pub struct GroundClause {
    pub tid: u32,
    pub lits: Vec<(u32, u32, bool)>,
}

/// The clauses of one kind of subject, numbered for propagation.
#[derive(Clone, Debug)]
pub struct Grounding {
    pub clause_set: ClauseSet,
    pub clauses: Vec<GroundClause>,
    /// per key: its (role, property)
    pub keys: Vec<(u32, u32)>,
    /// per `role * n_props + property`: its key, or `u32::MAX`
    pub key_of: Vec<u32>,
    pub n_props: usize,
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

    /// The clauses that apply, numbered.
    pub fn ground(&self, req: &GroundRequest<'_>) -> Result<Grounding, UnknownTheoremStatus> {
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

        let mut push = |tid: u32, status: i8, lits: Vec<(u32, u32, bool)>| {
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
            clause_status.push(status);
            clause_tid_rank.push(self.tid_rank[tid as usize]);
            clause_deferred.push(self.tid_deferred[tid as usize]);
            clauses.push(GroundClause { tid, lits });
        };

        let empty = FxHashMap::default();
        let est_r = req.established.first().and_then(|e| e.as_ref()).unwrap_or(&empty);
        let induced: &[Implication] = if req.induced { &self.induced } else { &[] };
        for (t, is_induced) in self
            .implications
            .iter()
            .map(|t| (t, false))
            .chain(induced.iter().map(|t| (t, true)))
        {
            if !subset(&t.axioms, req.axioms) {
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
                push(t.tid, status, t.lits.iter().map(|&(p, v)| (0, p, v)).collect());
            }
        }
        if let Some(op) = req.operator {
            for t in &self.transfers {
                if t.operator != op || !subset(&t.axioms, req.axioms) {
                    continue;
                }
                // the weakest status of the theorem's side conditions, if all are established
                let mut cs: Option<i8> = Some(i8::MAX);
                for (role, cid) in &t.conditions {
                    let role_idx = match role.as_deref() {
                        Some("result") => Some(0u32),
                        Some(r) => r
                            .strip_prefix("arg")
                            .and_then(|k| k.parse::<usize>().ok())
                            .and_then(|k| k.checked_sub(1))
                            .and_then(|k| req.arg_roles.get(k).copied()),
                        None => None,
                    };
                    let st = role_idx
                        .and_then(|r| req.established.get(r as usize))
                        .and_then(|e| e.as_ref())
                        .and_then(|e| e.get(cid).copied());
                    match (st, cs) {
                        (Some(st), Some(w)) => cs = Some(w.min(st)),
                        _ => {
                            cs = None;
                            break;
                        }
                    }
                }
                'clause: for cl in &t.clauses {
                    let status = if !cl.needs_conditions {
                        t.status
                    } else {
                        match cs {
                            None => continue,
                            Some(w) => {
                                if t.status < 0 {
                                    return Err(UnknownTheoremStatus(
                                        self.tids[t.tid as usize].clone(),
                                    ));
                                }
                                w.min(t.status)
                            }
                        }
                    };
                    let mut lits = Vec::with_capacity(cl.lits.len());
                    for &(role, prop, value) in &cl.lits {
                        if role == 0 {
                            lits.push((0, prop, value));
                        } else {
                            match req.arg_roles.get(role as usize - 1) {
                                Some(&r) => lits.push((r, prop, value)),
                                None => continue 'clause,
                            }
                        }
                    }
                    push(t.tid, status, lits);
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
        Ok(Grounding {
            clause_set,
            clauses,
            keys,
            key_of,
            n_props,
        })
    }
}

#[cfg(test)]
mod tests {
    use super::*;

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

    #[test]
    fn selects_by_axioms_conditions_and_subject() {
        let th = theory();
        let none: Vec<Option<FxHashMap<String, i8>>> = vec![Some(FxHashMap::default())];
        let g = th
            .ground(&GroundRequest {
                axioms: &[],
                operator: None,
                arg_roles: &[],
                n_roles: 1,
                established: &none,
                induced: true,
                base: Some("s"),
            })
            .unwrap();
        // only the unconditional ZFC implication: the induced one lists the subject
        assert_eq!(g.clauses.len(), 1);
        let mut est = FxHashMap::default();
        est.insert("c".to_string(), 1i8);
        let with = vec![Some(est)];
        let ax = vec!["ch".to_string()];
        let g = th
            .ground(&GroundRequest {
                axioms: &ax,
                operator: None,
                arg_roles: &[],
                n_roles: 1,
                established: &with,
                induced: true,
                base: Some("other"),
            })
            .unwrap();
        assert_eq!(g.clauses.iter().map(|c| c.tid).collect::<Vec<_>>(), vec![0, 1, 3]);
        // the conditional implication takes the weaker status of its condition
        let p = g.clause_set.propagate(&[(g.key_of[1], true, 2)], &[0]).unwrap();
        assert!(p.derived.iter().any(|&(k, v, st, _)| g.keys[k as usize] == (0, 2) && v && st == 1));
    }

    #[test]
    fn grounds_transfers_with_conditions() {
        let th = theory();
        let mut est = FxHashMap::default();
        est.insert("c".to_string(), 2i8);
        let established = vec![Some(FxHashMap::default()), Some(FxHashMap::default()), Some(est)];
        let g = th
            .ground(&GroundRequest {
                axioms: &[],
                operator: Some("product"),
                arg_roles: &[1, 2],
                n_roles: 3,
                established: &established,
                induced: false,
                base: None,
            })
            .unwrap();
        assert_eq!(g.clauses.len(), 3);
        // without the condition on the second argument, the conditional clause is left out
        let bare = vec![Some(FxHashMap::default()), Some(FxHashMap::default()), Some(FxHashMap::default())];
        let g = th
            .ground(&GroundRequest {
                axioms: &[],
                operator: Some("product"),
                arg_roles: &[1, 2],
                n_roles: 3,
                established: &bare,
                induced: false,
                base: None,
            })
            .unwrap();
        assert_eq!(g.clauses.len(), 2);
        // a clause naming an argument the construction does not have is left out
        let g = th
            .ground(&GroundRequest {
                axioms: &[],
                operator: Some("product"),
                arg_roles: &[1],
                n_roles: 2,
                established: &bare[..2],
                induced: false,
                base: None,
            })
            .unwrap();
        assert_eq!(g.clauses.len(), 1);
    }
}
