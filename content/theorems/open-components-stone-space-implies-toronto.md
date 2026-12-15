---
name: A space that has open components and is a Stone space is Toronto
kind: implication
hypotheses:
- open-components
- stone-space
conclusion: toronto
status: lean
lean: TopologyByExample.ForbiddenTriples.T082
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T082 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [has open components](../properties/open-components.md) and [is a Stone space](../properties/stone-space.md), then $X$ [is Toronto](../properties/toronto.md).

## Proof

$X$ [is totally disconnected](stone-space-implies-totally-disconnected.md) and [is discrete](open-components-totally-disconnected-implies-discrete.md). Thus $X$ [is Toronto](discrete-implies-toronto.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has open components and is a Stone space.
* [The either–or topology](../spaces/either-or/index.md) has open components and is not Toronto.
* [The Fort space of cardinality $2^{\mathfrak{c}}$](../spaces/fort-two-to-c/index.md) is a Stone space and is not Toronto.
