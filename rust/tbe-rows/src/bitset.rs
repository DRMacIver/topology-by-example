//! Word-packed bitset optimized for zero-allocation popcount intersections.

use serde::{Deserialize, Serialize};

#[derive(Debug, Clone, PartialEq, Eq, Hash, Serialize, Deserialize)]
pub struct BitSet {
    words: Vec<u64>,
    len: usize,
}

impl BitSet {
    #[inline]
    fn word_count(len: usize) -> usize {
        (len + 63) / 64
    }

    #[inline]
    fn last_mask(len: usize) -> u64 {
        let rem = len & 63;
        if rem == 0 {
            u64::MAX
        } else {
            (1u64 << rem) - 1
        }
    }

    #[inline]
    fn clear_trailing(&mut self) {
        if let Some(last) = self.words.last_mut() {
            *last &= Self::last_mask(self.len);
        }
    }

    pub fn empty(len: usize) -> Self {
        Self {
            words: vec![0u64; Self::word_count(len)],
            len,
        }
    }

    pub fn full(len: usize) -> Self {
        let mut bs = Self {
            words: vec![u64::MAX; Self::word_count(len)],
            len,
        };
        bs.clear_trailing();
        bs
    }

    pub fn from_indices(len: usize, indices: impl IntoIterator<Item = usize>) -> Self {
        let mut bs = Self::empty(len);
        for idx in indices {
            bs.set(idx);
        }
        bs
    }

    #[inline]
    pub fn len(&self) -> usize {
        self.len
    }

    #[inline]
    pub fn words(&self) -> &[u64] {
        &self.words
    }

    #[inline]
    pub fn set(&mut self, idx: usize) {
        debug_assert!(idx < self.len);
        self.words[idx >> 6] |= 1u64 << (idx & 63);
    }

    #[inline]
    pub fn clear(&mut self, idx: usize) {
        debug_assert!(idx < self.len);
        self.words[idx >> 6] &= !(1u64 << (idx & 63));
    }

    #[inline]
    pub fn get(&self, idx: usize) -> bool {
        debug_assert!(idx < self.len);
        (self.words[idx >> 6] >> (idx & 63)) & 1 != 0
    }

    #[inline]
    pub fn count(&self) -> usize {
        self.words.iter().map(|w| w.count_ones() as usize).sum()
    }

    #[inline]
    pub fn is_empty(&self) -> bool {
        self.words.iter().all(|&w| w == 0)
    }

    #[inline]
    pub fn is_full(&self) -> bool {
        self.count() == self.len
    }

    pub fn and(&self, other: &Self) -> Self {
        debug_assert_eq!(self.len, other.len);
        let words = self
            .words
            .iter()
            .zip(&other.words)
            .map(|(&a, &b)| a & b)
            .collect();
        Self {
            words,
            len: self.len,
        }
    }

    pub fn and_assign(&mut self, other: &Self) {
        debug_assert_eq!(self.len, other.len);
        for (a, &b) in self.words.iter_mut().zip(&other.words) {
            *a &= b;
        }
    }

    pub fn or(&self, other: &Self) -> Self {
        debug_assert_eq!(self.len, other.len);
        let words = self
            .words
            .iter()
            .zip(&other.words)
            .map(|(&a, &b)| a | b)
            .collect();
        Self {
            words,
            len: self.len,
        }
    }

    pub fn or_assign(&mut self, other: &Self) {
        debug_assert_eq!(self.len, other.len);
        for (a, &b) in self.words.iter_mut().zip(&other.words) {
            *a |= b;
        }
    }

    pub fn xor(&self, other: &Self) -> Self {
        debug_assert_eq!(self.len, other.len);
        let words = self
            .words
            .iter()
            .zip(&other.words)
            .map(|(&a, &b)| a ^ b)
            .collect();
        Self {
            words,
            len: self.len,
        }
    }

    pub fn not(&self) -> Self {
        let mut bs = Self {
            words: self.words.iter().map(|&w| !w).collect(),
            len: self.len,
        };
        bs.clear_trailing();
        bs
    }

    pub fn and_not(&self, other: &Self) -> Self {
        debug_assert_eq!(self.len, other.len);
        let words = self
            .words
            .iter()
            .zip(&other.words)
            .map(|(&a, &b)| a & !b)
            .collect();
        Self {
            words,
            len: self.len,
        }
    }

    /// Zero-allocation popcount of `self & other`.
    #[inline]
    pub fn and_count(&self, other: &Self) -> usize {
        debug_assert_eq!(self.len, other.len);
        self.words
            .iter()
            .zip(&other.words)
            .map(|(&a, &b)| (a & b).count_ones() as usize)
            .sum()
    }

    /// Zero-allocation popcount of `self & a & b`.
    #[inline]
    pub fn and3_count(&self, a: &Self, b: &Self) -> usize {
        debug_assert_eq!(self.len, a.len);
        debug_assert_eq!(self.len, b.len);
        self.words
            .iter()
            .zip(&a.words)
            .zip(&b.words)
            .map(|((&x, &y), &z)| (x & y & z).count_ones() as usize)
            .sum()
    }

    /// Zero-allocation check whether `self & other` is non-empty.
    #[inline]
    pub fn intersects(&self, other: &Self) -> bool {
        debug_assert_eq!(self.len, other.len);
        self.words
            .iter()
            .zip(&other.words)
            .any(|(&a, &b)| (a & b) != 0)
    }

    /// Zero-allocation check whether `self` is a subset of `other`.
    #[inline]
    pub fn is_subset_of(&self, other: &Self) -> bool {
        debug_assert_eq!(self.len, other.len);
        self.words
            .iter()
            .zip(&other.words)
            .all(|(&a, &b)| (a & !b) == 0)
    }

    pub fn iter_ones(&self) -> BitSetIter<'_> {
        BitSetIter {
            words: &self.words,
            word_idx: 0,
            current: self.words.first().copied().unwrap_or(0),
        }
    }
}

pub struct BitSetIter<'a> {
    words: &'a [u64],
    word_idx: usize,
    current: u64,
}

impl<'a> Iterator for BitSetIter<'a> {
    type Item = usize;

    #[inline]
    fn next(&mut self) -> Option<usize> {
        while self.current == 0 {
            self.word_idx += 1;
            if self.word_idx >= self.words.len() {
                return None;
            }
            self.current = self.words[self.word_idx];
        }
        let tz = self.current.trailing_zeros() as usize;
        self.current &= self.current - 1;
        Some((self.word_idx << 6) + tz)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_basic_ops_and_trailing_mask() {
        let mut a = BitSet::empty(70);
        assert_eq!(a.count(), 0);
        assert!(a.is_empty());
        a.set(0);
        a.set(63);
        a.set(64);
        a.set(69);
        assert_eq!(a.count(), 4);
        assert_eq!(a.iter_ones().collect::<Vec<_>>(), vec![0, 63, 64, 69]);

        let na = a.not();
        assert_eq!(na.count(), 66);
        assert_eq!(a.and(&na).count(), 0);
        assert!(a.or(&na).is_full());
        assert_eq!(BitSet::full(70).count(), 70);
    }

    #[test]
    fn test_and3_count() {
        let a = BitSet::from_indices(130, [1, 5, 64, 129]);
        let b = BitSet::from_indices(130, [5, 64, 100]);
        let c = BitSet::from_indices(130, [1, 5, 129]);
        assert_eq!(a.and_count(&b), 2);
        assert_eq!(a.and3_count(&b, &c), 1);
        assert!(a.intersects(&b));
        assert!(!a.is_subset_of(&b));
        assert!(BitSet::from_indices(130, [5, 64]).is_subset_of(&a));
    }
}
