---
name: A space that is almost discrete and R₀ is not semilocally contractible
kind: implication
hypotheses:
- almost-discrete
- r0
conclusion: ~semilocally-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.T365
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T365 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is almost discrete](../properties/almost-discrete.md) and [is R₀](../properties/r0.md), then $X$ [is not semilocally contractible](../properties/semilocally-contractible.md).

## Proof

$X$ [is scattered](almost-discrete-implies-scattered.md), [is a door space](almost-discrete-implies-door.md), and [is T₀](door-implies-t0.md). It follows that $X$ [is T₁](r0-t0-implies-t1.md), [is totally disconnected](scattered-t1-implies-totally-disconnected.md), and [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md).

It follows that $X$ [is not discrete](almost-discrete-implies-not-discrete.md) and [does not have open path components](totally-path-disconnected-open-path-components-implies-discrete.md). Thus $X$ [is not semilocally contractible](semilocally-contractible-implies-open-path-components.md). $\blacksquare$

## Examples

* [The metric fan](../spaces/metric-fan/index.md) is almost discrete and is R₀.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is almost discrete and is semilocally contractible.
* [The real line](../spaces/real-line/index.md) is R₀ and is semilocally contractible.
