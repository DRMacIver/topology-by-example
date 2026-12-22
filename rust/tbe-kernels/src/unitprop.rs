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

/// Outcome of propagating a pre-closed `S`-profile against `external` clauses only.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum AssumeSResult {
    Ok,
    Conflict,
    TouchedS,
}

/// A variable to describe in [`UnitPropagator::sign_rows`].
#[derive(Debug, Clone, Copy)]
pub struct SignColumn {
    /// 0 for a column without a variable
    pub var: u32,
    /// the value written as `0`
    pub zero: bool,
    /// the character for a variable without a value
    pub absent: u8,
}

/// A clause set ready for propagations.
#[derive(Debug, Clone)]
pub struct UnitPropagator {
    /// the literals of the clauses of three literals or more, the two watched ones first
    lits: Vec<u32>,
    /// clause `i` is `lits[starts[i]..starts[i + 1]]`
    starts: Vec<u32>,
    /// immutable binary clause adjacency: when `lit` is falsified, every literal in
    /// `bin_watches[lit]` is forced true (shared across parallel clones via `Arc`)
    bin_watches: std::sync::Arc<Vec<Vec<u32>>>,
    /// for each literal, the long clauses watching it, each with another of its literals (when
    /// that one is true the clause is not read)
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
        let mut bin_watches = vec![Vec::new(); 2 * n_vars];
        let mut this = UnitPropagator {
            lits: Vec::new(),
            starts: vec![0],
            bin_watches: std::sync::Arc::new(Vec::new()),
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
                2 => {
                    bin_watches[buf[0] as usize].push(buf[1]);
                    bin_watches[buf[1] as usize].push(buf[0]);
                }
                _ => {
                    // Put the highest-numbered literal first so operator selector literals
                    // (which sit above property variables) are watched first and act as blockers.
                    buf.reverse();
                    let index = (this.starts.len() - 1) as u32;
                    this.watches[buf[0] as usize].push((index, buf[1]));
                    this.watches[buf[1] as usize].push((index, buf[0]));
                    this.lits.extend_from_slice(&buf);
                    this.starts.push(this.lits.len() as u32);
                }
            }
        }
        this.bin_watches = std::sync::Arc::new(bin_watches);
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
            if let Some(bw) = self.bin_watches.get(falsified as usize) {
                for &other in bw {
                    let a = self.assign[(other >> 1) as usize];
                    let v = if other & 1 == 1 { -a } else { a };
                    if v == -1 {
                        return false;
                    } else if v == 0 {
                        self.assign[(other >> 1) as usize] = if other & 1 == 1 { -1 } else { 1 };
                        self.trail.push(other);
                    }
                }
            }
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

    /// Like [`Self::run`], returning `AssumeSResult::TouchedS` if propagation derives a new
    /// literal whose variable has `in_s[var] == true`. Watch lists remain valid on every exit.
    fn run_checking_s(&mut self, head: &mut usize, in_s: &[bool]) -> AssumeSResult {
        while *head < self.trail.len() {
            let falsified = self.trail[*head] ^ 1;
            *head += 1;
            if let Some(bw) = self.bin_watches.get(falsified as usize) {
                for &other in bw {
                    let v_idx = (other >> 1) as usize;
                    let a = self.assign[v_idx];
                    let v = if other & 1 == 1 { -a } else { a };
                    if v == -1 {
                        return AssumeSResult::Conflict;
                    } else if v == 0 {
                        if in_s[v_idx] {
                            return AssumeSResult::TouchedS;
                        }
                        self.assign[v_idx] = if other & 1 == 1 { -1 } else { 1 };
                        self.trail.push(other);
                    }
                }
            }
            if self.watches[falsified as usize].is_empty() {
                continue;
            }
            let mut list = std::mem::take(&mut self.watches[falsified as usize]);
            let (mut i, mut j) = (0, 0);
            let mut outcome = AssumeSResult::Ok;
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
                    outcome = AssumeSResult::Conflict;
                } else {
                    if in_s[(first >> 1) as usize] {
                        while i < list.len() {
                            list[j] = list[i];
                            j += 1;
                            i += 1;
                        }
                        outcome = AssumeSResult::TouchedS;
                        break;
                    }
                    self.set(first);
                }
            }
            list.truncate(j);
            self.watches[falsified as usize] = list;
            if outcome != AssumeSResult::Ok {
                return outcome;
            }
        }
        AssumeSResult::Ok
    }

    /// Place `closed_lits` (already closed & consistent under `internal` clauses on `S`) on the
    /// trail and propagate `self` (which holds only `external` clauses).
    fn assume_closed_s(&mut self, closed_lits: &[u32], in_s: &[bool]) -> AssumeSResult {
        if !self.ok {
            return AssumeSResult::Conflict;
        }
        let mut head = self.trail.len();
        for &lit in closed_lits {
            match self.value(lit) {
                1 => {}
                -1 => return AssumeSResult::Conflict,
                _ => self.set(lit),
            }
        }
        self.run_checking_s(&mut head, in_s)
    }

    /// Compute the variable mask `in_s` of variables appearing in `each` that are unassigned at
    /// `self.assign`, absent from `excluded_lists`, and absent from shifted `ambient`/`targets`.
    fn compute_s_mask(
        &self,
        each: &[Vec<i32>],
        excluded_lists: &[Vec<i32>],
        offset: i64,
        ambient: &[i64],
        targets: &[i64],
    ) -> Vec<bool> {
        let n_vars = self.assign.len();
        let mut in_s = vec![false; n_vars];
        for a in each {
            for &l in a {
                let v = (l.unsigned_abs() - 1) as usize;
                if v < n_vars && self.assign[v] == 0 {
                    in_s[v] = true;
                }
            }
        }
        for ex in excluded_lists {
            for &l in ex {
                let v = (l.unsigned_abs() - 1) as usize;
                if v < n_vars {
                    in_s[v] = false;
                }
            }
        }
        for &l in ambient {
            let shifted = if l > 0 { l + offset } else { l - offset };
            let v = shifted.unsigned_abs();
            if v > 0 && (v as usize) <= n_vars {
                in_s[(v - 1) as usize] = false;
            }
        }
        for &t in targets {
            let shifted = t + offset;
            let v = shifted.unsigned_abs();
            if v > 0 && (v as usize) <= n_vars {
                in_s[(v - 1) as usize] = false;
            }
        }
        in_s
    }

    /// Split clauses of `self` (compacted at `self.assign`) into:
    /// - `internal`: clauses whose every unassigned literal has `in_s[var] == true`
    /// - `external`: all remaining unsatisfied clauses (which contain at least one `!in_s` lit)
    /// Returns `None` if fewer than 64 clauses belong to `internal`.
    fn split_internal_external(&self, in_s: &[bool]) -> Option<(Self, Self)> {
        let n_vars = self.assign.len();
        let n_lits = 2 * n_vars;
        let mut int_bin: Vec<Vec<u32>> = vec![Vec::new(); n_lits];
        let mut ext_bin: Vec<Vec<u32>> = vec![Vec::new(); n_lits];
        let mut int_clauses = 0usize;

        for (lit, bw) in self.bin_watches.iter().enumerate() {
            if lit < n_lits && self.value(lit as u32) == 0 {
                let lit_in_s = in_s[lit >> 1];
                for &other in bw {
                    if self.value(other) != 1 {
                        if lit_in_s && in_s[(other >> 1) as usize] {
                            int_bin[lit].push(other);
                            int_clauses += 1;
                        } else {
                            ext_bin[lit].push(other);
                        }
                    }
                }
            }
        }
        // Each binary clause was counted twice above; divide by 2 for clause count.
        int_clauses /= 2;

        let mut int_lits = Vec::new();
        let mut int_starts = vec![0u32];
        let mut int_watches: Vec<Vec<(u32, u32)>> = vec![Vec::new(); n_lits];

        let mut ext_lits = Vec::new();
        let mut ext_starts = vec![0u32];
        let mut ext_watches: Vec<Vec<(u32, u32)>> = vec![Vec::new(); n_lits];

        let mut rem: Vec<u32> = Vec::with_capacity(8);
        let n_clauses = self.starts.len().saturating_sub(1);
        let mut ok = self.ok;
        for c in 0..n_clauses {
            let s = self.starts[c] as usize;
            let e = self.starts[c + 1] as usize;
            let mut satisfied = false;
            rem.clear();
            for &l in &self.lits[s..e] {
                match self.value(l) {
                    1 => {
                        satisfied = true;
                        break;
                    }
                    0 => rem.push(l),
                    _ => {}
                }
            }
            if satisfied {
                continue;
            }
            match rem.len() {
                0 => {
                    ok = false;
                }
                1 => {
                    let u = rem[0];
                    ext_bin[u as usize].push(u);
                }
                2 => {
                    let a = rem[0];
                    let b = rem[1];
                    if in_s[(a >> 1) as usize] && in_s[(b >> 1) as usize] {
                        int_bin[a as usize].push(b);
                        int_bin[b as usize].push(a);
                        int_clauses += 1;
                    } else {
                        ext_bin[a as usize].push(b);
                        ext_bin[b as usize].push(a);
                    }
                }
                _ => {
                    if rem.iter().all(|&l| in_s[(l >> 1) as usize]) {
                        let index = (int_starts.len() - 1) as u32;
                        int_watches[rem[0] as usize].push((index, rem[1]));
                        int_watches[rem[1] as usize].push((index, rem[0]));
                        int_lits.extend_from_slice(&rem);
                        int_starts.push(int_lits.len() as u32);
                        int_clauses += 1;
                    } else {
                        let index = (ext_starts.len() - 1) as u32;
                        ext_watches[rem[0] as usize].push((index, rem[1]));
                        ext_watches[rem[1] as usize].push((index, rem[0]));
                        ext_lits.extend_from_slice(&rem);
                        ext_starts.push(ext_lits.len() as u32);
                    }
                }
            }
        }
        if int_clauses < 64 {
            return None;
        }
        let internal = UnitPropagator {
            lits: int_lits,
            starts: int_starts,
            bin_watches: std::sync::Arc::new(int_bin),
            watches: int_watches,
            assign: self.assign.clone(),
            trail: self.trail.clone(),
            root: self.trail.len(),
            ok: self.ok,
            above: Vec::new(),
        };
        let external = UnitPropagator {
            lits: ext_lits,
            starts: ext_starts,
            bin_watches: std::sync::Arc::new(ext_bin),
            watches: ext_watches,
            assign: self.assign.clone(),
            trail: self.trail.clone(),
            root: self.trail.len(),
            ok,
            above: Vec::new(),
        };
        Some((internal, external))
    }

    /// Compute which variables actually appear in any clause of `self` (`bin_watches` or `lits`).
    fn used_vars(&self) -> Vec<bool> {
        let mut used = vec![false; self.assign.len()];
        for (lit, bw) in self.bin_watches.iter().enumerate() {
            if !bw.is_empty() {
                let v = lit >> 1;
                if v < used.len() {
                    used[v] = true;
                }
                for &other in bw {
                    let ov = (other >> 1) as usize;
                    if ov < used.len() {
                        used[ov] = true;
                    }
                }
            }
        }
        for &l in &self.lits {
            let v = (l >> 1) as usize;
            if v < used.len() {
                used[v] = true;
            }
        }
        used
    }

    /// Pre-close every profile in `each` once under `internal`, drop profiles that conflict on
    /// `internal` alone, project each closed profile onto literals whose variables appear in
    /// `ext_used` (or outside `in_s`), and group identical projected profiles together so the
    /// external sweep evaluates each distinct projected profile at most once (while retaining
    /// every original `each` index for exact fallback on `TouchedS`).
    fn preclose_each_projected(
        internal: &UnitPropagator,
        in_s: &[bool],
        ext_used: &[bool],
        each: &[Vec<i32>],
        nthreads: usize,
    ) -> Vec<(Vec<u32>, Vec<usize>)> {
        let base_root = internal.root;
        let project = |trail_slice: &[u32]| -> Vec<u32> {
            let mut proj: Vec<u32> = trail_slice
                .iter()
                .copied()
                .filter(|&l| {
                    let v = (l >> 1) as usize;
                    v >= in_s.len() || !in_s[v] || ext_used[v]
                })
                .collect();
            proj.sort_unstable();
            proj
        };
        let raw_closed: Vec<Option<(Vec<u32>, usize)>> = if nthreads > 1 && each.len() >= 64 {
            let chunk_size = each.len().div_ceil(nthreads);
            let mut results: Vec<Option<(Vec<u32>, usize)>> = vec![None; each.len()];
            std::thread::scope(|scope| {
                for (c_idx, (out_chunk, in_chunk)) in results
                    .chunks_mut(chunk_size)
                    .zip(each.chunks(chunk_size))
                    .enumerate()
                {
                    let base_idx = c_idx * chunk_size;
                    scope.spawn(move || {
                        let mut loc = internal.clone();
                        for (off, (slot, assump)) in out_chunk.iter_mut().zip(in_chunk).enumerate() {
                            if loc.assume_batch(assump) {
                                *slot = Some((project(&loc.trail[base_root..]), base_idx + off));
                            }
                            loc.undo_to(base_root);
                        }
                    });
                }
            });
            results
        } else {
            let mut loc = internal.clone();
            each.iter()
                .enumerate()
                .map(|(idx, assump)| {
                    let res = if loc.assume_batch(assump) {
                        Some((project(&loc.trail[base_root..]), idx))
                    } else {
                        None
                    };
                    loc.undo_to(base_root);
                    res
                })
                .collect()
        };
        let mut idx_map: rustc_hash::FxHashMap<Vec<u32>, usize> =
            rustc_hash::FxHashMap::with_capacity_and_hasher(raw_closed.len(), Default::default());
        let mut groups: Vec<(Vec<u32>, Vec<usize>)> = Vec::with_capacity(raw_closed.len());
        for (proj, raw_idx) in raw_closed.into_iter().flatten() {
            if let Some(&g_idx) = idx_map.get(&proj) {
                groups[g_idx].1.push(raw_idx);
            } else {
                let g_idx = groups.len();
                idx_map.insert(proj.clone(), g_idx);
                groups.push((proj, vec![raw_idx]));
            }
        }
        groups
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

    /// Like [`Self::assume`], but places all non-conflicting literals in `assumptions` on the
    /// trail first and runs unit propagation once at the end. Produces the identical fixpoint
    /// assignment (unit propagation is confluent) with far fewer redundant watch-list moves when
    /// `assumptions` is a large profile.
    fn assume_batch(&mut self, assumptions: &[i32]) -> bool {
        if !self.ok {
            return false;
        }
        let mut head = self.trail.len();
        for &l in assumptions {
            let lit = code(l);
            match self.value(lit) {
                1 => {}
                -1 => return false,
                _ => self.set(lit),
            }
        }
        self.run(&mut head)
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
        if !self.assume_batch(given) {
            self.undo();
            return Ok(None);
        }
        let mark = self.trail.len();
        if !self.assume_batch(assumptions) {
            self.undo();
            return Ok(None);
        }
        let out = self.read_edge(mark, offset, ambient, targets);
        self.undo();
        Ok(out)
    }

    /// Build a compacted copy fixed at the current trail (`self.trail.len()`): drop clauses
    /// already satisfied at this assignment, drop permanently-false literals (promoting 2-literal
    /// remainders to immutable `bin_watches`), and prune satisfied binary watches.
    /// The returned propagator has the same `assign` and `trail`, so existing trail indices
    /// (`mark`, `kept`) remain valid for `undo_to` and `read_edge`.
    fn compact_at_mark(&self) -> Self {
        let n_vars = self.assign.len();
        let n_lits = 2 * n_vars;
        let mut bin_watches: Vec<Vec<u32>> = vec![Vec::new(); n_lits];
        for (lit, bw) in self.bin_watches.iter().enumerate() {
            if lit < n_lits && self.value(lit as u32) == 0 {
                let dst = &mut bin_watches[lit];
                for &other in bw {
                    if self.value(other) != 1 {
                        dst.push(other);
                    }
                }
            }
        }
        let mut lits = Vec::new();
        let mut starts = vec![0u32];
        let mut watches: Vec<Vec<(u32, u32)>> = vec![Vec::new(); n_lits];
        let mut rem: Vec<u32> = Vec::with_capacity(8);
        let n_clauses = self.starts.len().saturating_sub(1);
        let mut ok = self.ok;
        for c in 0..n_clauses {
            let s = self.starts[c] as usize;
            let e = self.starts[c + 1] as usize;
            let mut satisfied = false;
            rem.clear();
            for &l in &self.lits[s..e] {
                match self.value(l) {
                    1 => {
                        satisfied = true;
                        break;
                    }
                    0 => rem.push(l),
                    _ => {}
                }
            }
            if satisfied {
                continue;
            }
            match rem.len() {
                0 => {
                    ok = false;
                }
                1 => {
                    // Should not happen after fixpoint propagation, keep safe.
                    let u = rem[0];
                    bin_watches[u as usize].push(u);
                }
                2 => {
                    bin_watches[rem[0] as usize].push(rem[1]);
                    bin_watches[rem[1] as usize].push(rem[0]);
                }
                _ => {
                    let index = (starts.len() - 1) as u32;
                    watches[rem[0] as usize].push((index, rem[1]));
                    watches[rem[1] as usize].push((index, rem[0]));
                    lits.extend_from_slice(&rem);
                    starts.push(lits.len() as u32);
                }
            }
        }
        UnitPropagator {
            lits,
            starts,
            bin_watches: std::sync::Arc::new(bin_watches),
            watches,
            assign: self.assign.clone(),
            trail: self.trail.clone(),
            root: self.trail.len(),
            ok,
            above: Vec::new(),
        }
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
        if self.assume_batch(given) {
            let mark = self.trail.len();
            if self.assume_batch(shared) {
                let kept = self.trail.len();
                let nthreads = if each.len() >= 128 {
                    crate::par::thread_count(each.len(), 0, 32)
                } else {
                    1
                };
                if each.len() >= 128 {
                    let mut compact = self.compact_at_mark();
                    if nthreads <= 1 {
                        for (slot, assumptions) in out.iter_mut().zip(each) {
                            if compact.assume_batch(assumptions) {
                                *slot = compact.read_edge(mark, offset, ambient, targets);
                            }
                            compact.undo_to(kept);
                        }
                    } else {
                        let base = &compact;
                        let chunk_size = each.len().div_ceil(nthreads);
                        std::thread::scope(|scope| {
                            for (out_chunk, in_chunk) in out.chunks_mut(chunk_size).zip(each.chunks(chunk_size)) {
                                scope.spawn(move || {
                                    let mut local = base.clone();
                                    for (slot, assumptions) in out_chunk.iter_mut().zip(in_chunk) {
                                        if local.assume_batch(assumptions) {
                                            *slot = local.read_edge(mark, offset, ambient, targets);
                                        }
                                        local.undo_to(kept);
                                    }
                                });
                            }
                        });
                    }
                } else {
                    for (slot, assumptions) in out.iter_mut().zip(each) {
                        if self.assume_batch(assumptions) {
                            *slot = self.read_edge(mark, offset, ambient, targets);
                        }
                        self.undo_to(kept);
                    }
                }
            }
        }
        self.undo();
        Ok(out)
    }

    /// The distinct results of an operator on every pair of a member of `outer` and one of
    /// `inner`, written as strings of signs, for the finite sums of `finite_sums.py`.
    ///
    /// Each argument is a list of literals with a flag, and a result carries whether either of
    /// its arguments is flagged. Character `i` of the string describes `columns[i]`: `b'0'` or
    /// `b'1'` if [`Self::propagate`] sets its variable to its `zero` value or to the other one,
    /// and `absent` if it does neither. `Ok(None)` if a pair of arguments is inconsistent.
    #[allow(clippy::type_complexity)]
    pub fn sign_rows(
        &mut self,
        given: &[i32],
        outer: &[(Vec<i32>, bool)],
        inner: &[(Vec<i32>, bool)],
        columns: &[SignColumn],
    ) -> Result<Option<Vec<(Vec<u8>, bool)>>, ()> {
        if !self.grow(given) || outer.iter().chain(inner).any(|(lits, _)| !self.grow(lits)) {
            return Err(());
        }
        let mut found = rustc_hash::FxHashSet::default();
        let mut consistent = self.assume_batch(given);
        if consistent {
            let mark = self.trail.len();
            // Values set by the clauses or by `given` are not among those propagated.
            let vars: Vec<Option<usize>> = columns
                .iter()
                .map(|c| (c.var as usize).checked_sub(1).filter(|&v| self.assign.get(v) == Some(&0)))
                .collect();
            let mut signs = vec![0u8; columns.len()];
            'pairs: for (shared, flag) in outer {
                consistent = self.assume_batch(shared);
                if !consistent {
                    break;
                }
                let mut local = self.compact_at_mark();
                let kept = local.trail.len();
                for (assumptions, other) in inner {
                    consistent = local.assume_batch(assumptions);
                    if !consistent {
                        break 'pairs;
                    }
                    for ((sign, var), column) in signs.iter_mut().zip(&vars).zip(columns) {
                        *sign = match var.map_or(0, |v| local.assign[v]) {
                            0 => column.absent,
                            value => b'0' + u8::from((value == 1) != column.zero),
                        };
                    }
                    local.undo_to(kept);
                    let key = (signs.clone(), *flag || *other);
                    found.insert(key);
                }
                self.undo_to(mark);
            }
        }
        self.undo();
        Ok(consistent.then(|| found.into_iter().collect()))
    }

    /// Prepare direct `assign` checks for `read_edge_fast` when all `ambient` and `targets`
    /// variables are unassigned at the current trail `mark` (so any non-zero `assign[v]` after
    /// further propagation is guaranteed to be above `mark`, eliminating `above` tracking and
    /// trail scans). Returns `None` if any required variable is out of bounds or already set
    /// at or below `mark` (in which case `read_edge` would always return `None`).
    fn prepare_edge_checks(
        &self,
        offset: i64,
        ambient: &[i64],
        targets: &[i64],
    ) -> Option<(Vec<(usize, i8)>, Vec<usize>)> {
        let n = self.assign.len() as u64;
        let mut amb_checks = Vec::with_capacity(ambient.len());
        for &l in ambient {
            let shifted = if l > 0 { l + offset } else { l - offset };
            let v = shifted.unsigned_abs();
            if v == 0 || v > n {
                return None;
            }
            let idx = (v - 1) as usize;
            if self.assign[idx] != 0 {
                return None;
            }
            amb_checks.push((idx, if shifted < 0 { -1 } else { 1 }));
        }
        let mut tgt_vars = Vec::with_capacity(targets.len());
        for &t in targets {
            let shifted = t + offset;
            let v = shifted.unsigned_abs();
            if v == 0 || v > n {
                return None;
            }
            let idx = (v - 1) as usize;
            if self.assign[idx] != 0 {
                return None;
            }
            tgt_vars.push(idx);
        }
        Some((amb_checks, tgt_vars))
    }

    #[inline]
    fn read_edge_u64(&self, amb_checks: &[(usize, i8)], tgt_vars: &[usize]) -> Option<u64> {
        for &(v, want) in amb_checks {
            if self.assign[v] != want {
                return None;
            }
        }
        let mut bits = 0u64;
        for (i, &v) in tgt_vars.iter().enumerate() {
            let a = self.assign[v];
            if a == 0 {
                return None;
            }
            if a == 1 {
                bits |= 1u64 << i;
            }
        }
        Some(bits)
    }

    #[inline]
    fn read_edge_buf(
        &self,
        amb_checks: &[(usize, i8)],
        tgt_vars: &[usize],
        buf: &mut [u8],
    ) -> bool {
        for &(v, want) in amb_checks {
            if self.assign[v] != want {
                return false;
            }
        }
        buf.fill(0);
        for (i, &v) in tgt_vars.iter().enumerate() {
            let a = self.assign[v];
            if a == 0 {
                return false;
            }
            if a == 1 {
                buf[i >> 3] |= 1u8 << (i & 7);
            }
        }
        true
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
        if !self.assume_batch(given) {
            self.undo();
            return Ok(Vec::new());
        }
        let Some((amb_checks, tgt_vars)) = self.prepare_edge_checks(offset, ambient, targets) else {
            self.undo();
            return Ok(Vec::new());
        };
        let mark = self.trail.len();
        let n_bytes = targets.len().div_ceil(8).max(1);
        let use_u64 = targets.len() <= 64;
        let total_work = shared_list.len() * each.len();
        let nthreads = if total_work >= 512 && shared_list.len() >= 2 {
            crate::par::thread_count(shared_list.len(), 0, 2)
        } else {
            1
        };
        let mut compact = if total_work >= 256 {
            Some(self.compact_at_mark())
        } else {
            None
        };
        let work_prop: &mut UnitPropagator = compact.as_mut().unwrap_or(self);
        // Exact internal/external partition: pre-close `each` once against pure-`S` clauses
        // (e.g. the 27k arg2 theory clauses) so the `shared_list × each` loop walks only the
        // small set of external/transfer clauses unless an external clause pushes back into `S`.
        let split_opt = if total_work >= 256 && each.len() >= 16 {
            let in_s = work_prop.compute_s_mask(each, shared_list, offset, ambient, targets);
            work_prop
                .split_internal_external(&in_s)
                .map(|(internal, external)| {
                    let ext_used = external.used_vars();
                    let closed_each =
                        Self::preclose_each_projected(&internal, &in_s, &ext_used, each, nthreads);
                    (in_s, external, closed_each)
                })
        } else {
            None
        };
        let mut out: Vec<Vec<u8>> = if let Some((in_s, ext_prop, closed_each)) = split_opt {
            if use_u64 {
                let mut found: rustc_hash::FxHashSet<u64> = rustc_hash::FxHashSet::default();
                let run_chunk = |sh_slice: &[Vec<i32>],
                                 ext_base: &UnitPropagator,
                                 full_base: &UnitPropagator| {
                    let mut loc_ext = ext_base.clone();
                    let mut loc_full: Option<UnitPropagator> = None;
                    let mut local_found: rustc_hash::FxHashSet<u64> =
                        rustc_hash::FxHashSet::default();
                    let mut fallback: Vec<usize> = Vec::new();
                    for shared in sh_slice {
                        if loc_ext.assume_batch(shared) {
                            let kept = loc_ext.trail.len();
                            let sh_touched = loc_ext.trail[mark..kept]
                                .iter()
                                .any(|&l| in_s[(l >> 1) as usize]);
                            if sh_touched {
                                let full = loc_full.get_or_insert_with(|| full_base.clone());
                                if full.assume_batch(shared) {
                                    let f_kept = full.trail.len();
                                    for (_, raw_indices) in &closed_each {
                                        for &raw_idx in raw_indices {
                                            if full.assume_batch(&each[raw_idx]) {
                                                if let Some(bits) =
                                                    full.read_edge_u64(&amb_checks, &tgt_vars)
                                                {
                                                    local_found.insert(bits);
                                                }
                                            }
                                            full.undo_to(f_kept);
                                        }
                                    }
                                }
                                full.undo_to(mark);
                            } else {
                                fallback.clear();
                                for (closed_lits, raw_indices) in &closed_each {
                                    match loc_ext.assume_closed_s(closed_lits, &in_s) {
                                        AssumeSResult::Ok => {
                                            if let Some(bits) =
                                                loc_ext.read_edge_u64(&amb_checks, &tgt_vars)
                                            {
                                                local_found.insert(bits);
                                            }
                                        }
                                        AssumeSResult::Conflict => {}
                                        AssumeSResult::TouchedS => {
                                            fallback.extend_from_slice(raw_indices);
                                        }
                                    }
                                    loc_ext.undo_to(kept);
                                }
                                if !fallback.is_empty() {
                                    let full = loc_full.get_or_insert_with(|| full_base.clone());
                                    if full.assume_batch(shared) {
                                        let f_kept = full.trail.len();
                                        for &raw_idx in &fallback {
                                            if full.assume_batch(&each[raw_idx]) {
                                                if let Some(bits) =
                                                    full.read_edge_u64(&amb_checks, &tgt_vars)
                                                {
                                                    local_found.insert(bits);
                                                }
                                            }
                                            full.undo_to(f_kept);
                                        }
                                    }
                                    full.undo_to(mark);
                                }
                            }
                        }
                        loc_ext.undo_to(mark);
                    }
                    local_found
                };
                if nthreads <= 1 {
                    found = run_chunk(shared_list, &ext_prop, work_prop);
                } else {
                    let ext_ref = &ext_prop;
                    let full_ref = &*work_prop;
                    let in_s_ref = &in_s;
                    let ce_ref = &closed_each;
                    let amb_ref = &amb_checks;
                    let tgt_ref = &tgt_vars;
                    let next_idx = std::sync::atomic::AtomicUsize::new(0);
                    let n_shared = shared_list.len();
                    let batch = (n_shared / (nthreads * 4)).clamp(1, 8);
                    let parts: Vec<rustc_hash::FxHashSet<u64>> = std::thread::scope(|scope| {
                        let next_ref = &next_idx;
                        let handles: Vec<_> = (0..nthreads)
                            .map(|_| {
                                scope.spawn(move || {
                                    let mut loc_ext = ext_ref.clone();
                                    let mut loc_full: Option<UnitPropagator> = None;
                                    let mut local_found: rustc_hash::FxHashSet<u64> =
                                        rustc_hash::FxHashSet::default();
                                    let mut fallback: Vec<usize> = Vec::new();
                                    loop {
                                        let start = next_ref.fetch_add(
                                            batch,
                                            std::sync::atomic::Ordering::Relaxed,
                                        );
                                        if start >= n_shared {
                                            break;
                                        }
                                        let end = (start + batch).min(n_shared);
                                        for shared in &shared_list[start..end] {
                                            if loc_ext.assume_batch(shared) {
                                                let kept = loc_ext.trail.len();
                                                let sh_touched = loc_ext.trail[mark..kept]
                                                    .iter()
                                                    .any(|&l| in_s_ref[(l >> 1) as usize]);
                                                if sh_touched {
                                                    let full = loc_full
                                                        .get_or_insert_with(|| full_ref.clone());
                                                    if full.assume_batch(shared) {
                                                        let f_kept = full.trail.len();
                                                        for (_, raw_indices) in ce_ref {
                                                            for &raw_idx in raw_indices {
                                                                if full.assume_batch(&each[raw_idx])
                                                                {
                                                                    if let Some(bits) = full
                                                                        .read_edge_u64(
                                                                            amb_ref, tgt_ref,
                                                                        )
                                                                    {
                                                                        local_found.insert(bits);
                                                                    }
                                                                }
                                                                full.undo_to(f_kept);
                                                            }
                                                        }
                                                    }
                                                    full.undo_to(mark);
                                                } else {
                                                    fallback.clear();
                                                    for (closed_lits, raw_indices) in ce_ref {
                                                        match loc_ext
                                                            .assume_closed_s(closed_lits, in_s_ref)
                                                        {
                                                            AssumeSResult::Ok => {
                                                                if let Some(bits) = loc_ext
                                                                    .read_edge_u64(
                                                                        amb_ref,
                                                                        tgt_ref,
                                                                    )
                                                                {
                                                                    local_found.insert(bits);
                                                                }
                                                            }
                                                            AssumeSResult::Conflict => {}
                                                            AssumeSResult::TouchedS => {
                                                                fallback
                                                                    .extend_from_slice(raw_indices);
                                                            }
                                                        }
                                                        loc_ext.undo_to(kept);
                                                    }
                                                    if !fallback.is_empty() {
                                                        let full = loc_full.get_or_insert_with(
                                                            || full_ref.clone(),
                                                        );
                                                        if full.assume_batch(shared) {
                                                            let f_kept = full.trail.len();
                                                            for &raw_idx in &fallback {
                                                                if full.assume_batch(&each[raw_idx])
                                                                {
                                                                    if let Some(bits) = full
                                                                        .read_edge_u64(
                                                                            amb_ref, tgt_ref,
                                                                        )
                                                                    {
                                                                        local_found.insert(bits);
                                                                    }
                                                                }
                                                                full.undo_to(f_kept);
                                                            }
                                                        }
                                                        full.undo_to(mark);
                                                    }
                                                }
                                            }
                                            loc_ext.undo_to(mark);
                                        }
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
                found
                    .into_iter()
                    .map(|b| b.to_le_bytes()[..n_bytes].to_vec())
                    .collect()
            } else {
                let mut found: rustc_hash::FxHashSet<Vec<u8>> = rustc_hash::FxHashSet::default();
                let chunk_size = shared_list.len().div_ceil(nthreads.max(1));
                let ext_ref = &ext_prop;
                let full_ref = &*work_prop;
                let amb_ref = &amb_checks;
                let tgt_ref = &tgt_vars;
                let in_s_ref = &in_s;
                let ce_ref = &closed_each;
                let parts: Vec<rustc_hash::FxHashSet<Vec<u8>>> = std::thread::scope(|scope| {
                    let handles: Vec<_> = shared_list
                        .chunks(chunk_size)
                        .map(|chunk| {
                            scope.spawn(move || {
                                let mut loc_ext = ext_ref.clone();
                                let mut loc_full: Option<UnitPropagator> = None;
                                let mut local_found: rustc_hash::FxHashSet<Vec<u8>> =
                                    rustc_hash::FxHashSet::default();
                                let mut buf = vec![0u8; n_bytes];
                                let mut fallback: Vec<usize> = Vec::new();
                                for shared in chunk {
                                    if loc_ext.assume_batch(shared) {
                                        let kept = loc_ext.trail.len();
                                        let sh_touched = loc_ext.trail[mark..kept]
                                            .iter()
                                            .any(|&l| in_s_ref[(l >> 1) as usize]);
                                        if sh_touched {
                                            let full =
                                                loc_full.get_or_insert_with(|| full_ref.clone());
                                            if full.assume_batch(shared) {
                                                let f_kept = full.trail.len();
                                                for (_, raw_indices) in ce_ref {
                                                    for &raw_idx in raw_indices {
                                                        if full.assume_batch(&each[raw_idx])
                                                            && full.read_edge_buf(
                                                                amb_ref, tgt_ref, &mut buf,
                                                            )
                                                            && !local_found.contains(buf.as_slice())
                                                        {
                                                            local_found.insert(buf.clone());
                                                        }
                                                        full.undo_to(f_kept);
                                                    }
                                                }
                                            }
                                            full.undo_to(mark);
                                        } else {
                                            fallback.clear();
                                            for (closed_lits, raw_indices) in ce_ref {
                                                match loc_ext
                                                    .assume_closed_s(closed_lits, in_s_ref)
                                                {
                                                    AssumeSResult::Ok => {
                                                        if loc_ext.read_edge_buf(
                                                            amb_ref, tgt_ref, &mut buf,
                                                        ) && !local_found.contains(buf.as_slice())
                                                        {
                                                            local_found.insert(buf.clone());
                                                        }
                                                    }
                                                    AssumeSResult::Conflict => {}
                                                    AssumeSResult::TouchedS => {
                                                        fallback.extend_from_slice(raw_indices);
                                                    }
                                                }
                                                loc_ext.undo_to(kept);
                                            }
                                            if !fallback.is_empty() {
                                                let full = loc_full
                                                    .get_or_insert_with(|| full_ref.clone());
                                                if full.assume_batch(shared) {
                                                    let f_kept = full.trail.len();
                                                    for &raw_idx in &fallback {
                                                        if full.assume_batch(&each[raw_idx])
                                                            && full.read_edge_buf(
                                                                amb_ref, tgt_ref, &mut buf,
                                                            )
                                                            && !local_found.contains(buf.as_slice())
                                                        {
                                                            local_found.insert(buf.clone());
                                                        }
                                                        full.undo_to(f_kept);
                                                    }
                                                }
                                                full.undo_to(mark);
                                            }
                                        }
                                    }
                                    loc_ext.undo_to(mark);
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
                found.into_iter().collect()
            }
        } else if use_u64 {
            let mut found: rustc_hash::FxHashSet<u64> = rustc_hash::FxHashSet::default();
            if nthreads <= 1 {
                for shared in shared_list {
                    if work_prop.assume_batch(shared) {
                        let kept = work_prop.trail.len();
                        for assumptions in each {
                            if work_prop.assume_batch(assumptions) {
                                if let Some(bits) = work_prop.read_edge_u64(&amb_checks, &tgt_vars) {
                                    found.insert(bits);
                                }
                            }
                            work_prop.undo_to(kept);
                        }
                    }
                    work_prop.undo_to(mark);
                }
            } else {
                let base = &*work_prop;
                let amb_ref = &amb_checks;
                let tgt_ref = &tgt_vars;
                let next_idx = std::sync::atomic::AtomicUsize::new(0);
                let n_shared = shared_list.len();
                let batch = (n_shared / (nthreads * 4)).clamp(1, 8);
                let parts: Vec<rustc_hash::FxHashSet<u64>> = std::thread::scope(|scope| {
                    let next_ref = &next_idx;
                    let handles: Vec<_> = (0..nthreads)
                        .map(|_| {
                            scope.spawn(move || {
                                let mut local = base.clone();
                                let mut local_found: rustc_hash::FxHashSet<u64> =
                                    rustc_hash::FxHashSet::default();
                                loop {
                                    let start = next_ref
                                        .fetch_add(batch, std::sync::atomic::Ordering::Relaxed);
                                    if start >= n_shared {
                                        break;
                                    }
                                    let end = (start + batch).min(n_shared);
                                    for shared in &shared_list[start..end] {
                                        if local.assume_batch(shared) {
                                            let kept = local.trail.len();
                                            for assumptions in each {
                                                if local.assume_batch(assumptions) {
                                                    if let Some(bits) =
                                                        local.read_edge_u64(amb_ref, tgt_ref)
                                                    {
                                                        local_found.insert(bits);
                                                    }
                                                }
                                                local.undo_to(kept);
                                            }
                                        }
                                        local.undo_to(mark);
                                    }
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
            found
                .into_iter()
                .map(|b| b.to_le_bytes()[..n_bytes].to_vec())
                .collect()
        } else {
            let mut found: rustc_hash::FxHashSet<Vec<u8>> = rustc_hash::FxHashSet::default();
            if nthreads <= 1 {
                let mut buf = vec![0u8; n_bytes];
                for shared in shared_list {
                    if work_prop.assume_batch(shared) {
                        let kept = work_prop.trail.len();
                        for assumptions in each {
                            if work_prop.assume_batch(assumptions)
                                && work_prop.read_edge_buf(&amb_checks, &tgt_vars, &mut buf)
                                && !found.contains(buf.as_slice())
                            {
                                found.insert(buf.clone());
                            }
                            work_prop.undo_to(kept);
                        }
                    }
                    work_prop.undo_to(mark);
                }
            } else {
                let base = &*work_prop;
                let amb_ref = &amb_checks;
                let tgt_ref = &tgt_vars;
                let chunk_size = shared_list.len().div_ceil(nthreads);
                let parts: Vec<rustc_hash::FxHashSet<Vec<u8>>> = std::thread::scope(|scope| {
                    let handles: Vec<_> = shared_list
                        .chunks(chunk_size)
                        .map(|chunk| {
                            scope.spawn(move || {
                                let mut local = base.clone();
                                let mut local_found: rustc_hash::FxHashSet<Vec<u8>> =
                                    rustc_hash::FxHashSet::default();
                                let mut buf = vec![0u8; n_bytes];
                                for shared in chunk {
                                    if local.assume_batch(shared) {
                                        let kept = local.trail.len();
                                        for assumptions in each {
                                            if local.assume_batch(assumptions)
                                                && local.read_edge_buf(amb_ref, tgt_ref, &mut buf)
                                                && !local_found.contains(buf.as_slice())
                                            {
                                                local_found.insert(buf.clone());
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
            found.into_iter().collect()
        };
        self.undo();
        out.sort();
        Ok(out)
    }

    /// Parallel multi-operator evaluation: for each `given` in `givens` and each `assump` in
    /// `each`, evaluate `edge_bits(given, assump, ...)` (setting `mark` after `given`), returning
    /// all distinct non-None results sorted lexicographically.
    pub fn edge_bits_multi_given_unique(
        &mut self,
        givens: &[Vec<i32>],
        each: &[Vec<i32>],
        offset: i64,
        ambient: &[i64],
        targets: &[i64],
    ) -> Result<Vec<Vec<u8>>, ()> {
        if givens.iter().any(|g| !self.grow(g)) || each.iter().any(|a| !self.grow(a)) {
            return Err(());
        }
        if givens.is_empty() || each.is_empty() {
            return Ok(Vec::new());
        }
        let n_bytes = targets.len().div_ceil(8).max(1);
        let use_u64 = targets.len() <= 64;
        let total_work = givens.len() * each.len();
        let nthreads = if total_work >= 512 && givens.len() >= 2 {
            crate::par::thread_count(givens.len(), 0, 2)
        } else {
            1
        };
        // Exact internal/external partition for multi-operator evaluation: split off the pure-`S`
        // (arg1) theory clauses ONCE, pre-close `each` once, and skip per-operator `compact_at_mark`
        // since other operators' guarded clauses already have their selector blocker satisfied.
        let split_opt = if total_work >= 256 && each.len() >= 16 {
            let in_s = self.compute_s_mask(each, givens, offset, ambient, targets);
            self.split_internal_external(&in_s)
                .map(|(internal, external)| {
                    let ext_used = external.used_vars();
                    let closed_each =
                        Self::preclose_each_projected(&internal, &in_s, &ext_used, each, nthreads);
                    (in_s, external, closed_each)
                })
        } else {
            None
        };
        let mut out: Vec<Vec<u8>> = if let Some((in_s, ext_prop, closed_each)) = split_opt {
            if use_u64 {
                let mut found: rustc_hash::FxHashSet<u64> = rustc_hash::FxHashSet::default();
                let ext_ref = &ext_prop;
                let full_ref = &*self;
                let in_s_ref = &in_s;
                let ce_ref = &closed_each;
                let eval_one_given = |given: &[i32],
                                      loc_ext: &mut UnitPropagator,
                                      loc_full: &mut Option<UnitPropagator>,
                                      local_found: &mut rustc_hash::FxHashSet<u64>| {
                    let root_len = loc_ext.trail.len();
                    if loc_ext.assume_batch(given) {
                        let mark = loc_ext.trail.len();
                        let g_touched = loc_ext.trail[root_len..mark]
                            .iter()
                            .any(|&l| in_s_ref[(l >> 1) as usize]);
                        if g_touched {
                            let full = loc_full.get_or_insert_with(|| full_ref.clone());
                            if full.assume_batch(given) {
                                if let Some((amb_checks, tgt_vars)) =
                                    full.prepare_edge_checks(offset, ambient, targets)
                                {
                                    let f_mark = full.trail.len();
                                    for (_, raw_indices) in ce_ref {
                                        for &raw_idx in raw_indices {
                                            if full.assume_batch(&each[raw_idx]) {
                                                if let Some(bits) =
                                                    full.read_edge_u64(&amb_checks, &tgt_vars)
                                                {
                                                    local_found.insert(bits);
                                                }
                                            }
                                            full.undo_to(f_mark);
                                        }
                                    }
                                }
                            }
                            full.undo();
                        } else if let Some((amb_checks, tgt_vars)) =
                            loc_ext.prepare_edge_checks(offset, ambient, targets)
                        {
                            let mut fallback: Vec<usize> = Vec::new();
                            for (closed_lits, raw_indices) in ce_ref {
                                match loc_ext.assume_closed_s(closed_lits, in_s_ref) {
                                    AssumeSResult::Ok => {
                                        if let Some(bits) =
                                            loc_ext.read_edge_u64(&amb_checks, &tgt_vars)
                                        {
                                            local_found.insert(bits);
                                        }
                                    }
                                    AssumeSResult::Conflict => {}
                                    AssumeSResult::TouchedS => {
                                        fallback.extend_from_slice(raw_indices);
                                    }
                                }
                                loc_ext.undo_to(mark);
                            }
                            if !fallback.is_empty() {
                                let full = loc_full.get_or_insert_with(|| full_ref.clone());
                                if full.assume_batch(given) {
                                    if let Some((f_amb, f_tgt)) =
                                        full.prepare_edge_checks(offset, ambient, targets)
                                    {
                                        let f_mark = full.trail.len();
                                        for &raw_idx in &fallback {
                                            if full.assume_batch(&each[raw_idx]) {
                                                if let Some(bits) =
                                                    full.read_edge_u64(&f_amb, &f_tgt)
                                                {
                                                    local_found.insert(bits);
                                                }
                                            }
                                            full.undo_to(f_mark);
                                        }
                                    }
                                }
                                full.undo();
                            }
                        }
                    }
                    loc_ext.undo();
                };
                if nthreads <= 1 {
                    let mut loc_ext = ext_ref.clone();
                    let mut loc_full: Option<UnitPropagator> = None;
                    for given in givens {
                        eval_one_given(given, &mut loc_ext, &mut loc_full, &mut found);
                    }
                } else {
                    let next_idx = std::sync::atomic::AtomicUsize::new(0);
                    let n_givens = givens.len();
                    let parts: Vec<rustc_hash::FxHashSet<u64>> = std::thread::scope(|scope| {
                        let next_ref = &next_idx;
                        let handles: Vec<_> = (0..nthreads)
                            .map(|_| {
                                scope.spawn(move || {
                                    let mut loc_ext = ext_ref.clone();
                                    let mut loc_full: Option<UnitPropagator> = None;
                                    let mut local_found: rustc_hash::FxHashSet<u64> =
                                        rustc_hash::FxHashSet::default();
                                    loop {
                                        let idx = next_ref
                                            .fetch_add(1, std::sync::atomic::Ordering::Relaxed);
                                        if idx >= n_givens {
                                            break;
                                        }
                                        eval_one_given(
                                            &givens[idx],
                                            &mut loc_ext,
                                            &mut loc_full,
                                            &mut local_found,
                                        );
                                    }
                                    local_found
                                })
                            })
                            .collect();
                        handles
                            .into_iter()
                            .map(|h| h.join().expect("unitprop multi_given worker panicked"))
                            .collect()
                    });
                    for part in parts {
                        found.extend(part);
                    }
                }
                found
                    .into_iter()
                    .map(|b| b.to_le_bytes()[..n_bytes].to_vec())
                    .collect()
            } else {
                let mut found: rustc_hash::FxHashSet<Vec<u8>> = rustc_hash::FxHashSet::default();
                let ext_ref = &ext_prop;
                let full_ref = &*self;
                let in_s_ref = &in_s;
                let ce_ref = &closed_each;
                let chunk_size = givens.len().div_ceil(nthreads.max(1));
                let parts: Vec<rustc_hash::FxHashSet<Vec<u8>>> = std::thread::scope(|scope| {
                    let handles: Vec<_> = givens
                        .chunks(chunk_size)
                        .map(|chunk| {
                            scope.spawn(move || {
                                let mut loc_ext = ext_ref.clone();
                                let mut loc_full: Option<UnitPropagator> = None;
                                let mut local_found: rustc_hash::FxHashSet<Vec<u8>> =
                                    rustc_hash::FxHashSet::default();
                                let mut buf = vec![0u8; n_bytes];
                                for given in chunk {
                                    let root_len = loc_ext.trail.len();
                                    if loc_ext.assume_batch(given) {
                                        let mark = loc_ext.trail.len();
                                        let g_touched = loc_ext.trail[root_len..mark]
                                            .iter()
                                            .any(|&l| in_s_ref[(l >> 1) as usize]);
                                        if g_touched {
                                            let full =
                                                loc_full.get_or_insert_with(|| full_ref.clone());
                                            if full.assume_batch(given) {
                                                if let Some((amb_checks, tgt_vars)) = full
                                                    .prepare_edge_checks(offset, ambient, targets)
                                                {
                                                    let f_mark = full.trail.len();
                                                    for (_, raw_indices) in ce_ref {
                                                        for &raw_idx in raw_indices {
                                                            if full.assume_batch(&each[raw_idx])
                                                                && full.read_edge_buf(
                                                                    &amb_checks,
                                                                    &tgt_vars,
                                                                    &mut buf,
                                                                )
                                                                && !local_found
                                                                    .contains(buf.as_slice())
                                                            {
                                                                local_found.insert(buf.clone());
                                                            }
                                                            full.undo_to(f_mark);
                                                        }
                                                    }
                                                }
                                            }
                                            full.undo();
                                        } else if let Some((amb_checks, tgt_vars)) =
                                            loc_ext.prepare_edge_checks(offset, ambient, targets)
                                        {
                                            let mut fallback: Vec<usize> = Vec::new();
                                            for (closed_lits, raw_indices) in ce_ref {
                                                match loc_ext
                                                    .assume_closed_s(closed_lits, in_s_ref)
                                                {
                                                    AssumeSResult::Ok => {
                                                        if loc_ext.read_edge_buf(
                                                            &amb_checks,
                                                            &tgt_vars,
                                                            &mut buf,
                                                        ) && !local_found.contains(buf.as_slice())
                                                        {
                                                            local_found.insert(buf.clone());
                                                        }
                                                    }
                                                    AssumeSResult::Conflict => {}
                                                    AssumeSResult::TouchedS => {
                                                        fallback.extend_from_slice(raw_indices);
                                                    }
                                                }
                                                loc_ext.undo_to(mark);
                                            }
                                            if !fallback.is_empty() {
                                                let full = loc_full
                                                    .get_or_insert_with(|| full_ref.clone());
                                                if full.assume_batch(given) {
                                                    if let Some((f_amb, f_tgt)) = full
                                                        .prepare_edge_checks(
                                                            offset, ambient, targets,
                                                        )
                                                    {
                                                        let f_mark = full.trail.len();
                                                        for &raw_idx in &fallback {
                                                            if full.assume_batch(&each[raw_idx])
                                                                && full.read_edge_buf(
                                                                    &f_amb, &f_tgt, &mut buf,
                                                                )
                                                                && !local_found
                                                                    .contains(buf.as_slice())
                                                            {
                                                                local_found.insert(buf.clone());
                                                            }
                                                            full.undo_to(f_mark);
                                                        }
                                                    }
                                                }
                                                full.undo();
                                            }
                                        }
                                    }
                                    loc_ext.undo();
                                }
                                local_found
                            })
                        })
                        .collect();
                    handles
                        .into_iter()
                        .map(|h| h.join().expect("unitprop multi_given worker panicked"))
                        .collect()
                });
                for part in parts {
                    found.extend(part);
                }
                found.into_iter().collect()
            }
        } else if use_u64 {
            let mut found: rustc_hash::FxHashSet<u64> = rustc_hash::FxHashSet::default();
            if nthreads <= 1 {
                for given in givens {
                    if self.assume_batch(given) {
                        if let Some((amb_checks, tgt_vars)) =
                            self.prepare_edge_checks(offset, ambient, targets)
                        {
                            let mark = self.trail.len();
                            let mut sub = if each.len() >= 64 {
                                Some(self.compact_at_mark())
                            } else {
                                None
                            };
                            let w = sub.as_mut().unwrap_or(self);
                            for assumptions in each {
                                if w.assume_batch(assumptions) {
                                    if let Some(bits) = w.read_edge_u64(&amb_checks, &tgt_vars) {
                                        found.insert(bits);
                                    }
                                }
                                w.undo_to(mark);
                            }
                        }
                    }
                    self.undo();
                }
            } else {
                let base = &*self;
                let next_idx = std::sync::atomic::AtomicUsize::new(0);
                let n_givens = givens.len();
                let parts: Vec<rustc_hash::FxHashSet<u64>> = std::thread::scope(|scope| {
                    let next_ref = &next_idx;
                    let handles: Vec<_> = (0..nthreads)
                        .map(|_| {
                            scope.spawn(move || {
                                let mut local = base.clone();
                                let mut local_found: rustc_hash::FxHashSet<u64> =
                                    rustc_hash::FxHashSet::default();
                                loop {
                                    let idx = next_ref
                                        .fetch_add(1, std::sync::atomic::Ordering::Relaxed);
                                    if idx >= n_givens {
                                        break;
                                    }
                                    let given = &givens[idx];
                                    if local.assume_batch(given) {
                                        if let Some((amb_checks, tgt_vars)) =
                                            local.prepare_edge_checks(offset, ambient, targets)
                                        {
                                            let mark = local.trail.len();
                                            let mut sub = if each.len() >= 64 {
                                                Some(local.compact_at_mark())
                                            } else {
                                                None
                                            };
                                            let w = sub.as_mut().unwrap_or(&mut local);
                                            for assumptions in each {
                                                if w.assume_batch(assumptions) {
                                                    if let Some(bits) =
                                                        w.read_edge_u64(&amb_checks, &tgt_vars)
                                                    {
                                                        local_found.insert(bits);
                                                    }
                                                }
                                                w.undo_to(mark);
                                            }
                                        }
                                    }
                                    local.undo();
                                }
                                local_found
                            })
                        })
                        .collect();
                    handles
                        .into_iter()
                        .map(|h| h.join().expect("unitprop multi_given worker panicked"))
                        .collect()
                });
                for part in parts {
                    found.extend(part);
                }
            }
            found
                .into_iter()
                .map(|b| b.to_le_bytes()[..n_bytes].to_vec())
                .collect()
        } else {
            let mut found: rustc_hash::FxHashSet<Vec<u8>> = rustc_hash::FxHashSet::default();
            if nthreads <= 1 {
                let mut buf = vec![0u8; n_bytes];
                for given in givens {
                    if self.assume_batch(given) {
                        if let Some((amb_checks, tgt_vars)) =
                            self.prepare_edge_checks(offset, ambient, targets)
                        {
                            let mark = self.trail.len();
                            let mut sub = if each.len() >= 64 {
                                Some(self.compact_at_mark())
                            } else {
                                None
                            };
                            let w = sub.as_mut().unwrap_or(self);
                            for assumptions in each {
                                if w.assume_batch(assumptions)
                                    && w.read_edge_buf(&amb_checks, &tgt_vars, &mut buf)
                                    && !found.contains(buf.as_slice())
                                {
                                    found.insert(buf.clone());
                                }
                                w.undo_to(mark);
                            }
                        }
                    }
                    self.undo();
                }
            } else {
                let base = &*self;
                let chunk_size = givens.len().div_ceil(nthreads);
                let parts: Vec<rustc_hash::FxHashSet<Vec<u8>>> = std::thread::scope(|scope| {
                    let handles: Vec<_> = givens
                        .chunks(chunk_size)
                        .map(|chunk| {
                            scope.spawn(move || {
                                let mut local = base.clone();
                                let mut local_found: rustc_hash::FxHashSet<Vec<u8>> =
                                    rustc_hash::FxHashSet::default();
                                let mut buf = vec![0u8; n_bytes];
                                for given in chunk {
                                    if local.assume_batch(given) {
                                        if let Some((amb_checks, tgt_vars)) =
                                            local.prepare_edge_checks(offset, ambient, targets)
                                        {
                                            let mark = local.trail.len();
                                            let mut sub = if each.len() >= 64 {
                                                Some(local.compact_at_mark())
                                            } else {
                                                None
                                            };
                                            let w = sub.as_mut().unwrap_or(&mut local);
                                            for assumptions in each {
                                                if w.assume_batch(assumptions)
                                                    && w.read_edge_buf(
                                                        &amb_checks,
                                                        &tgt_vars,
                                                        &mut buf,
                                                    )
                                                    && !local_found.contains(buf.as_slice())
                                                {
                                                    local_found.insert(buf.clone());
                                                }
                                                w.undo_to(mark);
                                            }
                                        }
                                    }
                                    local.undo();
                                }
                                local_found
                            })
                        })
                        .collect();
                    handles
                        .into_iter()
                        .map(|h| h.join().expect("unitprop multi_given worker panicked"))
                        .collect()
                });
                for part in parts {
                    found.extend(part);
                }
            }
            found.into_iter().collect()
        };
        out.sort();
        Ok(out)
    }

    /// Parallel matrix evaluation returning indexed `(shared_idx, each_idx) -> Option<Vec<u8>>`
    /// results: evaluates `given + shared + assump` for every `shared` in `shared_list` and
    /// every `assump` in `each`, cloning the propagator at most once per worker thread.
    pub fn edge_bits_matrix_indexed(
        &mut self,
        given: &[i32],
        shared_list: &[Vec<i32>],
        each: &[Vec<i32>],
        offset: i64,
        ambient: &[i64],
        targets: &[i64],
    ) -> Result<Vec<Vec<Option<Vec<u8>>>>, ()> {
        if !self.grow(given)
            || shared_list.iter().any(|s| !self.grow(s))
            || each.iter().any(|a| !self.grow(a))
        {
            return Err(());
        }
        let mut out: Vec<Vec<Option<Vec<u8>>>> =
            vec![vec![None; each.len()]; shared_list.len()];
        if shared_list.is_empty() || each.is_empty() {
            return Ok(out);
        }
        if !self.assume_batch(given) {
            self.undo();
            return Ok(out);
        }
        let mark = self.trail.len();
        let total_work = shared_list.len() * each.len();
        let nthreads = if total_work >= 512 && shared_list.len() >= 2 {
            crate::par::thread_count(shared_list.len(), 0, 2)
        } else {
            1
        };
        let mut compact = if total_work >= 256 {
            Some(self.compact_at_mark())
        } else {
            None
        };
        let work_prop: &mut UnitPropagator = compact.as_mut().unwrap_or(self);
        if nthreads <= 1 {
            for (row_out, shared) in out.iter_mut().zip(shared_list) {
                if work_prop.assume_batch(shared) {
                    let kept = work_prop.trail.len();
                    for (slot, assumptions) in row_out.iter_mut().zip(each) {
                        if work_prop.assume_batch(assumptions) {
                            *slot = work_prop.read_edge(mark, offset, ambient, targets);
                        }
                        work_prop.undo_to(kept);
                    }
                }
                work_prop.undo_to(mark);
            }
        } else {
            let base = &*work_prop;
            let chunk_size = shared_list.len().div_ceil(nthreads);
            std::thread::scope(|scope| {
                for (out_chunk, sh_chunk) in
                    out.chunks_mut(chunk_size).zip(shared_list.chunks(chunk_size))
                {
                    scope.spawn(move || {
                        let mut local = base.clone();
                        for (row_out, shared) in out_chunk.iter_mut().zip(sh_chunk) {
                            if local.assume_batch(shared) {
                                let kept = local.trail.len();
                                for (slot, assumptions) in row_out.iter_mut().zip(each) {
                                    if local.assume_batch(assumptions) {
                                        *slot = local.read_edge(mark, offset, ambient, targets);
                                    }
                                    local.undo_to(kept);
                                }
                            }
                            local.undo_to(mark);
                        }
                    });
                }
            });
        }
        self.undo();
        Ok(out)
    }

    /// The answer of [`Self::edge_bits`] for the propagation in progress, whose literals are
    /// the trail from `mark` on.
    fn read_edge(&mut self, mark: usize, offset: i64, ambient: &[i64], targets: &[i64]) -> Option<Vec<u8>> {
        let mut above = std::mem::take(&mut self.above);
        if above.len() < self.assign.len() {
            above.resize(self.assign.len(), false);
        }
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
        for &lit in &self.trail[mark..] {
            above[(lit >> 1) as usize] = false;
        }
        self.above = above;
        out
    }
}

/// Result of compiling binary-implication closure + long-clause sat/wake masks for `frontier.py`.
pub struct FrontierClosure {
    pub lit_bytes: usize,
    pub clause_bytes: usize,
    pub unit_closed: Vec<u8>,
    pub unit_sat: Vec<u8>,
    pub unit_wake: Vec<u8>,
    pub bin_closure: Vec<u8>,
    pub sat_closure: Vec<u8>,
    pub wake_closure: Vec<u8>,
}

fn words_to_le_bytes(words: &[u64]) -> Vec<u8> {
    let mut out = Vec::with_capacity(words.len() * 8);
    for &w in words {
        out.extend_from_slice(&w.to_le_bytes());
    }
    out
}

/// Compiled bitset propagation program for `frontier._CandidateEvaluator`.
///
/// Holds all binary-implication closures, long-clause wake/sat masks, and long-clause bitsets
/// natively as `u64` words so both `apply()` and `export_closure_data()` avoid unpacking
/// tens of thousands of Python bigints.
pub struct FrontierProgram {
    pub n_lits: usize,
    pub n_long: usize,
    pub lw: usize,
    pub cw: usize,
    pub unit_closed: Vec<u64>,
    pub unit_sat: Vec<u64>,
    pub unit_wake: Vec<u64>,
    pub bin_closure: Vec<u64>,
    pub sat_closure: Vec<u64>,
    pub wake_closure: Vec<u64>,
    /// Flat `n_long * lw` bitsets for the long clauses (length >= 3).
    pub long_clauses: Vec<u64>,
}

/// Pre-stored shared implication prefix for `FrontierProgram::compile_with_prefix`, avoiding
/// repeated Python-to-Rust extraction of 20k+ shared implication edges across operator programs.
#[derive(Clone, Debug)]
pub struct FrontierPrefix {
    pub unit_lits: Vec<u32>,
    pub bin_edges: Vec<(u32, u32)>,
    pub long_starts: Vec<u32>,
    pub long_lits: Vec<u32>,
}

impl FrontierProgram {
    pub fn compile_with_prefix(
        n_lits: usize,
        prefix: &FrontierPrefix,
        extra_units: &[u32],
        extra_bin_edges: &[(u32, u32)],
        extra_long_starts: &[u32],
        extra_long_lits: &[u32],
    ) -> Self {
        let p_n_long = prefix.long_starts.len().saturating_sub(1);
        let e_n_long = extra_long_starts.len().saturating_sub(1);
        let n_long = p_n_long + e_n_long;
        let lw = n_lits.div_ceil(64);
        let cw = n_long.div_ceil(64);

        let mut bin_adj = vec![0u64; n_lits * lw];
        let mut has_adj = vec![false; n_lits];
        for &(u, v) in prefix.bin_edges.iter().chain(extra_bin_edges.iter()) {
            let u = u as usize;
            let v = v as usize;
            if u < n_lits && v < n_lits {
                bin_adj[u * lw + (v >> 6)] |= 1u64 << (v & 63);
                has_adj[u] = true;
            }
        }

        let mut lit_clauses = vec![0u64; n_lits * cw];
        let mut long_clauses = vec![0u64; n_long * lw];
        for j in 0..p_n_long {
            let s = prefix.long_starts[j] as usize;
            let e = prefix.long_starts[j + 1] as usize;
            let w_idx = j >> 6;
            let bit = 1u64 << (j & 63);
            let lc_base = j * lw;
            for &l in &prefix.long_lits[s..e] {
                let l = l as usize;
                if l < n_lits {
                    if cw > 0 {
                        lit_clauses[l * cw + w_idx] |= bit;
                    }
                    if lw > 0 {
                        long_clauses[lc_base + (l >> 6)] |= 1u64 << (l & 63);
                    }
                }
            }
        }
        for ej in 0..e_n_long {
            let j = p_n_long + ej;
            let s = extra_long_starts[ej] as usize;
            let e = extra_long_starts[ej + 1] as usize;
            let w_idx = j >> 6;
            let bit = 1u64 << (j & 63);
            let lc_base = j * lw;
            for &l in &extra_long_lits[s..e] {
                let l = l as usize;
                if l < n_lits {
                    if cw > 0 {
                        lit_clauses[l * cw + w_idx] |= bit;
                    }
                    if lw > 0 {
                        long_clauses[lc_base + (l >> 6)] |= 1u64 << (l & 63);
                    }
                }
            }
        }

        Self::finish_compile(
            n_lits,
            n_long,
            lw,
            cw,
            &bin_adj,
            &has_adj,
            &lit_clauses,
            long_clauses,
            prefix.unit_lits.iter().chain(extra_units.iter()).copied(),
        )
    }

    #[allow(clippy::too_many_arguments)]
    fn finish_compile(
        n_lits: usize,
        n_long: usize,
        lw: usize,
        cw: usize,
        bin_adj: &[u64],
        has_adj: &[bool],
        lit_clauses: &[u64],
        long_clauses: Vec<u64>,
        unit_lits: impl IntoIterator<Item = u32>,
    ) -> Self {
        let mut bin_closure = vec![0u64; n_lits * lw];
        let mut sat_closure = vec![0u64; n_lits * cw];
        let mut wake_closure = vec![0u64; n_lits * cw];

        let mut todo = vec![0u64; lw];
        let mut closed = vec![0u64; lw];
        let mut s_mask = vec![0u64; cw];
        let mut w_mask = vec![0u64; cw];

        for lit in 0..n_lits {
            let opp = lit ^ 1;
            if cw > 0 {
                s_mask.copy_from_slice(&lit_clauses[lit * cw..(lit + 1) * cw]);
                if opp < n_lits {
                    w_mask.copy_from_slice(&lit_clauses[opp * cw..(opp + 1) * cw]);
                } else {
                    w_mask.fill(0);
                }
            }
            if has_adj[lit] {
                let adj_slice = &bin_adj[lit * lw..(lit + 1) * lw];
                closed.copy_from_slice(adj_slice);
                closed[lit >> 6] |= 1u64 << (lit & 63);
                todo.copy_from_slice(adj_slice);
                let mut word_cursor = 0usize;
                while word_cursor < lw {
                    let wval = todo[word_cursor];
                    if wval == 0 {
                        word_cursor += 1;
                        continue;
                    }
                    let tz = wval.trailing_zeros() as usize;
                    let idx = (word_cursor << 6) + tz;
                    if idx < lit {
                        let done_base = idx * lw;
                        for k in 0..lw {
                            let d = bin_closure[done_base + k];
                            closed[k] |= d;
                            todo[k] &= !d;
                        }
                        if cw > 0 {
                            let cbase = idx * cw;
                            for k in 0..cw {
                                s_mask[k] |= sat_closure[cbase + k];
                                w_mask[k] |= wake_closure[cbase + k];
                            }
                        }
                        continue;
                    }
                    todo[word_cursor] ^= 1u64 << tz;
                    if cw > 0 {
                        let lc = &lit_clauses[idx * cw..(idx + 1) * cw];
                        for k in 0..cw {
                            s_mask[k] |= lc[k];
                        }
                        let idx_opp = idx ^ 1;
                        if idx_opp < n_lits {
                            let lco = &lit_clauses[idx_opp * cw..(idx_opp + 1) * cw];
                            for k in 0..cw {
                                w_mask[k] |= lco[k];
                            }
                        }
                    }
                    if has_adj[idx] {
                        let nxt_base = idx * lw;
                        for k in 0..lw {
                            let nxt = bin_adj[nxt_base + k] & !closed[k];
                            if nxt != 0 {
                                closed[k] |= nxt;
                                todo[k] |= nxt;
                                if k < word_cursor {
                                    word_cursor = k;
                                }
                            }
                        }
                    }
                }
                bin_closure[lit * lw..(lit + 1) * lw].copy_from_slice(&closed);
            } else if lw > 0 {
                bin_closure[lit * lw + (lit >> 6)] = 1u64 << (lit & 63);
            }
            if cw > 0 {
                sat_closure[lit * cw..(lit + 1) * cw].copy_from_slice(&s_mask);
                wake_closure[lit * cw..(lit + 1) * cw].copy_from_slice(&w_mask);
            }
        }

        let mut unit_closed = vec![0u64; lw];
        let mut unit_sat = vec![0u64; cw];
        let mut unit_wake = vec![0u64; cw];
        for u in unit_lits {
            let idx = u as usize;
            if idx < n_lits {
                for k in 0..lw {
                    unit_closed[k] |= bin_closure[idx * lw + k];
                }
                for k in 0..cw {
                    unit_sat[k] |= sat_closure[idx * cw + k];
                    unit_wake[k] |= wake_closure[idx * cw + k];
                }
            }
        }

        FrontierProgram {
            n_lits,
            n_long,
            lw,
            cw,
            unit_closed,
            unit_sat,
            unit_wake,
            bin_closure,
            sat_closure,
            wake_closure,
            long_clauses,
        }
    }

    pub fn compile(
        n_lits: usize,
        unit_lits: &[u32],
        bin_edges: &[(u32, u32)],
        long_starts: &[u32],
        long_lits: &[u32],
    ) -> Self {
        let n_long = long_starts.len().saturating_sub(1);
        let lw = n_lits.div_ceil(64);
        let cw = n_long.div_ceil(64);

        let mut bin_adj = vec![0u64; n_lits * lw];
        let mut has_adj = vec![false; n_lits];
        for &(u, v) in bin_edges {
            let u = u as usize;
            let v = v as usize;
            if u < n_lits && v < n_lits {
                bin_adj[u * lw + (v >> 6)] |= 1u64 << (v & 63);
                has_adj[u] = true;
            }
        }

        let mut lit_clauses = vec![0u64; n_lits * cw];
        let mut long_clauses = vec![0u64; n_long * lw];
        for j in 0..n_long {
            let s = long_starts[j] as usize;
            let e = long_starts[j + 1] as usize;
            let w_idx = j >> 6;
            let bit = 1u64 << (j & 63);
            let lc_base = j * lw;
            for &l in &long_lits[s..e] {
                let l = l as usize;
                if l < n_lits {
                    if cw > 0 {
                        lit_clauses[l * cw + w_idx] |= bit;
                    }
                    if lw > 0 {
                        long_clauses[lc_base + (l >> 6)] |= 1u64 << (l & 63);
                    }
                }
            }
        }

        Self::finish_compile(
            n_lits,
            n_long,
            lw,
            cw,
            &bin_adj,
            &has_adj,
            &lit_clauses,
            long_clauses,
            unit_lits.iter().copied(),
        )
    }

    pub fn to_closure(&self) -> FrontierClosure {
        FrontierClosure {
            lit_bytes: self.lw * 8,
            clause_bytes: self.cw * 8,
            unit_closed: words_to_le_bytes(&self.unit_closed),
            unit_sat: words_to_le_bytes(&self.unit_sat),
            unit_wake: words_to_le_bytes(&self.unit_wake),
            bin_closure: words_to_le_bytes(&self.bin_closure),
            sat_closure: words_to_le_bytes(&self.sat_closure),
            wake_closure: words_to_le_bytes(&self.wake_closure),
        }
    }

    /// Execute the compiled unit-propagation program on argument bitmasks `args` (each a
    /// little-endian byte slice of width `width` bits, placed at literal offset `(i + 1) * width`).
    /// Returns the result's `width`-bit mask as little-endian bytes, or `None` on contradiction.
    pub fn apply(&self, width: usize, args: &[&[u8]]) -> Option<Vec<u8>> {
        const EVEN: u64 = 0x5555_5555_5555_5555;
        const ODD: u64 = 0xAAAA_AAAA_AAAA_AAAA;
        let lw = self.lw;
        let cw = self.cw;
        let mut known = self.unit_closed.clone();
        let mut satisfied = self.unit_sat.clone();
        let mut pending = self.unit_wake.clone();

        for (arg_idx, bytes) in args.iter().enumerate() {
            let base_bit = (arg_idx + 1) * width;
            for (byte_i, &b) in bytes.iter().enumerate() {
                let mut v = b;
                while v != 0 {
                    let tz = v.trailing_zeros() as usize;
                    v &= v - 1;
                    let rel = byte_i * 8 + tz;
                    if rel >= width {
                        break;
                    }
                    let idx = base_bit + rel;
                    if idx < self.n_lits {
                        let bbase = idx * lw;
                        for k in 0..lw {
                            known[k] |= self.bin_closure[bbase + k];
                        }
                        if cw > 0 {
                            let cbase = idx * cw;
                            for k in 0..cw {
                                satisfied[k] |= self.sat_closure[cbase + k];
                                pending[k] |= self.wake_closure[cbase + k];
                            }
                        }
                    }
                }
            }
        }

        let mut falsified = vec![0u64; lw];
        for k in 0..lw {
            let w = known[k];
            let f = ((w & EVEN) << 1) | ((w & ODD) >> 1);
            if (w & f) != 0 {
                return None;
            }
            falsified[k] = f;
        }
        if cw > 0 {
            for k in 0..cw {
                pending[k] &= !satisfied[k];
            }
            let mut p_cursor = 0usize;
            while p_cursor < cw {
                let pw = pending[p_cursor];
                if pw == 0 {
                    p_cursor += 1;
                    continue;
                }
                let tz = pw.trailing_zeros() as usize;
                pending[p_cursor] ^= 1u64 << tz;
                let cj = (p_cursor << 6) + tz;
                let lc_base = cj * lw;
                let mut found_lit: Option<usize> = None;
                let mut count = 0u32;
                for k in 0..lw {
                    let m = self.long_clauses[lc_base + k] & !falsified[k];
                    if m != 0 {
                        let c = m.count_ones();
                        count += c;
                        if count > 1 {
                            break;
                        }
                        found_lit = Some((k << 6) + m.trailing_zeros() as usize);
                    }
                }
                if count == 0 {
                    return None;
                }
                if count > 1 {
                    continue;
                }
                let idx = found_lit.unwrap();
                let bbase = idx * lw;
                let mut any_new = false;
                for k in 0..lw {
                    let nb = self.bin_closure[bbase + k] & !known[k];
                    if nb != 0 {
                        any_new = true;
                        let w = known[k] | nb;
                        let f = falsified[k] | ((nb & EVEN) << 1) | ((nb & ODD) >> 1);
                        if (w & f) != 0 {
                            return None;
                        }
                        known[k] = w;
                        falsified[k] = f;
                    }
                }
                if !any_new {
                    continue;
                }
                let cbase = idx * cw;
                for k in 0..cw {
                    satisfied[k] |= self.sat_closure[cbase + k];
                    let np = (pending[k] | self.wake_closure[cbase + k]) & !satisfied[k];
                    if np != 0 && k < p_cursor {
                        p_cursor = k;
                    }
                    pending[k] = np;
                }
            }
        }

        let out_bytes = width.div_ceil(8).max(1);
        let mut out = vec![0u8; out_bytes];
        for byte_i in 0..out_bytes {
            let word_i = byte_i >> 3;
            let shift = (byte_i & 7) * 8;
            if word_i < lw {
                out[byte_i] = ((known[word_i] >> shift) & 0xFF) as u8;
            }
        }
        let rem = width & 7;
        if rem != 0 {
            out[out_bytes - 1] &= (1u8 << rem) - 1;
        }
        Some(out)
    }
}

/// Compute `bin_closure`, `sat_closure`, `wake_closure`, `unit_closed`, `unit_sat`, and `unit_wake`
/// matching `frontier._CandidateEvaluator._compile` bit-for-bit using native `u64` bitsets.
pub fn compile_frontier_closure(
    n_lits: usize,
    unit_lits: &[u32],
    bin_edges: &[(u32, u32)],
    long_starts: &[u32],
    long_lits: &[u32],
) -> FrontierClosure {
    FrontierProgram::compile(n_lits, unit_lits, bin_edges, long_starts, long_lits).to_closure()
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

    #[test]
    fn frontier_closure_transitive_and_long() {
        // 4 literals (2 vars): 0 -> 2, 2 -> 3 (unit 0 forces 0,2,3); long clause 0 = {1, 2, 3}
        let fc = compile_frontier_closure(4, &[0], &[(0, 2), (2, 3)], &[0, 3], &[1, 2, 3]);
        assert_eq!(fc.lit_bytes, 8);
        assert_eq!(fc.clause_bytes, 8);
        let uc = u64::from_le_bytes(fc.unit_closed[..8].try_into().unwrap());
        let us = u64::from_le_bytes(fc.unit_sat[..8].try_into().unwrap());
        let uw = u64::from_le_bytes(fc.unit_wake[..8].try_into().unwrap());
        assert_eq!(uc, (1 << 0) | (1 << 2) | (1 << 3));
        assert_eq!(us, 1); // lit 2 & 3 satisfy clause 0
        assert_eq!(uw, 1); // lit 0 falsifies lit 1, waking clause 0
    }

    #[test]
    fn internal_external_partition_matches_exact() {
        // Build a synthetic binary-operator theory with >70 pure-S (arg2: vars 11..=90) clauses,
        // arg1 (vars 1..=10), result (vars 91..=94), plus a backward-forcing clause that pushes
        // a new literal into S (triggering the `TouchedS` fallback!).
        let mut clauses: Vec<Vec<i32>> = Vec::new();
        // 75 pure-S clauses on vars 11..=86: v -> v+1, plus long clause (-11, -12, 87)
        for v in 11..86 {
            clauses.push(vec![-v, v + 1]);
        }
        clauses.push(vec![-11, -12, 87]);
        // Conflict on S: 88 & 89 -> false
        clauses.push(vec![-88, -89]);
        // Forward transfer: arg1(1) & arg2(86) -> res(91)
        clauses.push(vec![-1, -86, 91]);
        // Forward transfer: arg1(2) & arg2(87) -> res(92)
        clauses.push(vec![-2, -87, 92]);
        // Backward transfer (triggers TouchedS!): arg1(3) -> arg2(11), which via internal chain
        // forces arg2(86), which with arg1(1) forces res(91)!
        clauses.push(vec![-3, 11]);
        // Direct arg2(86) -> res(92)
        clauses.push(vec![-86, 92]);

        let mut p = UnitPropagator::new(&clauses).unwrap();
        let shared_list: Vec<Vec<i32>> = vec![
            vec![1, -2, -3],
            vec![1, 2, -3],
            vec![1, 2, 3], // triggers backward push to 11 -> 86 -> 91 & 92
            vec![-1, -2, -3],
        ];
        // The partition needs 16 profiles and 256 pairs: 16 entries of `shared` and 21 profiles.
        let mut big_shared = Vec::new();
        for _ in 0..4 {
            big_shared.extend(shared_list.iter().cloned());
        }
        let mut each: Vec<Vec<i32>> = Vec::new();
        for k in 0..20 {
            let mut v = match k % 4 {
                0 => vec![11, 12],
                1 => vec![12],
                2 => vec![88, 89], // conflicts on internal
                _ => vec![-11, 12],
            };
            if k >= 4 {
                v.push(90);
            }
            each.push(v);
        }
        // Only a variable that some profile names is in S: this one names the whole chain.
        each.push((11..=87).collect());
        let in_s = p.compute_s_mask(&each, &big_shared, 90, &[], &[1, 2]);
        assert!(p.split_internal_external(&in_s).is_some());

        let got = p
            .edge_bits_matrix_unique(&[], &big_shared, &each, 90, &[], &[1, 2])
            .unwrap();
        let mut expected: Vec<Vec<u8>> = Vec::new();
        for sh in &big_shared {
            for e in &each {
                let mut combined = sh.clone();
                combined.extend_from_slice(e);
                if let Some(bits) = p.edge_bits(&[], &combined, 90, &[], &[1, 2]).unwrap() {
                    if !expected.contains(&bits) {
                        expected.push(bits);
                    }
                }
            }
        }
        expected.sort();
        assert_eq!(got, expected);

        // Also test edge_bits_multi_given_unique with 16 givens.
        let givens: Vec<Vec<i32>> = big_shared.clone();
        let got_mg = p
            .edge_bits_multi_given_unique(&givens, &each, 90, &[], &[1, 2])
            .unwrap();
        let mut expected_mg: Vec<Vec<u8>> = Vec::new();
        for g in &givens {
            for e in &each {
                if let Some(bits) = p.edge_bits(g, e, 90, &[], &[1, 2]).unwrap() {
                    if !expected_mg.contains(&bits) {
                        expected_mg.push(bits);
                    }
                }
            }
        }
        expected_mg.sort();
        assert_eq!(got_mg, expected_mg);
    }

    /// The matrix and the sweep over `givens`, on random clauses that are split, with results of
    /// one word and of more, by one thread and by several, against one propagation for each pair.
    #[test]
    fn partitioned_sweeps_match_single_propagations() {
        // The variables: the first argument, the second (S), then the result.
        const FIRST: i32 = 12;
        const SECOND: i32 = 60;
        /// `v` and `v + CLASSES` are equivalent in S, so that these many values decide it.
        const CLASSES: i32 = 6;
        let mut state = 0x9E37_79B9_7F4A_7C15_u64;
        let mut below = move |n: i32| {
            state ^= state << 13;
            state ^= state >> 7;
            state ^= state << 17;
            ((state >> 33) % n as u64) as i32
        };
        let (mut forced_back, mut found) = (0, 0);
        for round in 0..120 {
            let n_targets = if round % 2 == 0 { 9 } else { 70 };
            // a literal of a variable in lo + 1 ..= lo + n
            let mut any = |lo: i32, n: i32| (lo + 1 + below(n)) * (1 - 2 * below(2));
            let mut clauses: Vec<Vec<i32>> = Vec::new();
            for v in FIRST + 1..=FIRST + SECOND - CLASSES {
                clauses.push(vec![-v, v + CLASSES]);
                clauses.push(vec![v, -v - CLASSES]);
            }
            for _ in 0..round % 3 {
                clauses.push((0..3).map(|_| any(FIRST, SECOND)).collect());
            }
            let result = FIRST + SECOND;
            for r in result + 1..=result + n_targets {
                let (a, b) = (any(0, FIRST), any(FIRST, SECOND)); // r iff a = b
                clauses.extend([
                    vec![a, b, r],
                    vec![-a, -b, r],
                    vec![a, -b, -r],
                    vec![-a, b, -r],
                ]);
            }
            for _ in 0..round % 5 {
                // from the first argument, or from the result too, back into S
                clauses.push(vec![any(0, FIRST), any(FIRST, SECOND)]);
                clauses.push(vec![
                    any(0, FIRST),
                    any(result, n_targets),
                    any(FIRST, SECOND),
                ]);
            }
            // Profiles that decide their argument, or leave out one value or two.
            let mut profile = |lo: i32, n: i32, left_out: i32| -> Vec<i32> {
                (lo + 1 + left_out..=lo + n)
                    .map(|v| v * any(0, 1))
                    .collect()
            };
            let outer: Vec<Vec<i32>> = (0..if round % 4 < 2 { 12 } else { 40 })
                .map(|k| profile(0, FIRST, i32::from(k % 8 == 7)))
                .collect();
            let mut each: Vec<Vec<i32>> = (0..24).map(|k| profile(FIRST, CLASSES, k % 3)).collect();
            each.push((FIRST + 1..=result).collect());
            let given = if round % 3 == 0 {
                vec![any(0, FIRST)]
            } else {
                Vec::new()
            };
            let ambient: Vec<i64> = if round % 6 == 5 {
                vec![1, -2]
            } else {
                Vec::new()
            };
            let targets: Vec<i64> = (ambient.len() as i64 + 1..=i64::from(n_targets)).collect();
            let offset = i64::from(result);

            let mut p = UnitPropagator::new(&clauses).unwrap();
            let in_s = p.compute_s_mask(&each, &outer, offset, &ambient, &targets);
            let (_, mut external) = p.split_internal_external(&in_s).expect("they are split");
            for (o, e) in outer.iter().zip(&each) {
                let ok = external.assume_batch(o);
                forced_back += usize::from(
                    ok && external
                        .assume_closed_s(&e.iter().map(|&l| code(l)).collect::<Vec<_>>(), &in_s)
                        == AssumeSResult::TouchedS,
                );
                external.undo();
            }
            let mut expected = |matrix: bool| {
                let mut all = Vec::new();
                for o in &outer {
                    for e in &each {
                        let bits = if matrix {
                            p.edge_bits(
                                &given,
                                &[&o[..], &e[..]].concat(),
                                offset,
                                &ambient,
                                &targets,
                            )
                        } else {
                            p.edge_bits(o, e, offset, &ambient, &targets)
                        };
                        all.extend(bits.unwrap());
                    }
                }
                all.sort();
                all.dedup();
                all
            };
            let (matrix, sweep) = (expected(true), expected(false));
            found += matrix.len() + sweep.len();
            let got = p.edge_bits_matrix_unique(&given, &outer, &each, offset, &ambient, &targets);
            assert_eq!(got, Ok(matrix), "matrix {round}");
            let got = p.edge_bits_multi_given_unique(&outer, &each, offset, &ambient, &targets);
            assert_eq!(got, Ok(sweep), "sweep {round}");
        }
        assert!(forced_back > 100 && found > 10_000, "{forced_back} {found}");
    }

    #[test]
    fn sign_rows_describe_the_propagations_of_all_pairs() {
        // Variables 1, 2 | 3, 4 | results 5, 6, 7: 5 = 1 and 3, 6 = 2 or 4, 7 is set by 8 alone.
        let clauses = [
            vec![-5, 1], vec![-5, 3], vec![5, -1, -3],
            vec![6, -2], vec![6, -4], vec![-6, 2, 4],
            vec![-8, 7],
        ];
        let mut p = UnitPropagator::new(&clauses.map(|c| c.to_vec())).unwrap();
        let col = |var, zero, absent| SignColumn { var, zero, absent };
        let columns = [col(5, true, b'?'), col(6, false, b'?'), col(7, false, b'1'), col(0, false, b'?')];
        let outer = [(vec![1, -2], false), (vec![-1], true)];
        let inner = [(vec![3, -4], false), (vec![-4], false), (vec![-4], true)];
        let mut got = p.sign_rows(&[8], &outer, &inner, &columns).unwrap().unwrap();
        got.sort();
        let row = |signs: &str, flag| (signs.as_bytes().to_vec(), flag);
        assert_eq!(got, vec![row("001?", false), row("1?1?", true), row("?01?", false), row("?01?", true)]);
        // The propagator is as before, also after a contradiction.
        assert_eq!(p.sign_rows(&[8], &[(vec![5], false)], &[(vec![-1], false)], &columns), Ok(None));
        assert_eq!(p.propagate(&[], &[1, 3]), Ok(Some(vec![1, 3, 5])));
    }
}
