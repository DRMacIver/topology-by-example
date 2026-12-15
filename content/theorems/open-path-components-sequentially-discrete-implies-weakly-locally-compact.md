---
name: A space that has open path components and is sequentially discrete is weakly locally compact
kind: implication
hypotheses:
- open-path-components
- sequentially-discrete
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T460
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T460 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md) and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). Thus $X$ [is weakly locally compact](discrete-implies-weakly-locally-compact.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has open path components and is sequentially discrete.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) has open path components and is not weakly locally compact.
* [The club fan](../spaces/club-fan/index.md) is sequentially discrete and is not weakly locally compact.
