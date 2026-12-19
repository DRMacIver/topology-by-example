---
property: euler-characteristic-zero
value: true
when: [odd]
status: lean
lean: TopologyByExample.ManifoldProducts.euler
lean_proof: "(TopologyByExample.ManifoldProducts.euler m odd).mpr h_odd"
---
Here $d=3$. In the [product cell structure](cw.md) each $k$-cell of
$Y$ gives two cells of dimensions $k$ and $k+3$. Their contributions
to the Euler characteristic cancel. $\blacksquare$
