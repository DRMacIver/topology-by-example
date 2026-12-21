//! Exact (projected) `#SAT` model counting for propositional CNFs.
//!
//! Replaces the pure-Python sharpSAT procedure in `topology_by_example.modelcount` with an exact
//! arbitrary-precision Rust implementation using:
//!
//! * arbitrary-precision unsigned integers (`BigUint`, base 2^64) so counts like 2^312 never
//!   overflow;
//! * unit propagation to fixed point;
//! * pure-literal elimination on **non-projected** variables (iterated to fixed point), which is
//!   exact for existential projection `∃y. F(x, y)` and collapses irrelevant implication sub-DAGs;
//! * connected-component decomposition with exact canonical component caching;
//! * an embedded 2-watched-literal CDCL SAT solver (with O(n) all-false / all-true fast paths)
//!   for components that contain no projected variables.

use rustc_hash::FxHashMap;

/// Arbitrary-precision non-negative integer in little-endian base 2^64.
#[derive(Debug, Clone, PartialEq, Eq, Default)]
pub struct BigUint {
    limbs: Vec<u64>,
}

impl BigUint {
    #[inline]
    pub fn zero() -> Self {
        Self { limbs: Vec::new() }
    }

    #[inline]
    pub fn one() -> Self {
        Self { limbs: vec![1] }
    }

    #[inline]
    pub fn from_u64(v: u64) -> Self {
        if v == 0 {
            Self::zero()
        } else {
            Self { limbs: vec![v] }
        }
    }

    #[inline]
    pub fn is_zero(&self) -> bool {
        self.limbs.is_empty()
    }

    fn trim(&mut self) {
        while self.limbs.last() == Some(&0) {
            self.limbs.pop();
        }
    }

    pub fn add_assign(&mut self, other: &Self) {
        if other.is_zero() {
            return;
        }
        let n = self.limbs.len().max(other.limbs.len());
        self.limbs.resize(n, 0);
        let mut carry = 0u128;
        for i in 0..n {
            let a = self.limbs[i] as u128;
            let b = *other.limbs.get(i).unwrap_or(&0) as u128;
            let sum = a + b + carry;
            self.limbs[i] = sum as u64;
            carry = sum >> 64;
        }
        if carry != 0 {
            self.limbs.push(carry as u64);
        }
    }

    pub fn mul(&self, other: &Self) -> Self {
        if self.is_zero() || other.is_zero() {
            return Self::zero();
        }
        if self.limbs.len() == 1 && self.limbs[0] == 1 {
            return other.clone();
        }
        if other.limbs.len() == 1 && other.limbs[0] == 1 {
            return self.clone();
        }
        let mut out = vec![0u64; self.limbs.len() + other.limbs.len()];
        for (i, &a) in self.limbs.iter().enumerate() {
            let mut carry = 0u128;
            let a = a as u128;
            for (j, &b) in other.limbs.iter().enumerate() {
                let prod = a * (b as u128) + (out[i + j] as u128) + carry;
                out[i + j] = prod as u64;
                carry = prod >> 64;
            }
            if carry != 0 {
                out[i + other.limbs.len()] = carry as u64;
            }
        }
        let mut res = Self { limbs: out };
        res.trim();
        res
    }

    pub fn shl(&self, bits: usize) -> Self {
        if self.is_zero() || bits == 0 {
            return self.clone();
        }
        let word_shift = bits / 64;
        let bit_shift = bits % 64;
        let mut out = vec![0u64; word_shift + self.limbs.len() + 1];
        if bit_shift == 0 {
            out[word_shift..word_shift + self.limbs.len()].copy_from_slice(&self.limbs);
        } else {
            let mut carry = 0u64;
            for (i, &w) in self.limbs.iter().enumerate() {
                out[word_shift + i] = (w << bit_shift) | carry;
                carry = w >> (64 - bit_shift);
            }
            out[word_shift + self.limbs.len()] = carry;
        }
        let mut res = Self { limbs: out };
        res.trim();
        res
    }

    /// Little-endian byte representation (empty slice for zero), ready for `int.from_bytes`.
    pub fn to_le_bytes(&self) -> Vec<u8> {
        let mut out = Vec::with_capacity(self.limbs.len() * 8);
        for &w in &self.limbs {
            out.extend_from_slice(&w.to_le_bytes());
        }
        while out.last() == Some(&0) {
            out.pop();
        }
        out
    }

    pub fn to_u64(&self) -> Option<u64> {
        match self.limbs.len() {
            0 => Some(0),
            1 => Some(self.limbs[0]),
            _ => None,
        }
    }

    #[cfg(test)]
    pub fn to_u128(&self) -> Option<u128> {
        match self.limbs.len() {
            0 => Some(0),
            1 => Some(self.limbs[0] as u128),
            2 => Some((self.limbs[0] as u128) | ((self.limbs[1] as u128) << 64)),
            _ => None,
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
            if extra_clauses.iter().all(|c| c.len() == 1 && c[0] != 0)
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
        let mut clauses = self.clauses.clone();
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
                clauses.push(buf.clone());
            }
        }
        let mut is_proj = vec![project.is_none(); nvars + 1];
        is_proj[0] = false;
        let mut root_vars: Vec<u32> = (1..=(nvars as u32)).collect();
        if let Some(proj) = project {
            for &v in proj {
                if v <= 0 {
                    return Err(format!("projected variable must be positive, got {v}"));
                }
                let vu = v as usize;
                if vu > nvars {
                    is_proj.resize(vu + 1, false);
                    for nv in (nvars + 1)..=vu {
                        root_vars.push(nv as u32);
                    }
                    nvars = vu;
                }
                is_proj[vu] = true;
            }
        }
        let has_projection = project.is_some();
        let mut state = CounterState {
            is_proj,
            has_projection,
            cache: FxHashMap::default(),
            stats: ModelCountStats::default(),
            assign: vec![0i8; nvars + 1],
            seen: vec![0u8; nvars + 1],
            uf_parent: vec![0u32; nvars + 1],
            uf_mark: vec![0u32; nvars + 1],
            mark_epoch: 0,
            present_mark: vec![0u32; nvars + 1],
            present_epoch: 0,
            occ_total: vec![0u32; nvars + 1],
            occ_bin: vec![0u32; nvars + 1],
        };
        let count = state.count_rec(clauses, &root_vars);
        Ok((count, state.stats))
    }
}

pub fn count_models(
    nvars: usize,
    raw_clauses: &[Vec<i32>],
    project: Option<&[i32]>,
) -> Result<(BigUint, ModelCountStats), String> {
    let base = ClauseBase::new(nvars, raw_clauses)?;
    base.count(Some(nvars), &[], project)
}

struct CounterState {
    is_proj: Vec<bool>,
    has_projection: bool,
    cache: FxHashMap<Vec<u32>, BigUint>,
    stats: ModelCountStats,
    // Reusable scratch buffers (sized max_var + 1)
    assign: Vec<i8>,
    seen: Vec<u8>,
    uf_parent: Vec<u32>,
    uf_mark: Vec<u32>,
    mark_epoch: u32,
    present_mark: Vec<u32>,
    present_epoch: u32,
    occ_total: Vec<u32>,
    occ_bin: Vec<u32>,
}

impl CounterState {
    /// Simplify clauses by unit propagation and (when projected) pure-literal elimination on
    /// non-projected variables. Returns `None` on conflict, or `Some((clauses, assigned_vars))`.
    fn simplify(&mut self, mut clauses: Vec<Vec<u32>>) -> Option<(Vec<Vec<u32>>, Vec<u32>)> {
        let mut assigned_vars: Vec<u32> = Vec::new();
        let mut units: Vec<u32> = Vec::new();
        let mut conflict = false;

        loop {
            // 1. Unit propagation to fixed point
            loop {
                units.clear();
                for c in &clauses {
                    if c.len() == 1 {
                        units.push(c[0]);
                    }
                }
                if units.is_empty() {
                    break;
                }
                for &lit in &units {
                    let v = lit_var(lit);
                    let want = if lit_is_neg(lit) { -1i8 } else { 1i8 };
                    let cur = self.assign[v];
                    if cur == 0 {
                        self.assign[v] = want;
                        assigned_vars.push(v as u32);
                    } else if cur != want {
                        conflict = true;
                        break;
                    }
                }
                if conflict {
                    break;
                }
                let mut next: Vec<Vec<u32>> = Vec::with_capacity(clauses.len());
                for mut c in clauses {
                    let mut sat = false;
                    let mut write = 0;
                    for i in 0..c.len() {
                        let lit = c[i];
                        let a = self.assign[lit_var(lit)];
                        if a == 0 {
                            c[write] = lit;
                            write += 1;
                        } else if (a == -1) == lit_is_neg(lit) {
                            sat = true;
                            break;
                        }
                    }
                    if sat {
                        continue;
                    }
                    if write == 0 {
                        conflict = true;
                        break;
                    }
                    c.truncate(write);
                    next.push(c);
                }
                clauses = next;
                if conflict {
                    break;
                }
            }
            if conflict {
                for &v in &assigned_vars {
                    self.assign[v as usize] = 0;
                }
                return None;
            }
            if !self.has_projection || clauses.is_empty() {
                break;
            }
            // 2. Pure-literal elimination on non-projected variables (exact for existential projection).
            let mut touched: Vec<u32> = Vec::new();
            for c in &clauses {
                for &lit in c {
                    let v = lit_var(lit);
                    if !self.is_proj[v] {
                        let prev = self.seen[v];
                        if prev == 0 {
                            touched.push(v as u32);
                        }
                        self.seen[v] = prev | if lit_is_neg(lit) { 2 } else { 1 };
                    }
                }
            }
            let mut any_pure = false;
            for &v in &touched {
                let s = self.seen[v as usize];
                if s == 1 || s == 2 {
                    any_pure = true;
                    break;
                }
            }
            if !any_pure {
                for &v in &touched {
                    self.seen[v as usize] = 0;
                }
                break;
            }
            clauses.retain(|c| {
                !c.iter().any(|&lit| {
                    let v = lit_var(lit);
                    !self.is_proj[v] && matches!(self.seen[v], 1 | 2)
                })
            });
            for &v in &touched {
                self.seen[v as usize] = 0;
            }
        }

        for &v in &assigned_vars {
            self.assign[v as usize] = 0;
        }
        Some((clauses, assigned_vars))
    }

    fn uf_find(&mut self, mut x: u32) -> u32 {
        while self.uf_parent[x as usize] != x {
            let p = self.uf_parent[x as usize];
            let gp = self.uf_parent[p as usize];
            self.uf_parent[x as usize] = gp;
            x = gp;
        }
        x
    }

    fn count_rec(&mut self, clauses: Vec<Vec<u32>>, scope_vars: &[u32]) -> BigUint {
        let Some((clauses, assigned_vars)) = self.simplify(clauses) else {
            return BigUint::zero();
        };

        // Mark assigned and present variables to count free projected variables in scope_vars.
        self.present_epoch = self.present_epoch.wrapping_add(1);
        if self.present_epoch == 0 {
            self.present_mark.fill(0);
            self.present_epoch = 1;
        }
        let pe = self.present_epoch;
        for &v in &assigned_vars {
            self.present_mark[v as usize] = pe;
        }
        for c in &clauses {
            for &lit in c {
                self.present_mark[lit_var(lit)] = pe;
            }
        }
        let mut free_proj = 0usize;
        for &v in scope_vars {
            let vu = v as usize;
            if self.is_proj[vu] && self.present_mark[vu] != pe {
                free_proj += 1;
            }
        }
        let mut total = BigUint::one().shl(free_proj);
        if clauses.is_empty() {
            return total;
        }

        // Split remaining clauses into connected components via union-find.
        self.mark_epoch = self.mark_epoch.wrapping_add(1);
        if self.mark_epoch == 0 {
            self.uf_mark.fill(0);
            self.mark_epoch = 1;
        }
        let me = self.mark_epoch;
        for c in &clauses {
            let v0 = lit_var(c[0]) as u32;
            if self.uf_mark[v0 as usize] != me {
                self.uf_mark[v0 as usize] = me;
                self.uf_parent[v0 as usize] = v0;
            }
            let r0 = self.uf_find(v0);
            for &lit in &c[1..] {
                let v = lit_var(lit) as u32;
                if self.uf_mark[v as usize] != me {
                    self.uf_mark[v as usize] = me;
                    self.uf_parent[v as usize] = v;
                }
                let rv = self.uf_find(v);
                if rv != r0 {
                    self.uf_parent[rv as usize] = r0;
                }
            }
        }

        let mut comp_map: FxHashMap<u32, usize> = FxHashMap::default();
        let mut comps: Vec<Vec<Vec<u32>>> = Vec::new();
        for c in clauses {
            let r = self.uf_find(lit_var(c[0]) as u32);
            let idx = if let Some(&i) = comp_map.get(&r) {
                i
            } else {
                let i = comps.len();
                comp_map.insert(r, i);
                comps.push(Vec::new());
                i
            };
            comps[idx].push(c);
        }
        if comps.len() > 1 {
            comps.sort_unstable_by_key(|comp| comp.len());
        }

        for comp in comps {
            let n = self.count_component(comp);
            if n.is_zero() {
                return BigUint::zero();
            }
            total = total.mul(&n);
        }
        total
    }

    fn count_component(&mut self, mut comp: Vec<Vec<u32>>) -> BigUint {
        // Canonicalize component for cache key and check whether any projected variable occurs.
        comp.sort_unstable();
        comp.dedup();

        let mut proj_vars: Vec<u32> = Vec::new();
        let mut comp_vars: Vec<u32> = Vec::new();
        self.present_epoch = self.present_epoch.wrapping_add(1);
        if self.present_epoch == 0 {
            self.present_mark.fill(0);
            self.present_epoch = 1;
        }
        let pe = self.present_epoch;

        for c in &comp {
            let is_bin = c.len() == 2;
            for &lit in c {
                let v = lit_var(lit);
                if self.present_mark[v] != pe {
                    self.present_mark[v] = pe;
                    comp_vars.push(v as u32);
                    if self.is_proj[v] {
                        proj_vars.push(v as u32);
                        self.occ_total[v] = 0;
                        self.occ_bin[v] = 0;
                    }
                }
                if self.is_proj[v] {
                    self.occ_total[v] += 1;
                    if is_bin {
                        self.occ_bin[v] += 1;
                    }
                }
            }
        }

        // Fast check: no projected variable left -> SAT check only!
        if proj_vars.is_empty() {
            self.stats.sat_calls += 1;
            // Fast all-false and all-true checks (O(size), avoids SAT solver on implication DAGs).
            if comp.iter().all(|c| c.iter().any(|&l| lit_is_neg(l))) {
                return BigUint::one();
            }
            if comp.iter().all(|c| c.iter().any(|&l| !lit_is_neg(l))) {
                return BigUint::one();
            }
            return if sat_check(&comp, &comp_vars) {
                BigUint::one()
            } else {
                BigUint::zero()
            };
        }

        // Build flat exact cache key (0 separates clauses; valid encoded literals are >= 2).
        let key_len: usize = comp.iter().map(|c| c.len() + 1).sum();
        let mut key = Vec::with_capacity(key_len);
        for c in &comp {
            key.extend_from_slice(c);
            key.push(0);
        }
        if let Some(cached) = self.cache.get(&key) {
            self.stats.cache_hits += 1;
            return cached.clone();
        }
        self.stats.nodes += 1;

        // Pick branching projected variable with highest score (binary clauses weighted, then total).
        let mut best_v = proj_vars[0];
        let mut best_score = (
            self.occ_bin[best_v as usize] * 4 + self.occ_total[best_v as usize],
            std::cmp::Reverse(best_v),
        );
        for &v in &proj_vars[1..] {
            let score = (
                self.occ_bin[v as usize] * 4 + self.occ_total[v as usize],
                std::cmp::Reverse(v),
            );
            if score > best_score {
                best_score = score;
                best_v = v;
            }
        }

        let pos_lit = best_v << 1;
        let neg_lit = pos_lit | 1;

        let mut c_pos = Vec::with_capacity(comp.len() + 1);
        c_pos.extend(comp.iter().cloned());
        c_pos.push(vec![pos_lit]);
        let mut sum = self.count_rec(c_pos, &comp_vars);

        comp.push(vec![neg_lit]);
        let right = self.count_rec(comp, &comp_vars);
        sum.add_assign(&right);

        self.cache.insert(key, sum.clone());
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
        for _ in 0..200 {
            let nvars = 4 + (next_u64() % 6) as usize; // 4..=9
            let nclauses = (next_u64() % 18) as usize;
            let mut clauses = Vec::new();
            for _ in 0..nclauses {
                let len = 1 + (next_u64() % 3) as usize;
                let mut c = Vec::new();
                for _ in 0..len {
                    let v = 1 + (next_u64() % nvars as u64) as i32;
                    let lit = if next_u64() & 1 == 0 { v } else { -v };
                    c.push(lit);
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
