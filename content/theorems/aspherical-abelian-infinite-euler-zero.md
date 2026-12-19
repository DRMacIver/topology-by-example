---
name: Vanishing Euler characteristic for aspherical spaces with infinite finitely generated abelian fundamental group
kind: implication
hypotheses: [path-connected, aspherical, abelian-fundamental-group, finitely-generated-fundamental-group, ~finite-fundamental-group]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.AveragedCones.euler_zero
lean_proof: TopologyByExample.AveragedCones.euler_zero h5
---
## Statement

Every [path connected](../properties/path-connected.md)
[aspherical](../properties/aspherical.md) space with
[infinite](../properties/finite-fundamental-group.md)
[finitely generated](../properties/finitely-generated-fundamental-group.md)
[abelian](../properties/abelian-fundamental-group.md) fundamental group
has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

The infinite fundamental group gives a basepoint, so the space is
nonempty. By the [binomial cycle theorem](aspherical-abelian-binomial-cycles.md)
there are integers $r,m>0$ such that in each positive degree $n$
there are $\binom rn$ independent integral classes generating a
subgroup containing $mH_n(X;\mathbb Z)$.

These classes give a basis over $\mathbb Q$. Indeed, a rational
cycle becomes integral after multiplication by a positive integer.
Multiplying once more by $m$ gives a class in the span of the
chosen classes. Conversely, if a rational linear combination of the
chosen cycles is a boundary, clear denominators both in the
coefficients and in a filling chain. Integral independence forces
all the coefficients to vanish.

The same dimension formula holds in degree zero since the space is
path connected. Thus the rational homology vanishes above degree
$r$, and the Euler characteristic is
$$
  \sum_{n=0}^r (-1)^n\binom rn=(1-1)^r=0.
$$
$\blacksquare$
