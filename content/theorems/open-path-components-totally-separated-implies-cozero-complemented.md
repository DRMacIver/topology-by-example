---
name: A space that has open path components and is totally separated is cozero complemented
kind: implication
hypotheses:
- open-path-components
- totally-separated
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.ForbiddenTriples.T184
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T184 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is cozero complemented](../properties/cozero-complemented.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md) and [is perfectly normal](cw-complex-implies-perfectly-normal.md).

Thus $X$ [is cozero complemented](perfectly-normal-implies-cozero-complemented.md). $\blacksquare$

## Examples

* [The long circle](../spaces/long-circle/index.md) is not cozero complemented and has open path components.
* [The Michael line](../spaces/michael-line/index.md) is not cozero complemented and is totally separated.
* [The empty space](../spaces/empty-space/index.md) has open path components and is totally separated.
