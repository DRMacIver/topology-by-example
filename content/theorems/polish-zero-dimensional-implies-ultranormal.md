---
name: A space that is Polish and zero-dimensional is ultranormal
kind: implication
hypotheses:
- polish
- zero-dimensional
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T340
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T340 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is Polish](../properties/polish.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is completely metrizable](polish-implies-completely-metrizable.md), [is metrizable](completely-metrizable-implies-metrizable.md), and [is paracompact](metrizable-implies-paracompact.md). It follows that $X$ [is separable](polish-implies-separable.md), [satisfies the countable chain condition](separable-implies-countable-chain-condition.md), and [is Lindelöf](paracompact-countable-chain-condition-implies-lindelof.md).

It follows that $X$ [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md). Thus $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is Polish and is not ultranormal.
* [The Cantor set](../spaces/cantor-set/index.md) is Polish and is zero-dimensional.
* [Novak's space](../spaces/novak-space/index.md) is not ultranormal and is zero-dimensional.
