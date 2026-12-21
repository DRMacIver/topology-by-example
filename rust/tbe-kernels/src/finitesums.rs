//! Certified finite-sum counter (port of `src/topology_by_example/finite_sums.cpp`).
//!
//! A term can supply its 1s if none of its requirements (`1` or `?`) are set to 0.
//! In exact mode (`adaptive = false`), count the outputs certified on all columns.
//! In adaptive mode (`adaptive = true`), count leaves of a decision tree where each path
//! may forget different columns while any two leaves certify opposite signs at their first
//! divergence.

use rustc_hash::FxHashMap;
use std::hash::{Hash, Hasher};

pub const WIDTH: usize = 256;
const WORDS: usize = WIDTH / 64;

#[derive(Clone, Copy, Default, PartialEq, Eq, PartialOrd, Ord, Debug)]
struct BitSet {
    words: [u64; WORDS],
}

impl BitSet {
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
}

#[derive(Clone, Copy, Default, PartialEq, Eq, Debug)]
struct Term {
    requires_bits: BitSet,
    supplies: BitSet,
}

#[derive(Clone, PartialEq, Eq)]
struct State {
    needed: BitSet,
    terms: Vec<Term>,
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

fn simplify(terms: &mut Vec<Term>) {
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

fn pivot<const ADAPTIVE: bool>(terms: &[Term], free: BitSet, needed: BitSet) -> usize {
    let mut score = [0u64; WIDTH];
    let mut supply = [0u64; WIDTH];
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

struct Counter<const ADAPTIVE: bool> {
    cache: FxHashMap<State, u64>,
    storage: usize,
}

impl<const ADAPTIVE: bool> Counter<ADAPTIVE> {
    fn new() -> Self {
        Self {
            cache: FxHashMap::default(),
            storage: 0,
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
            forbidden = if ADAPTIVE { BitSet::default() } else { missing };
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
            if ADAPTIVE {
                needed = needed.diff(forced);
            }
            let sub = self.count(terms, needed, free.diff(forced), BitSet::default())?;
            return times(sub, 1, spare);
        }

        let mut occurs = BitSet::default();
        for t in &terms {
            occurs = occurs.union(t.requires_bits);
        }
        spare += free.diff(occurs).size();
        free = occurs;
        let key = State { needed, terms };
        if let Some(&cached) = self.cache.get(&key) {
            return times(cached, 1, spare);
        }
        let mut bit = BitSet::default();
        bit.add(pivot::<ADAPTIVE>(&key.terms, free, needed));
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

/// Count one matrix of ternary strings (`0`, `1`, `?`) with `mandatory` trailing columns.
/// Returns `Ok(Some(count))`, `Ok(None)` on `u64` overflow (caller should fall back to exact CNF),
/// or `Err(msg)` on malformed input.
pub fn count_matrix(rows: &[String], mandatory: usize, adaptive: bool) -> Result<Option<u64>, String> {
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
        let mut t = Term::default();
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
        Counter::<true>::new().count(terms, all, free, BitSet::default())
    } else {
        Counter::<false>::new().count(terms, all, free, BitSet::default())
    };
    match res {
        Ok(total) => Ok(Some(total - u64::from(omit_empty))),
        Err(Overflow) => Ok(None),
    }
}

#[cfg(test)]
mod tests {
    use super::*;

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
}
