---
name: A space that has open path components and is sequentially discrete is developable
kind: implication
hypotheses:
- open-path-components
- sequentially-discrete
conclusion: developable
status: lean
lean: TopologyByExample.ForbiddenTriples.T809
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T809 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is developable](../properties/developable.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is metrizable](discrete-implies-metrizable.md). Thus $X$ [is developable](metrizable-implies-developable.md). $\blacksquare$

## Examples

* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is not developable and has open path components.
* [The club fan](../spaces/club-fan/index.md) is not developable and is sequentially discrete.
* [The empty space](../spaces/empty-space/index.md) has open path components and is sequentially discrete.
