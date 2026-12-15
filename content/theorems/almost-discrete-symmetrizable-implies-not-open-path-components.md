---
name: A space that is almost discrete and symmetrizable does not have open path components
kind: implication
hypotheses:
- almost-discrete
- symmetrizable
conclusion: ~open-path-components
status: lean
lean: TopologyByExample.ForbiddenTriples.T702
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T702 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is almost discrete](../properties/almost-discrete.md) and [is symmetrizable](../properties/symmetrizable.md), then $X$ [does not have open path components](../properties/open-path-components.md).

## Proof

$X$ [is scattered](almost-discrete-implies-scattered.md), [is T₁](symmetrizable-implies-t1.md), and [is totally disconnected](scattered-t1-implies-totally-disconnected.md). It follows that $X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md) and [is not discrete](almost-discrete-implies-not-discrete.md).

Thus $X$ [does not have open path components](totally-path-disconnected-open-path-components-implies-discrete.md). $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) is almost discrete and has open path components.
* [The metric fan](../spaces/metric-fan/index.md) is almost discrete and is symmetrizable.
* [The circle](../spaces/circle/index.md) has open path components and is symmetrizable.
