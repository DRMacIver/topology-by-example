---
name: A space that is hereditarily Lindelöf and an ordinal space is ω-Menger
kind: implication
hypotheses:
- hereditarily-lindelof
- ordinal-space
conclusion: omega-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T103
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T103 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is hereditarily Lindelöf](../properties/hereditarily-lindelof.md) and [is an ordinal space](../properties/ordinal-space.md), then $X$ [is ω-Menger](../properties/omega-menger.md).

## Proof

$X$ [is scattered](ordinal-space-implies-scattered.md), [is countable](hereditarily-lindelof-scattered-implies-countable.md), and [is ω-Rothberger](countable-implies-omega-rothberger.md). Thus $X$ [is ω-Menger](omega-rothberger-implies-omega-menger.md). $\blacksquare$

## Examples

* [The Peng–Wu group](../spaces/peng-wu-group/index.md) is hereditarily Lindelöf and is not ω-Menger.
* [The ordinal space $[0, \omega \cdot 2]$](../spaces/second-limit-ordinal/index.md) is hereditarily Lindelöf and is an ordinal space.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not ω-Menger and is an ordinal space.
