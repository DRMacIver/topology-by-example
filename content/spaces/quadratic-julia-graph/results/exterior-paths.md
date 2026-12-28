---
name: 'Every exterior path component meets every exterior fibre'
status: lean
lean: TopologyByExample.exists_joinedIn_exteriorJuliaGraph
order: 9
---
## Statement

For $a,b\notin M$ and $z\in J_a$ there is $w\in J_b$ and a path
from $(a,z)$ to $(b,w)$ in $\mathcal J$ lying entirely over
$\mathbb C\setminus M$.

## Proof

The [exterior](../../mandelbrot-exterior/connected.md) is connected.
Each point has a disc neighbourhood inside it with a [continuous motion
of the plane](../../../families/quadratic-julia-sets/results/ambient-motion.md)
carrying the central Julia set to the other Julia sets. Apply the
[path component theorem for moving fibres](../../../theorems/paths-moving-fibres.md)
to $G=\mathcal J\cap((\mathbb C\setminus M)\times\mathbb C)$. $\blacksquare$
