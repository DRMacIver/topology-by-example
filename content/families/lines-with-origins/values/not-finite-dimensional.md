---
property: finite-dimensional
value: false
when: [infinite]
status: lean
lean: TopologyByExample.LineWithOrigins.not_finiteDimensional
---
Choose $m\ge 2$ distinct origins. For each chosen origin take the
complement of the other $m-1$ chosen origins. These sets form an open
cover since the space is [T₁](t1.md). Each chosen origin belongs to just
one member, so every open shrinking that still covers must keep it there.
All $m$ shrunk sets therefore contain a common punctured interval about
zero. Their multiplicity is $m$, which can be arbitrarily large. $\blacksquare$
