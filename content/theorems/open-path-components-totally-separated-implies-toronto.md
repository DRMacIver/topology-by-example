---
name: A space that has open path components and is totally separated is Toronto
kind: implication
hypotheses:
- open-path-components
- totally-separated
conclusion: toronto
status: lean
lean: TopologyByExample.ForbiddenTriples.T377
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T377 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is Toronto](../properties/toronto.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). Thus $X$ [is Toronto](discrete-implies-toronto.md). $\blacksquare$

## Examples

* [The either–or topology](../spaces/either-or/index.md) has open path components and is not Toronto.
* [The empty space](../spaces/empty-space/index.md) has open path components and is totally separated.
* [The metric fan](../spaces/metric-fan/index.md) is not Toronto and is totally separated.
