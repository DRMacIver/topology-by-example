---
name: A space that has open components and is a Stone space is cozero complemented
kind: implication
hypotheses:
- open-components
- stone-space
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.ForbiddenTriples.T061
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T061 _ _ hn h1 h2)
---
## Statement

If a space $X$ [has open components](../properties/open-components.md) and [is a Stone space](../properties/stone-space.md), then $X$ [is cozero complemented](../properties/cozero-complemented.md).

## Proof

$X$ [is totally disconnected](stone-space-implies-totally-disconnected.md), [is discrete](open-components-totally-disconnected-implies-discrete.md), and [is a CW-complex](discrete-implies-cw-complex.md). It follows that $X$ [is perfectly normal](cw-complex-implies-perfectly-normal.md).

Thus $X$ [is cozero complemented](perfectly-normal-implies-cozero-complemented.md). $\blacksquare$

## Examples

* [The long circle](../spaces/long-circle/index.md) is not cozero complemented and has open components.
* [The uncountable Fort space](../spaces/fort-uncountable/index.md) is not cozero complemented and is a Stone space.
* [The empty space](../spaces/empty-space/index.md) has open components and is a Stone space.
