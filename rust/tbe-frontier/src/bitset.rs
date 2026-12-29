//! Dynamic-width literal bitsets and inverted profile-column matrices.
//!
//! Literal encoding matches `tbe_query_core::sat::Lit`:
//! `lit = 2 * prop_idx` for positive, `lit = 2 * prop_idx + 1` for negative.

use serde::{Deserialize, Serialize};

#[inline]
pub fn lit_code(prop_idx: usize, positive: bool) -> u16 {
    ((prop_idx << 1) | usize::from(!positive)) as u16
}

#[inline]
pub fn lit_prop(lit: u16) -> usize {
    (lit >> 1) as usize
}

#[inline]
pub fn lit_pos(lit: u16) -> bool {
    (lit & 1) == 0
}

#[inline]
pub fn lit_neg(lit: u16) -> u16 {
    lit ^ 1
}

/// Dynamic-width bitset over `2 * n_props` signed literals.
#[derive(Debug, Clone, PartialEq, Eq, Hash, Serialize, Deserialize)]
pub struct LitBits {
    pub words: Vec<u64>,
}

impl LitBits {
    #[inline]
    pub fn new(n_lits: usize) -> Self {
        Self {
            words: vec![0u64; n_lits.div_ceil(64)],
        }
    }

    #[inline]
    pub fn with_words(n_words: usize) -> Self {
        Self {
            words: vec![0u64; n_words],
        }
    }

    #[inline]
    pub fn clear(&mut self) {
        self.words.fill(0);
    }

    #[inline]
    pub fn set(&mut self, lit: usize) {
        self.words[lit >> 6] |= 1u64 << (lit & 63);
    }

    #[inline]
    pub fn has(&self, lit: usize) -> bool {
        (self.words[lit >> 6] >> (lit & 63)) & 1 != 0
    }

    #[inline]
    pub fn union_with(&mut self, other: &LitBits) {
        for (a, b) in self.words.iter_mut().zip(other.words.iter()) {
            *a |= *b;
        }
    }

    #[inline]
    pub fn is_superset_of(&self, other: &LitBits) -> bool {
        self.words
            .iter()
            .zip(other.words.iter())
            .all(|(&a, &b)| (a & b) == b)
    }

    #[inline]
    pub fn covers_slice(&self, lits: &[u16]) -> bool {
        lits.iter().all(|&l| self.has(l as usize))
    }

    #[inline]
    pub fn contradicts_slice(&self, lits: &[u16]) -> bool {
        lits.iter().any(|&l| self.has((l ^ 1) as usize))
    }

    /// Do the two sets require opposite values for any one property?
    pub fn conflicts_with(&self, other: &Self) -> bool {
        // Each pair of signs occupies an aligned pair of bits within a word.
        // Shift the odd signs onto the even ones, ignoring neighbouring pairs.
        self.words
            .iter()
            .zip(&other.words)
            .any(|(&a, &b)| ((a & (b >> 1)) | (b & (a >> 1))) & 0x5555_5555_5555_5555 != 0)
    }

    #[inline]
    pub fn count_ones(&self) -> u32 {
        self.words.iter().map(|w| w.count_ones()).sum()
    }

    pub fn iter_ones(&self) -> impl Iterator<Item = usize> + '_ {
        self.words.iter().enumerate().flat_map(|(wi, &word)| {
            let base = wi << 6;
            BitIter(word).map(move |bit| base + bit)
        })
    }

    #[inline]
    pub fn has_conflict(&self) -> bool {
        const EVEN_MASK: u64 = 0x5555_5555_5555_5555;
        self.words
            .iter()
            .any(|&w| ((w & EVEN_MASK) & ((w >> 1) & EVEN_MASK)) != 0)
    }

    /// Count how many properties have either sign set (assumes no conflicts).
    #[inline]
    pub fn coverage(&self) -> u16 {
        self.count_ones() as u16
    }

    /// Check if this bitset equals the exact property-literal slice and is conflict-free.
    pub fn is_subset_of(&self, other: &LitBits) -> bool {
        other.is_superset_of(self)
    }
}

/// Fast iterator over set bits in a `u64`.
#[derive(Clone, Copy)]
pub struct BitIter(pub u64);

impl Iterator for BitIter {
    type Item = usize;

    #[inline]
    fn next(&mut self) -> Option<usize> {
        if self.0 == 0 {
            None
        } else {
            let tz = self.0.trailing_zeros() as usize;
            self.0 &= self.0 - 1;
            Some(tz)
        }
    }
}

/// Inverted bitset matrix: `cols[lit]` has bit `i` set iff profile `i` contains `lit`.
#[derive(Debug, Clone)]
pub struct ProfileColumns {
    pub n_lits: usize,
    pub n_profiles: usize,
    pub n_words: usize,
    /// Flat row-major storage: `cols[lit * n_words + w]`.
    pub cols: Vec<u64>,
}

#[inline]
fn compatible_word<const ONE_DELETION: bool>(
    mask: u64,
    cols: impl Iterator<Item = (u64, u64)>,
) -> u64 {
    let mut all = mask;
    let mut deleted = 0;
    for (yes, no) in cols {
        if ONE_DELETION {
            // Keep a previous deletion by matching this sign, or delete
            // this sign from the prefix that has matched in full.
            deleted = (deleted & yes) | (all & !no);
            all &= yes;
        } else {
            all &= !no;
        }
    }
    if ONE_DELETION {
        deleted
    } else {
        all
    }
}

impl ProfileColumns {
    pub fn from_bitsets<'a>(
        n_lits: usize,
        profiles: impl IntoIterator<Item = &'a LitBits>,
    ) -> Self {
        let collected: Vec<&LitBits> = profiles.into_iter().collect();
        let n_profiles = collected.len();
        let n_words = n_profiles.div_ceil(64);
        let mut cols = vec![0u64; n_lits * n_words];
        for (pi, bits) in collected.iter().enumerate() {
            let w = pi >> 6;
            let mask = 1u64 << (pi & 63);
            for lit in bits.iter_ones() {
                if lit < n_lits {
                    cols[lit * n_words + w] |= mask;
                }
            }
        }
        Self {
            n_lits,
            n_profiles,
            n_words,
            cols,
        }
    }

    /// Build columns from a filtered slice of profiles, preserving local indices `0..m`.
    pub fn from_filtered_bitsets(n_lits: usize, profiles: &[&LitBits]) -> Self {
        Self::from_bitsets(n_lits, profiles.iter().copied())
    }

    #[inline]
    pub fn word_mask(&self, w: usize) -> u64 {
        if w + 1 == self.n_words && (self.n_profiles & 63) != 0 {
            (1u64 << (self.n_profiles & 63)) - 1
        } else {
            !0u64
        }
    }

    /// True iff a profile does not explicitly contradict any requested sign.
    pub fn has_explicit_compat(&self, lits: &[u16]) -> bool {
        self.compatible::<false>(lits)
    }

    /// True iff some deletion has a witness that does not explicitly
    /// contradict the omitted sign. A full witness counts too.
    pub fn has_explicit_1miss_compat(&self, lits: &[u16]) -> bool {
        self.compatible::<true>(lits)
    }

    fn compatible<const ONE_DELETION: bool>(&self, lits: &[u16]) -> bool {
        // Give the compiler a fixed number of columns in the hot loops.
        match *lits {
            [a, b] => self.compatible_fixed::<ONE_DELETION, 2>([a, b]),
            [a, b, c] => self.compatible_fixed::<ONE_DELETION, 3>([a, b, c]),
            [a, b, c, d] => self.compatible_fixed::<ONE_DELETION, 4>([a, b, c, d]),
            [a, b, c, d, e] => self.compatible_fixed::<ONE_DELETION, 5>([a, b, c, d, e]),
            [a, b, c, d, e, f] => self.compatible_fixed::<ONE_DELETION, 6>([a, b, c, d, e, f]),
            _ => self.any_word(|w, mask| {
                let cols = lits.iter().map(|&lit| {
                    (
                        self.col(lit as usize)[w],
                        self.col(lit_neg(lit) as usize)[w],
                    )
                });
                compatible_word::<ONE_DELETION>(mask, cols)
            }),
        }
    }

    fn compatible_fixed<const ONE_DELETION: bool, const N: usize>(&self, lits: [u16; N]) -> bool {
        let cols = lits.map(|l| (self.col(l as usize), self.col(lit_neg(l) as usize)));
        self.any_word(|w, mask| {
            compatible_word::<ONE_DELETION>(mask, cols.iter().map(|&(yes, no)| (yes[w], no[w])))
        })
    }

    // Intersect whole blocks before branching so the compiler can vectorize
    // the common case of a query without a witness. Mask the last partial word.
    #[inline]
    fn any_word(&self, hits_in: impl Fn(usize, u64) -> u64) -> bool {
        const BLOCK: usize = 16;
        let full = (self.n_profiles / 64) / BLOCK * BLOCK;
        for start in (0..full).step_by(BLOCK) {
            let mut hits = 0;
            for w in start..start + BLOCK {
                hits |= hits_in(w, u64::MAX);
            }
            if hits != 0 {
                return true;
            }
        }
        (full..self.n_words).any(|w| hits_in(w, self.word_mask(w)) != 0)
    }

    fn any_match_fixed<const N: usize>(&self, lits: [u16; N]) -> bool {
        let cols = lits.map(|lit| self.col(lit as usize));
        self.any_word(|w, mask| cols.iter().fold(mask, |m, col| m & col[w]))
    }

    /// Is there a profile recording every sign in the query?
    pub fn any_match_slice(&self, lits: &[u16]) -> bool {
        match *lits {
            [a, b] => return self.any_match_fixed([a, b]),
            [a, b, c] => return self.any_match_fixed([a, b, c]),
            [a, b, c, d] => return self.any_match_fixed([a, b, c, d]),
            [a, b, c, d, e] => return self.any_match_fixed([a, b, c, d, e]),
            [a, b, c, d, e, f] => return self.any_match_fixed([a, b, c, d, e, f]),
            _ => {}
        }
        for w in 0..self.n_words {
            let mut m = self.word_mask(w);
            for &l in lits {
                m &= self.cols[l as usize * self.n_words + w];
                if m == 0 {
                    break;
                }
            }
            if m != 0 {
                return true;
            }
        }
        false
    }

    #[inline]
    pub fn col(&self, lit: usize) -> &[u64] {
        let start = lit * self.n_words;
        &self.cols[start..start + self.n_words]
    }

    #[inline]
    pub fn any_match2(&self, a: usize, b: usize) -> bool {
        let ca = self.col(a);
        let cb = self.col(b);
        for w in 0..self.n_words {
            if (ca[w] & cb[w]) != 0 {
                return true;
            }
        }
        false
    }

    #[inline]
    pub fn any_match3(&self, a: usize, b: usize, c: usize) -> bool {
        let ca = self.col(a);
        let cb = self.col(b);
        let cc = self.col(c);
        for w in 0..self.n_words {
            if (ca[w] & cb[w] & cc[w]) != 0 {
                return true;
            }
        }
        false
    }

    #[inline]
    pub fn any_match1(&self, a: usize) -> bool {
        self.col(a).iter().any(|&x| x != 0)
    }

    /// Return profile indices matching all given literals.
    pub fn matching_indices(&self, lits: &[u16]) -> Vec<u32> {
        let mut out = Vec::new();
        if self.n_words == 0 {
            return out;
        }
        for w in 0..self.n_words {
            let mut m = if w + 1 == self.n_words && (self.n_profiles & 63) != 0 {
                (1u64 << (self.n_profiles & 63)) - 1
            } else {
                !0u64
            };
            for &l in lits {
                m &= self.cols[l as usize * self.n_words + w];
                if m == 0 {
                    break;
                }
            }
            let base = (w << 6) as u32;
            for bit in BitIter(m) {
                out.push(base + bit as u32);
            }
        }
        out
    }

    /// Return profile indices matching all `lits` and NOT contradicting any literal in `lits`.
    pub fn count_and2(&self, a: usize, b: usize) -> u32 {
        let ca = self.col(a);
        let cb = self.col(b);
        let mut c = 0u32;
        for w in 0..self.n_words {
            c += (ca[w] & cb[w]).count_ones();
        }
        c
    }

    /// Check if `lits` is a minimal gap: no profile matches all `lits`, and every 1-literal deletion has >=1 match.
    pub fn is_minimal_gap(&self, lits: &[u16]) -> bool {
        if lits.is_empty() {
            return false;
        }
        let mut hit = 0u64;
        assert!(lits.len() <= 64);
        let target = if lits.len() == 64 {
            !0u64
        } else {
            (1u64 << lits.len()) - 1
        };
        for w in 0..self.n_words {
            let mut full = if w + 1 == self.n_words && (self.n_profiles & 63) != 0 {
                (1u64 << (self.n_profiles & 63)) - 1
            } else {
                !0u64
            };
            let mut one_miss = 0u64;
            for &l in lits {
                let x = self.cols[l as usize * self.n_words + w];
                one_miss = (one_miss & x) | (full & !x);
                full &= x;
            }
            if full != 0 {
                return false;
            }
            if one_miss != 0 {
                for (i, &l) in lits.iter().enumerate() {
                    if (one_miss & !self.cols[l as usize * self.n_words + w]) != 0 {
                        hit |= 1u64 << i;
                    }
                }
            }
        }
        hit == target
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn conflicts_require_opposite_signs_of_the_same_property() {
        for i in 0..130 {
            let mut a = LitBits::new(130);
            a.set(i);
            for j in 0..130 {
                let mut b = LitBits::new(130);
                b.set(j);
                assert_eq!(a.conflicts_with(&b), j == i ^ 1);
            }
        }
    }

    #[test]
    fn compatibility_matches_direct_profiles_with_unknown_signs() {
        let signed = [0, 3, 4, 7, 9, 10, 13];
        for n in [0, 1, 63, 64, 65, 1023, 1024, 1025] {
            // All early profiles record every opposite. The final profile
            // has every possible combination of true, false and unknown.
            let mut base = LitBits::new(14);
            for &l in &signed {
                base.set(lit_neg(l) as usize);
            }
            let mut cols = ProfileColumns::from_bitsets(14, std::iter::repeat_n(&base, n));
            for state in 0..3usize.pow(signed.len() as u32) {
                let mut code = state;
                let mut row = LitBits::new(14);
                for &l in &signed {
                    let sign = code % 3;
                    code /= 3;
                    for (bit, present) in [(l, sign == 1), (lit_neg(l), sign == 2)] {
                        if present {
                            row.set(bit as usize);
                        }
                        if n != 0 {
                            let w = bit as usize * cols.n_words + cols.n_words - 1;
                            let flag = 1 << ((n - 1) % 64);
                            if present {
                                cols.cols[w] |= flag;
                            } else {
                                cols.cols[w] &= !flag;
                            }
                            cols.cols[w] |= !cols.word_mask(cols.n_words - 1);
                        }
                    }
                }
                for k in 0..=signed.len() {
                    let q = &signed[..k];
                    let ok = n > 0 && !row.contradicts_slice(q);
                    let covered = q.iter().filter(|&&l| row.has(l as usize)).count();
                    assert_eq!(cols.has_explicit_compat(q), ok);
                    assert_eq!(
                        cols.has_explicit_1miss_compat(q),
                        ok && k > 0 && covered + 1 >= k
                    );
                }
            }
        }
    }

    #[test]
    fn witness_search_handles_block_boundaries_and_padding() {
        let lits = [0, 3, 4, 7, 9, 10, 13];
        let empty = LitBits::new(14);
        for n in [0, 1, 63, 64, 65, 1023, 1024, 1025, 2048, 2053] {
            let mut cols = ProfileColumns::from_bitsets(14, std::iter::repeat_n(&empty, n));
            if n > 0 {
                let last = cols.n_words - 1;
                // Padding bits should never supply a witness, even when set.
                for &l in &lits {
                    cols.cols[l as usize * cols.n_words + last] = !cols.word_mask(last);
                }
            }
            for (i, &l) in lits.iter().enumerate() {
                let q = &lits[..=i];
                assert!(!cols.any_match_slice(q));
                if n > 0 {
                    let w = l as usize * cols.n_words + cols.n_words - 1;
                    cols.cols[w] |= 1 << ((n - 1) % 64);
                    assert!(cols.any_match_slice(q));
                    assert_eq!(cols.matching_indices(q), vec![n as u32 - 1]);
                }
            }
        }
    }

    #[test]
    fn bitset_and_columns_roundtrip() {
        let mut p0 = LitBits::new(10);
        p0.set(lit_code(0, true) as usize);
        p0.set(lit_code(1, false) as usize);
        let mut p1 = LitBits::new(10);
        p1.set(lit_code(0, true) as usize);
        p1.set(lit_code(2, true) as usize);
        let mut p2 = LitBits::new(10);
        p2.set(lit_code(1, false) as usize);
        p2.set(lit_code(2, true) as usize);

        assert!(!p0.has_conflict());
        let mut bad = p0.clone();
        bad.set(lit_code(0, false) as usize);
        assert!(bad.has_conflict());

        let cols = ProfileColumns::from_bitsets(10, [&p0, &p1, &p2]);
        let tri = [lit_code(0, true), lit_code(1, false), lit_code(2, true)];
        assert!(cols.is_minimal_gap(&tri));
        assert!(!cols.any_match3(tri[0] as usize, tri[1] as usize, tri[2] as usize));
        assert!(cols.any_match2(tri[0] as usize, tri[1] as usize));
        assert_eq!(cols.matching_indices(&[tri[0], tri[1]]), vec![0]);
        assert_eq!(cols.count_and2(tri[0] as usize, tri[1] as usize), 1);
    }
}
