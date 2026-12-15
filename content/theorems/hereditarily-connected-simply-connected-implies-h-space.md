---
name: A space that is hereditarily connected and simply connected admits an H-space structure
kind: implication
hypotheses:
- hereditarily-connected
- simply-connected
conclusion: h-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T672
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T672 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is hereditarily connected](../properties/hereditarily-connected.md) and [is simply connected](../properties/simply-connected.md), then $X$ [admits an H-space structure](../properties/h-space.md).

## Proof

$X$ [is nonempty](simply-connected-implies-nonempty.md). Thus $X$ [admits an H-space structure](hereditarily-connected-not-empty-space-property-implies-h-space.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) does not admit an H-space structure and is hereditarily connected.
* [The sphere](../spaces/sphere/index.md) does not admit an H-space structure and is simply connected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is hereditarily connected and is simply connected.
