---
name: A space that has fewer than four points and is zero-dimensional is ultranormal
kind: implication
hypotheses:
- ~at-least-four-points
- zero-dimensional
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T743
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T743 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [has fewer than four points](../properties/at-least-four-points.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is finite](infinite-implies-at-least-four-points.md), [is compact](finite-implies-compact.md), and [is paracompact](compact-implies-paracompact.md). It follows that $X$ [is completely regular](zero-dimensional-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is normal](paracompact-regular-implies-normal.md).

It follows that $X$ [is Alexandrov](finite-implies-alexandrov.md), [is a P-space](alexandrov-implies-p-space.md), and [is basically disconnected](p-space-implies-basically-disconnected.md). It follows that $X$ [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [A finite particular point topology with at least three points](../spaces/particular-point-finite/index.md) has fewer than four points and is not ultranormal.
* [The empty space](../spaces/empty-space/index.md) has fewer than four points and is zero-dimensional.
* [Novak's space](../spaces/novak-space/index.md) is not ultranormal and is zero-dimensional.
