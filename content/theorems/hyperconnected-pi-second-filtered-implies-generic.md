---
name: 'A generic point from well-filteredness and countable $\pi$-character'
kind: implication
hypotheses: [hyperconnected, second-category, countable-pi-character, well-filtered]
conclusion: has-generic-point
status: lean
lean: TopologyByExample.PiCategory.filtered
lean_proof: >-
  @TopologyByExample.PiCategory.filtered X t h1 h3 h2 h4
---
## Statement

In a [hyperconnected](../properties/hyperconnected.md) space of
[second category](../properties/second-category.md) with
[countable $\pi$-character](../properties/countable-pi-character.md), [well-filteredness](../properties/well-filtered.md)
implies the existence of a [generic point](../properties/has-generic-point.md).

## Proof

Take a maximal point $m$ in the specialisation preorder. Such a point
exists by Zorn's lemma. Indeed the space is nonempty, and the saturations
of singletons along any nonempty chain form a filtered family of nonempty
compact saturated sets. By well-filteredness their intersection is
nonempty, giving an upper bound for the chain.

For any $x$, take a [common generisation](hyperconnected-pi-common-generisation.md)
$z$ of $m$ and $x$. Maximality makes $z$ and $m$ topologically
indistinguishable, so $m$ belongs to every neighbourhood of $x$.
$\blacksquare$
