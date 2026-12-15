---
name: A space that has open path components and is totally separated is finite-dimensional
kind: implication
hypotheses:
- open-path-components
- totally-separated
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T557
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T557 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is finite-dimensional](../properties/finite-dimensional.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). It follows that $X$ [is fully T₄](discrete-implies-fully-t4.md), [is normal](fully-t4-implies-normal.md), and [is a P-space](discrete-implies-p-space.md).

It follows that $X$ [has dimension at most one](normal-p-space-implies-dim-at-most-one.md). Thus $X$ [is finite-dimensional](dim-at-most-one-implies-finite-dimensional.md). $\blacksquare$

## Examples

* [The countable power of the real line](../spaces/real-power/index.md) is not finite-dimensional and has open path components.
* [The Rubin-Schori-Walsh space](../spaces/rsw-space/index.md) is not finite-dimensional and is totally separated.
* [The empty space](../spaces/empty-space/index.md) has open path components and is totally separated.
