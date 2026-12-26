# The unit equation and Bernoulli measures

## Objective and reduction

The [earlier Bernoulli reduction](../open-problems-survey/bernoulli-mutual-images-unit-equation.md)
leaves a two-term unit equation. Algebraic r generates a number field
containing r, its inverse and the inverse of 1−r. Outside the finite
union of the nonarchimedean supports of those three generators, the
subring they generate has absolute value at most one, so each of its
units has absolute value exactly one.

Below is an elementary auxiliary-polynomial argument for finiteness of
the equation x + (1−x) = 1 in S-units. It uses the product formula
and Northcott finiteness. It does not require a choice of generators for
the group of S-units. The approach is motivated by the Padé route in the
earlier note. I do not know a reference for this precise choice of
auxiliary polynomials and make no priority claim.

## Auxiliary polynomials

Fix n ≥ 1. For c = n and c = n+1 take
P_c(X) = [Zⁿ] (1−X+XZ)^(3n) (1−Z)^(−c). This is integral. Expand
first in X. The coefficient of Xⁱ is (−1)ⁱ times the binomial coefficient
(3n choose i) times [Zⁿ](1−Z)^(i−c). It vanishes for c ≤ i < c+n.
Thus P_c = A_c + B_c, where A_c is divisible by X^(2n) and B_c has
degree at most n. B_n has degree strictly less than n and the coefficient
of Xⁿ in B_(n+1) is (−1)ⁿ (3n choose n). The coefficient of X^(3n)
in P_n is also nonzero. Expanding first in Z shows that P_c is divisible
by (1−X)^(2n).

The determinant P_n B_(n+1) − P_(n+1) B_n has degree 4n with nonzero
leading coefficient. It is divisible by both X^(2n) and (1−X)^(2n).
Hence their product times a nonzero constant is the whole determinant.
For any x different from zero and one, and any y, at least one of
F_c(x,y) = A_c(x) + B_c(x)y = P_c(x) + B_c(x)(y−1) is nonzero.

## An estimate at every place

Put M(x) = max(1, |x|, |1−x|), defined separately at every place v.
Put h_v(x) = log M(x) and let w_v(x) be the largest of the three
nonnegative numbers
log(M(x)/|x|), log(M(x)/|1−x|), log M(x).
Call the corresponding labels 0, 1 and ∞. At least two of 1, |x| and
|1−x| are at least M(x)/2, by the triangle inequality. The sum of
the three numbers therefore exceeds w_v(x) by at most 2 log 2.

The coefficients of A_c and B_c and the coefficients in the expansion
of P_c in powers of X and 1−X all have absolute value at most 2^(6n).
Indeed the two binomial factors have top indices at most 3n, including
the negative binomial expansion. There are at most 3n+1 terms, absorbed
by another factor 4^n. Suppose x and y get the same label. After division
by M(x)^(3n) M(y), the expression for F_c as A_c+B_c y gives the bound
2^(9n) exp(−min(2n w_v(x),w_v(y))) at 0. At ∞ the same two terms work
in reverse, since B_c has degree at most n. At 1 use P_c+B_c(y−1)
and expand in Z first. The bound also holds at nonarchimedean places.

## Comparing heights

Take the N places over S including all archimedean places, counted with
multiplicity, and put h(x) = ∑ h_v(x). Northcott gives finiteness at
bounded h since the usual logarithmic height is at most h on these
solutions. The product formula for x and 1−x gives
3h(x) − 2N log 2 ≤ ∑ w_v(x) ≤ 3h(x).
By the product formula a nonzero F_c satisfies ∑ log |F_c(x,y)| ≥ 0,
since its absolute values at omitted places are at most one.

Suppose that solutions are unbounded in height. Pass to an unbounded
class with identical labels at all N places. Split [0,3] into finitely
many intervals of width at most 1/(10(N+1)). Pass again to an unbounded
class with each w_v(x)/h(x) in its own fixed interval. Choose x with
h(x) > 100(N+1), then y with h(y) > 100 h(x). Let
n = floor(h(y)/(2 h(x))). Thus 2n h(x) ≤ h(y) < (2n+2)h(x).
At each place w_v(y) ≥ 2n w_v(x) − h(y)/(10(N+1)).
For the nonzero choice of F_c the resulting bound on the sum of the logs
is at most
9nN log 2 + 3n h(x) + h(y) − 2n(3h(x) − 2N log 2) + h(y)/10.
This is negative by the choices of heights, a contradiction.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
