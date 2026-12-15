---
name: A space that is almost discrete and R₀ does not have open components
kind: implication
hypotheses:
- almost-discrete
- r0
conclusion: ~open-components
status: lean
lean: TopologyByExample.ForbiddenTriples.T199
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T199 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is almost discrete](../properties/almost-discrete.md) and [is R₀](../properties/r0.md), then $X$ [does not have open components](../properties/open-components.md).

## Proof

$X$ [is scattered](almost-discrete-implies-scattered.md), [is a door space](almost-discrete-implies-door.md), and [is T₀](door-implies-t0.md). It follows that $X$ [is T₁](r0-t0-implies-t1.md), [is totally disconnected](scattered-t1-implies-totally-disconnected.md), and [is not discrete](almost-discrete-implies-not-discrete.md).

Thus $X$ [does not have open components](open-components-totally-disconnected-implies-discrete.md). $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) is almost discrete and has open components.
* [The metric fan](../spaces/metric-fan/index.md) is almost discrete and is R₀.
* [The circle](../spaces/circle/index.md) has open components and is R₀.
