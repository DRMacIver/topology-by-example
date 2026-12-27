---
value: false
status: lean
lean: TopologyByExample.HasExteriorSection.not_dimAtMostOneSpace
lean_proof: 'TopologyByExample.QuadraticFilledJuliaGraph.exteriorSection.not_dimAtMostOneSpace'
---
For $|z|>1/2$, take $c=z-z^2$. Then $z$ is a repelling fixed point
of $f_c$ and belongs to $J_c$. This gives a continuous section
$z\mapsto(c,z)$ of the projection to starting points near infinity.
The image of a small closed square in this region is a closed copy
of the [square](../closed-square/dim-at-most-one.md). Dimension at most one
passes to closed subspaces and fails for the square. $\blacksquare$
