---
property: finite-dimensional
value: true
status: lean
lean: TopologyByExample.DoubleRay.Walk.finiteDimensional
lean_proof: "TopologyByExample.DoubleRay.Walk.finiteDimensional A"
---
Given a finite open cover, shrink its restriction to $X$ to an open
cover of multiplicity at most $\dim X+1$. Take the corresponding bands.
For each side choose an original member containing a pole of that side
and add the whole cap to the corresponding band. The result is an open
shrinking of the original cover. The two caps are disjoint, so the
multiplicity increases by at most one. $\blacksquare$
