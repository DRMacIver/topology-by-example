//! Closure of a set of complete profiles under disjoint sums with fixed generators
//! (`src/topology_by_example/profile_dag.py::fast_global_closure`).

use rustc_hash::FxHashSet;

/// A column of the sum that depends on a few columns of both summands.
pub struct TableRule {
    pub bit: u32,
    pub deps: Vec<u32>,
    /// The value at `a | (b << deps.len())`, where `a` and `b` collect the `deps` of each summand.
    pub values: Vec<bool>,
}

/// The profile of a sum as a function of the profiles of the summands.
pub struct SumRules {
    pub ones: u128,
    pub and: u128,
    pub or: u128,
    pub tables: Vec<TableRule>,
}

impl SumRules {
    #[inline]
    fn apply(&self, a: u128, b: u128) -> u128 {
        let mut out = self.ones | (a & b & self.and) | ((a | b) & self.or);
        for t in &self.tables {
            let index = t.deps.iter().enumerate().fold(0usize, |index, (k, &d)| {
                index | (((a >> d) & 1) as usize) << k | (((b >> d) & 1) as usize) << (k + t.deps.len())
            });
            out |= u128::from(t.values[index]) << t.bit;
        }
        out
    }
}

/// Add sums with members of `generators` to `pool`, for at most `rounds` rounds or until there
/// are `cap` profiles. The first round starts from `frontier`, a part of the pool. Which ones are kept at the cap is deterministic but has no significance.
pub fn sum_closure(
    pool: Vec<u128>,
    mut frontier: Vec<u128>,
    generators: &[u128],
    rules: &SumRules,
    rounds: usize,
    cap: usize,
) -> Result<Vec<u128>, String> {
    for t in &rules.tables {
        if t.bit >= 128 || t.deps.iter().any(|&d| d >= 128) || t.values.len() != 1 << (2 * t.deps.len()) {
            return Err("bad table rule".to_string());
        }
    }
    frontier.sort_unstable();
    let mut seen: FxHashSet<u128> = pool.into_iter().collect();
    for _ in 0..rounds {
        if frontier.is_empty() || seen.len() >= cap {
            break;
        }
        let mut found = Vec::new();
        'round: for &a in &frontier {
            for &b in generators {
                let sum = rules.apply(a, b);
                if seen.insert(sum) {
                    found.push(sum);
                    if seen.len() >= cap {
                        break 'round;
                    }
                }
            }
        }
        found.sort_unstable();
        frontier = found;
    }
    Ok(seen.into_iter().collect())
}

#[cfg(test)]
mod tests {
    use super::*;

    fn rules() -> SumRules {
        // Bit 0 is constant, bits 1 and 2 are AND and OR, bit 3 is the parity of bits 3.
        let parity = TableRule { bit: 3, deps: vec![3], values: vec![false, true, true, false] };
        SumRules { ones: 1, and: 2, or: 4, tables: vec![parity] }
    }

    #[test]
    fn applies_each_kind_of_rule() {
        assert_eq!(rules().apply(0b1110, 0b0010), 0b1111);
        assert_eq!(rules().apply(0b1010, 0b1000), 0b0001);
    }

    #[test]
    fn closes_and_respects_the_limits() {
        let close = |rounds, cap| {
            let pool = vec![0b1010, 0b0101];
            let mut out = sum_closure(pool.clone(), pool.clone(), &pool, &rules(), rounds, cap).unwrap();
            out.sort_unstable();
            out
        };
        assert_eq!(close(0, 100), vec![0b0101, 0b1010]);
        // One round adds 0011, 1101 and (from 0101 twice) nothing new.
        assert_eq!(close(1, 100), vec![0b0011, 0b0101, 0b1010, 0b1101]);
        assert_eq!(close(8, 100), vec![0b0011, 0b0101, 0b1010, 0b1011, 0b1101]);
        assert_eq!(close(8, 4).len(), 4);
        assert_eq!(close(8, 1).len(), 2);
    }
}
