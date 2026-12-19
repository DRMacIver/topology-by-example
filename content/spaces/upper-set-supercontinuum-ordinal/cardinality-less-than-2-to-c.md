---
value: independent
cases:
- axioms: ['~continuum-at-least-aleph-omega', power-continuum-at-least-aleph-omega]
  value: true
  status: lean
  lean: TopologyByExample.UpperSetSupercontinuumOrdinal.lt_power
- axioms: [gch]
  value: false
  status: lean
  lean: TopologyByExample.UpperSetSupercontinuumOrdinal.not_lt_power
---
The [underlying ordinal](index.md) has cardinality $\mathfrak c^+$.
If [$\mathfrak c<\aleph_\omega$](../../axioms/continuum-at-least-aleph-omega.md)
and [$\aleph_\omega\le 2^{\mathfrak c}$](../../axioms/power-continuum-at-least-aleph-omega.md),
then $\mathfrak c^+<\aleph_\omega$ since $\aleph_\omega$ is a limit
cardinal. Under [GCH](../../axioms/gch.md) we have
$\mathfrak c^+=2^{\mathfrak c}$. $\blacksquare$
