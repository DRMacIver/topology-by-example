---
name: A space that is strongly connected and ultraparacompact is weakly locally compact
kind: implication
hypotheses:
- strongly-connected
- ultraparacompact
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T616
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T616 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is strongly connected](../properties/strongly-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is ultraconnected](normal-strongly-connected-implies-ultraconnected.md). It follows that $X$ [is strongly paracompact](ultraparacompact-implies-strongly-paracompact.md), [is paracompact](strongly-paracompact-implies-paracompact.md), and [is metacompact](paracompact-implies-metacompact.md).

It follows that $X$ [is compact](ultraconnected-metacompact-implies-compact.md). Thus $X$ [is weakly locally compact](compact-implies-weakly-locally-compact.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is strongly connected and is ultraparacompact.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is strongly connected and is not weakly locally compact.
* [The space of rational numbers](../spaces/rationals/index.md) is ultraparacompact and is not weakly locally compact.
