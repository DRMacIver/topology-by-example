---
name: Sequentially discrete strongly KC spaces are anticompact
kind: implication
hypotheses: [strongly-kc, sequentially-discrete]
conclusion: anticompact
status: lean
lean: TopologyByExample.SequentiallyDiscreteSpace.anticompact_of_stronglyKC
---
## Statement

Every [strongly KC](../properties/strongly-kc.md),
[sequentially discrete](../properties/sequentially-discrete.md) space
is [anticompact](../properties/anticompact.md).

## Proof

Every compact subset is
[countably compact](compact-implies-countably-compact.md),
so it is [finite](strongly-kc-sequentially-discrete-countably-compact-sets.md). $\blacksquare$
