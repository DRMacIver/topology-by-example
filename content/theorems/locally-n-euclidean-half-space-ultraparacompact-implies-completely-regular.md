---
name: A space that is locally an $n$-dimensional Euclidean half-space and ultraparacompact is completely regular
kind: implication
hypotheses:
- locally-n-euclidean-half-space
- ultraparacompact
conclusion: completely-regular
status: lean
lean: TopologyByExample.ForbiddenTriples.T849
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T849 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is completely regular](../properties/completely-regular.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md). It follows that $X$ [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md), [is locally pseudometrizable](locally-metrizable-implies-locally-pseudometrizable.md), and [is R₀](locally-pseudometrizable-implies-r0.md).

Thus $X$ [is completely regular](normal-r0-implies-completely-regular.md). $\blacksquare$

## Examples

* [The telophase space](../spaces/telophase/index.md) is not completely regular and is locally an $n$-dimensional Euclidean half-space.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is not completely regular and is ultraparacompact.
* [The one-point space](../spaces/one-point-space/index.md) is locally an $n$-dimensional Euclidean half-space and is ultraparacompact.
