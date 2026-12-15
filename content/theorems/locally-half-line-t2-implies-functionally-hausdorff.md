---
name: A space that is locally a Euclidean half-line and Hausdorff is functionally Hausdorff
kind: implication
hypotheses:
- locally-half-line
- t2
conclusion: functionally-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T620
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T620 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is locally a Euclidean half-line](../properties/locally-half-line.md) and [is Hausdorff](../properties/t2.md), then $X$ [is functionally Hausdorff](../properties/functionally-hausdorff.md).

## Proof

$X$ [is locally an $n$-dimensional Euclidean half-space](locally-half-line-implies-locally-n-euclidean-half-space.md), [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), and [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md). It follows that $X$ [is regular](t2-weakly-locally-compact-implies-regular.md), [is completely regular](regular-weakly-locally-compact-implies-completely-regular.md), and [is sober](t2-implies-sober.md).

It follows that $X$ [is T₀](sober-implies-t0.md). Thus $X$ [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md). $\blacksquare$

## Examples

* [The telophase space](../spaces/telophase/index.md) is not functionally Hausdorff and is locally a Euclidean half-line.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is not functionally Hausdorff and is Hausdorff.
* [The unit interval](../spaces/unit-interval/index.md) is locally a Euclidean half-line and is Hausdorff.
