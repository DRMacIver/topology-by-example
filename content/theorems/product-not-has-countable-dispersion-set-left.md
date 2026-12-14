---
name: A product of an uncountable space with a non-totally-disconnected space has no countable dispersion set
kind: transfer
operator: product
clauses:
  - [arg1.countable, arg2.totally-disconnected, ~result.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.SizeThreeGapResolutions.not_hasCountableDispersionSet_prod_left
lean_proof: "fun h ↦ Classical.byContradiction fun h' ↦ TopologyByExample.SizeThreeGapResolutions.not_hasCountableDispersionSet_prod_left (not_or.mp h').1 (not_or.mp h').2 h"
---
## Statement

If $X$ is not [countable](../properties/countable.md) and $Y$ is not [totally disconnected](../properties/totally-disconnected.md), then $X \times Y$ does not [have a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Since $Y$ is not totally disconnected, it contains a connected subset $C$ with at least two points. For any countable set $D \subseteq X \times Y$, its projection $\pi_1(D) \subseteq X$ is countable; since $X$ is uncountable, there exists $x \in X \setminus \pi_1(D)$. Then $\{x\} \times C$ is a connected subset of $(X \times Y) \setminus D$ with at least two points, so $(X \times Y) \setminus D$ is not totally disconnected. $\blacksquare$
