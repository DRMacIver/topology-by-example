---
name: A space that is completely normal and has finitely many open sets is ultranormal
kind: implication
hypotheses:
- completely-normal
- finitely-many-open-sets
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T098
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T098 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is completely normal](../properties/completely-normal.md) and [has finitely many open sets](../properties/finitely-many-open-sets.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is normal](completely-normal-implies-normal.md), [is Artinian](finitely-many-open-sets-implies-artinian.md), and [is Alexandrov](artinian-implies-alexandrov.md). It follows that $X$ [is a P-space](alexandrov-implies-p-space.md), [is basically disconnected](p-space-implies-basically-disconnected.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is completely normal and has finitely many open sets.
* [The circle](../spaces/circle/index.md) is completely normal and is not ultranormal.
* [The pseudocircle](../spaces/pseudocircle/index.md) has finitely many open sets and is not ultranormal.
