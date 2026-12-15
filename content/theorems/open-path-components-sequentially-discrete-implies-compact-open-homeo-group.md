---
name: A space that has open path components and is sequentially discrete has a compact-open topological homeomorphism group
kind: implication
hypotheses:
- open-path-components
- sequentially-discrete
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T542
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T542 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [has a compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md) and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). Thus $X$ [has a compact-open topological homeomorphism group](discrete-implies-compact-open-homeo-group.md). $\blacksquare$

## Examples

* [The gap grid](../spaces/gap-grid/index.md) does not have a compact-open topological homeomorphism group and has open path components.
* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) does not have a compact-open topological homeomorphism group and is sequentially discrete.
* [The empty space](../spaces/empty-space/index.md) has open path components and is sequentially discrete.
