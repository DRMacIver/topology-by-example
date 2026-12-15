---
name: A space that is $LC$ and zero-dimensional is an F-space in the zero-set sense
kind: implication
hypotheses:
- lc
- zero-dimensional
conclusion: zero-set-f-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T467
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T467 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is an F-space in the zero-set sense](../properties/zero-set-f-space.md).

## Proof

$X$ [is locally path connected](lc-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md). It follows that $X$ [is a P-space](alexandrov-implies-p-space.md) and [is basically disconnected](p-space-implies-basically-disconnected.md).

Thus $X$ [is an F-space in the zero-set sense](basically-disconnected-implies-zero-set-f-space.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is $LC$ and is zero-dimensional.
* [The circle](../spaces/circle/index.md) is $LC$ and is not an F-space in the zero-set sense.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is zero-dimensional and is not an F-space in the zero-set sense.
