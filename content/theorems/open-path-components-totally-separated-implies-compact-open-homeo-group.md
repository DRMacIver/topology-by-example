---
name: A space that has open path components and is totally separated has a compact-open topological homeomorphism group
kind: implication
hypotheses:
- open-path-components
- totally-separated
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T215
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T215 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [has a compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). Thus $X$ [has a compact-open topological homeomorphism group](discrete-implies-compact-open-homeo-group.md). $\blacksquare$

## Examples

* [The gap grid](../spaces/gap-grid/index.md) does not have a compact-open topological homeomorphism group and has open path components.
* [The space of rational numbers](../spaces/rationals/index.md) does not have a compact-open topological homeomorphism group and is totally separated.
* [The empty space](../spaces/empty-space/index.md) has open path components and is totally separated.
