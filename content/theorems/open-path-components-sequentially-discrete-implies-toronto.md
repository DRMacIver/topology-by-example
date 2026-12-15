---
name: A space that has open path components and is sequentially discrete is Toronto
kind: implication
hypotheses:
- open-path-components
- sequentially-discrete
conclusion: toronto
status: lean
lean: TopologyByExample.ForbiddenTriples.T537
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T537 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is Toronto](../properties/toronto.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md) and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). Thus $X$ [is Toronto](discrete-implies-toronto.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has open path components and is sequentially discrete.
* [The either–or topology](../spaces/either-or/index.md) has open path components and is not Toronto.
* [Appert space](../spaces/appert-space/index.md) is sequentially discrete and is not Toronto.
