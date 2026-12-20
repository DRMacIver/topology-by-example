//! Unit propagation of assumptions over a fixed clause set, as a SAT solver's `propagate` does it.
//!
//! `profile_dag.OperatorEngine` asks, for an operator and the rows of its arguments, which
//! properties of the result unit propagation settles: tens of thousands of questions to each of
//! some ninety clause sets of forty thousand clauses. The Python reference asks PySAT's Glucose
//! (`Solver.propagate`), which answers with the whole list of the literals it derived; reading
//! that list costs more than deriving it. This kernel does the same propagation (two watched
//! literals, nothing learnt) and answers the question asked.
//!
//! What it reproduces of the solver's `propagate(assumptions)`, on a solver that has only been
//! given its clauses:
//!
//! * the clauses are first propagated on their own (the *root* values: unit clauses and what
//!   follows from them). If that fails, every propagation fails;
//! * the assumptions are then taken in order: one that is false fails the propagation, one that
//!   is true is passed over, any other is set and propagated, a conflict failing the propagation;
//! * the answer is the literals set by the assumptions and their propagation, **without the root
//!   ones** (the solver returns its trail above the root level).
//!
//! Unit propagation is confluent, so the set of literals does not depend on the order in which
//! the clauses are visited, and neither does failing.
//!
//! A literal is `±v` for a variable `v ≥ 1`; inside, `2 (v - 1)` for `v` and `2 (v - 1) + 1` for
//! `-v`.

/// A clause set ready for propagations.
#[derive(Debug, Clone)]
pub struct UnitPropagator {
    /// the literals of the clauses of two literals or more, the two watched ones first
    lits: Vec<u32>,
    /// clause `i` is `lits[starts[i]..starts[i + 1]]`
    starts: Vec<u32>,
    /// for each literal, the clauses watching it, each with another of its literals (when that
    /// one is true the clause is not read)
    watches: Vec<Vec<(u32, u32)>>,
    /// for each variable: 0 without a value, 1 true, -1 false
    assign: Vec<i8>,
    /// the literals set, in order; the first `root` are the root ones
    trail: Vec<u32>,
    root: usize,
    /// whether the clauses propagate on their own without a conflict
    ok: bool,
    /// scratch of [`Self::edge_bits`]
    above: Vec<bool>,
}

fn code(lit: i32) -> u32 {
    let v = lit.unsigned_abs() - 1;
    2 * v + u32::from(lit < 0)
}

fn decode(code: u32) -> i32 {
    let v = (code / 2 + 1) as i32;
    if code & 1 == 1 {
        -v
    } else {
        v
    }
}

impl UnitPropagator {
    /// `None` if a literal is zero or its variable is beyond `i32::MAX / 4`.
    pub fn new(clauses: &[Vec<i32>]) -> Option<Self> {
        let mut n_vars = 0usize;
        for clause in clauses {
            for &l in clause {
                if l == 0 || l.unsigned_abs() > (i32::MAX / 4) as u32 {
                    return None;
                }
                n_vars = n_vars.max(l.unsigned_abs() as usize);
            }
        }
        let mut this = UnitPropagator {
            lits: Vec::new(),
            starts: vec![0],
            watches: vec![Vec::new(); 2 * n_vars],
            assign: vec![0; n_vars],
            trail: Vec::new(),
            root: 0,
            ok: true,
            above: Vec::new(),
        };
        let mut units: Vec<u32> = Vec::new();
        let mut buf: Vec<u32> = Vec::new();
        for clause in clauses {
            buf.clear();
            buf.extend(clause.iter().map(|&l| code(l)));
            buf.sort_unstable();
            buf.dedup();
            // (sorted: a variable's two literals are neighbours)
            if buf.windows(2).any(|w| w[0] ^ 1 == w[1]) {
                continue;
            }
            match buf.len() {
                0 => this.ok = false,
                1 => units.push(buf[0]),
                _ => {
                    let index = (this.starts.len() - 1) as u32;
                    this.watches[buf[0] as usize].push((index, buf[1]));
                    this.watches[buf[1] as usize].push((index, buf[0]));
                    this.lits.extend_from_slice(&buf);
                    this.starts.push(this.lits.len() as u32);
                }
            }
        }
        if this.ok {
            let mut head = 0;
            for unit in units {
                match this.value(unit) {
                    1 => {}
                    -1 => {
                        this.ok = false;
                        break;
                    }
                    _ => {
                        this.set(unit);
                        if !this.run(&mut head) {
                            this.ok = false;
                            break;
                        }
                    }
                }
            }
        }
        this.root = this.trail.len();
        Some(this)
    }

    pub fn n_vars(&self) -> usize {
        self.assign.len()
    }

    #[inline]
    fn value(&self, lit: u32) -> i8 {
        let a = self.assign[(lit >> 1) as usize];
        if lit & 1 == 1 {
            -a
        } else {
            a
        }
    }

    #[inline]
    fn set(&mut self, lit: u32) {
        self.assign[(lit >> 1) as usize] = if lit & 1 == 1 { -1 } else { 1 };
        self.trail.push(lit);
    }

    /// Propagate the trail from `head` on; false on a conflict.
    fn run(&mut self, head: &mut usize) -> bool {
        while *head < self.trail.len() {
            let falsified = self.trail[*head] ^ 1;
            *head += 1;
            let mut list = std::mem::take(&mut self.watches[falsified as usize]);
            let (mut i, mut j) = (0, 0);
            let mut conflict = false;
            while i < list.len() {
                let (clause, blocker) = list[i];
                i += 1;
                if self.value(blocker) == 1 {
                    list[j] = (clause, blocker);
                    j += 1;
                    continue;
                }
                let s = self.starts[clause as usize] as usize;
                let e = self.starts[clause as usize + 1] as usize;
                if self.lits[s] == falsified {
                    self.lits.swap(s, s + 1);
                }
                let first = self.lits[s];
                if self.value(first) == 1 {
                    list[j] = (clause, first);
                    j += 1;
                    continue;
                }
                let mut moved = false;
                for k in s + 2..e {
                    if self.value(self.lits[k]) != -1 {
                        self.lits.swap(s + 1, k);
                        // (not `falsified`, which is false: `list` is not the list pushed to)
                        self.watches[self.lits[s + 1] as usize].push((clause, first));
                        moved = true;
                        break;
                    }
                }
                if moved {
                    continue;
                }
                list[j] = (clause, first);
                j += 1;
                if self.value(first) == -1 {
                    while i < list.len() {
                        list[j] = list[i];
                        j += 1;
                        i += 1;
                    }
                    conflict = true;
                } else {
                    self.set(first);
                }
            }
            list.truncate(j);
            self.watches[falsified as usize] = list;
            if conflict {
                return false;
            }
        }
        true
    }

    /// Room for a variable the clauses do not mention (an assumption may name one).
    fn grow(&mut self, assumptions: &[i32]) -> bool {
        let mut top = self.assign.len();
        for &l in assumptions {
            if l == 0 || l.unsigned_abs() > (i32::MAX / 4) as u32 {
                return false;
            }
            top = top.max(l.unsigned_abs() as usize);
        }
        if top > self.assign.len() {
            self.assign.resize(top, 0);
            self.watches.resize(2 * top, Vec::new());
        }
        true
    }

    /// Set and propagate the assumptions; whether that went without a conflict. The trail above
    /// the root then holds what was set, until [`Self::undo`].
    fn assume(&mut self, assumptions: &[i32]) -> bool {
        if !self.ok {
            return false;
        }
        let mut head = self.trail.len();
        for &l in assumptions {
            let lit = code(l);
            match self.value(lit) {
                1 => {}
                -1 => return false,
                _ => {
                    self.set(lit);
                    if !self.run(&mut head) {
                        return false;
                    }
                }
            }
        }
        true
    }

    fn undo(&mut self) {
        self.undo_to(self.root);
    }

    /// Take back what was set after the first `len` literals of the trail.
    fn undo_to(&mut self, len: usize) {
        for k in len..self.trail.len() {
            let lit = self.trail[k];
            self.assign[(lit >> 1) as usize] = 0;
        }
        self.trail.truncate(len);
    }

    /// The literals set by the assumptions and their propagation, in the order set; `None` on a
    /// conflict. `Err` if an assumption is not a literal.
    ///
    /// The literals that the clauses give on their own (the root ones) are left out, and so are
    /// those that `given` sets and propagates: the propagation is that of the clause set with
    /// the literals of `given` added to it as unit clauses. (So one propagator serves many
    /// clause sets that share most of their clauses: each of the others' clauses is given one
    /// more literal `-a`, for a variable `a` of its set, and `given` is `[a]`.)
    pub fn propagate(&mut self, given: &[i32], assumptions: &[i32]) -> Result<Option<Vec<i32>>, ()> {
        if !self.grow(given) || !self.grow(assumptions) {
            return Err(());
        }
        let mut out = None;
        if self.assume(given) {
            let mark = self.trail.len();
            if self.assume(assumptions) {
                out = Some(self.trail[mark..].iter().map(|&c| decode(c)).collect());
            }
        }
        self.undo();
        Ok(out)
    }

    /// Whether the literal `l` was set above the root by the propagation in progress.
    fn forced(&self, l: i64, above: &[bool]) -> bool {
        let v = l.unsigned_abs();
        if v == 0 || v > self.assign.len() as u64 {
            return false;
        }
        let v = (v - 1) as usize;
        above[v] && self.assign[v] == if l < 0 { -1 } else { 1 }
    }

    /// What `OperatorEngine.evaluate_edge_literals` reads off the propagation of `assumptions`
    /// with `given` (as in [`Self::propagate`]): `None` on a conflict, or if a literal of
    /// `ambient` shifted by `offset` (`l + offset` for a positive one, `l - offset` for a
    /// negative one) is not among the literals propagated, or if a variable of `targets` shifted
    /// by `offset` is among them with neither sign; otherwise the bits of the targets propagated
    /// true (bit `i` for `targets[i]`), as little-endian bytes.
    pub fn edge_bits(
        &mut self,
        given: &[i32],
        assumptions: &[i32],
        offset: i64,
        ambient: &[i64],
        targets: &[i64],
    ) -> Result<Option<Vec<u8>>, ()> {
        if !self.grow(given) || !self.grow(assumptions) {
            return Err(());
        }
        if !self.assume(given) {
            self.undo();
            return Ok(None);
        }
        let mark = self.trail.len();
        if !self.assume(assumptions) {
            self.undo();
            return Ok(None);
        }
        let out = self.read_edge(mark, offset, ambient, targets);
        self.undo();
        Ok(out)
    }

    /// [`Self::edge_bits`] for the assumptions `shared` followed by each of `each` in turn: the
    /// same answers (propagation does not depend on the order of the assumptions), with the
    /// propagation of `shared` done once.
    pub fn edge_bits_each(
        &mut self,
        given: &[i32],
        shared: &[i32],
        each: &[Vec<i32>],
        offset: i64,
        ambient: &[i64],
        targets: &[i64],
    ) -> Result<Vec<Option<Vec<u8>>>, ()> {
        if !self.grow(given) || !self.grow(shared) || each.iter().any(|a| !self.grow(a)) {
            return Err(());
        }
        let mut out = vec![None; each.len()];
        if self.assume(given) {
            let mark = self.trail.len();
            if self.assume(shared) {
                let kept = self.trail.len();
                for (slot, assumptions) in out.iter_mut().zip(each) {
                    if self.assume(assumptions) {
                        *slot = self.read_edge(mark, offset, ambient, targets);
                    }
                    self.undo_to(kept);
                }
            }
        }
        self.undo();
        Ok(out)
    }

    /// Parallel matrix evaluation: evaluate `given + shared + assump` for every
    /// `(shared, assump)` in `shared_list × each`, returning all distinct non-None results
    /// (sorted lexicographically). Clones the propagator at most once per worker thread.
    pub fn edge_bits_matrix_unique(
        &mut self,
        given: &[i32],
        shared_list: &[Vec<i32>],
        each: &[Vec<i32>],
        offset: i64,
        ambient: &[i64],
        targets: &[i64],
    ) -> Result<Vec<Vec<u8>>, ()> {
        if !self.grow(given)
            || shared_list.iter().any(|s| !self.grow(s))
            || each.iter().any(|a| !self.grow(a))
        {
            return Err(());
        }
        if shared_list.is_empty() || each.is_empty() {
            return Ok(Vec::new());
        }
        if !self.assume(given) {
            self.undo();
            return Ok(Vec::new());
        }
        let mark = self.trail.len();
        let total_work = shared_list.len() * each.len();
        let nthreads = if total_work >= 512 && shared_list.len() >= 2 {
            crate::par::thread_count(shared_list.len(), 0, 2)
        } else {
            1
        };
        let mut found: rustc_hash::FxHashSet<Vec<u8>> = rustc_hash::FxHashSet::default();
        if nthreads <= 1 {
            for shared in shared_list {
                if self.assume(shared) {
                    let kept = self.trail.len();
                    for assumptions in each {
                        if self.assume(assumptions) {
                            if let Some(bits) = self.read_edge(mark, offset, ambient, targets) {
                                found.insert(bits);
                            }
                        }
                        self.undo_to(kept);
                    }
                }
                self.undo_to(mark);
            }
        } else {
            let base = &*self;
            let chunk_size = shared_list.len().div_ceil(nthreads);
            let parts: Vec<rustc_hash::FxHashSet<Vec<u8>>> = std::thread::scope(|scope| {
                let handles: Vec<_> = shared_list
                    .chunks(chunk_size)
                    .map(|chunk| {
                        scope.spawn(move || {
                            let mut local = base.clone();
                            let mut local_found: rustc_hash::FxHashSet<Vec<u8>> =
                                rustc_hash::FxHashSet::default();
                            for shared in chunk {
                                if local.assume(shared) {
                                    let kept = local.trail.len();
                                    for assumptions in each {
                                        if local.assume(assumptions) {
                                            if let Some(bits) =
                                                local.read_edge(mark, offset, ambient, targets)
                                            {
                                                local_found.insert(bits);
                                            }
                                        }
                                        local.undo_to(kept);
                                    }
                                }
                                local.undo_to(mark);
                            }
                            local_found
                        })
                    })
                    .collect();
                handles
                    .into_iter()
                    .map(|h| h.join().expect("unitprop matrix worker panicked"))
                    .collect()
            });
            for part in parts {
                found.extend(part);
            }
        }
        self.undo();
        let mut out: Vec<Vec<u8>> = found.into_iter().collect();
        out.sort();
        Ok(out)
    }

    /// The answer of [`Self::edge_bits`] for the propagation in progress, whose literals are
    /// the trail from `mark` on.
    fn read_edge(&mut self, mark: usize, offset: i64, ambient: &[i64], targets: &[i64]) -> Option<Vec<u8>> {
        let mut above = std::mem::take(&mut self.above);
        above.clear();
        above.resize(self.assign.len(), false);
        for &lit in &self.trail[mark..] {
            above[(lit >> 1) as usize] = true;
        }
        let mut out = Some(vec![0u8; targets.len().div_ceil(8).max(1)]);
        if ambient.iter().any(|&l| !self.forced(if l > 0 { l + offset } else { l - offset }, &above)) {
            out = None;
        }
        if let Some(bytes) = out.as_mut() {
            let mut missing = false;
            for (i, &v) in targets.iter().enumerate() {
                let v = v + offset;
                if self.forced(v, &above) {
                    bytes[i / 8] |= 1 << (i % 8);
                } else if !self.forced(-v, &above) {
                    missing = true;
                    break;
                }
            }
            if missing {
                out = None;
            }
        }
        self.above = above;
        out
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn chain_and_root() {
        // 1 is a root fact; 1 -> 2 at the root; 3 -> 4; 4 & 5 -> 6
        let clauses = vec![vec![1], vec![-1, 2], vec![-3, 4], vec![-4, -5, 6]];
        let mut p = UnitPropagator::new(&clauses).unwrap();
        assert_eq!(p.propagate(&[], &[3]).unwrap(), Some(vec![3, 4]));
        assert_eq!(p.propagate(&[], &[5, 3]).unwrap(), Some(vec![5, 3, 4, 6]));
        // root literals are not reported, and a false assumption fails
        assert_eq!(p.propagate(&[], &[1, 2]).unwrap(), Some(vec![]));
        assert_eq!(p.propagate(&[], &[-2]).unwrap(), None);
        assert_eq!(p.propagate(&[], &[3, -4]).unwrap(), None);
        assert_eq!(p.propagate(&[], &[9]).unwrap(), Some(vec![9]));
        assert!(p.propagate(&[], &[0]).is_err());
        // what is given counts as the clauses do
        assert_eq!(p.propagate(&[3], &[5]).unwrap(), Some(vec![5, 6]));
        assert_eq!(p.propagate(&[3], &[4]).unwrap(), Some(vec![]));
        assert_eq!(p.propagate(&[3], &[-4]).unwrap(), None);
        assert_eq!(p.propagate(&[-2], &[5]).unwrap(), None);
        // (target 2 + 3 = 5 is not decided)
        assert_eq!(p.edge_bits(&[], &[3], 3, &[1], &[1, 2]).unwrap(), None);
        assert_eq!(p.edge_bits(&[], &[5, 3], 3, &[1], &[1, 2, 3]).unwrap(), Some(vec![0b111]));
        assert_eq!(p.edge_bits(&[], &[5, 3], 3, &[1, 3], &[1, 3]).unwrap(), Some(vec![0b11]));
        // an ambient literal true at the root only, or given, is not among the propagated ones
        assert_eq!(p.edge_bits(&[], &[3], 0, &[1], &[3]).unwrap(), None);
        assert_eq!(p.edge_bits(&[3], &[5], 0, &[4], &[6]).unwrap(), None);
        assert_eq!(p.edge_bits(&[3], &[5], 0, &[5], &[6]).unwrap(), Some(vec![1]));
        let each = vec![vec![3], vec![-4], vec![], vec![3, -6], vec![3]];
        let single: Vec<_> = each
            .iter()
            .map(|e| p.edge_bits(&[], &[&[5][..], e].concat(), 0, &[5], &[6]).unwrap())
            .collect();
        assert_eq!(single, vec![Some(vec![1]), None, None, None, Some(vec![1])]);
        assert_eq!(p.edge_bits_each(&[], &[5], &each, 0, &[5], &[6]).unwrap(), single);
        assert_eq!(p.edge_bits_each(&[], &[-2], &each, 0, &[5], &[6]).unwrap(), vec![None; 5]);
    }

    #[test]
    fn contradictory_clauses() {
        let mut p = UnitPropagator::new(&[vec![1], vec![-1, 2], vec![-2]]).unwrap();
        assert_eq!(p.propagate(&[], &[]).unwrap(), None);
        let mut q = UnitPropagator::new(&[vec![]]).unwrap();
        assert_eq!(q.propagate(&[], &[3]).unwrap(), None);
    }
}
