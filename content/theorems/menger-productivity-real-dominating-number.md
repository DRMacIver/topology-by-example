---
name: An ω-Menger set of reals of size 𝔡 under Menger productivity
kind: general
concerns:
  properties: [omega-menger, metrizable, menger]
status: lean
lean: TopologyByExample.CoverGames.MengerProductive.exists_real_omega
---
## Statement

Suppose the product of any two separable metrizable
[Menger](../properties/menger.md) spaces is Menger. Equivalently, it
suffices to assume this for [sets of reals](menger-productivity-real.md).

Then there is an [$\omega$-Menger](../properties/omega-menger.md)
subset of $\mathbb R$ of cardinality equal to the
[dominating number](bounding-dominating-splitting-numbers.md)
$\mathfrak d$ which fails the [Hurewicz property](selection-principles.md).

## Proof

Take a [Menger subset of the line of size $\mathfrak d$ failing the
Hurewicz property](menger-not-hurewicz-real-example.md). It is metrizable,
so [productivity makes it $\omega$-Menger](menger-productivity-omega.md).
$\blacksquare$
