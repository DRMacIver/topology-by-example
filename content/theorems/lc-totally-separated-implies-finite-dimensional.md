---
name: A space that is $LC$ and totally separated is finite-dimensional
kind: implication
hypotheses:
- lc
- totally-separated
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T819
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T819 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is finite-dimensional](../properties/finite-dimensional.md).

## Proof

$X$ [is semilocally contractible](lc-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is totally disconnected](totally-separated-implies-totally-disconnected.md). It follows that $X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is fully T₄](discrete-implies-fully-t4.md).

It follows that $X$ [is normal](fully-t4-implies-normal.md), [is a P-space](discrete-implies-p-space.md), and [has dimension at most one](normal-p-space-implies-dim-at-most-one.md). Thus $X$ [is finite-dimensional](dim-at-most-one-implies-finite-dimensional.md). $\blacksquare$

## Examples

* [The line with countably many origins](../spaces/line-countably-many-origins/index.md) is not finite-dimensional and is $LC$.
* [The Rubin-Schori-Walsh space](../spaces/rsw-space/index.md) is not finite-dimensional and is totally separated.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is totally separated.
