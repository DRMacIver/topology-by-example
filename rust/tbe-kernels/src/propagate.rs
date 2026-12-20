//! Unit propagation over ground clauses with preferred derivations.
//!
//! This is the kernel of `content._combine`: the Python functions `_unit_propagate` and
//! `_preferred_derivations` in `src/topology_by_example/content.py` are the reference
//! implementation, and this module reproduces them exactly — which values are derived, in which
//! order, by which clause, with which status, and which clauses are violated, in which order.
//!
//! Everything is numbered by the caller. A *key* is a (subject role, property) pair; a clause is a
//! disjunction of literals (key, value). Statuses are ranks (`claimed` 0, `proved` 1, `lean` 2);
//! a negative rank is a status outside that list (it blocks every clause at every level, and
//! using it in a derivation is an error, as in the Python, whose `weakest` raises on it).

use std::cmp::Ordering;

/// The number of statuses (`content.STATUSES`).
pub const N_STATUS: usize = 3;

/// In a clause's state during propagation: the bit that says it is satisfied or blocked. The
/// rest counts its literals not known false, so a clause has at most `COUNT` literals.
const DONE: u16 = 1 << 15;
const COUNT: u32 = (DONE - 1) as u32;

/// The status of a clause that is not there unless a propagation says so
/// ([`ClauseSet::propagate_with`]): one set of clauses then serves many theories that differ in
/// a few clauses (those of theorems with axioms or side conditions), which take one another's
/// place in the same order.
pub const ABSENT: i8 = i8::MIN;

/// A set of ground clauses, prepared once and propagated from many sets of facts.
#[derive(Clone, Debug)]
pub struct ClauseSet {
    n_keys: usize,
    /// per key: whether its property is secondary
    key_secondary: Vec<bool>,
    /// per key: the position of its property in the canonical order (unlisted: the list's length)
    key_pos: Vec<u32>,
    /// per key: the rank of its property's id among the properties of this set
    key_prop_rank: Vec<u32>,
    /// per key: its role (subject), an index into the caller's role ranks
    key_role: Vec<u32>,
    /// clause `j` has the literals `clause_start[j]..clause_start[j + 1]`
    clause_start: Vec<u32>,
    lit_key: Vec<u32>,
    lit_val: Vec<bool>,
    /// per clause: the rank of its status (negative: not a known status)
    clause_status: Vec<i8>,
    /// per clause: the rank of its theorem id among the theorem ids of this set
    clause_tid_rank: Vec<u32>,
    /// per clause: whether its theorem is deferred (induced by a characterisation)
    clause_deferred: Vec<bool>,
    /// whether the content has any deferred theorem at all (the second phase runs only then)
    has_deferred: bool,
    /// per key and value (at `2 * key + value`): the clauses where the key occurs with that
    /// value, in clause order, one per occurrence. A propagation walks the occurrences of every
    /// key that gets a value, which is most of its time: those of the value given are satisfied,
    /// the others have a literal less, and apart there is nothing to decide per occurrence.
    occ_start: Vec<u32>,
    occ: Vec<u32>,
    /// per clause: its number of literals (the state every propagation starts from)
    len_state: Vec<u16>,
    /// per (level, phase): the same, with `DONE` on the clauses blocked before any value is known
    phase_state: Vec<Vec<u16>>,
}

/// The result of [`ClauseSet::propagate`].
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Propagation {
    /// Each derived value, in the order unit propagation assigns it: (key, value, status rank,
    /// clause). The status and clause are those of its preferred derivation where it has one.
    pub derived: Vec<(u32, bool, i8, u32)>,
    /// The clauses found violated, in the order found (a clause may repeat).
    pub violations: Vec<u32>,
}

/// An error: a derivation used a status outside the known statuses.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct UnknownStatus;

#[derive(Clone, Copy)]
struct Known {
    value: bool,
    status: i8,
}

/// A candidate step of the preferred derivations: its scalar key and enough to rebuild the rest.
#[derive(Clone, Copy)]
struct Step {
    dp: u32,
    is_def: bool,
    n_sec: u32,
    n_prem: u32,
    tid: u32,
    clause: u32,
    /// the index (into the clause's literals) of the literal it assigns
    target_lit: u32,
    value: bool,
    status: i8,
}

impl ClauseSet {
    /// Prepare a clause set. `clause_start` has one more entry than there are clauses.
    #[allow(clippy::too_many_arguments)]
    pub fn new(
        n_keys: usize,
        key_secondary: Vec<bool>,
        key_pos: Vec<u32>,
        key_prop_rank: Vec<u32>,
        key_role: Vec<u32>,
        clause_start: Vec<u32>,
        lit_key: Vec<u32>,
        lit_val: Vec<bool>,
        clause_status: Vec<i8>,
        clause_tid_rank: Vec<u32>,
        clause_deferred: Vec<bool>,
        has_deferred: bool,
    ) -> Result<Self, String> {
        let n_clauses = clause_status.len();
        if clause_start.len() != n_clauses + 1
            || clause_tid_rank.len() != n_clauses
            || clause_deferred.len() != n_clauses
        {
            return Err("clause arrays have different lengths".into());
        }
        if key_secondary.len() != n_keys
            || key_pos.len() != n_keys
            || key_prop_rank.len() != n_keys
            || key_role.len() != n_keys
        {
            return Err("key arrays do not have one entry per key".into());
        }
        if lit_key.len() != lit_val.len() || *clause_start.last().unwrap() as usize != lit_key.len()
        {
            return Err("literal arrays do not match the clauses".into());
        }
        if clause_start.windows(2).any(|w| w[0] > w[1]) {
            return Err("clause starts are not increasing".into());
        }
        if lit_key.iter().any(|&k| k as usize >= n_keys) {
            return Err("a literal names a key out of range".into());
        }
        // occurrences, in clause order and literal order within a clause
        let mut counts = vec![0u32; 2 * n_keys + 1];
        for (&k, &v) in lit_key.iter().zip(&lit_val) {
            counts[2 * k as usize + v as usize + 1] += 1;
        }
        for i in 0..2 * n_keys {
            counts[i + 1] += counts[i];
        }
        let occ_start = counts.clone();
        let mut fill = counts;
        if n_clauses >= 1 << 31 || clause_start.windows(2).any(|w| w[1] - w[0] > COUNT) {
            return Err("too many clauses, or a clause with too many literals".into());
        }
        let mut occ = vec![0u32; lit_key.len()];
        for j in 0..n_clauses {
            for l in clause_start[j] as usize..clause_start[j + 1] as usize {
                let k = 2 * lit_key[l] as usize + lit_val[l] as usize;
                let at = fill[k] as usize;
                occ[at] = j as u32;
                fill[k] += 1;
            }
        }
        let len_state: Vec<u16> = (0..n_clauses)
            .map(|j| {
                (clause_start[j + 1] - clause_start[j]) as u16
                    | if clause_status[j] == ABSENT { DONE } else { 0 }
            })
            .collect();
        let mut phase_state = Vec::with_capacity(N_STATUS * 2);
        for level in 0..N_STATUS {
            for phase in 0..2 {
                phase_state.push(
                    (0..n_clauses)
                        .map(|j| {
                            let st = clause_status[j];
                            let open = st >= 0
                                && st as usize >= level
                                && (phase == 1 || !clause_deferred[j]);
                            (len_state[j] & !DONE) | if open { 0 } else { DONE }
                        })
                        .collect(),
                );
            }
        }
        Ok(Self {
            n_keys,
            key_secondary,
            key_pos,
            key_prop_rank,
            key_role,
            clause_start,
            lit_key,
            lit_val,
            clause_status,
            clause_tid_rank,
            clause_deferred,
            has_deferred,
            occ_start,
            occ,
            len_state,
            phase_state,
        })
    }

    /// The arguments [`ClauseSet::new`] was given (to rebuild it, e.g. after pickling).
    #[allow(clippy::type_complexity)]
    pub fn parts(
        &self,
    ) -> (
        usize,
        Vec<bool>,
        Vec<u32>,
        Vec<u32>,
        Vec<u32>,
        Vec<u32>,
        Vec<u32>,
        Vec<bool>,
        Vec<i8>,
        Vec<u32>,
        Vec<bool>,
        bool,
    ) {
        (
            self.n_keys,
            self.key_secondary.clone(),
            self.key_pos.clone(),
            self.key_prop_rank.clone(),
            self.key_role.clone(),
            self.clause_start.clone(),
            self.lit_key.clone(),
            self.lit_val.clone(),
            self.clause_status.clone(),
            self.clause_tid_rank.clone(),
            self.clause_deferred.clone(),
            self.has_deferred,
        )
    }

    pub fn n_keys(&self) -> usize {
        self.n_keys
    }

    pub fn n_clauses(&self) -> usize {
        self.clause_status.len()
    }

    #[inline]
    fn lits(&self, j: usize) -> std::ops::Range<usize> {
        self.clause_start[j] as usize..self.clause_start[j + 1] as usize
    }

    #[inline]
    fn occurs(&self, k: usize, value: bool) -> &[u32] {
        let at = 2 * k + value as usize;
        &self.occ[self.occ_start[at] as usize..self.occ_start[at + 1] as usize]
    }

    /// Propagate from the given facts (key, value, status rank); a key may be given once only.
    /// `role_rank[r]` orders the subjects of the roles as their ids sort (it breaks the last ties
    /// between derivations, by their premises).
    pub fn propagate(
        &self,
        facts: &[(u32, bool, i8)],
        role_rank: &[u32],
    ) -> Result<Propagation, UnknownStatus> {
        self.propagate_with(facts, role_rank, &[])
    }

    /// [`ClauseSet::propagate`] with the clauses `present` (clause, status rank) taking these
    /// statuses: the [`ABSENT`] clauses that are there this time. A clause may be given once
    /// only. The result is that of a set with the clauses that are there alone, its clauses
    /// numbered as here.
    pub fn propagate_with(
        &self,
        facts: &[(u32, bool, i8)],
        role_rank: &[u32],
        present: &[(u32, i8)],
    ) -> Result<Propagation, UnknownStatus> {
        let patched: Option<Vec<i8>> = (!present.is_empty()).then(|| {
            let mut status = self.clause_status.clone();
            for &(j, st) in present {
                status[j as usize] = st;
            }
            status
        });
        let clause_status: &[i8] = patched.as_deref().unwrap_or(&self.clause_status);
        let mut known: Vec<Option<Known>> = vec![None; self.n_keys];
        for &(k, value, status) in facts {
            known[k as usize] = Some(Known { value, status });
        }
        let (order, violations) = self.unit_propagate(&mut known, clause_status, present)?;
        // the values unit propagation derived (the facts aside): the preferred derivations' targets
        let mut target: Vec<Option<bool>> = vec![None; self.n_keys];
        for &(k, _) in &order {
            target[k as usize] = known[k as usize].map(|d| d.value);
        }
        let mut best_known: Vec<Option<Known>> = vec![None; self.n_keys];
        for &(k, value, status) in facts {
            best_known[k as usize] = Some(Known { value, status });
        }
        let best = self.preferred(&mut best_known, &target, order.len(), role_rank, clause_status, present)?;
        let derived = order
            .iter()
            .map(|&(k, j)| match best[k as usize] {
                Some((d, bj)) => (k, d.value, d.status, bj),
                None => {
                    let d = known[k as usize].unwrap();
                    (k, d.value, d.status, j)
                }
            })
            .collect();
        Ok(Propagation {
            derived,
            violations,
        })
    }

    /// `_unit_propagate`: returns the derived keys in order with their clauses, and the violations.
    fn unit_propagate(
        &self,
        known: &mut [Option<Known>],
        clause_status: &[i8],
        present: &[(u32, i8)],
    ) -> Result<(Vec<(u32, u32)>, Vec<u32>), UnknownStatus> {
        let n = self.n_clauses();
        // per clause: how many of its literals are not known false, and `DONE` once it is
        // satisfied (or has given its value)
        let mut state = self.len_state.clone();
        for &(j, _) in present {
            state[j as usize] &= !DONE;
        }
        for k in 0..self.n_keys {
            if let Some(d) = known[k] {
                for &j in self.occurs(k, d.value) {
                    state[j as usize] |= DONE;
                }
                for &j in self.occurs(k, !d.value) {
                    state[j as usize] -= 1;
                }
            }
        }
        let mut order = Vec::new();
        let mut violations = Vec::new();
        // This sweep's clauses still to visit and those of the next sweep, as bit sets: a sweep
        // visits its clauses in increasing order, and only clauses after the one being visited
        // join it, so the next to visit is the next bit set.
        let words = n.div_ceil(64);
        let mut pending = vec![0u64; words];
        let mut later = vec![0u64; words];
        let mut any = false;
        for j in 0..n {
            if state[j] <= 1 {
                pending[j / 64] |= 1 << (j % 64);
                any = true;
            }
        }
        let mut any_later = false;
        while any {
            let mut word = 0;
            while word < words {
                if pending[word] == 0 {
                    word += 1;
                    continue;
                }
                let bit = pending[word].trailing_zeros() as usize;
                pending[word] &= pending[word] - 1;
                let j = word * 64 + bit;
                if state[j] & DONE != 0 {
                    continue;
                }
                let mut n_open = 0;
                let mut open = 0usize;
                let mut sat = false;
                for l in self.lits(j) {
                    match known[self.lit_key[l] as usize] {
                        None => {
                            n_open += 1;
                            open = l;
                        }
                        Some(d) if d.value == self.lit_val[l] => {
                            sat = true;
                            break;
                        }
                        Some(_) => {}
                    }
                }
                if sat {
                    state[j] |= DONE;
                    continue;
                }
                if n_open == 0 {
                    violations.push(j as u32);
                } else if n_open == 1 {
                    state[j] |= DONE;
                    let (ok, ov) = (self.lit_key[open], self.lit_val[open]);
                    let mut st = clause_status[j];
                    for l in self.lits(j) {
                        if self.lit_key[l] == ok && self.lit_val[l] == ov {
                            continue;
                        }
                        st = st.min(known[self.lit_key[l] as usize].unwrap().status);
                    }
                    if st < 0 {
                        return Err(UnknownStatus);
                    }
                    known[ok as usize] = Some(Known {
                        value: ov,
                        status: st,
                    });
                    order.push((ok, j as u32));
                    for &q in self.occurs(ok as usize, ov) {
                        state[q as usize] |= DONE;
                    }
                    for &q in self.occurs(ok as usize, !ov) {
                        let q = q as usize;
                        let st = state[q];
                        // (a clause that is done keeps its count; one that is not has a
                        // literal left, this one, so its count is not zero)
                        state[q] = st - (st & DONE == 0) as u16;
                        if st <= 2 {
                            if q <= j {
                                later[q / 64] |= 1 << (q % 64);
                                any_later = true;
                            } else {
                                pending[q / 64] |= 1 << (q % 64);
                            }
                        }
                    }
                }
            }
            // (every bit of this sweep is cleared: each clause was visited)
            std::mem::swap(&mut pending, &mut later);
            any = any_later;
            any_later = false;
        }
        Ok((order, violations))
    }

    /// The sorted positions of a step's premises (the clause's literals but the one it assigns).
    fn positions(&self, s: &Step) -> Vec<u32> {
        let (tk, tv) = self.target_literal(s);
        let mut v: Vec<u32> = self
            .lits(s.clause as usize)
            .filter(|&l| !(self.lit_key[l] == tk && self.lit_val[l] == tv))
            .map(|l| self.key_pos[self.lit_key[l] as usize])
            .collect();
        v.sort_unstable();
        v
    }

    fn target_literal(&self, s: &Step) -> (u32, bool) {
        let l = self.clause_start[s.clause as usize] as usize + s.target_lit as usize;
        (self.lit_key[l], self.lit_val[l])
    }

    /// Compare a step's premises, as tuples (subject, property, value), with another's.
    fn cmp_premises(&self, a: &Step, b: &Step, role_rank: &[u32]) -> Ordering {
        let (ak, av) = self.target_literal(a);
        let (bk, bv) = self.target_literal(b);
        let key = |l: usize| {
            let k = self.lit_key[l] as usize;
            (
                role_rank[self.key_role[k] as usize],
                self.key_prop_rank[k],
                !self.lit_val[l],
            )
        };
        let pa = self
            .lits(a.clause as usize)
            .filter(|&l| !(self.lit_key[l] == ak && self.lit_val[l] == av))
            .map(key);
        let pb = self
            .lits(b.clause as usize)
            .filter(|&l| !(self.lit_key[l] == bk && self.lit_val[l] == bv))
            .map(key);
        pa.cmp(pb)
    }

    /// The order of the full keys of two steps (the Python `(key, j)` comparison).
    fn cmp_steps(&self, a: &Step, b: &Step, role_rank: &[u32]) -> Ordering {
        (a.dp, a.is_def, a.n_sec, a.n_prem)
            .cmp(&(b.dp, b.is_def, b.n_sec, b.n_prem))
            .then_with(|| self.positions(a).cmp(&self.positions(b)))
            .then_with(|| a.tid.cmp(&b.tid))
            .then_with(|| self.cmp_premises(a, b, role_rank))
            .then_with(|| a.clause.cmp(&b.clause))
    }

    /// `_preferred_derivations`: for each target key, the value, status and clause of its
    /// preferred derivation (facts are not listed).
    fn preferred(
        &self,
        known: &mut [Option<Known>],
        target: &[Option<bool>],
        n_targets: usize,
        role_rank: &[u32],
        clause_status: &[i8],
        present: &[(u32, i8)],
    ) -> Result<Vec<Option<(Known, u32)>>, UnknownStatus> {
        let n = self.n_clauses();
        let mut result: Vec<Option<(Known, u32)>> = vec![None; self.n_keys];
        let mut depth = vec![0u32; self.n_keys];
        let mut remaining = n_targets;
        // keys known so far, in the order they became known (facts first)
        let mut known_keys: Vec<u32> = (0..self.n_keys as u32)
            .filter(|&k| known[k as usize].is_some())
            .collect();
        let mut best: Vec<Option<Step>> = vec![None; self.n_keys];
        let mut first: Vec<u32> = vec![u32::MAX; self.n_keys];
        let mut best_keys: Vec<u32> = Vec::new();
        for level in (0..N_STATUS).rev() {
            for phase in 0..2 {
                if remaining == 0 {
                    return Ok(result);
                }
                if phase == 1 && !self.has_deferred {
                    continue;
                }
                let threshold = level as i8;
                // per clause: its literals not known false, and `DONE` when it is blocked
                let mut state = self.phase_state[level * 2 + phase].clone();
                for &(j, st) in present {
                    let j = j as usize;
                    let open = st >= threshold && (phase == 1 || !self.clause_deferred[j]);
                    state[j] = (self.len_state[j] & !DONE) | if open { 0 } else { DONE };
                }
                for &k in &known_keys {
                    let d = known[k as usize].unwrap();
                    let low = d.status < threshold;
                    for &j in self.occurs(k as usize, d.value) {
                        state[j as usize] |= DONE;
                    }
                    for &j in self.occurs(k as usize, !d.value) {
                        let j = j as usize;
                        let st = state[j];
                        state[j] = if low { st | DONE } else { st - (st & DONE == 0) as u16 };
                    }
                }
                // `best` and `first` are empty here: every phase starts afresh
                debug_assert!(best_keys.is_empty());
                let consider = |j: usize,
                                best: &mut Vec<Option<Step>>,
                                first: &mut Vec<u32>,
                                best_keys: &mut Vec<u32>,
                                known: &[Option<Known>],
                                depth: &[u32]|
                 -> Result<(), UnknownStatus> {
                    let start = self.clause_start[j] as usize;
                    let mut target_l = usize::MAX;
                    let mut max_dp = 0u32;
                    let mut n_sec = 0u32;
                    for l in self.lits(j) {
                        let k = self.lit_key[l] as usize;
                        if known[k].is_none() {
                            target_l = l;
                        } else {
                            if depth[k] > max_dp {
                                max_dp = depth[k];
                            }
                            if self.key_secondary[k] {
                                n_sec += 1;
                            }
                        }
                    }
                    let tk = self.lit_key[target_l] as usize;
                    let tv = self.lit_val[target_l];
                    if target[tk] != Some(tv) {
                        return Ok(());
                    }
                    if first[tk] == u32::MAX || (j as u32) < first[tk] {
                        first[tk] = j as u32;
                    }
                    let n_lits = self.clause_start[j + 1] - self.clause_start[j];
                    let mut step = Step {
                        dp: 1 + max_dp,
                        is_def: self.clause_deferred[j],
                        n_sec,
                        n_prem: n_lits - 1,
                        tid: self.clause_tid_rank[j],
                        clause: j as u32,
                        target_lit: (target_l - start) as u32,
                        value: tv,
                        status: 0,
                    };
                    let better = match &best[tk] {
                        None => true,
                        Some(old) => self.cmp_steps(&step, old, role_rank) == Ordering::Less,
                    };
                    if better {
                        let mut st = clause_status[j];
                        for l in self.lits(j) {
                            if self.lit_key[l] as usize == tk && self.lit_val[l] == tv {
                                continue;
                            }
                            st = st.min(known[self.lit_key[l] as usize].unwrap().status);
                        }
                        if st < 0 {
                            return Err(UnknownStatus);
                        }
                        step.status = st;
                        if best[tk].is_none() {
                            best_keys.push(tk as u32);
                        }
                        best[tk] = Some(step);
                    }
                    Ok(())
                };
                for j in 0..n {
                    if state[j] == 1 {
                        consider(j, &mut best, &mut first, &mut best_keys, known, &depth)?;
                    }
                }
                loop {
                    if remaining == 0 {
                        return Ok(result);
                    }
                    if best_keys.is_empty() {
                        break;
                    }
                    let least = best_keys
                        .iter()
                        .map(|&k| best[k as usize].unwrap().dp)
                        .min()
                        .unwrap();
                    // in the order a scan of the clauses would first meet each value
                    let mut chosen: Vec<(u32, u32)> = best_keys
                        .iter()
                        .filter(|&&k| best[k as usize].unwrap().dp == least)
                        .map(|&k| (first[k as usize], k))
                        .collect();
                    chosen.sort_unstable();
                    best_keys.retain(|&k| best[k as usize].unwrap().dp != least);
                    let mut ready: Vec<usize> = Vec::new();
                    for &(_, k) in &chosen {
                        let k = k as usize;
                        let s = best[k].take().unwrap();
                        first[k] = u32::MAX;
                        let d = Known {
                            value: s.value,
                            status: s.status,
                        };
                        known[k] = Some(d);
                        known_keys.push(k as u32);
                        depth[k] = least;
                        result[k] = Some((d, s.clause));
                        remaining -= 1;
                        let low = d.status < threshold;
                        for &j in self.occurs(k, d.value) {
                            state[j as usize] |= DONE;
                        }
                        for &j in self.occurs(k, !d.value) {
                            let j = j as usize;
                            let st = state[j];
                            if low {
                                state[j] = st | DONE;
                            } else {
                                state[j] = st - (st & DONE == 0) as u16;
                                if st == 2 {
                                    ready.push(j);
                                }
                            }
                        }
                    }
                    for j in ready {
                        if state[j] == 1 {
                            consider(j, &mut best, &mut first, &mut best_keys, known, &depth)?;
                        }
                    }
                }
                // leftover candidates of this phase are dropped, as the Python's are
                for &k in &best_keys {
                    best[k as usize] = None;
                    first[k as usize] = u32::MAX;
                }
                best_keys.clear();
            }
        }
        Ok(result)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// a -> b, b -> c over one role; keys a=0, b=1, c=2
    fn chain() -> ClauseSet {
        ClauseSet::new(
            3,
            vec![false; 3],
            vec![0, 1, 2],
            vec![0, 1, 2],
            vec![0; 3],
            vec![0, 2, 4],
            vec![0, 1, 1, 2],
            vec![false, true, false, true],
            vec![2, 1],
            vec![0, 1],
            vec![false, false],
            false,
        )
        .unwrap()
    }

    #[test]
    fn chain_derives_in_order_with_weakest_status() {
        let p = chain().propagate(&[(0, true, 2)], &[0]).unwrap();
        assert_eq!(p.derived, vec![(1, true, 2, 0), (2, true, 1, 1)]);
        assert!(p.violations.is_empty());
    }

    #[test]
    fn violation_is_reported() {
        let p = chain()
            .propagate(&[(0, true, 2), (1, false, 2)], &[0])
            .unwrap();
        assert_eq!(p.violations, vec![0]);
    }

    #[test]
    fn an_absent_clause_takes_no_part_unless_present() {
        // a -> b (absent), b -> c
        let set = ClauseSet::new(
            3,
            vec![false; 3],
            vec![0, 1, 2],
            vec![0, 1, 2],
            vec![0; 3],
            vec![0, 2, 4],
            vec![0, 1, 1, 2],
            vec![false, true, false, true],
            vec![ABSENT, 1],
            vec![0, 1],
            vec![false, false],
            false,
        )
        .unwrap();
        let p = set.propagate(&[(0, true, 2)], &[0]).unwrap();
        assert!(p.derived.is_empty() && p.violations.is_empty());
        // (not violated either, with both its literals false)
        let p = set.propagate(&[(0, true, 2), (1, false, 2)], &[0]).unwrap();
        assert!(p.violations.is_empty());
        // present, it is the clause of `chain`, with the status given
        let p = set.propagate_with(&[(0, true, 2)], &[0], &[(0, 2)]).unwrap();
        assert_eq!(p, chain().propagate(&[(0, true, 2)], &[0]).unwrap());
        let p = set.propagate_with(&[(0, true, 2)], &[0], &[(0, 0)]).unwrap();
        assert_eq!(p.derived, vec![(1, true, 0, 0), (2, true, 0, 1)]);
        let p = set.propagate_with(&[(0, true, 2), (1, false, 2)], &[0], &[(0, 2)]).unwrap();
        assert_eq!(p.violations, vec![0]);
    }

    #[test]
    fn unknown_status_is_an_error() {
        assert_eq!(
            chain().propagate(&[(0, true, -1)], &[0]),
            Err(UnknownStatus)
        );
    }
}
