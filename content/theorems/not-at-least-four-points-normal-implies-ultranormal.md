---
name: A space that has fewer than four points and is normal is ultranormal
kind: implication
hypotheses:
- ~at-least-four-points
- normal
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T087
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T087 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [has fewer than four points](../properties/at-least-four-points.md) and [is normal](../properties/normal.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is finite](infinite-implies-at-least-four-points.md), [is Alexandrov](finite-implies-alexandrov.md), and [is a P-space](alexandrov-implies-p-space.md). It follows that $X$ [is basically disconnected](p-space-implies-basically-disconnected.md) and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has fewer than four points and is normal.
* [A finite particular point topology with at least three points](../spaces/particular-point-finite/index.md) has fewer than four points and is not ultranormal.
* [The circle](../spaces/circle/index.md) is normal and is not ultranormal.
