---
name: A Menger subgroup of the countable power of the integers of size 𝔡 under Menger productivity
kind: general
concerns:
  properties: [menger, omega-menger, metrizable]
status: lean
lean: TopologyByExample.CoverGames.MengerProductive.exists_int_subgroup
---
## Statement

Suppose the product of any two separable metrizable
[Menger](../properties/menger.md) spaces is Menger. Equivalently, it
suffices to assume this for [sets of reals](menger-productivity-real.md).

Then $\mathbb Z^{\mathbb N}$ has a Menger subgroup of cardinality
equal to the [dominating number](bounding-dominating-splitting-numbers.md)
$\mathfrak d$.

## Proof

The [construction of a Menger set of reals of size $\mathfrak d$](menger-not-hurewicz-real-example.md)
first gives a Menger set $B\subseteq 2^{\mathbb N}$ of that size.
It is infinite, since every nonempty finite family in $\mathbb N^{\mathbb N}$
is bounded by its pointwise maximum and cannot be dominating.
As $B$ is metrizable, [productivity makes it $\omega$-Menger](menger-productivity-omega.md).

Regarding the two digits as integers gives a continuous injection
$B\to\mathbb Z^{\mathbb N}$. Hence the image lies in a
[Menger subgroup of the same cardinality](omega-menger-subgroup.md).
$\blacksquare$
