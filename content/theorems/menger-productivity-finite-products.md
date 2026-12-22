---
name: Finite products of metrizable Menger spaces from binary productivity
kind: general
status: lean
lean: TopologyByExample.CoverGames.MengerProductive.pi
concerns:
  properties: [menger, omega-menger, separable, metrizable]
  operators: [product]
references:
  - source: tsaban-2011-selection-survey
    locator: 'Problems 6.7 and 6.10, p. 9'
    note: 'The consistency questions about finite products and finite unions.'
---
## Statement

Suppose the product of any two separable metrizable
[Menger](../properties/menger.md) spaces is Menger. Then
$\prod_{i\in I}X_i$ is Menger for every finite family $(X_i)_{i\in I}$
of metrizable Menger spaces.

## Proof

Every metrizable Menger space is [Lindelöf](menger-implies-lindelof.md)
and therefore [separable](lindelof-metrizable-implies-separable.md).
Thus the hypothesis applies to any two metrizable Menger spaces.

The empty product is a singleton, hence Menger. Inductively, if a
product of $n$ factors is Menger, it is also
[metrizable](product-metrizable.md). The hypothesis applies to this
product and the next factor. This proves the assertion for $n+1$
factors. $\blacksquare$

The [three assumptions on subsets of the natural numbers](miller-menger-products.md)
suffice for the hypothesis. Indeed, separable metrizable spaces are
[second countable](separable-metrizable-implies-second-countable.md)
and [regular](metrizable-implies-regular.md).

In particular, under these assumptions the product of any two Menger
subspaces of the real line is Menger. Also, the
[union theorem](menger-productivity-omega-unions.md) gives closure
under finite unions for sets of reals satisfying
$S_{\mathrm{fin}}(\Omega,\Omega)$, the
[$\omega$-Menger property](../properties/omega-menger.md).
