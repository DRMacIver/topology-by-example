//! Certified finite-sum counter (port of `src/topology_by_example/finite_sums.cpp`).
//!
//! A term can supply its 1s if none of its requirements (`1` or `?`) are set to 0.
//! In exact mode (`adaptive = false`), count the outputs certified on all columns.
//! In adaptive mode (`adaptive = true`), count leaves of a decision tree where each path
//! may forget different columns while any two leaves certify opposite signs at their first
//! divergence.

use rustc_hash::{FxHashMap, FxHashSet};
use std::collections::BTreeMap;
use std::hash::{Hash, Hasher};
use std::sync::atomic::{AtomicUsize, Ordering};
use std::sync::{Mutex, RwLock};

pub const WIDTH: usize = 256;
const WORDS: usize = WIDTH / 64;

#[derive(Clone, Copy, Default, PartialEq, Eq, PartialOrd, Ord, Debug)]
struct BitSet {
    words: [u64; WORDS],
}

impl Bits for BitSet {
    const CAPACITY: usize = WIDTH;

    #[inline]
    fn empty(self) -> bool {
        self.words == [0u64; WORDS]
    }

    #[inline]
    fn add(&mut self, i: usize) {
        self.words[i >> 6] |= 1u64 << (i & 63);
    }

    #[inline]
    fn has(self, i: usize) -> bool {
        ((self.words[i >> 6] >> (i & 63)) & 1) != 0
    }

    #[inline]
    fn size(self) -> u32 {
        self.words[0].count_ones()
            + self.words[1].count_ones()
            + self.words[2].count_ones()
            + self.words[3].count_ones()
    }

    #[inline]
    fn each<F: FnMut(usize)>(self, mut visit: F) {
        for i in 0..WORDS {
            let mut w = self.words[i];
            while w != 0 {
                visit((i << 6) + w.trailing_zeros() as usize);
                w &= w - 1;
            }
        }
    }

    #[inline]
    fn union(self, other: Self) -> Self {
        Self {
            words: [
                self.words[0] | other.words[0],
                self.words[1] | other.words[1],
                self.words[2] | other.words[2],
                self.words[3] | other.words[3],
            ],
        }
    }

    #[inline]
    fn inter(self, other: Self) -> Self {
        Self {
            words: [
                self.words[0] & other.words[0],
                self.words[1] & other.words[1],
                self.words[2] & other.words[2],
                self.words[3] & other.words[3],
            ],
        }
    }

    #[inline]
    fn diff(self, other: Self) -> Self {
        Self {
            words: [
                self.words[0] & !other.words[0],
                self.words[1] & !other.words[1],
                self.words[2] & !other.words[2],
                self.words[3] & !other.words[3],
            ],
        }
    }

    #[inline]
    fn eat<F: FnMut(u64)>(self, visit: F) {
        self.words.into_iter().for_each(visit);
    }

    fn packing(live: Self) -> Option<Packing> {
        Packing::new(live)
    }

    #[inline]
    fn pack(self, packing: &Packing) -> u64 {
        packing.pack(self)
    }
}

/// Sets of columns. Small states use a single word instead of [`BitSet`].
trait Bits: Copy + Default + Ord + std::fmt::Debug + Send + Sync {
    const CAPACITY: usize;
    fn empty(self) -> bool;
    fn add(&mut self, i: usize);
    fn has(self, i: usize) -> bool;
    fn size(self) -> u32;
    fn each<F: FnMut(usize)>(self, visit: F);
    fn union(self, other: Self) -> Self;
    fn inter(self, other: Self) -> Self;
    fn diff(self, other: Self) -> Self;
    /// Visit the underlying words.
    fn eat<F: FnMut(u64)>(self, visit: F);
    /// A renumbering of `live` in a single word, if that is smaller and possible.
    fn packing(_live: Self) -> Option<Packing> {
        None
    }
    fn pack(self, packing: &Packing) -> u64;
}

impl Bits for u64 {
    const CAPACITY: usize = 64;

    #[inline]
    fn empty(self) -> bool {
        self == 0
    }

    #[inline]
    fn add(&mut self, i: usize) {
        *self |= 1 << i;
    }

    #[inline]
    fn has(self, i: usize) -> bool {
        (self >> i) & 1 != 0
    }

    #[inline]
    fn size(self) -> u32 {
        self.count_ones()
    }

    #[inline]
    fn each<F: FnMut(usize)>(self, mut visit: F) {
        let mut w = self;
        while w != 0 {
            visit(w.trailing_zeros() as usize);
            w &= w - 1;
        }
    }

    #[inline]
    fn union(self, other: Self) -> Self {
        self | other
    }

    #[inline]
    fn inter(self, other: Self) -> Self {
        self & other
    }

    #[inline]
    fn diff(self, other: Self) -> Self {
        self & !other
    }

    #[inline]
    fn eat<F: FnMut(u64)>(self, mut visit: F) {
        visit(self);
    }

    fn pack(self, _packing: &Packing) -> u64 {
        self
    }
}

/// Renumber the members of `live` in order as 0, 1, ... in a single word.
struct Packing {
    live: BitSet,
    /// Members of `live` in the preceding words.
    before: [u32; WORDS],
}

impl Packing {
    fn new(live: BitSet) -> Option<Self> {
        if live.size() > 64 {
            return None;
        }
        let mut before = [0; WORDS];
        for i in 1..WORDS {
            before[i] = before[i - 1] + live.words[i - 1].count_ones();
        }
        Some(Self { live, before })
    }

    #[inline]
    fn pack(&self, set: BitSet) -> u64 {
        let mut out = 0u64;
        for i in 0..WORDS {
            let mask = self.live.words[i];
            let mut w = set.words[i] & mask;
            while w != 0 {
                let below = (w & w.wrapping_neg()) - 1;
                out |= 1 << (self.before[i] + (mask & below).count_ones());
                w &= w - 1;
            }
        }
        out
    }
}

#[derive(Clone, Copy, Default, PartialEq, Eq, Debug)]
struct Term<B = BitSet> {
    requires_bits: B,
    supplies: B,
}

#[derive(Clone, PartialEq, Eq)]
struct State<B = BitSet> {
    needed: B,
    terms: Vec<Term<B>>,
}

impl Hash for State {
    #[inline]
    fn hash<H: Hasher>(&self, state: &mut H) {
        let mut h: u64 = 0;
        for w in self.needed.words {
            h = h.wrapping_mul(37).wrapping_add(w);
        }
        for t in &self.terms {
            for w in t.requires_bits.words {
                h = h.wrapping_mul(97).wrapping_add(w);
            }
            for w in t.supplies.words {
                h = h.wrapping_mul(97).wrapping_add(w);
            }
        }
        let mixed = h ^ (h >> 17) ^ (h >> 35);
        state.write_u64(mixed);
    }
}

#[derive(Debug)]
struct Overflow;

#[inline]
fn times(a: u64, b: u64, spare: u32) -> Result<u64, Overflow> {
    if a == 0 || b == 0 {
        return Ok(0);
    }
    if spare >= 64 || a > (u64::MAX >> spare) / b {
        return Err(Overflow);
    }
    Ok((a * b) << spare)
}

fn simplify<B: Bits>(terms: &mut Vec<Term<B>>) {
    terms.sort_unstable_by(|a, b| a.requires_bits.cmp(&b.requires_bits));
    let mut k = 0usize;
    for i in 0..terms.len() {
        let t = terms[i];
        if k > 0 && terms[k - 1].requires_bits == t.requires_bits {
            terms[k - 1].supplies = terms[k - 1].supplies.union(t.supplies);
        } else {
            terms[k] = t;
            k += 1;
        }
    }
    terms.truncate(k);
    if k >= 180 {
        return;
    }
    let mut out = 0usize;
    for idx in 0..k {
        let mut t = terms[idx];
        for i in 0..out {
            if terms[i].requires_bits.diff(t.requires_bits).empty() {
                t.supplies = t.supplies.diff(terms[i].supplies);
            }
        }
        if !t.supplies.empty() {
            terms[out] = t;
            out += 1;
        }
    }
    terms.truncate(out);
}

fn pivot<B: Bits, const ADAPTIVE: bool>(terms: &[Term<B>], free: B, needed: B) -> usize {
    let (mut score, mut supply) = ([0u64; WIDTH], [0u64; WIDTH]);
    let (score, supply) = (&mut score[..B::CAPACITY], &mut supply[..B::CAPACITY]);
    for t in terms {
        let weight = (100u64 / (t.requires_bits.size() as u64 + 1)).max(1);
        t.requires_bits.each(|i| score[i] += weight);
        t.supplies.each(|i| {
            if ADAPTIVE {
                supply[i] += weight;
            } else {
                score[i] += weight / 4;
            }
        });
    }
    let mut best: Option<usize> = None;
    free.each(|i| {
        if ADAPTIVE {
            if terms.len() >= 24 {
                score[i] += supply[i] / 4;
            } else if needed.has(i) {
                score[i] = 1000 * supply[i] * supply[i] / score[i];
            } else {
                score[i] *= 1000;
            }
        }
        if best.is_none_or(|b| score[i] > score[b]) {
            best = Some(i);
        }
    });
    best.expect("no branch left")
}

/// Two independently mixed 64-bit lanes over the words of a memo state. Each step is a
/// bijection of the lane, so states of one shape differing in a single word never collide.
#[inline]
fn fingerprint<B: Bits>(needed: B, terms: &[Term<B>]) -> u128 {
    const K1: u64 = 0x9e37_79b9_7f4a_7c15;
    const K2: u64 = 0xd6e8_feb8_6659_fd93;
    let mut a: u64 = 0x2435_08f6_a885_a308 ^ ((B::CAPACITY as u64) << 32) ^ terms.len() as u64;
    let mut b: u64 = 0x1319_8a2e_0370_7344 ^ (terms.len() as u64).rotate_left(32);
    let mut eat = |w: u64| {
        a = (a ^ w).wrapping_mul(K1);
        a ^= a >> 32;
        b = (b.rotate_left(23) ^ w).wrapping_mul(K2);
        b ^= b >> 29;
    };
    needed.eat(&mut eat);
    for t in terms {
        t.requires_bits.eat(&mut eat);
        t.supplies.eat(&mut eat);
    }
    a = (a ^ (a >> 31)).wrapping_mul(K2);
    b = (b ^ (b >> 33)).wrapping_mul(K1);
    (u128::from(a ^ (a >> 29)) << 64) | u128::from(b ^ (b >> 32))
}

const SHARDS: usize = 256;
/// Bound on the entries of one shard: at most about 40 million (some 3 GB) in total.
const SHARD_ENTRIES: usize = 160_000;

/// Memo table shared by worker threads and by every matrix counted in the same mode.
///
/// A count depends on its state alone, so a hit is valid whatever thread or matrix stored it.
/// States are represented by 128-bit [`fingerprint`]s: with 10^8 distinct states a collision
/// has probability below 10^-22, and dropping the states themselves avoids evicting results.
struct Memo {
    shards: Vec<Mutex<FxHashMap<u128, u64>>>,
    /// Results of whole tasks, which are never evicted.
    kept: RwLock<FxHashMap<u128, u64>>,
}

impl Memo {
    fn new() -> Self {
        Self {
            shards: (0..SHARDS).map(|_| Mutex::new(FxHashMap::default())).collect(),
            kept: RwLock::default(),
        }
    }

    #[inline]
    fn shard(&self, key: u128) -> std::sync::MutexGuard<'_, FxHashMap<u128, u64>> {
        self.shards[(key >> 120) as usize].lock().expect("memo shard poisoned")
    }

    #[inline]
    fn get(&self, key: u128, kept: bool) -> Option<u64> {
        let found = self.shard(key).get(&key).copied();
        if found.is_some() || !kept {
            return found;
        }
        self.kept.read().expect("memo poisoned").get(&key).copied()
    }

    fn keep(&self, key: u128, value: u64) {
        self.kept.write().expect("memo poisoned").insert(key, value);
    }

    #[inline]
    fn insert(&self, key: u128, value: u64) {
        let mut shard = self.shard(key);
        if shard.len() >= SHARD_ENTRIES {
            shard.clear();
        }
        shard.insert(key, value);
    }
}

/// Subproblems of at least this many terms are worth handing to another thread.
const SPLIT_TERMS: usize = 24;

struct Counter<'a, B: Bits, const ADAPTIVE: bool> {
    memo: &'a Memo,
    /// While planning, collect the large states one branching below the start, unsolved.
    tasks: Option<Vec<State<B>>>,
}

impl<B: Bits, const ADAPTIVE: bool> Counter<'_, B, ADAPTIVE> {
    fn count(
        &mut self,
        mut terms: Vec<Term<B>>,
        mut needed: B,
        mut free: B,
        mut forbidden: B,
        depth: usize,
    ) -> Result<u64, Overflow> {
        let mut spare: u32 = 0;
        loop {
            let mut satisfied = B::default();
            let mut available = B::default();
            let mut occurs = B::default();
            let mut k = 0usize;
            for i in 0..terms.len() {
                let mut t = terms[i];
                if !t.requires_bits.inter(forbidden).empty() {
                    continue;
                }
                t.requires_bits = t.requires_bits.inter(free);
                t.supplies = t.supplies.inter(needed);
                if t.supplies.empty() {
                    continue;
                }
                if t.requires_bits.empty() {
                    satisfied = satisfied.union(t.supplies);
                    continue;
                }
                if t.requires_bits.size() == 1 {
                    satisfied = satisfied.union(t.requires_bits.inter(t.supplies));
                }
                terms[k] = t;
                k += 1;
                available = available.union(t.supplies);
                occurs = occurs.union(t.requires_bits);
            }
            terms.truncate(k);
            needed = needed.diff(satisfied);
            let missing = needed.diff(available);
            if !missing.diff(free).empty() {
                return Ok(0);
            }
            forbidden = if ADAPTIVE { B::default() } else { missing };
            let unused = free.diff(occurs.union(needed));
            spare += unused.size();
            free = free.diff(missing.union(unused));
            needed = needed.diff(missing);
            if missing.empty() && satisfied.empty() {
                break;
            }
        }
        if terms.is_empty() {
            return times(1, 1, spare);
        }
        simplify(&mut terms);

        // Disjoint components of the incidence graph.
        let mut group = terms[0].requires_bits.union(terms[0].supplies);
        loop {
            let previous = group;
            for t in &terms {
                let all = t.requires_bits.union(t.supplies);
                if !group.inter(all).empty() {
                    group = group.union(all);
                }
            }
            if group == previous {
                break;
            }
        }
        if !needed.diff(group).empty() {
            let mut left = Vec::new();
            let mut right = Vec::new();
            for t in terms {
                if t.supplies.inter(group).empty() {
                    right.push(t);
                } else {
                    left.push(t);
                }
            }
            let a = self.count(left, needed.inter(group), free.inter(group), B::default(), depth)?;
            let b = self.count(right, needed.diff(group), free.diff(group), B::default(), depth)?;
            return times(a, b, spare);
        }

        // Forced requirements of already-selected needed bits.
        let mut forced = B::default();
        needed.diff(free).each(|i| {
            let mut common = free;
            for t in &terms {
                if t.supplies.has(i) {
                    common = common.inter(t.requires_bits);
                }
            }
            forced = forced.union(common);
        });
        if !forced.empty() {
            if ADAPTIVE {
                needed = needed.diff(forced);
            }
            let sub = self.count(terms, needed, free.diff(forced), B::default(), depth)?;
            return times(sub, 1, spare);
        }

        let mut occurs = B::default();
        for t in &terms {
            occurs = occurs.union(t.requires_bits);
        }
        spare += free.diff(occurs).size();
        free = occurs;
        let sum = self.branch(State { needed, terms }, free, depth)?;
        times(sum, 1, spare)
    }

    /// Count a simplified connected state, whose free bits are those its terms require.
    fn branch(&mut self, state: State<B>, free: B, depth: usize) -> Result<u64, Overflow> {
        let State { needed, terms } = state;
        if self.tasks.is_none() {
            // The renumbering keeps the order of the columns, hence every choice of pivot.
            if let Some(packing) = B::packing(free.union(needed)) {
                let terms = terms
                    .iter()
                    .map(|t| Term {
                        requires_bits: t.requires_bits.pack(&packing),
                        supplies: t.supplies.pack(&packing),
                    })
                    .collect();
                let state = State { needed: needed.pack(&packing), terms };
                let mut small = Counter::<u64, ADAPTIVE> { memo: self.memo, tasks: None };
                return small.branch(state, free.pack(&packing), depth);
            }
        }
        if let ([only], true) = (terms.as_slice(), self.tasks.is_none()) {
            // With no forced columns left, each of its `s` needed columns is free and supplied.
            // Setting a needed column to 1 forces the whole term, and setting them all to 0
            // leaves the others arbitrary. Both modes count 2^u + 1 for `u` other columns.
            let others = only.requires_bits.diff(needed).size();
            return times(1, 1, others)?.checked_add(1).ok_or(Overflow);
        }
        let stored = terms.len() > 2;
        let key = fingerprint(needed, &terms);
        if stored {
            if let Some(cached) = self.memo.get(key, B::CAPACITY > 64) {
                return Ok(cached);
            }
        }
        if depth > 0 {
            if let Some(tasks) = &mut self.tasks {
                if terms.len() >= SPLIT_TERMS {
                    tasks.push(State { needed, terms });
                    return Ok(0);
                }
                let mut solver = Counter::<B, ADAPTIVE> { memo: self.memo, tasks: None };
                return solver.branch(State { needed, terms }, free, depth);
            }
        }
        let mut bit = B::default();
        bit.add(pivot::<B, ADAPTIVE>(&terms, free, needed));
        let a = self.count(terms.clone(), needed.diff(bit), free.diff(bit), bit, depth + 1)?;
        let b = self.count(terms, needed, free.diff(bit), B::default(), depth + 1)?;
        let sum = a.checked_add(b).ok_or(Overflow)?;
        // While planning, the counts of the postponed states are not known.
        if stored && self.tasks.is_none() {
            self.memo.insert(key, sum);
        }
        Ok(sum)
    }
}

/// Open states to prepare for each thread. Their sizes say little about the time they take.
const TASKS_PER_THREAD: usize = 64;
/// The recursion goes a few hundred calls deep on wide matrices.
const STACK_BYTES: usize = 256 << 20;

/// Run `work` on `threads` threads with room for the recursion, and return the results.
fn on_threads<T: Send>(threads: usize, work: impl Fn() -> T + Sync) -> Vec<T> {
    std::thread::scope(|scope| {
        let handles: Vec<_> = (0..threads)
            .map(|_| {
                std::thread::Builder::new()
                    .stack_size(STACK_BYTES)
                    .spawn_scoped(scope, &work)
                    .expect("cannot start a counting thread")
            })
            .collect();
        handles.into_iter().map(|h| h.join().expect("counting thread panicked")).collect()
    })
}

fn free_bits(state: &State) -> BitSet {
    state.terms.iter().fold(BitSet::default(), |free, t| free.union(t.requires_bits))
}

/// Divide the search below a matrix by expanding the largest open state repeatedly. A fixed
/// depth would not do: often one side of a branch is trivial and the other barely smaller.
fn plan<const ADAPTIVE: bool>(
    memo: &Memo,
    terms: Vec<Term>,
    needed: BitSet,
    free: BitSet,
    enough: usize,
) -> Vec<State> {
    let collect = |run: &dyn Fn(&mut Counter<'_, BitSet, ADAPTIVE>) -> Result<u64, Overflow>| {
        let mut planner = Counter::<BitSet, ADAPTIVE> { memo, tasks: Some(Vec::new()) };
        // An overflow recurs, and is reported, in the final count.
        let _ = run(&mut planner);
        planner.tasks.unwrap_or_default()
    };
    let mut seen = FxHashSet::default();
    let mut open: BTreeMap<(usize, u128), State> = BTreeMap::new();
    let mut found = collect(&|c| c.count(terms.clone(), needed, free, BitSet::default(), 1));
    loop {
        for state in found {
            let key = fingerprint(state.needed, &state.terms);
            if seen.insert(key) {
                open.insert((state.terms.len(), key), state);
            }
        }
        if open.len() >= enough {
            break;
        }
        let Some((_, state)) = open.pop_last() else { break };
        found = collect(&|c| c.branch(state.clone(), free_bits(&state), 0));
    }
    // Largest first, so no thread is left with a long one at the end.
    open.into_values().rev().collect()
}

fn solve<const ADAPTIVE: bool>(
    memo: &Memo,
    terms: Vec<Term>,
    needed: BitSet,
    free: BitSet,
    threads: usize,
) -> Result<u64, Overflow> {
    if threads > 1 && terms.len() >= 256 {
        // Solve the states near the root first, in parallel. The ordinary count below then
        // finds them in the memo. It recomputes any that overflowed.
        let enough = threads * TASKS_PER_THREAD;
        let tasks = on_threads(1, || plan::<ADAPTIVE>(memo, terms.clone(), needed, free, enough))
            .pop()
            .unwrap_or_default();
        let next = AtomicUsize::new(0);
        on_threads(threads.min(tasks.len()), || {
            while let Some(state) = tasks.get(next.fetch_add(1, Ordering::Relaxed)) {
                let mut counter = Counter::<BitSet, ADAPTIVE> { memo, tasks: None };
                if let Ok(count) = counter.branch(state.clone(), free_bits(state), 0) {
                    memo.keep(fingerprint(state.needed, &state.terms), count);
                }
            }
        });
    }
    on_threads(1, || {
        let mut counter = Counter::<BitSet, ADAPTIVE> { memo, tasks: None };
        counter.count(terms.clone(), needed, free, BitSet::default(), 0)
    })
    .pop()
    .expect("one result per thread")
}

/// Count one matrix of ternary strings (`0`, `1`, `?`) with `mandatory` trailing columns.
/// Returns `Ok(Some(count))`, `Ok(None)` on `u64` overflow (caller should fall back to exact CNF),
/// or `Err(msg)` on malformed input.
pub fn count_matrix(rows: &[String], mandatory: usize, adaptive: bool) -> Result<Option<u64>, String> {
    count_with(&Memo::new(), rows, mandatory, adaptive, 1)
}

/// Count several matrices as [`count_matrix`] does, using up to `max_threads` threads (0: one
/// per CPU). The matrices share their memo table, which pays when they have many rows in common.
pub fn count_matrices(
    cases: &[(Vec<String>, usize)],
    adaptive: bool,
    max_threads: usize,
) -> Result<Vec<Option<u64>>, String> {
    let available = std::thread::available_parallelism().map_or(1, |n| n.get());
    let threads = if max_threads == 0 { available } else { max_threads };
    let memo = Memo::new();
    cases.iter().map(|(rows, mandatory)| count_with(&memo, rows, *mandatory, adaptive, threads)).collect()
}

fn count_with(
    memo: &Memo,
    rows: &[String],
    mandatory: usize,
    adaptive: bool,
    threads: usize,
) -> Result<Option<u64>, String> {
    let n = if let Some(first) = rows.first() {
        first.len()
    } else {
        mandatory.max(1)
    };
    if n < 1 || n > WIDTH || mandatory > 2 || mandatory > n {
        return Err("bad dimensions".to_string());
    }
    let mut all = BitSet::default();
    let mut free = BitSet::default();
    for i in 0..n {
        all.add(i);
        if i < n - mandatory {
            free.add(i);
        }
    }
    let mut terms = Vec::with_capacity(rows.len());
    let mut omit_empty = mandatory == 0;
    for s in rows {
        let bytes = s.as_bytes();
        if bytes.len() != n {
            return Err("bad seed".to_string());
        }
        let mut t: Term = Term::default();
        for (i, &ch) in bytes.iter().enumerate() {
            match ch {
                b'0' => {}
                b'1' => {
                    t.requires_bits.add(i);
                    t.supplies.add(i);
                }
                b'?' => {
                    t.requires_bits.add(i);
                }
                _ => return Err("bad seed".to_string()),
            }
        }
        if t.requires_bits.empty() {
            omit_empty = false;
        }
        terms.push(t);
    }
    let res = if adaptive {
        solve::<true>(memo, terms, all, free, threads)
    } else {
        solve::<false>(memo, terms, all, free, threads)
    };
    match res {
        Ok(total) => Ok(Some(total - u64::from(omit_empty))),
        Err(Overflow) => Ok(None),
    }
}

struct ProjectedCounter {
    proj: BitSet,
    cache: FxHashMap<State, u64>,
    storage: usize,
}

impl ProjectedCounter {
    fn new(proj: BitSet) -> Self {
        Self {
            proj,
            cache: FxHashMap::default(),
            storage: 0,
        }
    }

    /// Knaster-Tarski greatest fixed point for existence of a valid completion `z <= free`
    /// satisfying `(z & needed) <= F(z)` and `(needed \ free) <= F(z)`.
    fn exists_completion(terms: &[Term], needed: BitSet, free: BitSet) -> bool {
        let mut z = free;
        let fixed_needed = needed.diff(free);
        let free_unneeded = free.diff(needed);
        loop {
            let mut sup = BitSet::default();
            for t in terms {
                if t.requires_bits.diff(z).empty() {
                    sup = sup.union(t.supplies);
                }
            }
            let next = free_unneeded.union(z.inter(sup));
            if next == z {
                return fixed_needed.diff(sup).empty();
            }
            z = next;
        }
    }

    fn count(
        &mut self,
        mut terms: Vec<Term>,
        mut needed: BitSet,
        mut free: BitSet,
        mut forbidden: BitSet,
    ) -> Result<u64, Overflow> {
        let mut spare: u32 = 0;
        loop {
            let mut satisfied = BitSet::default();
            let mut available = BitSet::default();
            let mut occurs = BitSet::default();
            let mut k = 0usize;
            for i in 0..terms.len() {
                let mut t = terms[i];
                if !t.requires_bits.inter(forbidden).empty() {
                    continue;
                }
                t.requires_bits = t.requires_bits.inter(free);
                t.supplies = t.supplies.inter(needed);
                if t.supplies.empty() {
                    continue;
                }
                if t.requires_bits.empty() {
                    satisfied = satisfied.union(t.supplies);
                    continue;
                }
                if t.requires_bits.size() == 1 {
                    satisfied = satisfied.union(t.requires_bits.inter(t.supplies));
                }
                terms[k] = t;
                k += 1;
                available = available.union(t.supplies);
                occurs = occurs.union(t.requires_bits);
            }
            terms.truncate(k);
            needed = needed.diff(satisfied);
            let missing = needed.diff(available);
            if !missing.diff(free).empty() {
                return Ok(0);
            }
            forbidden = missing;
            let unused = free.diff(occurs.union(needed));
            spare += unused.inter(self.proj).size();
            free = free.diff(missing.union(unused));
            needed = needed.diff(missing);
            if missing.empty() && satisfied.empty() {
                break;
            }
        }
        if terms.is_empty() {
            return times(1, 1, spare);
        }
        simplify(&mut terms);

        // Disjoint components of the incidence graph.
        let mut group = terms[0].requires_bits.union(terms[0].supplies);
        loop {
            let previous = group;
            for t in &terms {
                let all = t.requires_bits.union(t.supplies);
                if !group.inter(all).empty() {
                    group = group.union(all);
                }
            }
            if group == previous {
                break;
            }
        }
        if !needed.diff(group).empty() {
            let mut left = Vec::new();
            let mut right = Vec::new();
            for t in terms {
                if t.supplies.inter(group).empty() {
                    right.push(t);
                } else {
                    left.push(t);
                }
            }
            let a = self.count(left, needed.inter(group), free.inter(group), BitSet::default())?;
            let b = self.count(right, needed.diff(group), free.diff(group), BitSet::default())?;
            return times(a, b, spare);
        }

        // Forced requirements of already-selected needed bits.
        let mut forced = BitSet::default();
        needed.diff(free).each(|i| {
            let mut common = free;
            for t in &terms {
                if t.supplies.has(i) {
                    common = common.inter(t.requires_bits);
                }
            }
            forced = forced.union(common);
        });
        if !forced.empty() {
            let sub = self.count(terms, needed, free.diff(forced), BitSet::default())?;
            return times(sub, 1, spare);
        }

        let mut occurs = BitSet::default();
        for t in &terms {
            occurs = occurs.union(t.requires_bits);
        }
        spare += free.diff(occurs).inter(self.proj).size();
        free = occurs;

        let free_proj = free.inter(self.proj);
        if free_proj.empty() {
            return if Self::exists_completion(&terms, needed, free) {
                times(1, 1, spare)
            } else {
                Ok(0)
            };
        }

        let key = State { needed, terms };
        if let Some(&cached) = self.cache.get(&key) {
            return times(cached, 1, spare);
        }
        let mut bit = BitSet::default();
        bit.add(pivot::<BitSet, false>(&key.terms, free_proj, needed));
        let a = self.count(key.terms.clone(), needed.diff(bit), free.diff(bit), bit)?;
        let b = self.count(key.terms.clone(), needed, free.diff(bit), BitSet::default())?;
        let sum = a.checked_add(b).ok_or(Overflow)?;
        if self.storage >= 13_000_000 {
            self.cache.clear();
            self.storage = 0;
        }
        if key.terms.len() > 2 {
            self.storage += key.terms.len() + 2;
            self.cache.insert(key, sum);
        }
        times(sum, 1, spare)
    }
}

/// Count distinct certified outputs projected onto zero-based columns `project`.
/// Returns `Ok(Some(count))`, `Ok(None)` on `u64` overflow, or `Err(msg)` on malformed input.
pub fn count_matrix_projected(
    rows: &[String],
    mandatory: usize,
    project: &[usize],
) -> Result<Option<u64>, String> {
    if rows.is_empty() {
        return Ok(Some(0));
    }
    let n = rows[0].len();
    if n < 1 || n > WIDTH || mandatory > 2 || mandatory > n {
        return Err("bad dimensions".to_string());
    }
    if project.is_empty() {
        return Err("expected a nonempty projection onto output columns".to_string());
    }
    let mut proj = BitSet::default();
    for &col in project {
        if col >= n {
            return Err("expected a nonempty projection onto output columns".to_string());
        }
        proj.add(col);
    }
    let mut all = BitSet::default();
    let mut free = BitSet::default();
    for i in 0..n {
        all.add(i);
        if i < n - mandatory {
            free.add(i);
        }
    }
    let mut terms = Vec::with_capacity(rows.len());
    let mut has_zero_row = false;
    for s in rows {
        let bytes = s.as_bytes();
        if bytes.len() != n {
            return Err("bad seed".to_string());
        }
        let mut t: Term = Term::default();
        for (i, &ch) in bytes.iter().enumerate() {
            match ch {
                b'0' => {}
                b'1' => {
                    t.requires_bits.add(i);
                    t.supplies.add(i);
                }
                b'?' => {
                    t.requires_bits.add(i);
                }
                _ => return Err("bad seed".to_string()),
            }
        }
        if t.requires_bits.empty() {
            has_zero_row = true;
        }
        terms.push(t);
    }

    // If mandatory == 0 and there is no all-zero row, `0^n` is not a valid nonempty sum output.
    // The projected all-zero vector `0^P` is still valid iff there exists a *nonzero* certified
    // completion `(0^P, z)` on `U = all \ proj` (checked via greatest fixed point on `U`).
    let mut omit_zero_proj = false;
    if mandatory == 0 && !has_zero_row {
        let mut z = all.diff(proj);
        loop {
            let mut sup = BitSet::default();
            for t in &terms {
                if t.requires_bits.inter(proj).empty() && t.requires_bits.diff(z).empty() {
                    sup = sup.union(t.supplies);
                }
            }
            let next = z.inter(sup);
            if next == z {
                omit_zero_proj = z.empty();
                break;
            }
            z = next;
        }
    }

    let res = ProjectedCounter::new(proj).count(terms, all, free, BitSet::default());
    match res {
        Ok(total) => Ok(Some(total - u64::from(omit_zero_proj))),
        Err(Overflow) => Ok(None),
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::HashSet;

    fn brute_projected(rows: &[String], mandatory: usize, project: &[usize]) -> u64 {
        let n = rows[0].len();
        let mut out: HashSet<Vec<u8>> = HashSet::new();
        for mask in 1usize..(1usize << rows.len()) {
            let mut cur = vec![b'0'; n];
            for (r, row) in rows.iter().enumerate() {
                if (mask >> r) & 1 == 0 {
                    continue;
                }
                for (c, &ch) in row.as_bytes().iter().enumerate() {
                    if ch == b'1' || (ch == b'?' && cur[c] == b'0') {
                        cur[c] = ch;
                    }
                }
            }
            if cur.contains(&b'?') {
                continue;
            }
            if mandatory > 0 && cur[n - mandatory..].iter().any(|&b| b != b'1') {
                continue;
            }
            out.insert(project.iter().map(|&i| cur[i]).collect());
        }
        out.len() as u64
    }

    #[test]
    fn exact_and_adaptive_small() {
        let rows: Vec<String> = ["100", "?01", "01?"].iter().map(|s| s.to_string()).collect();
        assert_eq!(count_matrix(&rows, 0, false).unwrap(), Some(3));
        assert_eq!(count_matrix(&rows, 0, true).unwrap(), Some(4));

        let rows2: Vec<String> = ["?010", "0001", "1100"].iter().map(|s| s.to_string()).collect();
        assert_eq!(count_matrix(&rows2, 2, true).unwrap(), Some(2));

        // Overflow detection on 65-bit power of two.
        let mut ov: Vec<String> = vec!["0".repeat(65)];
        for i in 0..65 {
            let mut s = vec![b'0'; 65];
            s[64 - i] = b'1';
            ov.push(String::from_utf8(s).unwrap());
        }
        assert_eq!(count_matrix(&ov, 0, false).unwrap(), None);
    }

    /// Banded random matrices, large enough to be divided between threads and wider than one
    /// word, so the search passes from wide to packed states. The bands keep them easy.
    fn banded_matrices() -> Vec<(Vec<String>, usize)> {
        let mut seed = 0x2545_f491_4f6c_dd1du64;
        let mut next = move |n: usize| {
            seed ^= seed << 13;
            seed ^= seed >> 7;
            seed ^= seed << 17;
            (seed % n as u64) as usize
        };
        (0..6)
            .map(|case| {
                let width = 70 + case;
                let rows = (0..300)
                    .map(|_| {
                        let mut row = vec![b'0'; width];
                        let start = next(width - 4);
                        let end = width.min(start + 5 + next(4));
                        for cell in &mut row[start..end] {
                            *cell = if next(4) == 0 { b'?' } else { b'1' };
                        }
                        String::from_utf8(row).unwrap()
                    })
                    .collect();
                (rows, case % 3)
            })
            .collect()
    }

    #[test]
    fn threads_and_shared_memo_do_not_change_counts() {
        let cases = banded_matrices();
        for adaptive in [false, true] {
            let alone: Vec<_> =
                cases.iter().map(|(rows, m)| count_matrix(rows, *m, adaptive).unwrap()).collect();
            assert!(alone.iter().all(|n| n.is_some_and(|n| n > 1000)), "{alone:?}");
            assert_eq!(count_matrices(&cases, adaptive, 1).unwrap(), alone);
            assert_eq!(count_matrices(&cases, adaptive, 4).unwrap(), alone);
        }
    }

    #[test]
    fn packing_preserves_order() {
        let mut live = BitSet::default();
        [3, 64, 70, 200].into_iter().for_each(|i| live.add(i));
        let mut some = BitSet::default();
        [64, 200].into_iter().for_each(|i| some.add(i));
        let packing = Packing::new(live).unwrap();
        assert_eq!((live.pack(&packing), some.pack(&packing)), (0b1111, 0b1010));
        (0..65).for_each(|i| live.add(i));
        assert!(Packing::new(live).is_none());
    }

    #[test]
    fn projected_matches_brute_force() {
        let mut seed = 0x9e37_79b9_7f4a_7c15u64;
        let mut next = || {
            seed ^= seed << 13;
            seed ^= seed >> 7;
            seed ^= seed << 17;
            seed
        };
        let chars = [b'0', b'1', b'?'];
        for _ in 0..250 {
            let n = 2 + (next() % 7) as usize; // 2..=8
            let m = 1 + (next() % 7) as usize; // 1..=7 rows
            let mandatory = (next() % 3).min((n - 1) as u64) as usize;
            let mut rows = Vec::with_capacity(m);
            for _ in 0..m {
                let mut s = String::with_capacity(n);
                for _ in 0..n {
                    s.push(chars[(next() % 3) as usize] as char);
                }
                rows.push(s);
            }
            let k = 1 + (next() % n as u64) as usize;
            let mut cols: Vec<usize> = (0..n).collect();
            for i in 0..k {
                let j = i + (next() as usize % (n - i));
                cols.swap(i, j);
            }
            cols.truncate(k);
            cols.sort_unstable();
            let got = count_matrix_projected(&rows, mandatory, &cols).unwrap();
            let expected = brute_projected(&rows, mandatory, &cols);
            assert_eq!(
                got,
                Some(expected),
                "mismatch for rows={rows:?}, mandatory={mandatory}, cols={cols:?}"
            );
        }
    }
}
