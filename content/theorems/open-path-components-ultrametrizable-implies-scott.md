---
name: A space that has open path components and is ultrametrizable has the Scott topology
kind: implication
hypotheses:
- open-path-components
- ultrametrizable
conclusion: scott
status: lean
lean: TopologyByExample.ForbiddenTriples.T141
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T141 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is ultrametrizable](../properties/ultrametrizable.md), then $X$ [has the Scott topology](../properties/scott.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is ultranormal](ultrametrizable-implies-ultranormal.md), and [is normal](ultranormal-implies-normal.md). It follows that $X$ [is metrizable](ultrametrizable-implies-metrizable.md), [is perfectly normal](metrizable-implies-perfectly-normal.md), and [is R₀](perfectly-normal-implies-r0.md).

It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md), [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). It follows that $X$ [is monotonically normal](metrizable-implies-monotonically-normal.md), [is T₁](monotonically-normal-implies-t1.md), and [is T₀](t1-implies-t0.md).

It follows that $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). It follows that $X$ [is locally connected](discrete-implies-locally-connected.md), [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md), and [is a $B$-space](alexandrov-implies-b-space.md).

It follows that $X$ [is a $C$-space](b-space-implies-c-space.md) and [is a $d$-space](t1-implies-d-space.md). Thus $X$ [has the Scott topology](c-space-d-space-implies-scott.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) has open path components and does not have the Scott topology.
* [The empty space](../spaces/empty-space/index.md) has open path components and is ultrametrizable.
* [The Cantor set](../spaces/cantor-set/index.md) does not have the Scott topology and is ultrametrizable.
