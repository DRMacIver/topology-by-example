//! Exact two-phase rational simplex (`tools/finite_t0_rules_groups.py::lp_feasible`).
//!
//! Finds an exact point `x >= 0` with `A_le x <= b_le` (`b_le >= 0`) and `A_ge x >= b_ge`
//! (`b_ge >= 0`) using Bland's rule over exact `i128` rationals. If any intermediate
//! arithmetic overflows `i128`, returns `LpOutcome::Overflow` so the caller can fall back
//! to arbitrary-precision Python `Fraction`.

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
struct Rat {
    n: i128,
    d: i128, // always > 0, gcd(|n|, d) == 1
}

#[inline]
fn gcd_u128(mut a: u128, mut b: u128) -> u128 {
    while b != 0 {
        let r = a % b;
        a = b;
        b = r;
    }
    a
}

impl Rat {
    const ZERO: Self = Self { n: 0, d: 1 };
    const ONE: Self = Self { n: 1, d: 1 };
    const NEG_ONE: Self = Self { n: -1, d: 1 };

    #[inline]
    fn new(mut n: i128, mut d: i128) -> Option<Self> {
        if d == 0 {
            return None;
        }
        if n == 0 {
            return Some(Self::ZERO);
        }
        if d < 0 {
            n = n.checked_neg()?;
            d = d.checked_neg()?;
        }
        let g = gcd_u128(n.unsigned_abs(), d as u128) as i128;
        Some(Self { n: n / g, d: d / g })
    }

    #[inline]
    fn is_zero(self) -> bool {
        self.n == 0
    }

    #[inline]
    fn is_pos(self) -> bool {
        self.n > 0
    }

    #[inline]
    fn add(self, other: Self) -> Option<Self> {
        if self.n == 0 {
            return Some(other);
        }
        if other.n == 0 {
            return Some(self);
        }
        let g = gcd_u128(self.d as u128, other.d as u128) as i128;
        let sd = self.d / g;
        let od = other.d / g;
        let num = self.n.checked_mul(od)?.checked_add(other.n.checked_mul(sd)?)?;
        if num == 0 {
            return Some(Self::ZERO);
        }
        let g2 = gcd_u128(num.unsigned_abs(), g as u128) as i128;
        let den = sd.checked_mul(other.d / g2)?;
        Some(Self { n: num / g2, d: den })
    }

    #[inline]
    fn sub(self, other: Self) -> Option<Self> {
        if other.n == 0 {
            return Some(self);
        }
        self.add(Self { n: other.n.checked_neg()?, d: other.d })
    }

    #[inline]
    fn mul(self, other: Self) -> Option<Self> {
        if self.n == 0 || other.n == 0 {
            return Some(Self::ZERO);
        }
        let g1 = gcd_u128(self.n.unsigned_abs(), other.d as u128) as i128;
        let g2 = gcd_u128(other.n.unsigned_abs(), self.d as u128) as i128;
        let num = (self.n / g1).checked_mul(other.n / g2)?;
        let den = (self.d / g2).checked_mul(other.d / g1)?;
        Some(Self { n: num, d: den })
    }

    #[inline]
    fn div(self, other: Self) -> Option<Self> {
        if other.n == 0 {
            return None;
        }
        if self.n == 0 {
            return Some(Self::ZERO);
        }
        let inv = if other.n < 0 {
            Self {
                n: other.d.checked_neg()?,
                d: other.n.checked_neg()?,
            }
        } else {
            Self {
                n: other.d,
                d: other.n,
            }
        };
        self.mul(inv)
    }

    #[inline]
    fn cmp_rat(self, other: Self) -> Option<std::cmp::Ordering> {
        if self == other {
            return Some(std::cmp::Ordering::Equal);
        }
        if self.n <= 0 && other.n > 0 {
            return Some(std::cmp::Ordering::Less);
        }
        if self.n >= 0 && other.n < 0 {
            return Some(std::cmp::Ordering::Greater);
        }
        let g = gcd_u128(self.d as u128, other.d as u128) as i128;
        let lhs = self.n.checked_mul(other.d / g)?;
        let rhs = other.n.checked_mul(self.d / g)?;
        Some(lhs.cmp(&rhs))
    }
}

pub enum LpOutcome {
    Feasible(Vec<(i128, i128)>),
    Infeasible,
    Overflow,
}

/// Exact two-phase simplex matching `finite_t0_rules_groups.lp_feasible`.
pub fn lp_feasible(
    a_le: &[Vec<(i128, i128)>],
    b_le: &[(i128, i128)],
    a_ge: &[Vec<(i128, i128)>],
    b_ge: &[(i128, i128)],
    m: usize,
) -> LpOutcome {
    let nle = a_le.len();
    let nge = a_ge.len();
    let nrows = nle + nge;
    let ncol = m + nle + 2 * nge;
    let art_start = m + nle + nge;

    let mut rows: Vec<Vec<Rat>> = Vec::with_capacity(nrows);
    let mut rhs: Vec<Rat> = Vec::with_capacity(nrows);
    let mut basis: Vec<usize> = Vec::with_capacity(nrows);
    let mut in_basis = vec![false; ncol];

    for (i, (row, &(bn, bd))) in a_le.iter().zip(b_le.iter()).enumerate() {
        let mut r = vec![Rat::ZERO; ncol];
        for (j, &(vn, vd)) in row.iter().enumerate() {
            let Some(val) = Rat::new(vn, vd) else {
                return LpOutcome::Overflow;
            };
            r[j] = val;
        }
        r[m + i] = Rat::ONE;
        let Some(bi) = Rat::new(bn, bd) else {
            return LpOutcome::Overflow;
        };
        rows.push(r);
        rhs.push(bi);
        basis.push(m + i);
        in_basis[m + i] = true;
    }

    for (i, (row, &(bn, bd))) in a_ge.iter().zip(b_ge.iter()).enumerate() {
        let mut r = vec![Rat::ZERO; ncol];
        for (j, &(vn, vd)) in row.iter().enumerate() {
            let Some(val) = Rat::new(vn, vd) else {
                return LpOutcome::Overflow;
            };
            r[j] = val;
        }
        r[m + nle + i] = Rat::NEG_ONE;
        r[art_start + i] = Rat::ONE;
        let Some(bi) = Rat::new(bn, bd) else {
            return LpOutcome::Overflow;
        };
        rows.push(r);
        rhs.push(bi);
        basis.push(art_start + i);
        in_basis[art_start + i] = true;
    }

    let mut red_cost = vec![Rat::ZERO; ncol];
    for j in art_start..ncol {
        red_cost[j] = Rat::NEG_ONE;
    }
    for (r, &bj) in rows.iter().zip(basis.iter()) {
        if bj >= art_start {
            // cb == -1, so red_cost[j] -= (-1) * r[j] => red_cost[j] += r[j]
            for j in 0..ncol {
                if !r[j].is_zero() {
                    let Some(v) = red_cost[j].add(r[j]) else {
                        return LpOutcome::Overflow;
                    };
                    red_cost[j] = v;
                }
            }
        }
    }

    let mut support: Vec<(usize, Rat)> = Vec::with_capacity(ncol);

    for _ in 0..10_000 {
        let mut enter: Option<usize> = None;
        for j in 0..ncol {
            if red_cost[j].is_pos() && !in_basis[j] {
                enter = Some(j);
                break;
            }
        }
        let Some(enter) = enter else {
            break;
        };

        let mut best_ratio: Option<Rat> = None;
        let mut best_bj: usize = usize::MAX;
        let mut leave_row: Option<usize> = None;

        for i in 0..nrows {
            let a_ie = rows[i][enter];
            if !a_ie.is_pos() {
                continue;
            }
            let Some(q) = rhs[i].div(a_ie) else {
                return LpOutcome::Overflow;
            };
            let bj = basis[i];
            match best_ratio {
                None => {
                    best_ratio = Some(q);
                    best_bj = bj;
                    leave_row = Some(i);
                }
                Some(br) => {
                    let Some(ord) = q.cmp_rat(br) else {
                        return LpOutcome::Overflow;
                    };
                    if ord == std::cmp::Ordering::Less
                        || (ord == std::cmp::Ordering::Equal && (bj, i) < (best_bj, leave_row.unwrap()))
                    {
                        best_ratio = Some(q);
                        best_bj = bj;
                        leave_row = Some(i);
                    }
                }
            }
        }
        let Some(i) = leave_row else {
            return LpOutcome::Infeasible;
        };

        let piv = rows[i][enter];
        if piv != Rat::ONE {
            for v in &mut rows[i] {
                if !v.is_zero() {
                    let Some(nv) = v.div(piv) else {
                        return LpOutcome::Overflow;
                    };
                    *v = nv;
                }
            }
            let Some(nrhs) = rhs[i].div(piv) else {
                return LpOutcome::Overflow;
            };
            rhs[i] = nrhs;
        }
        support.clear();
        for (j, &c) in rows[i].iter().enumerate() {
            if !c.is_zero() {
                support.push((j, c));
            }
        }
        let piv_rhs = rhs[i];
        for k in 0..nrows {
            if k == i {
                continue;
            }
            let f = rows[k][enter];
            if f.is_zero() {
                continue;
            }
            for &(j, c) in &support {
                let Some(prod) = f.mul(c) else {
                    return LpOutcome::Overflow;
                };
                let Some(nv) = rows[k][j].sub(prod) else {
                    return LpOutcome::Overflow;
                };
                rows[k][j] = nv;
            }
            if !piv_rhs.is_zero() {
                let Some(prod) = f.mul(piv_rhs) else {
                    return LpOutcome::Overflow;
                };
                let Some(nv) = rhs[k].sub(prod) else {
                    return LpOutcome::Overflow;
                };
                rhs[k] = nv;
            }
        }
        let f = red_cost[enter];
        if !f.is_zero() {
            for &(j, c) in &support {
                let Some(prod) = f.mul(c) else {
                    return LpOutcome::Overflow;
                };
                let Some(nv) = red_cost[j].sub(prod) else {
                    return LpOutcome::Overflow;
                };
                red_cost[j] = nv;
            }
        }
        in_basis[basis[i]] = false;
        basis[i] = enter;
        in_basis[enter] = true;
    }

    for (&bj, &r) in basis.iter().zip(rhs.iter()) {
        if bj >= art_start && !r.is_zero() {
            return LpOutcome::Infeasible;
        }
    }
    let mut x = vec![(0i128, 1i128); m];
    for (&bj, &r) in basis.iter().zip(rhs.iter()) {
        if bj < m {
            x[bj] = (r.n, r.d);
        }
    }
    LpOutcome::Feasible(x)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn small_feasible_and_infeasible() {
        // x0 + x1 <= 2, x0 >= 1, x1 >= 1 => x = (1, 1)
        let a_le = vec![vec![(1, 1), (1, 1)]];
        let b_le = vec![(2, 1)];
        let a_ge = vec![vec![(1, 1), (0, 1)], vec![(0, 1), (1, 1)]];
        let b_ge = vec![(1, 1), (1, 1)];
        match lp_feasible(&a_le, &b_le, &a_ge, &b_ge, 2) {
            LpOutcome::Feasible(x) => assert_eq!(x, vec![(1, 1), (1, 1)]),
            _ => panic!("expected feasible"),
        }

        // x0 + x1 <= 1, x0 >= 1, x1 >= 1 => infeasible
        match lp_feasible(&a_le, &[(1, 1)], &a_ge, &b_ge, 2) {
            LpOutcome::Infeasible => {}
            _ => panic!("expected infeasible"),
        }
    }
}
