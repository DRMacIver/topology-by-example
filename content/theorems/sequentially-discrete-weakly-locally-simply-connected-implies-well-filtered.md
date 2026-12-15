---
name: A space that is sequentially discrete and weakly locally simply connected is well-filtered
kind: implication
hypotheses:
- sequentially-discrete
- weakly-locally-simply-connected
conclusion: well-filtered
status: lean
lean: TopologyByExample.ForbiddenTriples.T195
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T195 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly locally simply connected](../properties/weakly-locally-simply-connected.md), then $X$ [is well-filtered](../properties/well-filtered.md).

## Proof

$X$ [has open path components](weakly-locally-simply-connected-implies-open-path-components.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is scattered](discrete-implies-scattered.md), [is T₁](totally-path-disconnected-implies-t1.md), and [is T₀](t1-implies-t0.md).

It follows that $X$ [is sober](scattered-t0-implies-sober.md). Thus $X$ [is well-filtered](sober-implies-well-filtered.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly locally simply connected.
* [The compact-complement space of the weak P-point deletion](../spaces/co-weak-p-point-deletion/index.md) is sequentially discrete and is not well-filtered.
* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is weakly locally simply connected and is not well-filtered.
