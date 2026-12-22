//! Pure-Rust incremental CDCL SAT solver with assumption-based UNSAT core extraction.
//!
//! Zero C/C++ dependencies so `tbe-query-core` compiles cleanly to `wasm32-unknown-unknown`.
//! Supports selector-guarded clauses so UNSAT queries return the exact minimal subset of
//! KB theorems, transfers, and assumptions that caused the contradiction.

use std::collections::HashSet;

/// A literal is encoded as `2 * var + (negated as u32)` (0-indexed variables).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, PartialOrd, Ord)]
pub struct Lit(pub u32);

impl Lit {
    #[inline]
    pub fn pos(var: usize) -> Self {
        Lit((var as u32) << 1)
    }

    #[inline]
    pub fn neg(var: usize) -> Self {
        Lit(((var as u32) << 1) | 1)
    }

    #[inline]
    pub fn from_signed(var: usize, positive: bool) -> Self {
        if positive {
            Self::pos(var)
        } else {
            Self::neg(var)
        }
    }

    #[inline]
    pub fn var(self) -> usize {
        (self.0 >> 1) as usize
    }

    #[inline]
    pub fn is_neg(self) -> bool {
        (self.0 & 1) == 1
    }

    #[inline]
    pub fn is_pos(self) -> bool {
        (self.0 & 1) == 0
    }

    #[inline]
    pub fn not(self) -> Self {
        Lit(self.0 ^ 1)
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(crate) enum Val {
    Unassigned,
    True,
    False,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum SolveResult {
    Sat,
    /// Subset of the passed-in assumption literals responsible for unsatisfiability.
    Unsat(Vec<Lit>),
}

/// Inline small-vector watch list: ~94% of literals in `KbIndex::zfc_space0_sat` (all ~4,800
/// clause selector variables) have 0 or 1 watcher, so keeping up to 2 watchers inline eliminates
/// ~9,600 heap allocations per `SatSolver::clone()` and `append_shifted_template()`.
#[derive(Clone, Default)]
enum WatchList {
    #[default]
    Empty,
    One(usize),
    Two(usize, usize),
    Many(Vec<usize>),
}

impl WatchList {
    #[inline]
    fn push(&mut self, cid: usize) {
        match self {
            WatchList::Empty => *self = WatchList::One(cid),
            WatchList::One(a) => *self = WatchList::Two(*a, cid),
            WatchList::Two(a, b) => *self = WatchList::Many(vec![*a, *b, cid]),
            WatchList::Many(v) => v.push(cid),
        }
    }

    #[inline]
    fn shifted(&self, delta: usize) -> Self {
        match self {
            WatchList::Empty => WatchList::Empty,
            WatchList::One(a) => WatchList::One(*a + delta),
            WatchList::Two(a, b) => WatchList::Two(*a + delta, *b + delta),
            WatchList::Many(v) => WatchList::Many(v.iter().map(|&cid| cid + delta).collect()),
        }
    }
}

/// Incremental CDCL SAT solver with 2-watched-literals, 1-UIP learning, and UNSAT cores.
#[derive(Clone)]
pub struct SatSolver {
    num_vars: usize,
    /// The clauses' literals, one after another (so that copying a solver copies two vectors,
    /// not one per clause); clause `cid` is `lits[starts[cid]..starts[cid + 1]]`.
    lits: Vec<Lit>,
    starts: Vec<u32>,
    watches: Vec<WatchList>, // indexed by Lit.0
    assigns: Vec<Val>,
    level: Vec<usize>,
    reason: Vec<Option<usize>>,
    trail: Vec<Lit>,
    trail_lim: Vec<usize>,
    qhead: usize,
    activity: Vec<f64>,
    var_inc: f64,
    /// Non-selector variables eligible for branching (`pick_branch_lit` skips ~5,000+ selector vars!).
    decision_vars: Vec<usize>,
    /// Per variable, its place in `decision_vars` (`u32::MAX` for a selector).
    decision_place: Vec<u32>,
    /// The decision variables whose activity was ever raised: only these can have a positive
    /// activity, so `pick_branch_lit` reads them and not every variable.
    bumped: Vec<usize>,
    /// Every decision variable before this place in `decision_vars` is assigned.
    first_free: usize,
    /// Default decision polarity (`false` = `Lit::neg`, `true` = `Lit::pos` for fast `forced_literals`).
    prefer_pos: bool,
    ok: bool,
}

impl Default for SatSolver {
    fn default() -> Self {
        Self::new()
    }
}

impl SatSolver {
    #[inline]
    fn clause(&self, cid: usize) -> &[Lit] {
        &self.lits[self.starts[cid] as usize..self.starts[cid + 1] as usize]
    }

    /// Store a clause and return its index.
    fn push_clause(&mut self, lits: &[Lit]) -> usize {
        self.lits.extend_from_slice(lits);
        self.starts.push(self.lits.len() as u32);
        self.starts.len() - 2
    }

    pub fn new() -> Self {
        Self {
            num_vars: 0,
            lits: Vec::new(),
            starts: vec![0],
            watches: Vec::new(),
            assigns: Vec::new(),
            level: Vec::new(),
            reason: Vec::new(),
            trail: Vec::new(),
            trail_lim: Vec::new(),
            qhead: 0,
            activity: Vec::new(),
            var_inc: 1.0,
            decision_vars: Vec::new(),
            decision_place: Vec::new(),
            bumped: Vec::new(),
            first_free: 0,
            prefer_pos: false,
            ok: true,
        }
    }

    fn alloc_var(&mut self, is_decision: bool) -> usize {
        let v = self.num_vars;
        self.num_vars += 1;
        self.watches.push(WatchList::Empty);
        self.watches.push(WatchList::Empty);
        self.assigns.push(Val::Unassigned);
        self.level.push(0);
        self.reason.push(None);
        self.activity.push(0.0);
        if is_decision {
            self.decision_place.push(self.decision_vars.len() as u32);
            self.decision_vars.push(v);
        } else {
            self.decision_place.push(u32::MAX);
        }
        v
    }

    pub fn new_var(&mut self) -> usize {
        self.alloc_var(true)
    }

    pub fn reserve_vars(&mut self, extra: usize) {
        self.watches.reserve(extra * 2);
        self.assigns.reserve(extra);
        self.level.reserve(extra);
        self.reason.reserve(extra);
        self.activity.reserve(extra);
        self.decision_place.reserve(extra);
    }

    pub fn ensure_vars(&mut self, count: usize) {
        if count > self.num_vars {
            let extra = count - self.num_vars;
            self.reserve_vars(extra);
            self.decision_vars.reserve(extra);
            while self.num_vars < count {
                self.new_var();
            }
        }
    }

    pub fn num_vars(&self) -> usize {
        self.num_vars
    }

    /// Append a disjoint copy of a clean guarded-clause template (`tpl.trail.is_empty()`),
    /// shifting all variable indices by `self.num_vars`. Returns the `var_offset` used.
    pub fn append_shifted_template(&mut self, tpl: &SatSolver) -> usize {
        debug_assert!(tpl.trail.is_empty() && tpl.ok);
        let var_offset = self.num_vars;
        let lit_delta = (var_offset as u32) * 2;
        let lits_base = self.lits.len() as u32;
        let clause_base = self.starts.len() - 1;
        let dec_base = self.decision_vars.len() as u32;

        self.num_vars += tpl.num_vars;
        self.lits.reserve(tpl.lits.len());
        self.lits.extend(tpl.lits.iter().map(|&l| Lit(l.0 + lit_delta)));
        self.starts.reserve(tpl.starts.len() - 1);
        self.starts.extend(tpl.starts[1..].iter().map(|&s| s + lits_base));
        self.watches.reserve(tpl.watches.len());
        for ws in &tpl.watches {
            self.watches.push(ws.shifted(clause_base));
        }
        self.assigns.resize(self.num_vars, Val::Unassigned);
        self.level.resize(self.num_vars, 0);
        self.reason.resize(self.num_vars, None);
        self.activity.resize(self.num_vars, 0.0);
        self.decision_vars.reserve(tpl.decision_vars.len());
        self.decision_vars.extend(tpl.decision_vars.iter().map(|&v| v + var_offset));
        self.decision_place.reserve(tpl.decision_place.len());
        self.decision_place.extend(tpl.decision_place.iter().map(|&p| {
            if p == u32::MAX {
                u32::MAX
            } else {
                p + dec_base
            }
        }));
        var_offset
    }

    #[inline]
    fn lit_val(&self, lit: Lit) -> Val {
        match (self.assigns[lit.var()], lit.is_neg()) {
            (Val::Unassigned, _) => Val::Unassigned,
            (Val::True, false) | (Val::False, true) => Val::True,
            (Val::True, true) | (Val::False, false) => Val::False,
        }
    }

    pub fn model_value(&self, var: usize) -> Option<bool> {
        match self.assigns.get(var).copied().unwrap_or(Val::Unassigned) {
            Val::True => Some(true),
            Val::False => Some(false),
            Val::Unassigned => None,
        }
    }

    /// Snapshot the truth assignments of variables `0..count` (`0=Unassigned, 1=True, 2=False`).
    pub fn snapshot_model(&self, count: usize) -> Vec<u8> {
        let n = count.min(self.assigns.len());
        let mut out = Vec::with_capacity(n);
        for &v in &self.assigns[..n] {
            out.push(match v {
                Val::Unassigned => 0,
                Val::True => 1,
                Val::False => 2,
            });
        }
        out
    }

    /// Whether a model snapshot from [`Self::snapshot_model`] satisfies every literal in `lits`.
    #[inline]
    pub fn snapshot_satisfies(snapshot: &[u8], lits: &[Lit]) -> bool {
        for &lit in lits {
            let v = lit.var();
            let got = snapshot.get(v).copied().unwrap_or(0);
            let want = if lit.is_pos() { 1 } else { 2 };
            if got != want {
                return false;
            }
        }
        true
    }

    fn decision_level(&self) -> usize {
        self.trail_lim.len()
    }

    fn enqueue(&mut self, lit: Lit, reason: Option<usize>) {
        let v = lit.var();
        self.assigns[v] = if lit.is_pos() { Val::True } else { Val::False };
        self.level[v] = self.decision_level();
        self.reason[v] = reason;
        self.trail.push(lit);
    }

    fn backtrack(&mut self, target_level: usize) {
        if self.decision_level() <= target_level {
            return;
        }
        let lim = self.trail_lim[target_level];
        for &lit in &self.trail[lim..] {
            let v = lit.var();
            self.assigns[v] = Val::Unassigned;
            self.reason[v] = None;
        }
        if lim < self.trail.len() {
            self.first_free = 0;
        }
        self.trail.truncate(lim);
        self.trail_lim.truncate(target_level);
        self.qhead = self.trail.len();
    }

    /// Add a permanent clause at decision level 0.
    pub fn add_clause(&mut self, mut lits: Vec<Lit>) -> bool {
        self.backtrack(0);
        if !self.ok {
            return false;
        }
        // Sort and remove duplicates; detect tautologies.
        lits.sort_unstable();
        lits.dedup();
        for i in 0..lits.len() {
            if i + 1 < lits.len() && lits[i] == lits[i + 1].not() {
                return true; // tautology
            }
            let v = lits[i].var();
            if v >= self.num_vars {
                self.ensure_vars(v + 1);
            }
        }
        // Filter level-0 assigned literals.
        // Keep the original allocation for the two watched literals and the tail.
        let mut kept = 0;
        for i in 0..lits.len() {
            match self.lit_val(lits[i]) {
                Val::True => return true,
                Val::False => {}
                Val::Unassigned => {
                    lits[kept] = lits[i];
                    kept += 1;
                }
            }
        }
        lits.truncate(kept);
        match lits.len() {
            0 => {
                self.ok = false;
                false
            }
            1 => {
                self.enqueue(lits[0], None);
                if self.propagate().is_some() {
                    self.ok = false;
                    return false;
                }
                true
            }
            _ => {
                let l0 = lits[0];
                let l1 = lits[1];
                let cid = self.push_clause(&lits);
                self.watches[l0.not().0 as usize].push(cid);
                self.watches[l1.not().0 as usize].push(cid);
                true
            }
        }
    }

    /// Add a clause guarded by a fresh selector variable `s` (`~s ∨ clause`).
    /// Returns the selector literal `Lit::pos(s)`.
    pub fn add_guarded_clause(&mut self, mut lits: Vec<Lit>) -> Lit {
        let sel = Lit::pos(self.alloc_var(false));
        lits.push(sel.not());
        self.add_clause(lits);
        sel
    }

    /// Add a guarded clause from a slice without allocating a new `Vec` per call, reusing `buf`.
    pub fn add_guarded_clause_buf(&mut self, src: &[Lit], buf: &mut Vec<Lit>) -> Lit {
        let sel = Lit::pos(self.alloc_var(false));
        buf.clear();
        buf.extend_from_slice(src);
        buf.push(sel.not());
        self.add_clause_in_place(buf);
        sel
    }

    /// Like `add_clause`, operating in-place on a caller-owned scratch `Vec<Lit>`.
    fn add_clause_in_place(&mut self, lits: &mut Vec<Lit>) -> bool {
        self.backtrack(0);
        if !self.ok {
            return false;
        }
        lits.sort_unstable();
        lits.dedup();
        for i in 0..lits.len() {
            if i + 1 < lits.len() && lits[i] == lits[i + 1].not() {
                return true;
            }
            let v = lits[i].var();
            if v >= self.num_vars {
                self.ensure_vars(v + 1);
            }
        }
        let mut kept = 0;
        for i in 0..lits.len() {
            match self.lit_val(lits[i]) {
                Val::True => return true,
                Val::False => {}
                Val::Unassigned => {
                    lits[kept] = lits[i];
                    kept += 1;
                }
            }
        }
        lits.truncate(kept);
        match lits.len() {
            0 => {
                self.ok = false;
                false
            }
            1 => {
                self.enqueue(lits[0], None);
                if self.propagate().is_some() {
                    self.ok = false;
                    return false;
                }
                true
            }
            _ => {
                let l0 = lits[0];
                let l1 = lits[1];
                let cid = self.push_clause(lits);
                self.watches[l0.not().0 as usize].push(cid);
                self.watches[l1.not().0 as usize].push(cid);
                true
            }
        }
    }

    /// Inspect a single watched clause `cid` for falsified literal `false_lit`.
    /// Returns `(keep_watching, conflict_cid)`.
    #[inline]
    fn check_watch(&mut self, cid: usize, false_lit: Lit) -> (bool, Option<usize>) {
        let at = self.starts[cid] as usize;
        if self.lits[at] == false_lit {
            self.lits.swap(at, at + 1);
        }
        let first = self.lits[at];
        if self.lit_val(first) == Val::True {
            return (true, None);
        }
        let len = self.starts[cid + 1] as usize - at;
        for k in 2..len {
            let lk = self.lits[at + k];
            if self.lit_val(lk) != Val::False {
                self.lits.swap(at + 1, at + k);
                self.watches[lk.not().0 as usize].push(cid);
                return (false, None);
            }
        }
        if self.lit_val(first) == Val::False {
            (true, Some(cid))
        } else {
            self.enqueue(first, Some(cid));
            (true, None)
        }
    }

    fn propagate(&mut self) -> Option<usize> {
        while self.qhead < self.trail.len() {
            let p = self.trail[self.qhead];
            self.qhead += 1;
            let false_lit = p.not();

            match std::mem::take(&mut self.watches[p.0 as usize]) {
                WatchList::Empty => {}
                WatchList::One(cid) => {
                    let (keep, conflict) = self.check_watch(cid, false_lit);
                    if keep {
                        self.watches[p.0 as usize] = WatchList::One(cid);
                    }
                    if conflict.is_some() {
                        self.qhead = self.trail.len();
                        return conflict;
                    }
                }
                WatchList::Two(c0, c1) => {
                    let (k0, conf0) = self.check_watch(c0, false_lit);
                    if conf0.is_some() {
                        self.watches[p.0 as usize] = WatchList::Two(c0, c1);
                        self.qhead = self.trail.len();
                        return conf0;
                    }
                    let (k1, conf1) = self.check_watch(c1, false_lit);
                    self.watches[p.0 as usize] = match (k0, k1) {
                        (true, true) => WatchList::Two(c0, c1),
                        (true, false) => WatchList::One(c0),
                        (false, true) => WatchList::One(c1),
                        (false, false) => WatchList::Empty,
                    };
                    if conf1.is_some() {
                        self.qhead = self.trail.len();
                        return conf1;
                    }
                }
                WatchList::Many(mut ws) => {
                    let mut i = 0;
                    let mut j = 0;
                    let mut conflict = None;
                    while i < ws.len() {
                        let cid = ws[i];
                        i += 1;
                        let (keep, conf) = self.check_watch(cid, false_lit);
                        if keep {
                            ws[j] = cid;
                            j += 1;
                        }
                        if conf.is_some() {
                            conflict = conf;
                            while i < ws.len() {
                                ws[j] = ws[i];
                                j += 1;
                                i += 1;
                            }
                            self.qhead = self.trail.len();
                            break;
                        }
                    }
                    ws.truncate(j);
                    self.watches[p.0 as usize] = match ws.len() {
                        0 => WatchList::Empty,
                        1 => WatchList::One(ws[0]),
                        2 => WatchList::Two(ws[0], ws[1]),
                        _ => WatchList::Many(ws),
                    };
                    if conflict.is_some() {
                        return conflict;
                    }
                }
            }
        }
        None
    }

    fn bump_var(&mut self, v: usize) {
        if self.activity[v] == 0.0 && self.decision_place[v] != u32::MAX {
            self.bumped.push(v);
        }
        self.activity[v] += self.var_inc;
        if self.activity[v] > 1e100 {
            for a in &mut self.activity {
                *a *= 1e-100;
            }
            self.var_inc *= 1e-100;
        }
    }

    fn analyze_conflict(&mut self, mut confl_cid: usize) -> (Vec<Lit>, usize) {
        let cur_level = self.decision_level();
        let mut seen = vec![false; self.num_vars];
        let mut learnt = vec![Lit(0)]; // slot 0 for asserting literal
        let mut path_c = 0usize;
        let mut idx = self.trail.len();
        let mut p: Option<Lit> = None;

        loop {
            let lits = self.clause(confl_cid).to_vec();
            let start = if p.is_some() { 1 } else { 0 };
            for &q in &lits[start..] {
                let v = q.var();
                if !seen[v] && self.level[v] > 0 {
                    seen[v] = true;
                    self.bump_var(v);
                    if self.level[v] == cur_level {
                        path_c += 1;
                    } else {
                        learnt.push(q);
                    }
                }
            }

            // Pick next seen literal from the trail.
            let next_p = loop {
                idx -= 1;
                let candidate = self.trail[idx];
                if seen[candidate.var()] {
                    break candidate;
                }
            };
            seen[next_p.var()] = false;
            path_c -= 1;
            if path_c == 0 {
                learnt[0] = next_p.not();
                break;
            }
            confl_cid = self.reason[next_p.var()].expect("non-decision literal must have reason");
            p = Some(next_p);
        }

        // Compute backtrack level & put highest-level literal at index 1.
        let bt_level = if learnt.len() == 1 {
            0
        } else {
            let mut max_i = 1;
            let mut max_lvl = self.level[learnt[1].var()];
            for i in 2..learnt.len() {
                let lvl = self.level[learnt[i].var()];
                if lvl > max_lvl {
                    max_lvl = lvl;
                    max_i = i;
                }
            }
            learnt.swap(1, max_i);
            max_lvl
        };

        self.var_inc *= 1.05;
        (learnt, bt_level)
    }

    /// Extract the subset of assumptions that implied `failed_lit.not()`.
    fn analyze_final(&self, failed_lit: Lit) -> Vec<Lit> {
        let mut core = vec![failed_lit];
        if self.decision_level() == 0 {
            return core;
        }
        let mut seen = vec![false; self.num_vars];
        seen[failed_lit.var()] = true;
        for &p in self.trail.iter().rev() {
            let v = p.var();
            if !seen[v] {
                continue;
            }
            if self.level[v] == 0 {
                continue;
            }
            match self.reason[v] {
                None => {
                    // Decision/assumption literal
                    core.push(p);
                }
                Some(cid) => {
                    for &q in &self.lits[self.starts[cid] as usize + 1..self.starts[cid + 1] as usize] {
                        let qv = q.var();
                        if self.level[qv] > 0 {
                            seen[qv] = true;
                        }
                    }
                }
            }
            seen[v] = false;
        }
        core.sort_unstable();
        core.dedup();
        core
    }

    /// The unassigned decision variable of greatest activity, the first in `decision_vars`
    /// among equals. An activity is positive only for a variable in `bumped`; where no such
    /// variable is unassigned, every unassigned one has activity zero and the first is taken.
    fn pick_branch_lit(&mut self) -> Option<Lit> {
        let mut best_var = None;
        let mut best_act = 0.0f64;
        let mut best_place = u32::MAX;
        for &v in &self.bumped {
            if self.assigns[v] != Val::Unassigned {
                continue;
            }
            let (act, place) = (self.activity[v], self.decision_place[v]);
            if act > best_act || (act == best_act && act > 0.0 && place < best_place) {
                best_act = act;
                best_place = place;
                best_var = Some(v);
            }
        }
        if best_var.is_none() {
            while self.first_free < self.decision_vars.len()
                && self.assigns[self.decision_vars[self.first_free]] != Val::Unassigned
            {
                self.first_free += 1;
            }
            best_var = self.decision_vars.get(self.first_free).copied();
        }
        #[cfg(debug_assertions)]
        {
            // The definition: a scan of every decision variable.
            let mut scanned = None;
            let mut scanned_act = -1.0f64;
            for &v in &self.decision_vars {
                if self.assigns[v] == Val::Unassigned && self.activity[v] > scanned_act {
                    scanned_act = self.activity[v];
                    scanned = Some(v);
                }
            }
            debug_assert_eq!(best_var, scanned);
        }
        best_var.map(|v| {
            if self.prefer_pos {
                Lit::pos(v)
            } else {
                Lit::neg(v)
            }
        })
    }

    /// Solve under the given assumption literals.
    /// Returns `SolveResult::Sat` (with model readable via `model_value`) or
    /// `SolveResult::Unsat(core)` where `core` is a subset of `assumptions`.
    pub fn solve(&mut self, assumptions: &[Lit]) -> SolveResult {
        self.backtrack(0);
        if !self.ok {
            return SolveResult::Unsat(Vec::new());
        }
        for &a in assumptions {
            if a.var() >= self.num_vars {
                self.ensure_vars(a.var() + 1);
            }
        }

        loop {
            if let Some(confl) = self.propagate() {
                if self.decision_level() == 0 {
                    self.ok = false;
                    return SolveResult::Unsat(Vec::new());
                }
                let (learnt, bt_level) = self.analyze_conflict(confl);
                self.backtrack(bt_level);
                if learnt.len() == 1 {
                    self.enqueue(learnt[0], None);
                } else {
                    let l0 = learnt[0];
                    let l1 = learnt[1];
                    let cid = self.push_clause(&learnt);
                    self.watches[l0.not().0 as usize].push(cid);
                    self.watches[l1.not().0 as usize].push(cid);
                    self.enqueue(l0, Some(cid));
                }
            } else {
                // First satisfy assumptions in order.
                let mut next_decision = None;
                while self.decision_level() < assumptions.len() {
                    let a = assumptions[self.decision_level()];
                    match self.lit_val(a) {
                        Val::True => {
                            // Dummy decision level to keep assumption index aligned.
                            self.trail_lim.push(self.trail.len());
                        }
                        Val::False => {
                            let core = self.analyze_final(a);
                            self.backtrack(0);
                            return SolveResult::Unsat(core);
                        }
                        Val::Unassigned => {
                            next_decision = Some(a);
                            break;
                        }
                    }
                }
                if next_decision.is_none() {
                    next_decision = self.pick_branch_lit();
                    if next_decision.is_none() {
                        return SolveResult::Sat;
                    }
                }
                self.trail_lim.push(self.trail.len());
                self.enqueue(next_decision.unwrap(), None);
            }
        }
    }

    /// Minimize an UNSAT core by greedily dropping assumptions that are not needed.
    pub fn minimize_core(&mut self, mut core: Vec<Lit>, fixed: &[Lit]) -> Vec<Lit> {
        let fixed_set: HashSet<Lit> = fixed.iter().copied().collect();
        let mut i = 0;
        while i < core.len() {
            if fixed_set.contains(&core[i]) {
                i += 1;
                continue;
            }
            let mut trial: Vec<Lit> = Vec::with_capacity(core.len() + fixed.len());
            trial.extend_from_slice(fixed);
            for (j, &lit) in core.iter().enumerate() {
                if j != i && !fixed_set.contains(&lit) {
                    trial.push(lit);
                }
            }
            match self.solve(&trial) {
                SolveResult::Unsat(smaller) => {
                    let keep: HashSet<Lit> = smaller.into_iter().collect();
                    core.retain(|l| keep.contains(l) || fixed_set.contains(l));
                    // Element at i was removed; re-check the new element at index i without resetting to 0.
                }
                SolveResult::Sat => {
                    i += 1;
                }
            }
        }
        core
    }

    /// Fast unit-propagation-only pass under `assumptions` (no branching).
    /// Returns `Ok(propagated_literals)` or `Err(())` if a conflict occurs at assumption level.
    pub fn unit_propagate_under(&mut self, assumptions: &[Lit]) -> Result<Vec<(usize, bool)>, ()> {
        self.backtrack(0);
        if !self.ok {
            return Err(());
        }
        for &a in assumptions {
            if a.var() >= self.num_vars {
                self.ensure_vars(a.var() + 1);
            }
        }
        if !self.enter_level1_assumptions(assumptions) {
            return Err(());
        }
        let out: Vec<(usize, bool)> = self
            .trail
            .iter()
            .map(|l| (l.var(), l.is_pos()))
            .collect();
        self.backtrack(0);
        Ok(out)
    }

    /// PySAT/Glucose-compatible unit propagation under `assumptions`: propagates any pending
    /// level-0 units first, then returns only literals set above decision level 0 (or `Err(())`
    /// on conflict).
    pub fn unit_propagate_above_root(&mut self, assumptions: &[Lit]) -> Result<Vec<(usize, bool)>, ()> {
        self.backtrack(0);
        if !self.ok {
            return Err(());
        }
        if self.propagate().is_some() {
            self.ok = false;
            return Err(());
        }
        for &a in assumptions {
            if a.var() >= self.num_vars {
                self.ensure_vars(a.var() + 1);
            }
        }
        let root = self.trail.len();
        if !self.enter_level1_assumptions(assumptions) {
            return Err(());
        }
        let out: Vec<(usize, bool)> = self.trail[root..]
            .iter()
            .map(|l| (l.var(), l.is_pos()))
            .collect();
        self.backtrack(0);
        Ok(out)
    }

    /// Helper for `forced_literals`: push all `assumptions` together at decision level 1 and propagate once.
    /// Returns `false` if propagation conflicts (impossible when `assumptions` is already known SAT).
    fn enter_level1_assumptions(&mut self, assumptions: &[Lit]) -> bool {
        debug_assert_eq!(self.decision_level(), 0);
        self.trail_lim.push(self.trail.len());
        for &a in assumptions {
            match self.lit_val(a) {
                Val::True => {}
                Val::False => {
                    self.backtrack(0);
                    return false;
                }
                Val::Unassigned => {
                    self.enqueue(a, None);
                }
            }
        }
        if self.propagate().is_some() {
            self.backtrack(0);
            return false;
        }
        true
    }

    /// Helper for `forced_literals`: assuming level 1 already holds `assumptions` (known SAT),
    /// test satisfiability of `assumptions ∧ extra` without tearing down level 1 between probes.
    /// Leaves a satisfying model on the trail when returning `true` (caller backtracks to level 1).
    fn solve_under_level1(&mut self, assumptions: &[Lit], extra: Option<Lit>) -> bool {
        if self.decision_level() > 1 {
            self.backtrack(1);
        } else if self.decision_level() == 0 && !self.enter_level1_assumptions(assumptions) {
            return false;
        }
        if let Some(lit) = extra {
            match self.lit_val(lit) {
                Val::False => return false,
                Val::True => {}
                Val::Unassigned => {
                    self.trail_lim.push(self.trail.len());
                    self.enqueue(lit, None);
                }
            }
        }
        loop {
            if let Some(confl) = self.propagate() {
                if self.decision_level() <= 1 {
                    return false;
                }
                let (learnt, bt_level) = self.analyze_conflict(confl);
                self.backtrack(bt_level);
                if learnt.len() == 1 {
                    self.enqueue(learnt[0], None);
                } else {
                    let l0 = learnt[0];
                    let l1 = learnt[1];
                    let cid = self.push_clause(&learnt);
                    self.watches[l0.not().0 as usize].push(cid);
                    self.watches[l1.not().0 as usize].push(cid);
                    self.enqueue(l0, Some(cid));
                }
                if bt_level == 0 {
                    if self.propagate().is_some() {
                        self.ok = false;
                        return false;
                    }
                    if !self.enter_level1_assumptions(assumptions) {
                        return false;
                    }
                }
            } else {
                if let Some(lit) = extra {
                    match self.lit_val(lit) {
                        Val::False => return false,
                        Val::True => {}
                        Val::Unassigned => {
                            self.trail_lim.push(self.trail.len());
                            self.enqueue(lit, None);
                            continue;
                        }
                    }
                }
                let Some(dec) = self.pick_branch_lit() else {
                    return true;
                };
                self.trail_lim.push(self.trail.len());
                self.enqueue(dec, None);
            }
        }
    }

    /// Compute the exact set of forced literals among `probe_vars` under `assumptions`.
    /// Uses fast model-guided filtering plus persistent level-1 assumptions so the selector
    /// vector is propagated once instead of on every probe.
    pub(crate) fn assigns_snapshot(&self) -> Vec<Val> {
        self.assigns.clone()
    }

    pub fn forced_literals(
        &mut self,
        assumptions: &[Lit],
        probe_vars: &[usize],
    ) -> Result<Vec<(usize, bool)>, Vec<Lit>> {
        self.forced_literals_inner(assumptions, probe_vars, None)
    }

    pub(crate) fn forced_literals_with_model(
        &mut self,
        assumptions: &[Lit],
        probe_vars: &[usize],
    ) -> Result<(Vec<(usize, bool)>, Vec<Val>), Vec<Lit>> {
        let mut model = Vec::new();
        let forced = self.forced_literals_inner(assumptions, probe_vars, Some(&mut model))?;
        Ok((forced, model))
    }

    fn forced_literals_inner(
        &mut self,
        assumptions: &[Lit],
        probe_vars: &[usize],
        model_out: Option<&mut Vec<Val>>,
    ) -> Result<Vec<(usize, bool)>, Vec<Lit>> {
        self.backtrack(0);
        if !self.ok {
            return Err(Vec::new());
        }
        for &a in assumptions {
            if a.var() >= self.num_vars {
                self.ensure_vars(a.var() + 1);
            }
        }
        // Propagate all `assumptions` ONCE at decision level 1 and keep them on the trail!
        if !self.enter_level1_assumptions(assumptions) || !self.solve_under_level1(assumptions, None) {
            self.backtrack(0);
            return match self.solve(assumptions) {
                SolveResult::Unsat(core) => Err(core),
                SolveResult::Sat => Ok(Vec::new()),
            };
        }
        // Initial model from the first SAT call (negative-polarity default).
        if let Some(out) = model_out {
            *out = self.assigns.clone();
        }
        // Snapshot model values before backtracking to level 1, then separate variables already
        // fixed at level <= 1 (proved forced!) from genuinely undecided candidates.
        let mut model_vals: Vec<(usize, bool)> = Vec::with_capacity(probe_vars.len());
        for &v in probe_vars {
            if let Some(val) = self.model_value(v) {
                model_vals.push((v, val));
            }
        }
        if self.decision_level() > 1 {
            self.backtrack(1);
        }
        let mut forced = Vec::with_capacity(model_vals.len());
        let mut candidate: Vec<(usize, bool)> = Vec::new();
        for (v, val) in model_vals {
            if self.assigns[v] != Val::Unassigned {
                forced.push((v, self.assigns[v] == Val::True));
            } else {
                candidate.push((v, val));
            }
        }
        if candidate.is_empty() {
            self.backtrack(0);
            return Ok(forced);
        }

        // Fast opposite-polarity probe: ONE SAT call with `prefer_pos = true` flips ~90%+ of
        // unconstrained variables simultaneously, slashing the candidate loop dramatically!
        if candidate.len() > 2 {
            self.prefer_pos = true;
            let opp_sat = self.solve_under_level1(assumptions, None);
            self.prefer_pos = false;
            if opp_sat {
                candidate.retain(|&(cv, cval)| self.model_value(cv) == Some(cval));
            }
            if self.decision_level() > 1 {
                self.backtrack(1);
            }
        }

        let mut i = 0;
        while i < candidate.len() {
            let (v, val) = candidate[i];
            if self.assigns[v] != Val::Unassigned {
                forced.push((v, self.assigns[v] == Val::True));
                i += 1;
                continue;
            }
            if self.solve_under_level1(assumptions, Some(Lit::from_signed(v, !val))) {
                // Any remaining candidate whose value flipped in this model is also NOT forced!
                let mut j = i + 1;
                let mut keep = Vec::with_capacity(candidate.len() - i);
                while j < candidate.len() {
                    let (cv, cval) = candidate[j];
                    if self.model_value(cv) == Some(cval) {
                        keep.push((cv, cval));
                    }
                    j += 1;
                }
                candidate.truncate(i);
                candidate.extend(keep);
                if self.decision_level() > 1 {
                    self.backtrack(1);
                }
            } else {
                forced.push((v, val));
                i += 1;
                if self.decision_level() > 1 {
                    self.backtrack(1);
                }
                // `v = val` is proved forced under `assumptions`; propagate its unit consequences
                // at level 1 so implied candidates are settled immediately without extra SAT calls.
                if self.decision_level() == 1 && self.assigns[v] == Val::Unassigned {
                    self.enqueue(Lit::from_signed(v, val), None);
                    let _ = self.propagate();
                }
            }
        }
        self.backtrack(0);
        Ok(forced)
    }

    /// Compute the irredundant prefix of `clauses` (sorted by `(len, clause)`), omitting any
    /// clause already implied by earlier retained clauses. Matches `profile_clauses.irredundant_prefix`.
    pub fn irredundant_prefix(mut clauses: Vec<Vec<i32>>) -> Vec<Vec<i32>> {
        clauses.sort_by(|a, b| a.len().cmp(&b.len()).then_with(|| a.cmp(b)));
        let max_var = clauses
            .iter()
            .flat_map(|c| c.iter())
            .map(|&l| l.unsigned_abs() as usize)
            .max()
            .unwrap_or(0);
        let mut solver = SatSolver::new();
        solver.ensure_vars(max_var);
        let mut kept: Vec<Vec<i32>> = Vec::new();
        let mut neg_buf: Vec<Lit> = Vec::new();
        for clause in clauses {
            solver.backtrack(0);
            if !solver.ok {
                continue;
            }
            neg_buf.clear();
            neg_buf.reserve(clause.len());
            let mut valid = true;
            for &l in &clause {
                if l == 0 {
                    valid = false;
                    break;
                }
                let v = (l.unsigned_abs() - 1) as usize;
                neg_buf.push(Lit::from_signed(v, l < 0));
            }
            if !valid {
                continue;
            }
            // Fast unit-propagation-only conflict check (avoids full CDCL search on implied clauses).
            if !solver.enter_level1_assumptions(&neg_buf) {
                continue;
            }
            solver.backtrack(0);
            if matches!(solver.solve(&neg_buf), SolveResult::Sat) {
                let pos: Vec<Lit> = clause
                    .iter()
                    .map(|&l| Lit::from_signed((l.unsigned_abs() - 1) as usize, l > 0))
                    .collect();
                solver.add_clause(pos);
                kept.push(clause);
            }
        }
        kept
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_sat_and_unsat_core() {
        let mut s = SatSolver::new();
        let a = s.new_var();
        let b = s.new_var();
        let c = s.new_var();
        let d = s.new_var();

        // a -> b, b -> c, c -> ~a, unrelated d
        let s1 = s.add_guarded_clause(vec![Lit::neg(a), Lit::pos(b)]);
        let s2 = s.add_guarded_clause(vec![Lit::neg(b), Lit::pos(c)]);
        let s3 = s.add_guarded_clause(vec![Lit::neg(c), Lit::neg(a)]);
        let s4 = s.add_guarded_clause(vec![Lit::pos(d)]);

        let res = s.solve(&[s1, s2, s3, s4, Lit::pos(a)]);
        match res {
            SolveResult::Unsat(core) => {
                let min_core = s.minimize_core(core, &[Lit::pos(a)]);
                assert!(min_core.contains(&s1));
                assert!(min_core.contains(&s2));
                assert!(min_core.contains(&s3));
                assert!(!min_core.contains(&s4));
            }
            SolveResult::Sat => panic!("expected UNSAT"),
        }
    }

    #[test]
    fn test_forced_literals() {
        let mut s = SatSolver::new();
        let a = s.new_var();
        let b = s.new_var();
        let c = s.new_var();
        s.add_clause(vec![Lit::neg(a), Lit::pos(b)]);
        let forced = s.forced_literals(&[Lit::pos(a)], &[a, b, c]).unwrap();
        assert!(forced.contains(&(a, true)));
        assert!(forced.contains(&(b, true)));
        assert!(!forced.iter().any(|&(v, _)| v == c));
    }

    #[test]
    fn test_unit_propagate_above_root_omits_level0_units() {
        let mut s = SatSolver::new();
        let a = s.new_var();
        let b = s.new_var();
        let c = s.new_var();
        let d = s.new_var();
        s.add_clause(vec![Lit::pos(a)]);
        s.add_clause(vec![Lit::neg(a), Lit::pos(b)]);
        s.add_clause(vec![Lit::neg(c), Lit::pos(d)]);
        assert_eq!(s.unit_propagate_above_root(&[]), Ok(vec![]));
        assert_eq!(s.unit_propagate_above_root(&[Lit::pos(a)]), Ok(vec![]));
        assert_eq!(s.unit_propagate_above_root(&[Lit::neg(a)]), Err(()));
        assert_eq!(
            s.unit_propagate_above_root(&[Lit::pos(a), Lit::pos(c)]),
            Ok(vec![(c, true), (d, true)])
        );
    }
}
