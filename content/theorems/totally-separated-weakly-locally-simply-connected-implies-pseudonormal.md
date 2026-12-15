---
name: A space that is totally separated and weakly locally simply connected is pseudonormal
kind: implication
hypotheses:
- totally-separated
- weakly-locally-simply-connected
conclusion: pseudonormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T580
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T580 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally separated](../properties/totally-separated.md) and [is weakly locally simply connected](../properties/weakly-locally-simply-connected.md), then $X$ [is pseudonormal](../properties/pseudonormal.md).

## Proof

$X$ [has open path components](weakly-locally-simply-connected-implies-open-path-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md). It follows that $X$ [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), [is metrizable](discrete-implies-metrizable.md), and [is regular](metrizable-implies-regular.md).

It follows that $X$ [is a P-space](discrete-implies-p-space.md). Thus $X$ [is pseudonormal](regular-p-space-implies-pseudonormal.md). $\blacksquare$

## Examples

* [The countable tightness modification of Novák’s space](../spaces/tight-novak/index.md) is not pseudonormal and is totally separated.
* [The telophase space](../spaces/telophase/index.md) is not pseudonormal and is weakly locally simply connected.
* [The one-point space](../spaces/one-point-space/index.md) is totally separated and is weakly locally simply connected.
