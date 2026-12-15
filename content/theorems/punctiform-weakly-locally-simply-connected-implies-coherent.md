---
name: A space that is punctiform and weakly locally simply connected is coherent
kind: implication
hypotheses:
- punctiform
- weakly-locally-simply-connected
conclusion: coherent
status: lean
lean: TopologyByExample.ForbiddenTriples.T213
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T213 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is punctiform](../properties/punctiform.md) and [is weakly locally simply connected](../properties/weakly-locally-simply-connected.md), then $X$ [is coherent](../properties/coherent.md).

## Proof

$X$ [has open path components](weakly-locally-simply-connected-implies-open-path-components.md), [is totally path disconnected](punctiform-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is metrizable](discrete-implies-metrizable.md) and [is regular](metrizable-implies-regular.md).

Thus $X$ [is coherent](regular-implies-coherent.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is not coherent and is punctiform.
* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is not coherent and is weakly locally simply connected.
* [The one-point space](../spaces/one-point-space/index.md) is punctiform and is weakly locally simply connected.
