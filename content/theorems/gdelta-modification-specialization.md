---
name: Specialization under $G_\delta$ modification
kind: general
concerns: {operators: [gdelta-modification]}
status: lean
lean: TopologyByExample.GDeltaModification.specializes_iff
---
## Statement

A point $y$ belongs to the closure of $\{x\}$ in $X$ precisely
when it does so in the [$G_\delta$ modification](../operators/gdelta-modification.md).

## Proof

Every original open neighbourhood of $y$ remains open. Conversely,
if each original open neighbourhood of $y$ contains $x$, so does
each countable intersection of such neighbourhoods. $\blacksquare$
