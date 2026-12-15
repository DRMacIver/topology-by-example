---
name: A space that is embeddable in the real line and scattered is strongly zero-dimensional
kind: implication
hypotheses:
- embeddable-in-real-line
- scattered
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T773
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T773 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is embeddable in the real line](../properties/embeddable-in-real-line.md) and [is scattered](../properties/scattered.md), then $X$ [is strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

$X$ [is metrizable](embeddable-in-real-line-implies-metrizable.md), [is zero-dimensional](scattered-metrizable-implies-zero-dimensional.md), and [is second countable](embeddable-in-real-line-implies-second-countable.md). It follows that $X$ [is Lindelöf](second-countable-implies-lindelof.md), [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md), and [is ultranormal](ultraparacompact-implies-ultranormal.md).

Thus $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is embeddable in the real line and is scattered.
* [The real line](../spaces/real-line/index.md) is embeddable in the real line and is not strongly zero-dimensional.
* [The double of Solomon’s scattered space](../spaces/double-solomon/index.md) is scattered and is not strongly zero-dimensional.
