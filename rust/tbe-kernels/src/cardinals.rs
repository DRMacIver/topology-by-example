//! The order calculus of the cardinal functions: an incremental transitive closure with proof
//! trails, closed under the calculus's rules.
//!
//! This is the kernel of `cardinals.deduce`: the Python class `Order` and the fixed point of
//! `_close` in `src/topology_by_example/cardinals.py` are the reference implementation, and this
//! module reproduces them exactly — which pairs are related, strictly or weakly, by which trail
//! (the same items in the same order), in which order the pairs were first related, and the value
//! read off for each function. In particular the closure is updated in place in the same order as
//! the Python loop, which reads paths that earlier steps of the same update have just replaced.
//!
//! Everything is numbered by the caller. A symbol is an index; the constants are the first
//! `n_constants` symbols, in display order. A trail is three lists of strings (leaf properties,
//! named results, axioms), each without repeats.

use rustc_hash::FxHashMap;

/// A trail as the caller gives it: facts, results, axioms.
pub type TrailIn = (Vec<String>, Vec<String>, Vec<String>);
/// An edge `a ≤ b` (or `a < b`) with its trail.
pub type EdgeIn = (u16, u16, TrailIn, bool);
/// A rule `left ≤ right` that needs the listed paths; its own trail comes first.
pub type TodoIn = (u16, u16, TrailIn, Vec<(u16, u16)>);
/// A bound of a value: the constant, whether it is strict, the trail's index.
pub type BoundOut = (u16, bool, u32);

/// The symbols and results the fixed point names (`cardinals._close`).
#[derive(Clone, Debug)]
pub struct Special {
    pub zero: u16,
    pub aleph0: u16,
    pub c: u16,
    pub size: u16,
    pub card: u16,
    pub uniform_character: u16,
    pub uniform_weight: u16,
    /// `POWERS`: (κ, 2^κ)
    pub powers: Vec<(u16, u16)>,
    /// `SUCCESSORS`: (κ, κ⁺)
    pub successors: Vec<(u16, u16)>,
    /// consecutive small sizes between which a strict bound on the size moves one step
    pub small_steps: Vec<(u16, u16)>,
    /// the results cited by the infinite floor, the monotonicity of powers and the two
    /// successor steps
    pub card_result: String,
    pub power_result: String,
    pub succ_le_result: String,
    pub lt_succ_result: String,
}

#[derive(Clone, Debug, Default, PartialEq, Eq, Hash)]
struct Trail {
    parts: [Vec<u32>; 3],
}

impl Trail {
    fn is_empty(&self) -> bool {
        self.parts.iter().all(Vec::is_empty)
    }
}

/// The concatenation without repeats, keeping first occurrences (`dict.fromkeys(a + b)`).
fn union(a: &[u32], b: &[u32]) -> Vec<u32> {
    let mut out: Vec<u32> = Vec::with_capacity(a.len() + b.len());
    for &x in a.iter().chain(b) {
        if !out.contains(&x) {
            out.push(x);
        }
    }
    out
}

#[derive(Clone, Debug, Default)]
struct Strings {
    list: Vec<String>,
    index: FxHashMap<String, u32>,
}

impl Strings {
    fn intern(&mut self, s: &str) -> u32 {
        if let Some(&i) = self.index.get(s) {
            return i;
        }
        let i = self.list.len() as u32;
        self.list.push(s.to_string());
        self.index.insert(s.to_string(), i);
        i
    }
}

/// Details of a strict cycle (`Order.add` raises `ValueError`) so the Python binding can raise
/// the exact reference error message without re-running `deduce_reference`.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct InconsistentError {
    pub a: u16,
    pub b: u16,
    pub proof: [Vec<String>; 3],
    pub rev_strict: bool,
    pub rev_trail: [Vec<String>; 3],
}

/// The two ways a closure can fail.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Failure {
    /// a strict cycle (`Order.add` raises)
    Inconsistent(Box<InconsistentError>),
    /// a path the fixed point reads unconditionally is absent, or a symbol is out of range
    Missing,
}

/// `Order`: cell `a * n + b` is 0 where no path is known, else `1 + (trail << 1 | strict)`.
#[derive(Clone, Debug)]
struct Graph {
    n: usize,
    cells: Vec<u32>,
    before: Vec<Vec<u16>>,
    after: Vec<Vec<u16>>,
    /// the pairs in the order they were first related
    order: Vec<(u16, u16)>,
    /// trail 0 is the empty trail
    trails: Vec<Trail>,
    strings: Strings,
    n_strict: usize,
}

impl Graph {
    fn new(n: usize) -> Self {
        let mut cells = vec![0; n * n];
        for k in 0..n {
            cells[k * n + k] = 1;
        }
        Graph {
            n,
            cells,
            before: (0..n as u16).map(|k| vec![k]).collect(),
            after: (0..n as u16).map(|k| vec![k]).collect(),
            order: (0..n as u16).map(|k| (k, k)).collect(),
            trails: vec![Trail::default()],
            strings: Strings::default(),
            n_strict: 0,
        }
    }

    fn get(&self, a: u16, b: u16) -> Option<(bool, u32)> {
        match self.cells[a as usize * self.n + b as usize] {
            0 => None,
            v => Some(((v - 1) & 1 == 1, (v - 1) >> 1)),
        }
    }

    fn has(&self, a: u16, b: u16) -> bool {
        self.cells[a as usize * self.n + b as usize] != 0
    }

    /// The trail of a strict path from `a` to `b`, if there is one.
    fn strict(&self, a: u16, b: u16) -> Option<u32> {
        match self.get(a, b) {
            Some((true, t)) => Some(t),
            _ => None,
        }
    }

    fn trail(&mut self, t: &TrailIn) -> u32 {
        let mut part = |items: &Vec<String>| -> Vec<u32> {
            items.iter().map(|s| self.strings.intern(s)).collect()
        };
        let trail = Trail { parts: [part(&t.0), part(&t.1), part(&t.2)] };
        self.push(trail)
    }

    fn result(&mut self, name: &str) -> u32 {
        let id = self.strings.intern(name);
        self.push(Trail { parts: [vec![], vec![id], vec![]] })
    }

    fn push(&mut self, trail: Trail) -> u32 {
        if trail.is_empty() {
            return 0;
        }
        self.trails.push(trail);
        (self.trails.len() - 1) as u32
    }

    /// `Trail.__add__`: a sum with an empty side is the other side, unchanged.
    fn sum(&mut self, a: u32, b: u32) -> u32 {
        if self.trails[b as usize].is_empty() {
            return a;
        }
        if self.trails[a as usize].is_empty() {
            return b;
        }
        let (x, y) = (&self.trails[a as usize], &self.trails[b as usize]);
        let trail = Trail {
            parts: [
                union(&x.parts[0], &y.parts[0]),
                union(&x.parts[1], &y.parts[1]),
                union(&x.parts[2], &y.parts[2]),
            ],
        };
        self.trails.push(trail);
        (self.trails.len() - 1) as u32
    }

    fn extract_trail(&self, t: u32) -> [Vec<String>; 3] {
        let tr = &self.trails[t as usize];
        [
            tr.parts[0].iter().map(|&i| self.strings.list[i as usize].clone()).collect(),
            tr.parts[1].iter().map(|&i| self.strings.list[i as usize].clone()).collect(),
            tr.parts[2].iter().map(|&i| self.strings.list[i as usize].clone()).collect(),
        ]
    }

    /// `Order.add`.
    fn add(&mut self, a: u16, b: u16, proof: u32, strict: bool) -> Result<(), Failure> {
        if let Some((old, _)) = self.get(a, b) {
            if old || !strict {
                return Ok(());
            }
        }
        if let Some((back, rev_trail)) = self.get(b, a) {
            if strict || back {
                return Err(Failure::Inconsistent(Box::new(InconsistentError {
                    a,
                    b,
                    proof: self.extract_trail(proof),
                    rev_strict: back,
                    rev_trail: self.extract_trail(rev_trail),
                })));
            }
        }
        let n = self.n;
        let sources = self.before[a as usize].clone();
        for x in sources {
            let (sx, px) = self.get(x, a).ok_or(Failure::Missing)?;
            let base = strict || sx;
            // (the list of targets is read as it stands at each step, as in the reference)
            let mut i = 0;
            while i < self.after[b as usize].len() {
                let y = self.after[b as usize][i];
                i += 1;
                let (sy, py) = self.get(b, y).ok_or(Failure::Missing)?;
                let stronger = base || sy;
                match self.get(x, y) {
                    None => {
                        self.before[y as usize].push(x);
                        self.after[x as usize].push(y);
                        self.order.push((x, y));
                        self.n_strict += stronger as usize;
                    }
                    Some((old, _)) => {
                        if old || !stronger {
                            continue;
                        }
                        self.n_strict += 1;
                    }
                }
                let left = self.sum(px, proof);
                let trail = self.sum(left, py);
                self.cells[x as usize * n + y as usize] = 1 + (trail << 1 | stronger as u32);
            }
        }
        Ok(())
    }

    fn state(&self) -> (usize, usize) {
        (self.order.len(), self.n_strict)
    }

    /// `Order.compare`: 0 `?`, 1 `<`, 2 `≤`, 3 `>`, 4 `≥`, 5 `=`.
    fn compare(&self, a: u16, b: u16) -> u8 {
        match (self.get(a, b), self.get(b, a)) {
            (Some(_), Some(_)) => 5,
            (Some((s, _)), None) => 2 - s as u8,
            (None, Some((s, _))) => 4 - s as u8,
            (None, None) => 0,
        }
    }

    /// `Order.value`.
    fn value(&self, key: u16, n_constants: u16, floor: u16) -> (Option<BoundOut>, Option<BoundOut>) {
        for k in 0..n_constants {
            if let (Some((s1, t1)), Some((s2, t2))) = (self.get(k, key), self.get(key, k)) {
                return (Some((k, s1, t1)), Some((k, s2, t2)));
            }
        }
        let best = |lower: bool| -> Option<BoundOut> {
            let path = |k: u16| if lower { self.get(k, key) } else { self.get(key, k) };
            let available: Vec<(u16, bool, u32)> = (0..n_constants)
                .filter_map(|k| path(k).map(|(s, t)| (k, s, t)))
                .collect();
            for &(k, sk, tk) in &available {
                let beaten = available.iter().any(|&(j, sj, _)| {
                    let rel = self.compare(k, j);
                    let towards = if lower { rel == 1 || rel == 2 } else { rel == 3 || rel == 4 };
                    towards && (!sk || sj || rel == 1 || rel == 3)
                });
                if !beaten {
                    return Some((k, sk, tk));
                }
            }
            None
        };
        let mut lo = best(true);
        let hi = best(false);
        if let Some((term, false, _)) = lo {
            if term == floor {
                lo = None; // the defining floor alone tells us nothing
            }
        }
        (lo, hi)
    }
}

/// The calculus with the order every hypothesis context starts from (`cardinals._base_order`).
#[derive(Clone, Debug)]
pub struct Calculus {
    n_constants: u16,
    special: Special,
    base: Graph,
    /// the trails of the four results of `Special`, in the base graph
    results: [u32; 4],
}

impl Calculus {
    pub fn new(
        n_symbols: usize,
        n_constants: usize,
        base_edges: &[EdgeIn],
        special: Special,
    ) -> Result<Self, String> {
        if n_symbols == 0 || n_symbols > u16::MAX as usize || n_constants > n_symbols {
            return Err("the number of symbols is out of range".into());
        }
        let ok = |k: u16| (k as usize) < n_symbols;
        let pairs = special.powers.iter().chain(&special.successors).chain(&special.small_steps);
        let named = [
            special.zero,
            special.aleph0,
            special.c,
            special.size,
            special.card,
            special.uniform_character,
            special.uniform_weight,
        ];
        if !named.iter().all(|&k| ok(k))
            || !pairs.into_iter().all(|&(a, b)| ok(a) && ok(b))
            || !base_edges.iter().all(|e| ok(e.0) && ok(e.1))
        {
            return Err("a symbol is out of range".into());
        }
        let mut base = Graph::new(n_symbols);
        for (a, b, trail, strict) in base_edges {
            let t = base.trail(trail);
            base.add(*a, *b, t, *strict)
                .map_err(|_| "the base order is inconsistent".to_string())?;
        }
        let results = [
            base.result(&special.card_result),
            base.result(&special.power_result),
            base.result(&special.succ_le_result),
            base.result(&special.lt_succ_result),
        ];
        Ok(Calculus { n_constants: n_constants as u16, special, base, results })
    }

    pub fn n_symbols(&self) -> usize {
        self.base.n
    }

    /// `cardinals.deduce` after its premises are turned into edges: add `edges` in order, close
    /// under the rules, and read off the value of each of `keys`.
    pub fn close(
        &self,
        edges: &[EdgeIn],
        unequal: &[(u16, u16, TrailIn)],
        todo: &[TodoIn],
        keys: &[u16],
    ) -> Result<Closure, Failure> {
        let n = self.base.n;
        let ok = |k: u16| (k as usize) < n;
        if !edges.iter().all(|e| ok(e.0) && ok(e.1))
            || !unequal.iter().all(|e| ok(e.0) && ok(e.1))
            || !todo.iter().all(|e| ok(e.0) && ok(e.1) && e.3.iter().all(|&(a, b)| ok(a) && ok(b)))
            || !keys.iter().all(|&k| ok(k))
        {
            return Err(Failure::Missing);
        }
        let mut g = self.base.clone();
        let sp = &self.special;
        let [card_result, power_result, succ_le, lt_succ] = self.results;
        for (a, b, trail, strict) in edges {
            let t = g.trail(trail);
            g.add(*a, *b, t, *strict)?;
        }
        let unequal: Vec<(u16, u16, u32)> =
            unequal.iter().map(|(a, b, t)| (*a, *b, g.trail(t))).collect();
        let todo: Vec<(u16, u16, u32, &[(u16, u16)])> =
            todo.iter().map(|(a, b, t, needs)| (*a, *b, g.trail(t), needs.as_slice())).collect();
        loop {
            let state = g.state();
            for &(a, b, proof) in &unequal {
                if let Some((_, t)) = g.get(a, b) {
                    let p = g.sum(proof, t);
                    g.add(a, b, p, true)?;
                } else if let Some((_, t)) = g.get(b, a) {
                    let p = g.sum(proof, t);
                    g.add(b, a, p, true)?;
                }
            }
            let (infinite, t) = g.get(sp.aleph0, sp.card).ok_or(Failure::Missing)?;
            if infinite {
                let p = g.sum(t, card_result);
                g.add(sp.card, sp.size, p, false)?;
            }
            for &(a, p) in &sp.powers {
                for &(b, q) in &sp.powers {
                    if let Some((_, t)) = g.get(a, b) {
                        if !g.has(p, q) {
                            let proof = g.sum(t, power_result);
                            g.add(p, q, proof, false)?;
                        }
                    }
                }
            }
            for k in 0..n as u16 {
                if !g.has(sp.uniform_weight, k) {
                    if let (Some((_, t1)), Some((_, t2))) = (g.get(sp.c, k), g.get(sp.uniform_character, k)) {
                        let p = g.sum(t1, t2);
                        g.add(sp.uniform_weight, k, p, false)?;
                    }
                }
                if !g.has(sp.card, k) {
                    if let (Some((_, t1)), Some((_, t2))) = (g.get(sp.aleph0, k), g.get(sp.size, k)) {
                        let p = g.sum(t1, t2);
                        let p = g.sum(p, card_result);
                        g.add(sp.card, k, p, false)?;
                    }
                }
                for &(a, b) in &sp.successors {
                    if !g.has(b, k) {
                        if let Some(t) = g.strict(a, k) {
                            let p = g.sum(t, succ_le);
                            g.add(b, k, p, false)?;
                        }
                    }
                    if !g.has(k, a) {
                        if let Some(t) = g.strict(k, b) {
                            let p = g.sum(t, lt_succ);
                            g.add(k, a, p, false)?;
                        }
                    }
                }
            }
            for &(a, b) in &sp.small_steps {
                if let Some(t) = g.strict(a, sp.size) {
                    g.add(b, sp.size, t, false)?;
                }
                if let Some(t) = g.strict(sp.size, b) {
                    g.add(sp.size, a, t, false)?;
                }
            }
            for &(left, right, proof, needs) in &todo {
                if !g.has(left, right) && needs.iter().all(|&(a, b)| g.has(a, b)) {
                    let mut p = proof;
                    for &(a, b) in needs {
                        let (_, t) = g.get(a, b).ok_or(Failure::Missing)?;
                        p = g.sum(p, t);
                    }
                    g.add(left, right, p, false)?;
                }
            }
            if state == g.state() {
                break;
            }
        }
        let values: Vec<(Option<BoundOut>, Option<BoundOut>)> = keys
            .iter()
            .map(|&k| g.value(k, self.n_constants, if k == sp.size { sp.zero } else { sp.aleph0 }))
            .collect();
        Ok(Closure::pack(g, values))
    }
}

/// A closed order: only the trails still in use are kept, each once.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Closure {
    pub n: usize,
    /// as in the graph: 0, or `1 + (trail << 1 | strict)`
    pub cells: Vec<u32>,
    pub before: Vec<Vec<u16>>,
    pub after: Vec<Vec<u16>>,
    pub order: Vec<(u16, u16)>,
    /// part `p` of trail `t` is `items[trail_start[3 * t + p]..trail_start[3 * t + p + 1]]`
    pub trail_start: Vec<u32>,
    pub items: Vec<u32>,
    pub strings: Vec<String>,
    /// per requested key: the lower and the upper bound
    pub values: Vec<(Option<BoundOut>, Option<BoundOut>)>,
}

impl Closure {
    fn pack(g: Graph, values: Vec<(Option<BoundOut>, Option<BoundOut>)>) -> Self {
        let mut ids: FxHashMap<&Trail, u32> = FxHashMap::default();
        let mut trail_start = vec![0u32];
        let mut items: Vec<u32> = Vec::new();
        let mut strings: Vec<String> = Vec::new();
        let mut string_ids: FxHashMap<u32, u32> = FxHashMap::default();
        let mut seen: Vec<u32> = vec![u32::MAX; g.trails.len()];
        let mut keep = |t: u32| -> u32 {
            if seen[t as usize] != u32::MAX {
                return seen[t as usize];
            }
            let trail = &g.trails[t as usize];
            let next = ids.len() as u32;
            let id = *ids.entry(trail).or_insert_with(|| {
                for part in &trail.parts {
                    for &s in part {
                        let fresh = strings.len() as u32;
                        let id = *string_ids.entry(s).or_insert_with(|| {
                            strings.push(g.strings.list[s as usize].clone());
                            fresh
                        });
                        items.push(id);
                    }
                    trail_start.push(items.len() as u32);
                }
                next
            });
            seen[t as usize] = id;
            id
        };
        let cells: Vec<u32> = g
            .cells
            .iter()
            .map(|&v| if v == 0 { 0 } else { 1 + (keep((v - 1) >> 1) << 1 | (v - 1) & 1) })
            .collect();
        let values = values
            .into_iter()
            .map(|(lo, hi)| (lo.map(|(k, s, t)| (k, s, keep(t))), hi.map(|(k, s, t)| (k, s, keep(t)))))
            .collect();
        // (thousands of closures are kept: no room to grow)
        let Graph { n, mut before, mut after, mut order, .. } = g;
        before.iter_mut().chain(&mut after).for_each(Vec::shrink_to_fit);
        order.shrink_to_fit();
        trail_start.shrink_to_fit();
        items.shrink_to_fit();
        strings.shrink_to_fit();
        Closure {
            n,
            cells,
            before,
            after,
            order,
            trail_start,
            items,
            strings,
            values,
        }
    }

    /// Whether the parts describe a closure (for one restored from a pickle).
    pub fn valid(&self) -> bool {
        let n = self.n;
        let n_trails = (self.trail_start.len().saturating_sub(1)) / 3;
        let ok = |k: u16| (k as usize) < n;
        let trail_ok = |t: u32| (t as usize) < n_trails;
        self.cells.len() == n * n
            && self.before.len() == n
            && self.after.len() == n
            && self.trail_start.len() % 3 == 1
            && self.trail_start.first() == Some(&0)
            && self.trail_start.windows(2).all(|w| w[0] <= w[1])
            && self.trail_start.last().is_some_and(|&e| e as usize == self.items.len())
            && self.items.iter().all(|&s| (s as usize) < self.strings.len())
            && self.cells.iter().all(|&v| v == 0 || trail_ok((v - 1) >> 1))
            && self.before.iter().chain(&self.after).all(|l| l.iter().all(|&k| ok(k)))
            && self.order.iter().all(|&(a, b)| ok(a) && ok(b))
            && self.values.iter().all(|(lo, hi)| {
                [lo, hi].iter().all(|b| b.is_none_or(|(k, _, t)| ok(k) && trail_ok(t)))
            })
    }

    pub fn get(&self, a: u16, b: u16) -> Option<(bool, u32)> {
        match self.cells[a as usize * self.n + b as usize] {
            0 => None,
            v => Some(((v - 1) & 1 == 1, (v - 1) >> 1)),
        }
    }

    /// Part `p` (0 facts, 1 results, 2 axioms) of trail `t`.
    pub fn part(&self, t: u32, p: usize) -> impl ExactSizeIterator<Item = &str> {
        let i = 3 * t as usize + p;
        self.items[self.trail_start[i] as usize..self.trail_start[i + 1] as usize]
            .iter()
            .map(|&s| self.strings[s as usize].as_str())
    }

    /// Row-major `Order.compare` of every pair: 0 `?`, 1 `<`, 2 `≤`, 3 `>`, 4 `≥`, 5 `=`.
    pub fn codes(&self) -> Vec<u8> {
        let n = self.n as u16;
        let mut out = Vec::with_capacity(self.n * self.n);
        for a in 0..n {
            for b in 0..n {
                out.push(match (self.get(a, b), self.get(b, a)) {
                    (Some(_), Some(_)) => 5,
                    (Some((s, _)), None) => 2 - s as u8,
                    (None, Some((s, _))) => 4 - s as u8,
                    (None, None) => 0,
                });
            }
        }
        out
    }

    /// Best constant indices `(lo, hi)` bounding `key` (`NativeOrder.value`), computed directly
    /// from the packed cells in O(K^2) with zero Python loops.
    pub fn value_const_pair(&self, key: u16, n_constants: u16, floor: u16) -> (Option<u16>, Option<u16>) {
        for k in 0..n_constants {
            if self.get(k, key).is_some() && self.get(key, k).is_some() {
                return (Some(k), Some(k));
            }
        }
        let cmp = |a: u16, b: u16| -> u8 {
            match (self.get(a, b), self.get(b, a)) {
                (Some(_), Some(_)) => 5,
                (Some((s, _)), None) => 2 - s as u8,
                (None, Some((s, _))) => 4 - s as u8,
                (None, None) => 0,
            }
        };
        let mut avail_lo: Vec<(u16, bool)> = Vec::new();
        for k in 0..n_constants {
            if let Some((sk, _)) = self.get(k, key) {
                avail_lo.push((k, sk));
            }
        }
        let mut lo: Option<(u16, bool)> = None;
        for &(k, sk) in &avail_lo {
            let dominated = avail_lo.iter().any(|&(j, sj)| {
                let rel = cmp(k, j);
                (rel == 1 || rel == 2) && (!sk || sj || rel == 1)
            });
            if !dominated {
                lo = Some((k, sk));
                break;
            }
        }
        if let Some((term, false)) = lo {
            if term == floor {
                lo = None;
            }
        }
        let mut avail_hi: Vec<(u16, bool)> = Vec::new();
        for k in 0..n_constants {
            if let Some((sk, _)) = self.get(key, k) {
                avail_hi.push((k, sk));
            }
        }
        let mut hi: Option<u16> = None;
        for &(k, sk) in &avail_hi {
            let dominated = avail_hi.iter().any(|&(j, sj)| {
                let rel = cmp(j, k);
                (rel == 1 || rel == 2) && (!sk || sj || rel == 1)
            });
            if !dominated {
                hi = Some(k);
                break;
            }
        }
        (lo.map(|(k, _)| k), hi)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn t(results: &[&str]) -> TrailIn {
        (vec![], results.iter().map(|s| s.to_string()).collect(), vec![])
    }

    /// Symbols: 0 zero, 1 one, 2 aleph0, 3 aleph1, 4 c, 5 power, 6 uc, 7 uw, 8 size, 9 weight,
    /// 10 card.
    fn calculus() -> Calculus {
        let special = Special {
            zero: 0,
            aleph0: 2,
            c: 4,
            size: 8,
            card: 10,
            uniform_character: 6,
            uniform_weight: 7,
            powers: vec![(2, 4), (4, 5)],
            successors: vec![(2, 3)],
            small_steps: vec![(0, 1)],
            card_result: "card".into(),
            power_result: "power".into(),
            succ_le_result: "succ_le".into(),
            lt_succ_result: "lt_succ".into(),
        };
        let base = vec![
            (0, 1, t(&[]), true),
            (1, 2, t(&[]), true),
            (2, 3, t(&[]), true),
            (2, 4, t(&[]), true),
            (4, 5, t(&[]), true),
            (3, 4, t(&[]), false),
            (4, 7, t(&[]), false),
            (6, 7, t(&[]), false),
        ];
        Calculus::new(11, 8, &base, special).unwrap()
    }

    fn floor() -> Vec<EdgeIn> {
        vec![(0, 8, t(&[]), false), (2, 10, t(&["floor.card"]), false), (2, 9, t(&["floor.w"]), false),
             (8, 10, t(&["mk_le_card"]), false)]
    }

    #[test]
    fn strict_beats_weak_and_trails_compose() {
        let c = calculus();
        let mut edges = floor();
        edges.push((9, 2, t(&["w.countable"]), false));
        edges.push((2, 8, t(&["infinite"]), false));
        let out = c.close(&edges, &[], &[], &[8, 9]).unwrap();
        // weight = aleph0 exactly, from the two weak paths
        let (lo, hi) = out.values[1];
        let (lo, hi) = (lo.unwrap(), hi.unwrap());
        assert_eq!((lo.0, lo.1, hi.0, hi.1), (2, false, 2, false));
        assert_eq!(out.part(lo.2, 1).collect::<Vec<_>>(), ["floor.w"]);
        assert_eq!(out.part(hi.2, 1).collect::<Vec<_>>(), ["w.countable"]);
        // size has the lower bound aleph0 only, which the floor rule does not hide (not zero)
        let (lo, hi) = out.values[0];
        assert_eq!(lo.map(|b| (b.0, b.1)), Some((2, false)));
        assert_eq!(hi, None);
        // aleph0 ≤ size and size ≤ size give card ≤ size
        let (strict, trail) = out.get(10, 8).unwrap();
        assert!(!strict);
        assert_eq!(out.part(trail, 1).collect::<Vec<_>>(), ["infinite", "card"]);
        assert_eq!(out.codes()[8 * 11 + 10], 5);
        assert!(out.valid());
    }

    #[test]
    fn successor_and_unequal_steps() {
        let c = calculus();
        let mut edges = floor();
        // weight ≠ aleph0 with aleph0 ≤ weight gives aleph0 < weight, hence aleph1 ≤ weight
        let unequal = vec![(9u16, 2u16, (vec!["~second-countable".to_string()], vec![], vec![]))];
        edges.push((9, 4, t(&["w.le.c"]), false));
        let out = c.close(&edges, &unequal, &[], &[9]).unwrap();
        let (strict, trail) = out.get(2, 9).unwrap();
        assert!(strict);
        assert_eq!(out.part(trail, 0).collect::<Vec<_>>(), ["~second-countable"]);
        assert_eq!(out.part(trail, 1).collect::<Vec<_>>(), ["floor.w"]);
        let (strict, trail) = out.get(3, 9).unwrap();
        assert!(!strict);
        assert_eq!(out.part(trail, 1).collect::<Vec<_>>(), ["floor.w", "succ_le"]);
        let (lo, hi) = out.values[0];
        assert_eq!((lo.unwrap().0, hi.unwrap().0), (3, 4));
        assert_eq!(*out.order.last().unwrap(), (3, 9));
    }

    #[test]
    fn needs_rules_and_inconsistency() {
        let c = calculus();
        let mut edges = floor();
        edges.push((10, 2, t(&["countable"]), false));
        let todo = vec![(9u16, 4u16, t(&["w.le.c.of.card"]), vec![(10u16, 2u16)])];
        let out = c.close(&edges, &[], &todo, &[9]).unwrap();
        let (_, trail) = out.get(9, 4).unwrap();
        assert_eq!(out.part(trail, 1).collect::<Vec<_>>(), ["w.le.c.of.card", "countable"]);
        edges.push((4, 2, t(&["bad"]), false));
        assert!(matches!(c.close(&edges, &[], &todo, &[9]), Err(Failure::Inconsistent(_))));
        assert_eq!(c.close(&[(0, 99, t(&[]), false)], &[], &[], &[]), Err(Failure::Missing));
    }
}
