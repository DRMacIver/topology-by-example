---
name: A space that is almost discrete and hereditarily Lindelöf is ω-Menger
kind: implication
hypotheses:
- almost-discrete
- hereditarily-lindelof
conclusion: omega-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T476
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T476 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is almost discrete](../properties/almost-discrete.md) and [is hereditarily Lindelöf](../properties/hereditarily-lindelof.md), then $X$ [is ω-Menger](../properties/omega-menger.md).

## Proof

$X$ [is scattered](almost-discrete-implies-scattered.md), [is countable](hereditarily-lindelof-scattered-implies-countable.md), and [is ω-Rothberger](countable-implies-omega-rothberger.md). Thus $X$ [is ω-Menger](omega-rothberger-implies-omega-menger.md). $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) is almost discrete and is hereditarily Lindelöf.
* [The post office metric space](../spaces/post-office-metric/index.md) is almost discrete and is not ω-Menger.
* [The Peng–Wu group](../spaces/peng-wu-group/index.md) is hereditarily Lindelöf and is not ω-Menger.
