---
name: A space that has open components and is a Stone space has cardinality at most $2^{\mathfrak{c}}$
kind: implication
hypotheses:
- open-components
- stone-space
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T402
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T402 _ _ hn h1 h2)
---
## Statement

If a space $X$ [has open components](../properties/open-components.md) and [is a Stone space](../properties/stone-space.md), then $X$ [has cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

$X$ [is totally disconnected](stone-space-implies-totally-disconnected.md), [is discrete](open-components-totally-disconnected-implies-discrete.md), and [is locally connected](discrete-implies-locally-connected.md). It follows that $X$ [is compact](stone-space-implies-compact.md), [is Hausdorff](stone-space-implies-t2.md), and [is normal](compact-t2-implies-normal.md).

It follows that $X$ [is σ-compact](compact-implies-sigma-compact.md), [is zero-dimensional](normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional.md), and [is Lindelöf](sigma-compact-implies-lindelof.md). It follows that $X$ [is second countable](locally-connected-zero-dimensional-lindelof-implies-second-countable.md), [is spectral](stone-space-implies-spectral.md), and [is sober](spectral-implies-sober.md).

It follows that $X$ [is T₀](sober-implies-t0.md). Thus $X$ [has cardinality at most $2^{\mathfrak{c}}$](second-countable-t0-implies-cardinality-at-most-2-to-c.md). $\blacksquare$

## Examples

* [He's locally compact dcpo](../spaces/he-dcpo/index.md) does not have cardinality at most $2^{\mathfrak{c}}$ and has open components.
* [The Cantor cube of weight $2^{\mathfrak{c}}$](../spaces/cantor-cube-two-to-c/index.md) does not have cardinality at most $2^{\mathfrak{c}}$ and is a Stone space.
* [The empty space](../spaces/empty-space/index.md) has open components and is a Stone space.
