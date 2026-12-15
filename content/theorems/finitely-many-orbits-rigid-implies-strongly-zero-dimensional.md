---
name: A space that has finitely many homeomorphism orbits and is rigid is strongly zero-dimensional
kind: implication
hypotheses:
- finitely-many-orbits
- rigid
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T565
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T565 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [has finitely many homeomorphism orbits](../properties/finitely-many-orbits.md) and [is rigid](../properties/rigid.md), then $X$ [is strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

$X$ [is finite](finitely-many-orbits-rigid-implies-finite.md), [is Alexandrov](finite-implies-alexandrov.md), and [is a P-space](alexandrov-implies-p-space.md). It follows that $X$ [is basically disconnected](p-space-implies-basically-disconnected.md).

Thus $X$ [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has finitely many homeomorphism orbits and is rigid.
* [The circle](../spaces/circle/index.md) has finitely many homeomorphism orbits and is not strongly zero-dimensional.
* [The rigid square](../spaces/rigid-square/index.md) is rigid and is not strongly zero-dimensional.
