//! Counts of examples supplying each signed condition and each one-condition deletion.
//!
//! The training export and selection must use the same pool. A named profile
//! is counted once, even when several space names share it.

use crate::bitset::ProfileColumns;
use crate::pool::{BuiltPool, ClosedProfile};

pub const BASE_FEATURES: usize = 8;
const SIGN_FEATURES: usize = 6;
pub const NAMES: [&str; BASE_FEATURES + 3 * SIGN_FEATURES] = [
    "w:min",
    "w:max",
    "w:named-min",
    "w:named-mean",
    "w:drop-positive-min",
    "w:face-min",
    "w:face-max",
    "w:face-mean",
    "w:odds-min",
    "w:named-odds-min",
    "w:known-min",
    "w:named-known-min",
    "w:minority-min",
    "w:named-minority-min",
    "w:odds-mean",
    "w:named-odds-mean",
    "w:known-mean",
    "w:named-known-mean",
    "w:minority-mean",
    "w:named-minority-mean",
    "w:odds-max",
    "w:named-odds-max",
    "w:known-max",
    "w:named-known-max",
    "w:minority-max",
    "w:named-minority-max",
];
pub type Features = [f64; NAMES.len()];

#[derive(Clone, Debug)]
pub struct Support {
    columns: ProfileColumns,
    named: Vec<u64>,
    total_count: Vec<u32>,
    named_count: Vec<u32>,
    signs: Vec<[f64; SIGN_FEATURES]>,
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
        // Distinguish a rare sign from a sparsely studied property.
        // Unknown entries contribute to neither side of these counts.
        let signs = (0..width)
            .map(|i| {
                let mut features = [0.; SIGN_FEATURES];
                for (j, counts) in [&total_count, &named_count].into_iter().enumerate() {
                    let yes = counts[i] as f64;
                    let no = counts[i ^ 1] as f64;
                    features[j] = (yes + 0.5).ln() - (no + 0.5).ln();
                    features[j + 2] = (yes + no).ln_1p();
                    features[j + 4] = yes.min(no).ln_1p();
                }
                features
            })
            .collect();
        Self {
            columns,
            named,
            total_count,
            named_count,
            signs,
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
    /// count profiles containing the remaining literals. Transform counts
    /// with log(1 + count) before aggregating. Append summaries of the
    /// smoothed log odds, coverage and rarer sign. Use zero for an empty group.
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
        let mut minima = [f64::INFINITY; SIGN_FEATURES];
        let mut maxima = [f64::NEG_INFINITY; SIGN_FEATURES];
        let mut sums = [0.; SIGN_FEATURES];
        for (k, &lit) in lits.iter().enumerate() {
            let idx = lit as usize;
            for (j, &value) in self.signs[idx].iter().enumerate() {
                minima[j] = minima[j].min(value);
                maxima[j] = maxima[j].max(value);
                sums[j] += value;
            }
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
        let base = [
            log(lo),
            log(hi),
            log(named_lo),
            named_sum / n,
            log(positive_lo.unwrap_or(0)),
            log(face_lo),
            log(face_hi),
            face_sum / n,
        ];
        let mut result = [0.; NAMES.len()];
        result[..BASE_FEATURES].copy_from_slice(&base);
        let summaries = [minima, sums.map(|v| v / n), maxima];
        result[BASE_FEATURES..].copy_from_slice(summaries.as_flattened());
        result
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::bitset::LitBits;

    #[test]
    fn missing_signs_do_not_count_as_negations() {
        let data: Vec<_> = [Some(0), Some(0), Some(1), None]
            .into_iter()
            .map(|lit| {
                let mut bits = LitBits::new(2);
                if let Some(i) = lit {
                    bits.set(i);
                }
                ClosedProfile {
                    id: String::new(),
                    is_named: lit != Some(1),
                    is_shadow: false,
                    coverage: bits.coverage(),
                    bits,
                    cond_bits: 0,
                }
            })
            .collect();
        let support = Support::from_profiles(2, &data);
        for sign in [0, 1] {
            let polarity = if sign == 0 { 1. } else { -1. };
            let expected = [
                polarity * (2.5_f64 / 1.5).ln(),
                polarity * 5_f64.ln(),
                4_f64.ln(),
                3_f64.ln(),
                2_f64.ln(),
                0.,
            ];
            let values = support.features(&[sign]);
            for group in values[BASE_FEATURES..].as_chunks::<SIGN_FEATURES>().0 {
                for (value, target) in group.iter().zip(expected) {
                    assert!((value - target).abs() < 1e-12);
                }
            }
        }
    }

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
