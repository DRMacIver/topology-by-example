//! Exact (projected) `#SAT` model counting for propositional CNFs.
//!
//! Replaces the pure-Python sharpSAT procedure in `topology_by_example.modelcount` with an exact
//! arbitrary-precision Rust implementation using:
//!
//! * arbitrary-precision unsigned integers (`BigUint`, base 2^64) so counts like 2^312 never
//!   overflow;
//! * unit propagation to fixed point;
//! * elimination of autarkies of **non-projected** variables (pure literals and their
//!   generalisation to sets), which is exact for existential projection `∃y. F(x, y)` and
//!   collapses irrelevant implication sub-DAGs;
//! * connected-component decomposition with exact canonical component caching;
//! * an embedded 2-watched-literal CDCL SAT solver (with O(n) all-false / all-true fast paths)
//!   for components that contain no projected variables.

use rustc_hash::FxHashMap;

/// Arbitrary-precision non-negative integer with inline `u128` fast path so counts `< 2^128`
/// perform zero heap allocations during search.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum BigUint {
    Small(u128),
    /// Little-endian base 2^64 limbs; invariant: `limbs.len() >= 3` and `limbs.last() != Some(&0)`.
    Big(Vec<u64>),
}

impl Default for BigUint {
    #[inline]
    fn default() -> Self {
        Self::Small(0)
    }
}

impl BigUint {
    #[inline]
    pub fn zero() -> Self {
        Self::Small(0)
    }

    #[inline]
    pub fn one() -> Self {
        Self::Small(1)
    }

    #[inline]
    pub fn from_u64(v: u64) -> Self {
        Self::Small(v as u128)
    }

    #[inline]
    pub fn is_zero(&self) -> bool {
        matches!(self, Self::Small(0))
    }

    fn from_limbs(mut limbs: Vec<u64>) -> Self {
        while limbs.last() == Some(&0) {
            limbs.pop();
        }
        match limbs.len() {
            0 => Self::Small(0),
            1 => Self::Small(limbs[0] as u128),
            2 => Self::Small((limbs[0] as u128) | ((limbs[1] as u128) << 64)),
            _ => Self::Big(limbs),
        }
    }

    fn to_limbs(&self) -> Vec<u64> {
        match self {
            Self::Small(0) => Vec::new(),
            Self::Small(v) => {
                let lo = *v as u64;
                let hi = (*v >> 64) as u64;
                if hi == 0 { vec![lo] } else { vec![lo, hi] }
            }
            Self::Big(limbs) => limbs.clone(),
        }
    }

    #[inline]
    pub fn add_assign(&mut self, other: &Self) {
        if other.is_zero() {
            return;
        }
        if let (Self::Small(a), Self::Small(b)) = (&mut *self, other) {
            if let Some(sum) = a.checked_add(*b) {
                *a = sum;
                return;
            }
        }
        let mut a = self.to_limbs();
        let b = other.to_limbs();
        let n = a.len().max(b.len());
        a.resize(n, 0);
        let mut carry = 0u128;
        for i in 0..n {
            let av = a[i] as u128;
            let bv = *b.get(i).unwrap_or(&0) as u128;
            let sum = av + bv + carry;
            a[i] = sum as u64;
            carry = sum >> 64;
        }
        if carry != 0 {
            a.push(carry as u64);
        }
        *self = Self::from_limbs(a);
    }

    #[inline]
    pub fn mul(&self, other: &Self) -> Self {
        match (self, other) {
            (Self::Small(0), _) | (_, Self::Small(0)) => return Self::Small(0),
            (Self::Small(1), b) => return b.clone(),
            (a, Self::Small(1)) => return a.clone(),
            (Self::Small(a), Self::Small(b)) => {
                if let Some(prod) = a.checked_mul(*b) {
                    return Self::Small(prod);
                }
            }
            _ => {}
        }
        let a_limbs = self.to_limbs();
        let b_limbs = other.to_limbs();
        let mut out = vec![0u64; a_limbs.len() + b_limbs.len()];
        for (i, &a) in a_limbs.iter().enumerate() {
            let mut carry = 0u128;
            let a = a as u128;
            for (j, &b) in b_limbs.iter().enumerate() {
                let prod = a * (b as u128) + (out[i + j] as u128) + carry;
                out[i + j] = prod as u64;
                carry = prod >> 64;
            }
            if carry != 0 {
                out[i + b_limbs.len()] = carry as u64;
            }
        }
        Self::from_limbs(out)
    }

    #[inline]
    pub fn shl(&self, bits: usize) -> Self {
        if self.is_zero() || bits == 0 {
            return self.clone();
        }
        if let Self::Small(v) = *self {
            if bits < 128 && (v >> (128 - bits)) == 0 {
                return Self::Small(v << bits);
            }
        }
        let limbs = self.to_limbs();
        let word_shift = bits / 64;
        let bit_shift = bits % 64;
        let mut out = vec![0u64; word_shift + limbs.len() + 1];
        if bit_shift == 0 {
            out[word_shift..word_shift + limbs.len()].copy_from_slice(&limbs);
        } else {
            let mut carry = 0u64;
            for (i, &w) in limbs.iter().enumerate() {
                out[word_shift + i] = (w << bit_shift) | carry;
                carry = w >> (64 - bit_shift);
            }
            out[word_shift + limbs.len()] = carry;
        }
        Self::from_limbs(out)
    }

    /// Little-endian byte representation (empty slice for zero), ready for `int.from_bytes`.
    pub fn to_le_bytes(&self) -> Vec<u8> {
        let limbs = self.to_limbs();
        let mut out = Vec::with_capacity(limbs.len() * 8);
        for w in limbs {
            out.extend_from_slice(&w.to_le_bytes());
        }
        while out.last() == Some(&0) {
            out.pop();
        }
        out
    }

    pub fn to_u64(&self) -> Option<u64> {
        match *self {
            Self::Small(v) if v <= u64::MAX as u128 => Some(v as u64),
            _ => None,
        }
    }

    #[cfg(test)]
    pub fn to_u128(&self) -> Option<u128> {
        match *self {
            Self::Small(v) => Some(v),
            Self::Big(_) => None,
        }
    }
}

/// Statistics returned alongside the exact model count.
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct ModelCountStats {
    pub nodes: usize,
    pub cache_hits: usize,
    pub sat_calls: usize,
}

/// Literal encoding: 1-based variable `v` -> positive `2 * v`, negative `2 * v + 1`.
/// `0` and `1` are never valid literals, so `0` is used as a clause separator in cache keys.
#[inline]
fn encode_lit(lit: i32) -> Result<u32, String> {
    if lit == 0 {
        return Err("literal 0 is not valid in DIMACS CNF".to_string());
    }
    let v = lit.unsigned_abs();
    Ok((v << 1) | u32::from(lit < 0))
}

#[inline]
fn lit_var(lit: u32) -> usize {
    (lit >> 1) as usize
}

#[inline]
fn lit_is_neg(lit: u32) -> bool {
    (lit & 1) == 1
}

/// Normalized clauses ready for repeated counting queries (e.g. `TheoryCNF` across slices).
#[derive(Debug, Clone)]
pub struct ClauseBase {
    nvars: usize,
    /// Normalized non-tautological clauses; `empty_clause` means UNSAT immediately.
    clauses: Vec<Vec<u32>>,
    empty_clause: bool,
    /// Optional factored SAT projector for fast small-count projected queries.
    projector: Option<crate::satproject::Projector>,
}

impl ClauseBase {
    pub fn new(nvars: usize, raw_clauses: &[Vec<i32>]) -> Result<Self, String> {
        let mut max_var = nvars;
        let mut clauses: Vec<Vec<u32>> = Vec::with_capacity(raw_clauses.len());
        let mut empty_clause = false;
        let mut buf: Vec<u32> = Vec::new();
        for raw in raw_clauses {
            buf.clear();
            for &l in raw {
                let enc = encode_lit(l)?;
                let v = lit_var(enc);
                if v > max_var {
                    max_var = v;
                }
                buf.push(enc);
            }
            buf.sort_unstable();
            buf.dedup();
            if buf.is_empty() {
                empty_clause = true;
                break;
            }
            let mut taut = false;
            for w in buf.windows(2) {
                if (w[0] ^ 1) == w[1] {
                    taut = true;
                    break;
                }
            }
            if !taut {
                clauses.push(buf.clone());
            }
        }
        let projector = if !empty_clause && !raw_clauses.is_empty() {
            clauses.sort_unstable();
            clauses.dedup();
            crate::satproject::Projector::new(max_var, raw_clauses)
        } else {
            clauses.clear();
            None
        };
        Ok(Self {
            nvars: max_var,
            clauses,
            empty_clause,
            projector,
        })
    }

    pub fn count(
        &self,
        nvars_override: Option<usize>,
        extra_clauses: &[Vec<i32>],
        project: Option<&[i32]>,
    ) -> Result<(BigUint, ModelCountStats), String> {
        let mut nvars = nvars_override.unwrap_or(self.nvars);
        if self.empty_clause {
            return Ok((BigUint::zero(), ModelCountStats::default()));
        }
        // Fast path: when projecting onto a bounded set of variables with only unit extras,
        // use the factored in-place Projector (up to 25,000 models / 1M steps) before falling
        // back to general arbitrary-precision component-caching #SAT.
        if let (Some(proj), Some(projector)) = (project, &self.projector) {
            if proj.len() <= 28
                && extra_clauses.iter().all(|c| c.len() == 1 && c[0] != 0)
                && proj.iter().all(|&v| v > 0)
            {
                let mut coords: Vec<u32> = proj.iter().map(|&v| v as u32).collect();
                coords.sort_unstable();
                coords.dedup();
                let units: Vec<i32> = extra_clauses.iter().map(|c| c[0]).collect();
                if let Ok(total) = projector.count_projected(&coords, &units, 25_000, 1_000_000) {
                    return Ok((BigUint::from_u64(total as u64), ModelCountStats::default()));
                }
            }
        }
        let mut extra_encoded: Vec<Vec<u32>> = Vec::with_capacity(extra_clauses.len());
        let mut buf: Vec<u32> = Vec::new();
        for raw in extra_clauses {
            buf.clear();
            for &l in raw {
                let enc = encode_lit(l)?;
                let v = lit_var(enc);
                if v > nvars {
                    nvars = v;
                }
                buf.push(enc);
            }
            buf.sort_unstable();
            buf.dedup();
            if buf.is_empty() {
                return Ok((BigUint::zero(), ModelCountStats::default()));
            }
            let mut taut = false;
            for w in buf.windows(2) {
                if (w[0] ^ 1) == w[1] {
                    taut = true;
                    break;
                }
            }
            if !taut {
                extra_encoded.push(buf.clone());
            }
        }
        count_normalized(nvars, &self.clauses, &extra_encoded, project)
    }
}

pub fn count_models(
    nvars: usize,
    raw_clauses: &[Vec<i32>],
    project: Option<&[i32]>,
) -> Result<(BigUint, ModelCountStats), String> {
    let mut max_var = nvars;
    let mut clauses: Vec<Vec<u32>> = Vec::with_capacity(raw_clauses.len());
    let mut buf: Vec<u32> = Vec::new();
    for raw in raw_clauses {
        buf.clear();
        for &l in raw {
            let enc = encode_lit(l)?;
            let v = lit_var(enc);
            if v > max_var {
                max_var = v;
            }
            buf.push(enc);
        }
        buf.sort_unstable();
        buf.dedup();
        if buf.is_empty() {
            return Ok((BigUint::zero(), ModelCountStats::default()));
        }
        let mut taut = false;
        for w in buf.windows(2) {
            if (w[0] ^ 1) == w[1] {
                taut = true;
                break;
            }
        }
        if !taut {
            clauses.push(buf.clone());
        }
    }
    clauses.sort_unstable();
    clauses.dedup();
    count_normalized(max_var, &clauses, &[], project)
}

fn count_normalized(
    mut nvars: usize,
    base_clauses: &[Vec<u32>],
    extra_clauses: &[Vec<u32>],
    project: Option<&[i32]>,
) -> Result<(BigUint, ModelCountStats), String> {
    let mut is_proj = vec![project.is_none(); nvars + 1];
    is_proj[0] = false;
    if let Some(proj) = project {
        for &v in proj {
            if v <= 0 {
                return Err(format!("projected variable must be positive, got {v}"));
            }
            let vu = v as usize;
            if vu > nvars {
                is_proj.resize(vu + 1, false);
                nvars = vu;
            }
            is_proj[vu] = true;
        }
    }
    let has_projection = project.is_some();

    // Flatten clauses into static CSR arrays (unit clauses collected separately).
    let mut init_units: Vec<u32> = Vec::new();
    let mut lits: Vec<u32> = Vec::new();
    let mut c_start: Vec<u32> = Vec::with_capacity(base_clauses.len() + extra_clauses.len() + 1);
    let mut rem_lits: Vec<u32> = Vec::with_capacity(base_clauses.len() + extra_clauses.len());
    c_start.push(0);
    let lit_slots = 2 * (nvars + 1);
    let mut occ_counts = vec![0u32; lit_slots];

    for c in base_clauses.iter().chain(extra_clauses.iter()) {
        if c.len() == 1 {
            init_units.push(c[0]);
            continue;
        }
        lits.extend_from_slice(c);
        c_start.push(lits.len() as u32);
        rem_lits.push(c.len() as u32);
        for &l in c {
            occ_counts[l as usize] += 1;
        }
    }
    let n_clauses = rem_lits.len();

    let mut occ_start = vec![0u32; lit_slots + 1];
    let mut total_occ = 0u32;
    for l in 0..lit_slots {
        occ_start[l] = total_occ;
        total_occ += occ_counts[l];
    }
    occ_start[lit_slots] = total_occ;
    let mut occ_cids = vec![0u32; total_occ as usize];
    let mut occ_pos = occ_start[..lit_slots].to_vec();
    for cid in 0..n_clauses {
        let s = c_start[cid] as usize;
        let e = c_start[cid + 1] as usize;
        for &l in &lits[s..e] {
            let idx = occ_pos[l as usize] as usize;
            occ_cids[idx] = cid as u32;
            occ_pos[l as usize] += 1;
        }
    }

    let mut state = CounterState {
        lits,
        c_start,
        occ_start,
        occ_cids,
        is_proj,
        has_projection,
        assign: vec![0i8; nvars + 1],
        trail: Vec::with_capacity(nvars + 1),
        sat_count: vec![0u32; n_clauses],
        rem_lits,
        cache: FxHashMap::default(),
        stats: ModelCountStats::default(),
        var_mark: vec![0u32; nvars + 1],
        var_epoch: 0,
        cls_mark: vec![0u32; n_clauses],
        cls_epoch: 0,
        seen: vec![0u8; nvars + 1],
        occ_total: vec![0u32; nvars + 1],
        occ_bin: vec![0u32; nvars + 1],
        key_buf: Vec::new(),
        bfs_queue: Vec::new(),
        touched: Vec::new(),
    };

    // Enqueue and propagate initial unit clauses.
    for lit in init_units {
        if !state.enqueue(lit) {
            return Ok((BigUint::zero(), state.stats));
        }
    }
    if !state.propagate_from(0, 0) {
        return Ok((BigUint::zero(), state.stats));
    }

    let root_vars: Vec<u32> = (1..=(nvars as u32)).collect();
    let root_clauses: Vec<u32> = (0..(n_clauses as u32)).collect();
    let count = state.simplify_and_count(&root_vars, &root_clauses);
    Ok((count, state.stats))
}

#[derive(Clone, Copy, PartialEq, Eq)]
enum LeafSat {
    Sat,
    Unsat,
    BudgetExceeded,
}

struct CounterState {
    // Static CSR CNF
    lits: Vec<u32>,
    c_start: Vec<u32>,
    occ_start: Vec<u32>,
    occ_cids: Vec<u32>,
    is_proj: Vec<bool>,
    has_projection: bool,
    // Trail-based dynamic state
    assign: Vec<i8>,
    trail: Vec<u32>,
    sat_count: Vec<u32>,
    rem_lits: Vec<u32>,
    // Memo table & stats
    cache: FxHashMap<Box<[u32]>, BigUint>,
    stats: ModelCountStats,
    // Reusable scratch buffers
    var_mark: Vec<u32>,
    var_epoch: u32,
    cls_mark: Vec<u32>,
    cls_epoch: u32,
    seen: Vec<u8>,
    occ_total: Vec<u32>,
    occ_bin: Vec<u32>,
    key_buf: Vec<u32>,
    bfs_queue: Vec<u32>,
    touched: Vec<u32>,
}

impl CounterState {
    #[inline(always)]
    fn lit_val(&self, lit: u32) -> i8 {
        let a = self.assign[(lit >> 1) as usize];
        if (lit & 1) == 0 { a } else { -a }
    }

    #[inline(always)]
    fn enqueue(&mut self, lit: u32) -> bool {
        let val = self.lit_val(lit);
        if val != 0 {
            return val > 0;
        }
        let v = (lit >> 1) as usize;
        self.assign[v] = if (lit & 1) == 0 { 1 } else { -1 };
        self.trail.push(lit);
        true
    }

    fn undo_range(&mut self, mark: usize, processed: usize) {
        for idx in mark..processed {
            let p = self.trail[idx] as usize;
            let ps = self.occ_start[p] as usize;
            let pe = self.occ_start[p + 1] as usize;
            for i in ps..pe {
                self.sat_count[self.occ_cids[i] as usize] -= 1;
            }
            let np = p ^ 1;
            let nps = self.occ_start[np] as usize;
            let npe = self.occ_start[np + 1] as usize;
            for i in nps..npe {
                self.rem_lits[self.occ_cids[i] as usize] += 1;
            }
        }
        for idx in mark..self.trail.len() {
            let v = (self.trail[idx] >> 1) as usize;
            self.assign[v] = 0;
        }
        self.trail.truncate(mark);
    }

    #[inline(always)]
    fn undo_to(&mut self, mark: usize) {
        let end = self.trail.len();
        self.undo_range(mark, end);
    }

    /// Propagate literals in `trail[processed..trail.len()]`.
    /// On conflict, undoes ALL assignments back to `mark` and returns `false`.
    fn propagate_from(&mut self, mark: usize, mut processed: usize) -> bool {
        while processed < self.trail.len() {
            let p = self.trail[processed] as usize;
            processed += 1;
            let ps = self.occ_start[p] as usize;
            let pe = self.occ_start[p + 1] as usize;
            for i in ps..pe {
                self.sat_count[self.occ_cids[i] as usize] += 1;
            }
            let np = p ^ 1;
            let nps = self.occ_start[np] as usize;
            let npe = self.occ_start[np + 1] as usize;
            let mut conflict = false;
            for i in nps..npe {
                let cid = self.occ_cids[i] as usize;
                let rem = self.rem_lits[cid] - 1;
                self.rem_lits[cid] = rem;
                if !conflict && self.sat_count[cid] == 0 {
                    if rem == 0 {
                        conflict = true;
                    } else if rem == 1 {
                        let cs = self.c_start[cid] as usize;
                        let ce = self.c_start[cid + 1] as usize;
                        let mut found_open = false;
                        for j in cs..ce {
                            let l = self.lits[j];
                            let lv = self.lit_val(l);
                            if lv > 0 {
                                found_open = true;
                                break;
                            }
                            if lv == 0 {
                                let v = (l >> 1) as usize;
                                self.assign[v] = if (l & 1) == 0 { 1 } else { -1 };
                                self.trail.push(l);
                                found_open = true;
                                break;
                            }
                        }
                        if !found_open {
                            conflict = true;
                        }
                    }
                }
            }
            if conflict {
                self.undo_range(mark, processed);
                return false;
            }
        }
        true
    }

    #[inline(always)]
    fn decide_and_propagate(&mut self, lit: u32) -> bool {
        let mark = self.trail.len();
        if !self.enqueue(lit) {
            return false;
        }
        self.propagate_from(mark, mark)
    }

    /// Remove clauses that non-projected variables can satisfy without any other choice.
    ///
    /// If giving one value to a whole set of non-projected variables satisfies every open clause
    /// mentioning one of them (an *autarky*), then every projected assignment that extends to the
    /// other clauses extends to these too, so the assignment preserves the projected count. Take
    /// the largest such set for each value until none is left. A pure literal is the case of a
    /// single variable. All assignments are appended to `self.trail` and undone by the caller's
    /// `undo_to(mark)`.
    fn eliminate_autarkies(&mut self, scope_clauses: &[u32]) {
        // Which value last found nothing. Stop once the other one finds nothing either.
        let mut settled = false;
        let mut sign = 1;
        loop {
            let found = self.assign_autarky(scope_clauses, sign);
            if !found && settled {
                return;
            }
            settled = !found;
            sign ^= 1;
        }
    }

    /// Give the largest possible set of non-projected variables the value true (`sign` 0) or
    /// false (`sign` 1), as described above. Returns whether there was any.
    fn assign_autarky(&mut self, scope_clauses: &[u32], sign: u32) -> bool {
        // Start from all of them. `seen` marks the variables still in the set.
        self.touched.clear();
        for &cid in scope_clauses {
            if self.sat_count[cid as usize] != 0 {
                continue;
            }
            let (cs, ce) = self.clause_range(cid);
            for j in cs..ce {
                let v = lit_var(self.lits[j]);
                if self.assign[v] == 0 && !self.is_proj[v] && self.seen[v] == 0 {
                    self.seen[v] = 1;
                    self.touched.push(v as u32);
                }
            }
        }
        // Drop the variables of each clause that the set mentions but does not satisfy. This can
        // leave other clauses unsatisfied, namely those that a dropped variable satisfied.
        self.bfs_queue.clear();
        for &cid in scope_clauses {
            self.drop_if_unsatisfied(cid, sign);
            while let Some(v) = self.bfs_queue.pop() {
                let lit = ((v << 1) | sign) as usize;
                for i in self.occ_start[lit]..self.occ_start[lit + 1] {
                    self.drop_if_unsatisfied(self.occ_cids[i as usize], sign);
                }
            }
        }
        let mark = self.trail.len();
        for idx in 0..self.touched.len() {
            let v = self.touched[idx] as usize;
            if self.seen[v] != 0 {
                self.seen[v] = 0;
                self.assign[v] = if sign == 0 { 1 } else { -1 };
                self.trail.push(((v as u32) << 1) | sign);
            }
        }
        // The assignment satisfies every open clause it touches, so nothing else follows.
        let end = self.trail.len();
        let ok = self.propagate_from(mark, mark);
        debug_assert!(ok && self.trail.len() == end);
        end > mark
    }

    #[inline]
    fn drop_if_unsatisfied(&mut self, cid: u32, sign: u32) {
        if self.sat_count[cid as usize] != 0 {
            return;
        }
        let (cs, ce) = self.clause_range(cid);
        if self.lits[cs..ce].iter().any(|&l| (l & 1) == sign && self.seen[lit_var(l)] != 0) {
            return;
        }
        for j in cs..ce {
            let v = lit_var(self.lits[j]);
            if self.seen[v] != 0 {
                self.seen[v] = 0;
                self.bfs_queue.push(v as u32);
            }
        }
    }

    #[inline(always)]
    fn clause_range(&self, cid: u32) -> (usize, usize) {
        (self.c_start[cid as usize] as usize, self.c_start[cid as usize + 1] as usize)
    }

    fn next_var_epoch(&mut self) -> u32 {
        self.var_epoch = self.var_epoch.wrapping_add(1);
        if self.var_epoch == 0 {
            self.var_mark.fill(0);
            self.var_epoch = 1;
        }
        self.var_epoch
    }

    fn next_cls_epoch(&mut self) -> u32 {
        self.cls_epoch = self.cls_epoch.wrapping_add(1);
        if self.cls_epoch == 0 {
            self.cls_mark.fill(0);
            self.cls_epoch = 1;
        }
        self.cls_epoch
    }

    /// Simplify (autarkies of non-projected variables), decompose into connected components, and count.
    fn simplify_and_count(&mut self, scope_vars: &[u32], scope_clauses: &[u32]) -> BigUint {
        if self.has_projection {
            self.eliminate_autarkies(scope_clauses);
        }

        let ve = self.next_var_epoch();
        let ce = self.next_cls_epoch();

        // BFS over unsatisfied clauses in `scope_clauses` to partition into connected components.
        let mut comps: Vec<(Vec<u32>, Vec<u32>)> = Vec::new();
        for &start_cid in scope_clauses {
            let sc = start_cid as usize;
            if self.sat_count[sc] != 0 || self.cls_mark[sc] == ce {
                continue;
            }
            let mut comp_vars: Vec<u32> = Vec::new();
            let mut comp_clauses: Vec<u32> = Vec::new();
            self.cls_mark[sc] = ce;
            comp_clauses.push(start_cid);
            self.bfs_queue.clear();

            let cs = self.c_start[sc] as usize;
            let ce_lit = self.c_start[sc + 1] as usize;
            for j in cs..ce_lit {
                let v = lit_var(self.lits[j]);
                if self.assign[v] == 0 && self.var_mark[v] != ve {
                    self.var_mark[v] = ve;
                    comp_vars.push(v as u32);
                    self.bfs_queue.push(v as u32);
                }
            }

            while let Some(v) = self.bfs_queue.pop() {
                let pos_l = (v as usize) << 1;
                for lit_idx in [pos_l, pos_l | 1] {
                    let os = self.occ_start[lit_idx] as usize;
                    let oe = self.occ_start[lit_idx + 1] as usize;
                    for i in os..oe {
                        let cid = self.occ_cids[i] as usize;
                        if self.sat_count[cid] == 0 && self.cls_mark[cid] != ce {
                            self.cls_mark[cid] = ce;
                            comp_clauses.push(cid as u32);
                            let s = self.c_start[cid] as usize;
                            let e = self.c_start[cid + 1] as usize;
                            for j in s..e {
                                let v2 = lit_var(self.lits[j]);
                                if self.assign[v2] == 0 && self.var_mark[v2] != ve {
                                    self.var_mark[v2] = ve;
                                    comp_vars.push(v2 as u32);
                                    self.bfs_queue.push(v2 as u32);
                                }
                            }
                        }
                    }
                }
            }
            comps.push((comp_vars, comp_clauses));
        }

        // Unassigned projected variables in `scope_vars` not appearing in any active clause are free.
        let mut free_proj = 0usize;
        for &v in scope_vars {
            let vu = v as usize;
            if self.is_proj[vu] && self.assign[vu] == 0 && self.var_mark[vu] != ve {
                free_proj += 1;
            }
        }
        let mut total = BigUint::one().shl(free_proj);
        if comps.is_empty() {
            return total;
        }
        if comps.len() > 1 {
            comps.sort_unstable_by_key(|(_, cls)| cls.len());
        }

        for (comp_vars, comp_clauses) in comps {
            let n = self.count_component(comp_vars, comp_clauses);
            if n.is_zero() {
                return BigUint::zero();
            }
            total = total.mul(&n);
        }
        total
    }

    /// Zero-allocation bounded DPLL SAT check directly on `self`'s trail for non-projected leaves.
    fn leaf_dpll(&mut self, comp_vars: &[u32], comp_clauses: &[u32], budget: &mut usize) -> LeafSat {
        // Pick first unassigned variable that still appears in an unsatisfied clause.
        let mut pick: Option<u32> = None;
        for &cid in comp_clauses {
            if self.sat_count[cid as usize] == 0 {
                let cs = self.c_start[cid as usize] as usize;
                let ce = self.c_start[cid as usize + 1] as usize;
                for j in cs..ce {
                    let v = lit_var(self.lits[j]);
                    if self.assign[v] == 0 {
                        pick = Some(v as u32);
                        break;
                    }
                }
                break;
            }
        }
        let Some(v) = pick else {
            return LeafSat::Sat;
        };
        if *budget == 0 {
            return LeafSat::BudgetExceeded;
        }
        *budget -= 1;

        let neg_lit = (v << 1) | 1;
        let pos_lit = v << 1;

        let mark = self.trail.len();
        if self.decide_and_propagate(neg_lit) {
            let res = self.leaf_dpll(comp_vars, comp_clauses, budget);
            self.undo_to(mark);
            if res != LeafSat::Unsat {
                return res;
            }
        }
        if self.decide_and_propagate(pos_lit) {
            let res = self.leaf_dpll(comp_vars, comp_clauses, budget);
            self.undo_to(mark);
            return res;
        }
        LeafSat::Unsat
    }

    fn sat_check_component(&mut self, comp_vars: &[u32], comp_clauses: &[u32]) -> bool {
        // Fast all-false and all-true checks (O(size), avoids SAT search on implication DAGs).
        let mut all_false_ok = true;
        for &cid in comp_clauses {
            if self.sat_count[cid as usize] != 0 {
                continue;
            }
            let cs = self.c_start[cid as usize] as usize;
            let ce = self.c_start[cid as usize + 1] as usize;
            let mut has_neg = false;
            for j in cs..ce {
                let l = self.lits[j];
                if lit_is_neg(l) && self.assign[lit_var(l)] == 0 {
                    has_neg = true;
                    break;
                }
            }
            if !has_neg {
                all_false_ok = false;
                break;
            }
        }
        if all_false_ok {
            return true;
        }

        let mut all_true_ok = true;
        for &cid in comp_clauses {
            if self.sat_count[cid as usize] != 0 {
                continue;
            }
            let cs = self.c_start[cid as usize] as usize;
            let ce = self.c_start[cid as usize + 1] as usize;
            let mut has_pos = false;
            for j in cs..ce {
                let l = self.lits[j];
                if !lit_is_neg(l) && self.assign[lit_var(l)] == 0 {
                    has_pos = true;
                    break;
                }
            }
            if !has_pos {
                all_true_ok = false;
                break;
            }
        }
        if all_true_ok {
            return true;
        }

        // Fast zero-alloc bounded DPLL on the existing trail.
        let mut budget = 64usize;
        match self.leaf_dpll(comp_vars, comp_clauses, &mut budget) {
            LeafSat::Sat => return true,
            LeafSat::Unsat => return false,
            LeafSat::BudgetExceeded => {}
        }

        // Fallback to MiniCdcl for genuinely hard non-projected SAT components.
        let mut residual: Vec<Vec<u32>> = Vec::with_capacity(comp_clauses.len());
        for &cid in comp_clauses {
            if self.sat_count[cid as usize] != 0 {
                continue;
            }
            let cs = self.c_start[cid as usize] as usize;
            let ce = self.c_start[cid as usize + 1] as usize;
            let mut c = Vec::with_capacity(self.rem_lits[cid as usize] as usize);
            for j in cs..ce {
                let l = self.lits[j];
                if self.assign[lit_var(l)] == 0 {
                    c.push(l);
                }
            }
            residual.push(c);
        }
        sat_check(&residual, comp_vars)
    }

    fn count_component(&mut self, mut comp_vars: Vec<u32>, mut comp_clauses: Vec<u32>) -> BigUint {
        let mut has_proj = false;
        for &v in &comp_vars {
            if self.is_proj[v as usize] {
                has_proj = true;
                break;
            }
        }

        // Fast check: no projected variable left -> SAT check only!
        if !has_proj {
            self.stats.sat_calls += 1;
            return if self.sat_check_component(&comp_vars, &comp_clauses) {
                BigUint::one()
            } else {
                BigUint::zero()
            };
        }

        // Canonical component key: (sorted unassigned vars, sorted unsatisfied clause IDs).
        // Together these uniquely determine every residual clause `{l in C : var(l) in V}`.
        comp_vars.sort_unstable();
        comp_clauses.sort_unstable();
        self.key_buf.clear();
        self.key_buf.reserve(1 + comp_vars.len() + comp_clauses.len());
        self.key_buf.push(comp_vars.len() as u32);
        self.key_buf.extend_from_slice(&comp_vars);
        self.key_buf.extend_from_slice(&comp_clauses);
        if let Some(cached) = self.cache.get(self.key_buf.as_slice()) {
            self.stats.cache_hits += 1;
            return cached.clone();
        }
        let owned_key: Box<[u32]> = self.key_buf.as_slice().into();
        self.stats.nodes += 1;

        // Pick branching projected variable with highest score (residual binary clauses weighted,
        // then total residual clauses).
        for &v in &comp_vars {
            let vu = v as usize;
            if self.is_proj[vu] {
                self.occ_total[vu] = 0;
                self.occ_bin[vu] = 0;
            }
        }
        for &cid in &comp_clauses {
            let c = cid as usize;
            let is_bin = self.rem_lits[c] == 2;
            let cs = self.c_start[c] as usize;
            let ce = self.c_start[c + 1] as usize;
            for j in cs..ce {
                let v = lit_var(self.lits[j]);
                if self.assign[v] == 0 && self.is_proj[v] {
                    self.occ_total[v] += 1;
                    if is_bin {
                        self.occ_bin[v] += 1;
                    }
                }
            }
        }

        let mut best_v = 0u32;
        let mut best_score = (0u32, std::cmp::Reverse(u32::MAX));
        for &v in &comp_vars {
            let vu = v as usize;
            if !self.is_proj[vu] {
                continue;
            }
            let score = (
                self.occ_bin[vu] * 4 + self.occ_total[vu],
                std::cmp::Reverse(v),
            );
            if best_v == 0 || score > best_score {
                best_score = score;
                best_v = v;
            }
        }

        let pos_lit = best_v << 1;
        let neg_lit = pos_lit | 1;
        let mark = self.trail.len();

        let mut sum = if self.decide_and_propagate(pos_lit) {
            let r = self.simplify_and_count(&comp_vars, &comp_clauses);
            self.undo_to(mark);
            r
        } else {
            BigUint::zero()
        };

        if self.decide_and_propagate(neg_lit) {
            let r = self.simplify_and_count(&comp_vars, &comp_clauses);
            self.undo_to(mark);
            sum.add_assign(&r);
        }

        self.cache.insert(owned_key, sum.clone());
        sum
    }
}

/// Compact 2-watched-literal CDCL SAT solver for non-projected leaf components.
fn sat_check(clauses: &[Vec<u32>], comp_vars: &[u32]) -> bool {
    let n = comp_vars.len();
    if n == 0 {
        return clauses.is_empty();
    }
    let mut remap: FxHashMap<usize, u32> =
        FxHashMap::with_capacity_and_hasher(n, Default::default());
    for (i, &v) in comp_vars.iter().enumerate() {
        remap.insert(v as usize, i as u32);
    }

    let mut solver = MiniCdcl::new(n);
    let mut lits = Vec::new();
    for c in clauses {
        lits.clear();
        for &l in c {
            let v = remap[&lit_var(l)];
            lits.push((v << 1) | (l & 1));
        }
        if !solver.add_clause(&lits) {
            return false;
        }
    }
    solver.solve()
}

struct MiniCdcl {
    n: usize,
    clauses: Vec<Vec<u32>>,
    watches: Vec<Vec<usize>>,
    assigns: Vec<i8>, // 0 unassigned, 1 true (pos), -1 false (neg)
    level: Vec<usize>,
    reason: Vec<Option<usize>>,
    trail: Vec<u32>,
    trail_lim: Vec<usize>,
    qhead: usize,
    activity: Vec<f64>,
    var_inc: f64,
    seen: Vec<bool>,
    ok: bool,
}

impl MiniCdcl {
    fn new(n: usize) -> Self {
        Self {
            n,
            clauses: Vec::new(),
            watches: vec![Vec::new(); 2 * n],
            assigns: vec![0; n],
            level: vec![0; n],
            reason: vec![None; n],
            trail: Vec::with_capacity(n),
            trail_lim: Vec::new(),
            qhead: 0,
            activity: vec![0.0; n],
            var_inc: 1.0,
            seen: vec![false; n],
            ok: true,
        }
    }

    #[inline]
    fn lit_val(&self, lit: u32) -> i8 {
        let a = self.assigns[(lit >> 1) as usize];
        if (lit & 1) == 0 { a } else { -a }
    }

    fn enqueue(&mut self, lit: u32, reason: Option<usize>) -> bool {
        let val = self.lit_val(lit);
        if val != 0 {
            return val > 0;
        }
        let v = (lit >> 1) as usize;
        self.assigns[v] = if (lit & 1) == 0 { 1 } else { -1 };
        self.level[v] = self.trail_lim.len();
        self.reason[v] = reason;
        self.trail.push(lit);
        true
    }

    fn add_clause(&mut self, raw: &[u32]) -> bool {
        if !self.ok {
            return false;
        }
        let mut c = Vec::with_capacity(raw.len());
        for &l in raw {
            let v = self.lit_val(l);
            if v > 0 {
                return true;
            }
            if v == 0 {
                c.push(l);
            }
        }
        if c.is_empty() {
            self.ok = false;
            return false;
        }
        if c.len() == 1 {
            if !self.enqueue(c[0], None) {
                self.ok = false;
                return false;
            }
            return true;
        }
        let cid = self.clauses.len();
        let w0 = (c[0] ^ 1) as usize;
        let w1 = (c[1] ^ 1) as usize;
        self.clauses.push(c);
        self.watches[w0].push(cid);
        self.watches[w1].push(cid);
        true
    }

    fn propagate(&mut self) -> Option<usize> {
        while self.qhead < self.trail.len() {
            let p = self.trail[self.qhead];
            self.qhead += 1;
            let mut ws = std::mem::take(&mut self.watches[p as usize]);
            let mut keep = 0usize;
            let mut conflict = None;
            let mut i = 0;
            while i < ws.len() {
                let cid = ws[i];
                i += 1;
                let false_lit = p ^ 1;
                if self.clauses[cid][0] == false_lit {
                    self.clauses[cid].swap(0, 1);
                }
                let first = self.clauses[cid][0];
                if self.lit_val(first) > 0 {
                    ws[keep] = cid;
                    keep += 1;
                    continue;
                }
                let mut found_replacement = false;
                let clen = self.clauses[cid].len();
                for k in 2..clen {
                    if self.lit_val(self.clauses[cid][k]) >= 0 {
                        self.clauses[cid].swap(1, k);
                        let new_w = (self.clauses[cid][1] ^ 1) as usize;
                        self.watches[new_w].push(cid);
                        found_replacement = true;
                        break;
                    }
                }
                if found_replacement {
                    continue;
                }
                ws[keep] = cid;
                keep += 1;
                if self.lit_val(first) < 0 {
                    conflict = Some(cid);
                    // Copy remaining watches untouched.
                    while i < ws.len() {
                        ws[keep] = ws[i];
                        keep += 1;
                        i += 1;
                    }
                    break;
                } else {
                    self.enqueue(first, Some(cid));
                }
            }
            ws.truncate(keep);
            self.watches[p as usize] = ws;
            if conflict.is_some() {
                return conflict;
            }
        }
        None
    }

    fn bump(&mut self, v: usize) {
        self.activity[v] += self.var_inc;
        if self.activity[v] > 1e100 {
            for a in &mut self.activity {
                *a *= 1e-100;
            }
            self.var_inc *= 1e-100;
        }
    }

    fn analyze(&mut self, confl: usize) -> (Vec<u32>, usize) {
        let cur_lvl = self.trail_lim.len();
        let mut learnt: Vec<u32> = vec![0];
        let mut path_c = 0usize;
        let mut p: Option<u32> = None;
        let mut index = self.trail.len();
        let mut cur_cid = confl;
        let mut to_clear: Vec<usize> = Vec::new();

        loop {
            let start = if p.is_some() { 1 } else { 0 };
            let clen = self.clauses[cur_cid].len();
            for j in start..clen {
                let q = self.clauses[cur_cid][j];
                let v = (q >> 1) as usize;
                let lvl = self.level[v];
                if !self.seen[v] && lvl > 0 {
                    self.seen[v] = true;
                    to_clear.push(v);
                    self.bump(v);
                    if lvl == cur_lvl {
                        path_c += 1;
                    } else {
                        learnt.push(q);
                    }
                }
            }
            loop {
                index -= 1;
                let cand = self.trail[index];
                if self.seen[(cand >> 1) as usize] {
                    p = Some(cand);
                    break;
                }
            }
            let pv = (p.unwrap() >> 1) as usize;
            self.seen[pv] = false;
            path_c -= 1;
            if path_c == 0 {
                break;
            }
            cur_cid = self.reason[pv].expect("non-decision literal on trail has a reason");
        }
        learnt[0] = p.unwrap() ^ 1;
        for v in to_clear {
            self.seen[v] = false;
        }
        let bt_level = if learnt.len() == 1 {
            0
        } else {
            let mut max_i = 1;
            let mut max_l = self.level[(learnt[1] >> 1) as usize];
            for i in 2..learnt.len() {
                let l = self.level[(learnt[i] >> 1) as usize];
                if l > max_l {
                    max_l = l;
                    max_i = i;
                }
            }
            learnt.swap(1, max_i);
            max_l
        };
        self.var_inc *= 1.0 / 0.95;
        (learnt, bt_level)
    }

    fn backtrack(&mut self, lvl: usize) {
        if self.trail_lim.len() <= lvl {
            return;
        }
        let stop = self.trail_lim[lvl];
        while self.trail.len() > stop {
            let lit = self.trail.pop().unwrap();
            let v = (lit >> 1) as usize;
            self.assigns[v] = 0;
            self.reason[v] = None;
        }
        self.qhead = stop;
        self.trail_lim.truncate(lvl);
    }

    fn pick_branch(&self) -> Option<u32> {
        let mut best: Option<(usize, f64)> = None;
        for v in 0..self.n {
            if self.assigns[v] == 0 {
                let act = self.activity[v];
                if best.map_or(true, |(_, ba)| act > ba) {
                    best = Some((v, act));
                }
            }
        }
        // Prefer negative polarity (matches implication DAGs).
        best.map(|(v, _)| ((v as u32) << 1) | 1)
    }

    fn solve(&mut self) -> bool {
        if !self.ok {
            return false;
        }
        loop {
            if let Some(confl) = self.propagate() {
                if self.trail_lim.is_empty() {
                    return false;
                }
                let (learnt, bt_lvl) = self.analyze(confl);
                self.backtrack(bt_lvl);
                if learnt.len() == 1 {
                    self.enqueue(learnt[0], None);
                } else {
                    let cid = self.clauses.len();
                    let w0 = (learnt[0] ^ 1) as usize;
                    let w1 = (learnt[1] ^ 1) as usize;
                    let first = learnt[0];
                    self.clauses.push(learnt);
                    self.watches[w0].push(cid);
                    self.watches[w1].push(cid);
                    self.enqueue(first, Some(cid));
                }
            } else {
                let Some(lit) = self.pick_branch() else {
                    return true;
                };
                self.trail_lim.push(self.trail.len());
                self.enqueue(lit, None);
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn brute_count(nvars: usize, clauses: &[Vec<i32>], project: Option<&[i32]>) -> u128 {
        let mut seen = std::collections::HashSet::new();
        for mask in 0u64..(1u64 << nvars) {
            let sat = clauses.iter().all(|c| {
                c.iter().any(|&l| {
                    let bit = (mask >> (l.unsigned_abs() - 1)) & 1 == 1;
                    if l > 0 { bit } else { !bit }
                })
            });
            if sat {
                let proj_mask = match project {
                    None => mask,
                    Some(ps) => {
                        let mut m = 0u64;
                        for (i, &v) in ps.iter().enumerate() {
                            if (mask >> (v as u32 - 1)) & 1 == 1 {
                                m |= 1u64 << i;
                            }
                        }
                        m
                    }
                };
                seen.insert(proj_mask);
            }
        }
        seen.len() as u128
    }

    #[test]
    fn small_exact_and_projected() {
        let (n, _) = count_models(3, &[vec![1, 2], vec![-1, 3]], None).unwrap();
        assert_eq!(n.to_u128(), Some(4));

        let (n, _) = count_models(2, &[vec![1], vec![-1]], None).unwrap();
        assert_eq!(n.to_u128(), Some(0));

        let (n, _) = count_models(5, &[], None).unwrap();
        assert_eq!(n.to_u128(), Some(32));

        let (n, _) = count_models(3, &[vec![1, 2]], Some(&[1])).unwrap();
        assert_eq!(n.to_u128(), Some(2));
    }

    #[test]
    fn biguint_large_powers() {
        let (n, _) = count_models(300, &[], None).unwrap();
        let bytes = n.to_le_bytes();
        // 2^300 has byte 37 = 1 << 4 = 16, length 38.
        assert_eq!(bytes.len(), 38);
        assert_eq!(bytes[37], 16);
        assert!(bytes[..37].iter().all(|&b| b == 0));
    }

    #[test]
    fn random_against_brute_force() {
        let mut seed = 0x1234_5678_9abc_def0u64;
        let mut next_u64 = || {
            seed ^= seed << 13;
            seed ^= seed >> 7;
            seed ^= seed << 17;
            seed
        };
        for round in 0..2000 {
            let nvars = 4 + (next_u64() % 6) as usize; // 4..=9
            let nclauses = (next_u64() % 18) as usize;
            // Mostly implications in half of the cases: they have autarkies of several variables.
            let implications = round % 2 == 1;
            let mut clauses = Vec::new();
            for _ in 0..nclauses {
                let len = if implications { 2 } else { 1 } + (next_u64() % 3) as usize;
                let mut c = Vec::new();
                for _ in 0..len {
                    let v = 1 + (next_u64() % nvars as u64) as i32;
                    let positive = if implications { c.is_empty() } else { next_u64() & 1 == 0 };
                    c.push(if positive { v } else { -v });
                }
                clauses.push(c);
            }
            let (got_full, _) = count_models(nvars, &clauses, None).unwrap();
            assert_eq!(got_full.to_u128(), Some(brute_count(nvars, &clauses, None)));

            let k = 1 + (next_u64() % nvars as u64) as usize;
            let mut proj: Vec<i32> = (1..=nvars as i32).collect();
            for i in 0..k {
                let j = i + (next_u64() as usize % (nvars - i));
                proj.swap(i, j);
            }
            proj.truncate(k);
            let (got_proj, _) = count_models(nvars, &clauses, Some(&proj)).unwrap();
            assert_eq!(
                got_proj.to_u128(),
                Some(brute_count(nvars, &clauses, Some(&proj))),
                "mismatch for nvars={nvars}, clauses={clauses:?}, proj={proj:?}"
            );
        }
    }
}
