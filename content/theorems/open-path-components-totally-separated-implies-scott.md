---
name: A space that has open path components and is totally separated has the Scott topology
kind: implication
hypotheses:
- open-path-components
- totally-separated
conclusion: scott
status: lean
lean: TopologyByExample.ForbiddenTriples.T780
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T780 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [has the Scott topology](../properties/scott.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). It follows that $X$ [is locally connected](discrete-implies-locally-connected.md), [is zero-dimensional](discrete-implies-zero-dimensional.md), and [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md).

It follows that $X$ [is a $B$-space](alexandrov-implies-b-space.md), [is a $C$-space](b-space-implies-c-space.md), and [is Hausdorff](totally-separated-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md) and [is a $d$-space](t1-implies-d-space.md).

Thus $X$ [has the Scott topology](c-space-d-space-implies-scott.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) has open path components and does not have the Scott topology.
* [The empty space](../spaces/empty-space/index.md) has open path components and is totally separated.
* [The first uncountable ordinal](../spaces/omega-one/index.md) does not have the Scott topology and is totally separated.
