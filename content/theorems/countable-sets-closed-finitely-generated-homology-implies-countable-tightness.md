---
name: A space that has all countable subsets closed and has finitely generated total homology has countable tightness
kind: implication
hypotheses:
- countable-sets-closed
- finitely-generated-homology
conclusion: countable-tightness
status: lean
lean: TopologyByExample.ForbiddenTriples.T594
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T594 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [has finitely generated total homology](../properties/finitely-generated-homology.md), then $X$ [has countable tightness](../properties/countable-tightness.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is finite](totally-path-disconnected-finitely-generated-homology-implies-finite.md). It follows that $X$ [is countable](finite-implies-countable.md) and [is hereditarily separable](countable-implies-hereditarily-separable.md).

Thus $X$ [has countable tightness](hereditarily-separable-implies-countable-tightness.md). $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and does not have countable tightness.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and has finitely generated total homology.
* [The continuum cube](../spaces/continuum-cube/index.md) does not have countable tightness and has finitely generated total homology.
