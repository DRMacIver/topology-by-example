---
name: A space that is locally finite and R₀ is ultranormal
kind: implication
hypotheses:
- locally-finite
- r0
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T528
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T528 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is locally finite](../properties/locally-finite.md) and [is R₀](../properties/r0.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is Alexandrov](locally-finite-implies-alexandrov.md), [is a partition space](alexandrov-r0-implies-partition-topology.md), and [is pseudometrizable](partition-topology-implies-pseudometrizable.md). It follows that $X$ [is paracompact](pseudometrizable-implies-paracompact.md), [is regular](pseudometrizable-implies-regular.md), and [is normal](paracompact-regular-implies-normal.md).

It follows that $X$ [is a P-space](alexandrov-implies-p-space.md), [is basically disconnected](p-space-implies-basically-disconnected.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md). Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is locally finite and is R₀.
* [The pseudocircle](../spaces/pseudocircle/index.md) is locally finite and is not ultranormal.
* [The circle](../spaces/circle/index.md) is R₀ and is not ultranormal.
