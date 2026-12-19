---
name: Weakly Lindelöf locally countable spaces are separable
kind: implication
hypotheses: [weakly-lindelof, locally-countable]
conclusion: separable
status: lean
lean: TopologyByExample.separable_of_weaklyLindelof_locallyCountable
---
## Statement

A [weakly Lindelöf](../properties/weakly-lindelof.md)
[locally countable](../properties/locally-countable.md) space is
[separable](../properties/separable.md).

## Proof

Cover the space by countable open neighbourhoods. A countable subfamily
has dense union, and that union is countable. $\blacksquare$
