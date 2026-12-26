//! The projections of the models of a clause set onto some of its variables.
//!
//! A sparse study lists every combination of values of its properties that the implications of
//! the content allow: the projections onto the study's variables of the models of a few thousand
//! clauses over a few hundred variables. The Python reference (`sparse_studies.
//! enumerate_candidates`) asks a SAT solver for a model, blocks its projection and asks again.
//! The answer is a set, fixed by the clauses, so any complete search gives the same one; this is
//! a plain one, made for the shape of the problem:
//!
//! * a depth-first search over the projected variables, with unit propagation;
//! * every clause keeps the number of its true literals, of its unassigned literals and of its
//!   unassigned negative literals, so that the search knows, without looking, whether setting
//!   every unassigned variable false satisfies all the clauses (no clause is without a true
//!   literal and without an unassigned negative one). When the projected variables are all
//!   assigned and that holds, the projection is one of a model. Most clauses are implications,
//!   which have a negative literal for each hypothesis, so it usually holds at once;
//! * otherwise the search goes on over the other variables (chronological backtracking, no
//!   learning) until it holds or the assignment of the projected variables is refuted;
//! * clauses that differ in one literal only are kept as one clause and a list of implications
//!   (`factor`), which need no counts.
//!
//! The search without learning has no good bound on its time, so it counts its decisions and
//! conflicts and gives up at a budget; the caller then uses the reference.

/// Why a projection was not completed.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Stop {
    /// more than the allowed number of projections
    Limit,
    /// the search used up its budget of decisions and conflicts
    Budget,
}

/// A clause set prepared for projections: clauses without repeated literals, tautologies or
/// repetitions, and where each literal occurs.
#[derive(Debug, Clone)]
pub struct Projector {
    n_vars: usize,
    /// the variables of the clauses as they are kept: those and the ones `factor` made
    n_inner: usize,
    /// the literals of the clauses, one clause after another (as indices: see `index`)
    lits: Vec<u32>,
    /// where each clause starts in `lits` (and a last entry: the length of `lits`)
    starts: Vec<u32>,
    /// for each literal index, the clauses that have it
    occurrences: Vec<Vec<u32>>,
    /// the implications `factor` made: a literal, and the literals that are true when it is
    groups: Vec<(u32, Vec<u32>)>,
    /// for each literal index, the group it is the first literal of (or `NOWHERE`)
    group_of: Vec<u32>,
    /// for each literal index, the groups it is implied in
    implied_in: Vec<Vec<u32>>,
    /// whether some clause is empty (no model at all)
    empty_clause: bool,
}

/// The index of a literal: variable `v` (from 1) positive at `2v`, negative at `2v + 1`.
fn index(lit: i32) -> u32 {
    2 * lit.unsigned_abs() + u32::from(lit < 0)
}

#[derive(Clone, Copy, Default)]
struct Count {
    /// true literals
    sat: u32,
    /// unassigned literals
    free: u32,
    /// unassigned negative literals
    free_neg: u32,
}

impl Count {
    /// Whether setting the unassigned variables false would leave the clause false.
    fn bad(self) -> bool {
        self.sat == 0 && self.free_neg == 0
    }
}

struct Decision {
    /// the length of the trail before the decision
    mark: usize,
    /// the literal decided first (the decision is flipped to its negation)
    lit: u32,
    flipped: bool,
}

struct Search<'a> {
    p: &'a Projector,
    /// by variable: 0 unassigned, 1 true, -1 false
    value: Vec<i8>,
    counts: Vec<Count>,
    /// the clauses that are `bad`, and where each is in that list (`NOWHERE` if it is not)
    bad: Vec<u32>,
    bad_at: Vec<u32>,
    /// the literals made true, in order
    trail: Vec<u32>,
    /// clauses that may have become unit
    units: Vec<u32>,
    /// literals that the implications make true
    pending: Vec<u32>,
    conflict: bool,
}

const NOWHERE: u32 = u32::MAX;

impl Search<'_> {
    fn set_bad(&mut self, c: u32, bad: bool) {
        let at = self.bad_at[c as usize];
        if bad == (at != NOWHERE) {
            return;
        }
        if bad {
            self.bad_at[c as usize] = self.bad.len() as u32;
            self.bad.push(c);
        } else {
            let last = self.bad.pop().expect("a bad clause is in the list");
            if last != c {
                self.bad[at as usize] = last;
                self.bad_at[last as usize] = at;
            }
            self.bad_at[c as usize] = NOWHERE;
        }
    }

    /// Make the literal true and update the clauses it occurs in (all of them, also after a
    /// conflict is seen, so that `undo` is its exact inverse).
    fn assign(&mut self, lit: u32) {
        let var = (lit >> 1) as usize;
        debug_assert_eq!(self.value[var], 0);
        let negative = lit & 1 == 1;
        self.value[var] = if negative { -1 } else { 1 };
        self.trail.push(lit);
        let p = self.p;
        if var > p.n_inner {
            return; // a variable of no clause
        }
        for &c in &p.occurrences[lit as usize] {
            let count = &mut self.counts[c as usize];
            let was = count.bad();
            count.sat += 1;
            count.free -= 1;
            count.free_neg -= u32::from(negative);
            if was {
                self.set_bad(c, false);
            }
        }
        for &c in &p.occurrences[(lit ^ 1) as usize] {
            let count = &mut self.counts[c as usize];
            let was = count.bad();
            count.free -= 1;
            // the literal of the clause is the negation: negative when `lit` is positive
            count.free_neg -= u32::from(!negative);
            let (now, sat, free) = (count.bad(), count.sat, count.free);
            if now != was {
                self.set_bad(c, now);
            }
            if sat == 0 {
                if free == 0 {
                    self.conflict = true;
                } else if free == 1 {
                    self.units.push(c);
                }
            }
        }
        let group = p.group_of[lit as usize];
        if group != NOWHERE {
            self.pending.extend_from_slice(&p.groups[group as usize].1);
        }
        for &g in &p.implied_in[(lit ^ 1) as usize] {
            self.pending.push(p.groups[g as usize].0 ^ 1);
        }
    }

    fn undo(&mut self, lit: u32) {
        let var = (lit >> 1) as usize;
        let negative = lit & 1 == 1;
        self.value[var] = 0;
        let p = self.p;
        if var > p.n_inner {
            return;
        }
        for &c in &p.occurrences[lit as usize] {
            let count = &mut self.counts[c as usize];
            count.sat -= 1;
            count.free += 1;
            count.free_neg += u32::from(negative);
            if count.bad() {
                self.set_bad(c, true);
            }
        }
        for &c in &p.occurrences[(lit ^ 1) as usize] {
            let count = &mut self.counts[c as usize];
            let was = count.bad();
            count.free += 1;
            count.free_neg += u32::from(!negative);
            let now = count.bad();
            if now != was {
                self.set_bad(c, now);
            }
        }
    }

    fn undo_to(&mut self, mark: usize) {
        while self.trail.len() > mark {
            let lit = self.trail.pop().expect("the trail is longer than the mark");
            self.undo(lit);
        }
    }

    /// Unit propagation to a fixed point, or to a conflict (`self.conflict`).
    fn propagate(&mut self) {
        while !self.conflict {
            if let Some(lit) = self.pending.pop() {
                match (self.value[(lit >> 1) as usize], lit & 1) {
                    (0, _) => self.assign(lit),
                    (1, 0) | (-1, 1) => {}
                    _ => self.conflict = true,
                }
                continue;
            }
            let Some(c) = self.units.pop() else { break };
            let count = self.counts[c as usize];
            if count.sat > 0 || count.free != 1 {
                continue; // satisfied since, or seen twice
            }
            let (a, b) = (self.p.starts[c as usize] as usize, self.p.starts[c as usize + 1] as usize);
            let lit = self.p.lits[a..b]
                .iter()
                .copied()
                .find(|&l| self.value[(l >> 1) as usize] == 0)
                .expect("a clause with one unassigned literal has it");
            self.assign(lit);
        }
        self.units.clear();
        self.pending.clear();
    }

    /// Assign an assumption in the original variable numbering. Free variables beyond
    /// the declared range must skip the auxiliary variables introduced by factoring.
    fn assume(&mut self, lit: i32) {
        let v = self.p.inner_var(lit.unsigned_abs());
        let want = if lit < 0 { -1 } else { 1 };
        match self.value[v as usize] {
            0 => self.assign(2 * v + u32::from(lit < 0)),
            x if x == want => {}
            _ => self.conflict = true,
        }
    }

    fn assume_all(&mut self, lits: &[i32]) {
        for &lit in lits {
            self.assume(lit);
            if self.conflict {
                break;
            }
        }
        self.propagate();
    }

    fn decide(&mut self, stack: &mut Vec<Decision>, lit: u32) {
        stack.push(Decision { mark: self.trail.len(), lit, flipped: false });
        self.assign(lit);
        self.propagate();
    }

    /// Flip the last untried decision, unwinding exhausted decisions. On exhaustion the
    /// trail is back where this stack started, including any outer search's assumptions.
    fn backtrack(&mut self, stack: &mut Vec<Decision>, budget: &mut u64) -> Result<bool, Stop> {
        loop {
            spend(budget)?;
            self.conflict = false;
            while stack.last().is_some_and(|d| d.flipped) {
                self.undo_to(stack.pop().unwrap().mark);
            }
            let Some(d) = stack.last_mut() else {
                return Ok(false);
            };
            d.flipped = true;
            self.undo_to(d.mark);
            self.assign(d.lit ^ 1);
            self.propagate();
            if !self.conflict {
                return Ok(true);
            }
        }
    }

    /// After propagation, is there an extension to a model? Keep just the yes/no
    /// answer, undoing all decisions made here. Often setting the rest false works
    /// immediately. Otherwise some free positive literal of a bad clause must hold.
    fn has_extension(&mut self, budget: &mut u64) -> Result<bool, Stop> {
        let mark = self.trail.len();
        let mut stack = Vec::new();
        while let Some(&c) = self.bad.last() {
            spend(budget)?;
            let a = self.p.starts[c as usize] as usize;
            let b = self.p.starts[c as usize + 1] as usize;
            let lit = self.p.lits[a..b]
                .iter()
                .copied()
                .find(|&l| self.value[(l >> 1) as usize] == 0)
                .expect("a clause without a true literal has unassigned ones");
            self.decide(&mut stack, lit);
            if self.conflict && !self.backtrack(&mut stack, budget)? {
                return Ok(false);
            }
        }
        self.undo_to(mark);
        Ok(true)
    }
}

fn spend(budget: &mut u64) -> Result<(), Stop> {
    *budget = budget.checked_sub(1).ok_or(Stop::Budget)?;
    Ok(())
}

/// The least number of clauses with a common rest that get a variable for it.
const SHARED: u32 = 3;

/// The clauses with new variables (numbered after `n_vars`) for the parts that many of them
/// share: the number of variables then, the clauses, and the implications `(a, [l₁, ..., lₖ])`
/// that go with them. Clauses `B ∨ l₁`, ..., `B ∨ lₖ` with the same rest `B` (the implications
/// of one set of hypotheses, say: a characterisation gives one for every property of its space)
/// become the clause `B ∨ a` and the implications `a → l₁`, ..., `a → lₖ` for a new variable
/// `a`. The old clauses follow from the new, and a model of the old ones is one of the new with
/// `a` true exactly when `B` is false: the models have the same projections onto the old
/// variables. The search keeps counts in every clause a variable is in, and none for the
/// implications, which are by far the most of the content's clauses.
///
/// Positive and negative `lᵢ` are shared apart, and for the negative ones the new variable is
/// the other way round (`B ∨ ¬a` and `¬a → lᵢ`). Then, once unit propagation is complete,
/// setting the unassigned variables false satisfies every implication: one from an unassigned
/// `a`, as `a` is false; one from an unassigned `¬a`, as its `lᵢ` are negative and none is false
/// (that would have made `a` true).
type Implication = (u32, Vec<u32>);

fn factor(n_vars: usize, clauses: Vec<Vec<u32>>) -> (usize, Vec<Vec<u32>>, Vec<Implication>) {
    // A clause less one of its literals, then 0 or 1 for the sign of that literal (no literal
    // has those indices). `rest_hash` is a hash of it, for the count only: a clash can only
    // make a poorer choice of what to share.
    let rest = |c: &[u32], skip: usize| -> Vec<u32> {
        let mut r: Vec<u32> = c.iter().enumerate().filter(|&(i, _)| i != skip).map(|(_, &l)| l).collect();
        r.push(c[skip] & 1);
        r
    };
    let rest_hash = |c: &[u32], skip: usize| -> u64 {
        let mut h = u64::from(c[skip] & 1) + 1;
        for (i, &l) in c.iter().enumerate() {
            if i != skip {
                h = (h.rotate_left(5) ^ u64::from(l)).wrapping_mul(0x517c_c1b7_2722_0a95);
            }
        }
        h
    };
    let mut shared: rustc_hash::FxHashMap<u64, u32> = rustc_hash::FxHashMap::default();
    for c in clauses.iter().filter(|c| c.len() >= 3) {
        for skip in 0..c.len() {
            *shared.entry(rest_hash(c, skip)).or_insert(0) += 1;
        }
    }
    // each clause goes with the rest it shares with most; a rest keeps the clauses that chose it
    let mut groups: rustc_hash::FxHashMap<Vec<u32>, usize> = rustc_hash::FxHashMap::default();
    let mut heads: Vec<(Vec<u32>, Vec<u32>)> = Vec::new();
    let mut out = Vec::with_capacity(clauses.len());
    for c in clauses {
        let mut best: Option<(u32, usize)> = None;
        if c.len() >= 3 {
            for skip in 0..c.len() {
                let n = shared[&rest_hash(&c, skip)];
                if n >= SHARED && best.is_none_or(|(m, _)| n > m) {
                    best = Some((n, skip));
                }
            }
        }
        match best {
            None => out.push(c),
            Some((_, skip)) => {
                let key = rest(&c, skip);
                let at = *groups.entry(key).or_insert_with_key(|key| {
                    heads.push((key.clone(), Vec::new()));
                    heads.len() - 1
                });
                heads[at].1.push(c[skip]);
            }
        }
    }
    let mut n = n_vars;
    let mut implications = Vec::new();
    for (mut body, heads) in heads {
        let negative = body.pop().expect("the sign of the literals left out");
        if (heads.len() as u32) < SHARED {
            for head in heads {
                let mut c = body.clone();
                c.push(head);
                c.sort_unstable();
                out.push(c);
            }
            continue;
        }
        n += 1;
        let a = 2 * n as u32 + negative;
        implications.push((a, heads));
        body.push(a);
        out.push(body);
    }
    (n, out, implications)
}

impl Projector {
    /// Prepare the clauses (literals `±v` for the variables `1..=n_vars`); `None` if a literal
    /// is zero or names a variable out of range.
    pub fn new(n_vars: usize, clauses: &[Vec<i32>]) -> Option<Self> {
        if n_vars >= (u32::MAX / 8) as usize || clauses.len() >= (u32::MAX / 8) as usize {
            return None;
        }
        let mut seen = rustc_hash::FxHashSet::default();
        let mut distinct: Vec<Vec<u32>> = Vec::new();
        let mut empty_clause = false;
        for clause in clauses {
            if clause.iter().any(|&l| l == 0 || l.unsigned_abs() as usize > n_vars) {
                return None;
            }
            let mut c: Vec<u32> = clause.iter().map(|&l| index(l)).collect();
            c.sort_unstable();
            c.dedup();
            if c.windows(2).any(|w| w[0] ^ 1 == w[1]) {
                continue; // a variable both ways: always true
            }
            if c.is_empty() {
                empty_clause = true;
            }
            if seen.insert(c.clone()) {
                distinct.push(c);
            }
        }
        drop(seen);
        let (n_inner, factored, groups) = factor(n_vars, distinct);
        let mut lits = Vec::new();
        let mut starts = vec![0u32];
        for c in &factored {
            lits.extend_from_slice(c);
            starts.push(u32::try_from(lits.len()).ok()?);
        }
        let mut occurrences = vec![Vec::new(); 2 * n_inner + 2];
        for c in 0..starts.len() - 1 {
            for &l in &lits[starts[c] as usize..starts[c + 1] as usize] {
                occurrences[l as usize].push(c as u32);
            }
        }
        let mut group_of = vec![NOWHERE; 2 * n_inner + 2];
        let mut implied_in = vec![Vec::new(); 2 * n_inner + 2];
        for (g, (lit, implied)) in groups.iter().enumerate() {
            group_of[*lit as usize] = g as u32;
            for &l in implied {
                implied_in[l as usize].push(g as u32);
            }
        }
        Some(Projector { n_vars, n_inner, lits, starts, occurrences, groups, group_of, implied_in, empty_clause })
    }

    /// The projections onto `coords` (variables from 1, which may be ones of no clause, and may
    /// repeat) of the models in which the variables `units` are true: each as a string with `1`
    /// or `0` for each of `coords`, in no particular order, each once. `limit`: stop with
    /// `Stop::Limit` at more projections than that; `budget`: the decisions and conflicts
    /// allowed before `Stop::Budget`.
    pub fn project(
        &self,
        coords: &[u32],
        units: &[u32],
        limit: usize,
        budget: u64,
    ) -> Result<Vec<String>, Stop> {
        let sc: Vec<i32> = coords.iter().map(|&v| v as i32).collect();
        let su: Vec<i32> = units.iter().map(|&v| v as i32).collect();
        self.project_signed(&sc, &su, limit, budget)
    }

    fn inner_var(&self, v: u32) -> u32 {
        if v as usize > self.n_vars { v + (self.n_inner - self.n_vars) as u32 } else { v }
    }

    fn search(&self, top: usize) -> Search<'_> {
        let n_clauses = self.starts.len() - 1;
        let mut s = Search {
            p: self,
            value: vec![0; top.max(self.n_inner) + 1],
            counts: Vec::with_capacity(n_clauses),
            bad: Vec::new(),
            bad_at: vec![NOWHERE; n_clauses],
            trail: Vec::new(),
            units: Vec::new(),
            pending: Vec::new(),
            conflict: false,
        };
        for c in 0..n_clauses {
            let clause = &self.lits[self.starts[c] as usize..self.starts[c + 1] as usize];
            let count = Count {
                sat: 0,
                free: clause.len() as u32,
                free_neg: clause.iter().filter(|&&l| l & 1 == 1).count() as u32,
            };
            if count.free == 1 {
                s.units.push(c as u32);
            }
            s.counts.push(count);
            s.set_bad(c as u32, count.bad());
        }
        s
    }

    /// Like [`Self::project`], accepting signed literals (`±v` for variables `v ≥ 1`) for both
    /// projected coordinates and unit assumptions. Bit `i` of an emitted string is `'1'` iff
    /// literal `coords[i]` is true in the model.
    pub fn project_signed(
        &self,
        coords: &[i32],
        units: &[i32],
        limit: usize,
        budget: u64,
    ) -> Result<Vec<String>, Stop> {
        let vars: Vec<u32> = coords.iter().map(|l| l.unsigned_abs()).collect();
        let mut out = Vec::new();
        self.visit(&vars, units, limit, budget, |values| {
            out.push(
                coords
                    .iter()
                    .map(|&l| {
                        let v = self.inner_var(l.unsigned_abs());
                        if (values[v as usize] > 0) != (l < 0) { '1' } else { '0' }
                    })
                    .collect(),
            );
        })?;
        Ok(out)
    }

    /// Count the same projections without materialising the patterns.
    pub fn count_projected(
        &self,
        coords: &[u32],
        unit_lits: &[i32],
        limit: usize,
        budget: u64,
    ) -> Result<usize, Stop> {
        self.visit(coords, unit_lits, limit, budget, |_| {})
    }

    fn visit(
        &self,
        coords: &[u32],
        units: &[i32],
        limit: usize,
        mut budget: u64,
        mut emit: impl FnMut(&[i8]),
    ) -> Result<usize, Stop> {
        if self.empty_clause {
            return Ok(0);
        }
        let mut order: Vec<u32> = coords.iter().map(|&v| self.inner_var(v)).collect();
        let top = order.iter().copied()
            .chain(units.iter().map(|l| self.inner_var(l.unsigned_abs())))
            .max().unwrap_or(0) as usize;
        let mut s = self.search(top);
        s.assume_all(units);
        if s.conflict {
            return Ok(0);
        }
        // The search decides the projected variables that are in most clauses and implications
        // first: the last ones decided are the ones changed most often.
        let weight = |v: u32| -> usize {
            if v as usize > self.n_inner {
                return 0;
            }
            (2 * v..2 * v + 2)
                .map(|l| self.occurrences[l as usize].len() + self.implied_in[l as usize].len())
                .sum()
        };
        order.sort_by_key(|&v| std::cmp::Reverse(weight(v)));
        let mut stack = Vec::new();
        let mut total = 0usize;
        loop {
            if let Some(v) = order.iter().copied().find(|&v| s.value[v as usize] == 0) {
                s.decide(&mut stack, 2 * v + 1);
            } else {
                if s.has_extension(&mut budget)? {
                    total += 1;
                    if total > limit {
                        return Err(Stop::Limit);
                    }
                    emit(&s.value);
                }
                // Both a model and an exhaustive failure finish this projection.
                s.conflict = true;
            }
            if s.conflict && !s.backtrack(&mut stack, &mut budget)? {
                return Ok(total);
            }
            spend(&mut budget)?;
        }
    }

    /// For each context return the indices of the rows inconsistent with it. Each
    /// row and context is a conjunction of signed assumptions over the declared
    /// variables. Propagate each row once, then try each context independently on
    /// that trail. No decision, conflict or context assumption survives a trial.
    /// Return no partial result if a literal is invalid or the search runs out of budget.
    pub fn inconsistent_rows(
        &self,
        rows: &[Vec<i32>],
        contexts: &[Vec<i32>],
        mut budget: u64,
    ) -> Option<Vec<Vec<usize>>> {
        let invalid = |l: &i32| *l == 0 || l.unsigned_abs() as usize > self.n_vars;
        if rows.iter().chain(contexts).flatten().any(invalid) {
            return None;
        }
        let mut failed = vec![Vec::new(); contexts.len()];
        let mut s = self.search(self.n_inner);
        s.propagate();
        let base = s.trail.len();
        let impossible = self.empty_clause || s.conflict;
        for (i, row) in rows.iter().enumerate() {
            s.assume_all(row);
            let blocked = impossible || s.conflict;
            let mark = s.trail.len();
            for (context, failures) in contexts.iter().zip(&mut failed) {
                if !blocked {
                    s.assume_all(context);
                }
                if blocked || s.conflict || !s.has_extension(&mut budget).ok()? {
                    spend(&mut budget).ok()?;
                    failures.push(i);
                }
                s.conflict = false;
                s.undo_to(mark);
            }
            s.conflict = false;
            s.undo_to(base);
        }
        Some(failed)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// A small deterministic generator (xorshift).
    struct Rng(u64);
    impl Rng {
        fn next(&mut self) -> u64 {
            self.0 ^= self.0 << 13;
            self.0 ^= self.0 >> 7;
            self.0 ^= self.0 << 17;
            self.0
        }
        fn below(&mut self, n: u64) -> u64 {
            self.next() % n
        }
    }

    /// The projections by trying every assignment.
    fn brute(n_vars: usize, clauses: &[Vec<i32>], coords: &[u32], units: &[u32], top: usize) -> Vec<String> {
        let mut out = std::collections::BTreeSet::new();
        for bits in 0u32..1 << top {
            let val = |v: u32| bits >> (v - 1) & 1 == 1;
            let _ = n_vars;
            if units.iter().all(|&v| val(v))
                && clauses.iter().all(|c| c.iter().any(|&l| val(l.unsigned_abs()) == (l > 0)))
            {
                out.insert(coords.iter().map(|&v| if val(v) { '1' } else { '0' }).collect::<String>());
            }
        }
        out.into_iter().collect()
    }

    fn check(n_vars: usize, clauses: &[Vec<i32>], coords: &[u32], units: &[u32]) {
        let top = coords.iter().chain(units).copied().max().unwrap_or(0).max(n_vars as u32) as usize;
        let p = Projector::new(n_vars, clauses).expect("literals in range");
        let mut got = p.project(coords, units, usize::MAX, u64::MAX).expect("no limit");
        let n = got.len();
        let signed_units: Vec<i32> = units.iter().map(|&v| v as i32).collect();
        assert_eq!(p.count_projected(coords, &signed_units, usize::MAX, u64::MAX), Ok(n));
        got.sort();
        got.dedup();
        assert_eq!(n, got.len(), "a projection listed twice: {clauses:?} {coords:?}");
        assert_eq!(got, brute(n_vars, clauses, coords, units, top), "{clauses:?} {coords:?} {units:?}");
    }

    #[test]
    fn small_cases() {
        check(0, &[], &[], &[]);
        check(0, &[], &[1, 2], &[]);
        check(0, &[], &[1, 2], &[2]);
        check(2, &[vec![]], &[1], &[]);
        check(2, &[vec![1, -1]], &[1, 2], &[]);
        check(2, &[vec![1], vec![-1]], &[1, 2], &[]);
        check(3, &[vec![1, 2], vec![-1, 3]], &[3], &[]);
        check(3, &[vec![1, 2], vec![-1, -2], vec![1, -2, 3]], &[3, 3, 1], &[2]);
        check(3, &[vec![-1, 2], vec![-2, 3]], &[1, 3], &[1]);
        check(3, &[vec![-1]], &[2], &[1]);
        check(4, &[vec![1, 2, 3, 4], vec![1, 1, 2]], &[4], &[]);
    }

    #[test]
    fn out_of_range() {
        assert!(Projector::new(2, &[vec![3]]).is_none());
        assert!(Projector::new(2, &[vec![0]]).is_none());
        assert!(Projector::new(2, &[vec![-3, 1]]).is_none());
    }

    #[test]
    fn conflicting_assumptions() {
        let rows = vec![vec![], vec![1], vec![1, -1], vec![-1], vec![1, 1]];
        let contexts = vec![vec![1], vec![-1], vec![], vec![-1, 1]];
        let p = Projector::new(1, &[]).unwrap();
        assert_eq!(
            p.inconsistent_rows(&rows, &contexts, u64::MAX),
            Some(vec![vec![2, 3], vec![1, 2, 4], vec![2], vec![0, 1, 2, 3, 4]])
        );
        assert_eq!(p.inconsistent_rows(&[], &contexts, 0), Some(vec![vec![]; 4]));
        assert_eq!(p.inconsistent_rows(&rows, &[], 0), Some(vec![]));
        assert_eq!(p.inconsistent_rows(&rows, &contexts, 3), None);
        assert_eq!(p.inconsistent_rows(&[vec![0]], &contexts, u64::MAX), None);
        assert_eq!(p.inconsistent_rows(&rows, &[vec![-2]], u64::MAX), None);
        for clauses in [vec![vec![]], vec![vec![1], vec![-1]]] {
            let p = Projector::new(1, &clauses).unwrap();
            assert_eq!(p.inconsistent_rows(&rows, &contexts, 20), Some(vec![vec![0, 1, 2, 3, 4]; 4]));
        }
    }

    #[test]
    fn hidden_search_is_local_to_each_trial() {
        // Under 3 the two hidden variables must realise all four incompatible clauses.
        let clauses = [vec![1, 2, -3], vec![1, -2, -3], vec![-1, 2, -3], vec![-1, -2, -3]];
        let p = Projector::new(3, &clauses).unwrap();
        let rows = [vec![], vec![-3], vec![3], vec![]];
        let contexts = [vec![3], vec![-3], vec![], vec![3]];
        assert_eq!(p.inconsistent_rows(&rows, &contexts, 0), None);
        assert_eq!(
            p.inconsistent_rows(&rows, &contexts, u64::MAX),
            Some(vec![vec![0, 1, 2, 3], vec![2], vec![2], vec![0, 1, 2, 3]])
        );
    }

    /// Every pair of signed assumptions, including mutually inconsistent ones, checked
    /// by trying all assignments independently of the search and its clause factoring.
    fn check_pairs(n_vars: usize, clauses: &[Vec<i32>], rng: &mut Rng) {
        let mut groups = || -> Vec<Vec<i32>> {
            (0..4)
                .map(|_| {
                    (0..rng.below(5))
                        .map(|_| {
                            let v = 1 + rng.below(n_vars as u64) as i32;
                            if rng.below(2) == 0 { v } else { -v }
                        })
                        .collect()
                })
                .collect()
        };
        let (rows, contexts) = (groups(), groups());
        let mut want = vec![Vec::new(); contexts.len()];
        for (context, failures) in contexts.iter().zip(&mut want) {
            for (i, row) in rows.iter().enumerate() {
                let has_model = (0u32..1 << n_vars).any(|bits| {
                    let val = |l: &i32| (bits >> (l.unsigned_abs() - 1) & 1 == 1) == (*l > 0);
                    row.iter().chain(context).all(val) && clauses.iter().all(|c| c.iter().any(val))
                });
                if !has_model {
                    failures.push(i);
                }
            }
        }
        let p = Projector::new(n_vars, clauses).unwrap();
        assert_eq!(
            p.inconsistent_rows(&rows, &contexts, u64::MAX),
            Some(want),
            "{clauses:?} {rows:?} {contexts:?}"
        );
    }

    #[test]
    fn random_against_brute_force() {
        let mut rng = Rng(0x9e37_79b9_7f4a_7c15);
        let mut pair_rng = Rng(0x574a_8c3e_14e2_8bc7);
        for round in 0..4000 {
            let n_vars = 1 + rng.below(9) as usize;
            let n_clauses = rng.below(if round % 3 == 0 { 30 } else { 12 }) as usize;
            // implications mostly (one positive literal), as in the content; some arbitrary
            let horn = round % 2 == 0;
            let clauses: Vec<Vec<i32>> = (0..n_clauses)
                .map(|_| {
                    let len = 1 + rng.below(4) as usize;
                    (0..len)
                        .map(|i| {
                            let v = 1 + rng.below(n_vars as u64) as i32;
                            let positive = if horn { i == 0 && rng.below(8) != 0 } else { rng.below(2) == 0 };
                            if positive { v } else { -v }
                        })
                        .collect()
                })
                .collect();
            let mut clauses = clauses;
            if round % 5 == 0 {
                // clauses with a common rest, as a characterisation gives
                for _ in 0..1 + rng.below(2) {
                    let body: Vec<i32> = (0..1 + rng.below(3))
                        .map(|_| (1 + rng.below(n_vars as u64) as i32) * if rng.below(4) == 0 { 1 } else { -1 })
                        .collect();
                    for _ in 0..2 + rng.below(5) {
                        let head = (1 + rng.below(n_vars as u64) as i32) * if rng.below(3) == 0 { -1 } else { 1 };
                        clauses.push(body.iter().copied().chain([head]).collect());
                    }
                }
            }
            let extra = rng.below(3) as u32; // variables of no clause
            let n_coords = rng.below(6) as usize;
            let coords: Vec<u32> =
                (0..n_coords).map(|_| 1 + rng.below(n_vars as u64 + extra as u64) as u32).collect();
            let units: Vec<u32> =
                (0..rng.below(3)).map(|_| 1 + rng.below(n_vars as u64 + extra as u64) as u32).collect();
            check(n_vars, &clauses, &coords, &units);
            check_pairs(n_vars, &clauses, &mut pair_rng);
        }
    }

    #[test]
    fn limit_and_budget() {
        let p = Projector::new(4, &[]).expect("no clauses");
        assert_eq!(p.project(&[1, 2, 3, 4], &[], 16, u64::MAX).map(|v| v.len()), Ok(16));
        assert_eq!(p.project(&[1, 2, 3, 4], &[], 15, u64::MAX), Err(Stop::Limit));
        assert_eq!(p.project(&[1, 2, 3, 4], &[], 16, 5), Err(Stop::Budget));
        // a model is found only by search over the variables that are not projected
        let p = Projector::new(3, &[vec![1, 2], vec![-1, -2], vec![1, 3]]).expect("in range");
        let mut got = p.project(&[3], &[], 10, u64::MAX).expect("within the limit");
        got.sort();
        assert_eq!(got, ["0", "1"]);
    }
}
