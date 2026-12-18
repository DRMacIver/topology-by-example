---
name: Infinitely many origins give a free quotient of infinite rank
status: lean
lean: TopologyByExample.LineWithOrigins.free_quotient
order: 9
when: [infinite]
---
## Statement

If $I$ is infinite, the fundamental group maps onto the free group
on countably infinitely many letters.

## Proof

This group is countably infinite, since each element is represented by
a finite reduced word. Label countably many origins by its elements,
once each, and use the identity on the remaining origins. The
[labelling construction](fundamental-group-quotients.md) gives the
desired surjection. $\blacksquare$
