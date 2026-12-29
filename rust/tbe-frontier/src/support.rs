//! Counts of examples supplying each signed condition and each one-condition deletion.
//!
//! The training export and selection must use the same pool. A named profile
//! is counted once, even when several space names share it.

use crate::bitset::ProfileColumns;
use crate::pool::{BuiltPool, ClosedProfile};

pub const NAMES: [&str; 8] = [
    "w:min",
    "w:max",
    "w:named-min",
    "w:named-mean",
    "w:drop-positive-min",
    "w:face-min",
    "w:face-max",
    "w:face-mean",
];
pub type Features = [f64; NAMES.len()];

#[derive(Clone, Debug)]
pub struct Support {
    columns: ProfileColumns,
    named: Vec<u64>,
    total_count: Vec<u32>,
    named_count: Vec<u32>,
}

impl Support {
    pub fn new(pool: &BuiltPool) -> Self {
        Self::from_profiles(pool.prop_ids.len() * 2, &pool.profiles)
    }

    fn from_profiles(width: usize, profiles: &[ClosedProfile]) -> Self {
        let columns = ProfileColumns::from_bitsets(width, profiles.iter().map(|p| &p.bits));
        let mut named = vec![0; columns.n_words];
        for (i, row) in profiles.iter().enumerate() {
            if row.is_named {
                named[i / 64] |= 1 << (i % 64);
            }
        }
        let mut total_count = vec![0; width];
        let mut named_count = vec![0; width];
        for i in 0..width {
            for (&bits, &mask) in columns.col(i).iter().zip(&named) {
                total_count[i] += bits.count_ones();
                named_count[i] += (bits & mask).count_ones();
            }
        }
        Self {
            columns,
            named,
            total_count,
            named_count,
        }
    }

    /// Joint counts for fitting correlated effects of signed conditions.
    /// Each lower triangular entry counts all profiles, then named profiles.
    /// A missing sign contributes to neither its own count nor its opposite's.
    pub fn pair_counts(&self) -> Vec<Vec<[u32; 2]>> {
        (0..self.total_count.len())
            .map(|i| {
                let left = self.columns.col(i);
                (0..=i)
                    .map(|j| {
                        let right = self.columns.col(j);
                        let mut count = [0, 0];
                        for ((&a, &b), &named) in left.iter().zip(right).zip(&self.named) {
                            count[0] += (a & b).count_ones();
                            count[1] += (a & b & named).count_ones();
                        }
                        count
                    })
                    .collect()
            })
            .collect()
    }

    /// For each signed literal, count profiles containing it. For each deletion,
    /// count profiles containing the remaining literals. Transform each count
    /// with log(1 + count) before aggregating. Use zero for an empty group.
    pub fn features(&self, lits: &[u16]) -> Features {
        if lits.is_empty() {
            return [0.; NAMES.len()];
        }
        let log = |count: u32| (count as f64).ln_1p();
        let mut lo = u32::MAX;
        let mut hi = 0;
        let mut named_lo = u32::MAX;
        let mut named_sum = 0.;
        let mut positive_lo = None;
        let mut face_lo = u32::MAX;
        let mut face_hi = 0;
        let mut face_sum = 0.;
        for (k, &lit) in lits.iter().enumerate() {
            let idx = lit as usize;
            lo = lo.min(self.total_count[idx]);
            hi = hi.max(self.total_count[idx]);
            named_lo = named_lo.min(self.named_count[idx]);
            named_sum += log(self.named_count[idx]);
            let mut total = 0;
            let mut named = 0;
            for (w, &mask) in self.named.iter().enumerate() {
                let mut bits = self.columns.word_mask(w);
                for (j, &other) in lits.iter().enumerate() {
                    if j != k {
                        bits &= self.columns.col(other as usize)[w];
                        if bits == 0 {
                            break;
                        }
                    }
                }
                total += bits.count_ones();
                named += (bits & mask).count_ones();
            }
            if lit & 1 == 0 {
                positive_lo = Some(positive_lo.unwrap_or(u32::MAX).min(total));
            }
            face_lo = face_lo.min(named);
            face_hi = face_hi.max(named);
            face_sum += log(named);
        }
        let n = lits.len() as f64;
        [
            log(lo),
            log(hi),
            log(named_lo),
            named_sum / n,
            log(positive_lo.unwrap_or(0)),
            log(face_lo),
            log(face_hi),
            face_sum / n,
        ]
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::bitset::LitBits;

    #[test]
    fn counts_signed_deletions_once_per_profile_across_words() {
        let profile = |named, signs: &[usize]| {
            let mut bits = LitBits::new(6);
            for &s in signs {
                bits.set(s);
            }
            ClosedProfile {
                id: String::new(),
                is_named: named,
                is_shadow: false,
                coverage: bits.coverage(),
                bits,
                cond_bits: 0,
            }
        };
        let mut data = vec![profile(true, &[0, 3]); 64];
        data.extend([
            profile(true, &[3, 4]),
            profile(false, &[3, 4]),
            profile(false, &[0, 4]),
        ]);
        let support = Support::from_profiles(6, &data);
        let pairs = support.pair_counts();
        assert_eq!(pairs[0], [[65, 64]]);
        assert_eq!(pairs[3][0], [64, 64]);
        assert_eq!(pairs[3][3], [66, 65]);
        assert_eq!(pairs[4][0], [1, 0]);
        assert_eq!(pairs[4][3], [2, 1]);
        assert_eq!(pairs[5], [[0, 0]; 6]);
        let log = |x: f64| x.ln_1p();
        let expected = [
            log(3.),
            log(66.),
            log(1.),
            (log(64.) + log(65.) + log(1.)) / 3.,
            log(2.),
            0.,
            log(64.),
            (log(1.) + log(64.)) / 3.,
        ];
        for query in [[0, 3, 4], [4, 0, 3]] {
            for (actual, wanted) in support.features(&query).into_iter().zip(expected) {
                assert!((actual - wanted).abs() < 1e-12);
            }
        }
        assert_eq!(support.features(&[3, 5])[4], 0.);
        assert_eq!(support.features(&[3])[6], log(65.));
        assert_eq!(support.features(&[]), [0.; NAMES.len()]);
        assert_eq!(
            Support::from_profiles(6, &[]).features(&[2, 3]),
            [0.; NAMES.len()]
        );
    }
}
