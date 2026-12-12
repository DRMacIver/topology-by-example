---
property: finite-dimensional
value: true
when: [finite, nonempty]
status: lean
lean: TopologyByExample.LineWithOrigins.finiteDimensional
---
Restrict a finite open cover to [one open sheet](../results/removing-all-but-one-origin.md).
This sheet is a real line, so the restricted cover has an open shrinking of
multiplicity at most two. For each origin choose one original cover member
containing it and restore that member in full. This gives an open shrinking
covering the whole space with multiplicity at most $2+|I|$. $\blacksquare$
