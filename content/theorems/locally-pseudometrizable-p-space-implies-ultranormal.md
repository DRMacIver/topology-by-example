---
name: A space that is locally pseudometrizable and a P-space is ultranormal
kind: implication
hypotheses:
- locally-pseudometrizable
- p-space
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T844
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T844 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is locally pseudometrizable](../properties/locally-pseudometrizable.md) and [is a P-space](../properties/p-space.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is first countable](locally-pseudometrizable-implies-first-countable.md), [is Alexandrov](first-countable-p-space-implies-alexandrov.md), and [is R₀](locally-pseudometrizable-implies-r0.md). It follows that $X$ [is a partition space](alexandrov-r0-implies-partition-topology.md), [is pseudometrizable](partition-topology-implies-pseudometrizable.md), and [is paracompact](pseudometrizable-implies-paracompact.md).

It follows that $X$ [is regular](pseudometrizable-implies-regular.md), [is normal](paracompact-regular-implies-normal.md), and [is basically disconnected](p-space-implies-basically-disconnected.md). It follows that $X$ [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

Thus $X$ [is ultranormal](normal-strongly-zero-dimensional-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is locally pseudometrizable and is a P-space.
* [The circle](../spaces/circle/index.md) is locally pseudometrizable and is not ultranormal.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is a P-space and is not ultranormal.
