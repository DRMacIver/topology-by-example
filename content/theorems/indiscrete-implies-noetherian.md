---
name: Every indiscrete space is Noetherian
kind: implication
hypotheses: [indiscrete]
conclusion: noetherian
status: lean
lean: TopologyByExample.indiscrete_noetherianSpace
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space is [Noetherian](../properties/noetherian.md).

## Proof

An indiscrete space has at most two open sets, $\emptyset$ and the whole space, so its lattice of open sets is finite and therefore satisfies the ascending chain condition. $\blacksquare$
