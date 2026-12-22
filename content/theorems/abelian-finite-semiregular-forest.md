---
name: Fixed points in finite semiregular forests with abelian symmetry group
kind: implication
hypotheses: [finite, t0, completely-normal, semiregular, abelian-homeomorphism-group, ~homeomorphism-fixed-point-property]
conclusion: discrete
status: lean
lean: TopologyByExample.FinitePoset.discreteTopology_of_not_homeomorphismFixedPointProperty
lean_proof: TopologyByExample.FinitePoset.discreteTopology_of_not_homeomorphismFixedPointProperty X h6
---
## Statement

Let $X$ be a [finite](../properties/finite.md),
[completely normal](../properties/completely-normal.md),
[semiregular](../properties/semiregular.md) [$T_0$](../properties/t0.md)
space with [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ admits a [fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md)
then $X$ is [discrete](../properties/discrete.md).

## Proof

Order $X$ with the open sets upward closed. If the order has a strict
comparison, [there are two maximal points](rigid-finite-semiregular-forest.md)
with the same set of strict predecessors $\downarrow p$ for some $p$.
Their transposition is a homeomorphism. Every homeomorphism commutes
with it, so preserves its support and hence also $\downarrow p$.
Its greatest element $p$ must be fixed, a contradiction. $\blacksquare$
