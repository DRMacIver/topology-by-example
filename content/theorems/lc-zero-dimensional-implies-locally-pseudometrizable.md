---
name: A space that is $LC$ and zero-dimensional is locally pseudometrizable
kind: implication
hypotheses:
- lc
- zero-dimensional
conclusion: locally-pseudometrizable
status: lean
lean: TopologyByExample.ForbiddenTriples.T296
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T296 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is locally pseudometrizable](../properties/locally-pseudometrizable.md).

## Proof

$X$ [is locally path connected](lc-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md). It follows that $X$ [is completely regular](zero-dimensional-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is R₀](regular-implies-r0.md).

It follows that $X$ [is a partition space](alexandrov-r0-implies-partition-topology.md) and [is pseudometrizable](partition-topology-implies-pseudometrizable.md). Thus $X$ [is locally pseudometrizable](pseudometrizable-implies-locally-pseudometrizable.md). $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) is $LC$ and is not locally pseudometrizable.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is zero-dimensional.
* [Arens space](../spaces/arens-space/index.md) is not locally pseudometrizable and is zero-dimensional.
