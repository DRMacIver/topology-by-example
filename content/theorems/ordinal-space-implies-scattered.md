---
name: Ordinal spaces are scattered
kind: implication
hypotheses: [ordinal-space]
conclusion: scattered
status: lean
lean: TopologyByExample.scattered_of_ordinal
---
## Statement

Ordinal spaces are scattered.

## Proof

Let $x$ be the least point of a nonempty subset $A$ in a compatible well order.
The initial segment through $x$ is open, since it is either the whole space or
the open ray below the successor of $x$. It meets $A$ only at $x$. $\blacksquare$
