---
name: A space that has open path components and is sequentially discrete is cozero complemented
kind: implication
hypotheses:
- open-path-components
- sequentially-discrete
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.ForbiddenTriples.T351
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T351 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is cozero complemented](../properties/cozero-complemented.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is a CW-complex](discrete-implies-cw-complex.md). It follows that $X$ [is perfectly normal](cw-complex-implies-perfectly-normal.md).

Thus $X$ [is cozero complemented](perfectly-normal-implies-cozero-complemented.md). $\blacksquare$

## Examples

* [The long circle](../spaces/long-circle/index.md) is not cozero complemented and has open path components.
* [The Stone–Čech remainder of $[0, \infty)$](../spaces/beta-half-line-remainder/index.md) is not cozero complemented and is sequentially discrete.
* [The empty space](../spaces/empty-space/index.md) has open path components and is sequentially discrete.
