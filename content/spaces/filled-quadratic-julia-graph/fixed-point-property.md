---
value: false
status: lean
lean: TopologyByExample.HasExteriorSection.not_fixedPointProperty
lean_proof: 'TopologyByExample.QuadraticFilledJuliaGraph.exteriorSection.not_fixedPointProperty'
---
For $|z|>1/2$, take $c=z-z^2$. Then $z$ is a repelling fixed point
of $f_c$ and belongs to $J_c$. This gives a continuous section
$z\mapsto(c,z)$ of the projection to starting points near infinity.
As in the [general construction](../../theorems/exterior-section-fixed-points.md),
applying the section at the positive real number $|z|+2$ gives
a continuous self-map with strictly larger second-coordinate modulus. $\blacksquare$
