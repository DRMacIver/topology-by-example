---
property: partial-transversal-dichotomy
value: false
status: lean
lean: TopologyByExample.Alpha.Transversal.Grid.closed_ray
lean_proof: '(TopologyByExample.Alpha.Transversal.Grid.closed_ray (A := A) h_continuum).2'
when: [continuum]
---
Choose $a<b$ in $A$. The upper ray $[b,\infty)$ is open and
contains $b$ but omits $a$.
Thus each factor is non-indiscrete. The index set has cardinality
$\mathfrak c$, at least the
[bounding number](../../../theorems/bounding-number-bounds.md),
so the [large product obstruction](../../../theorems/transversal-grid-product.md)
applies. $\blacksquare$
