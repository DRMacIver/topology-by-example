---
name: Homeomorphic to the complex plane
status: lean
lean: TopologyByExample.Plane.nonempty_homeomorph_complex
order: 3
---
## Statement

The plane $\mathbb{R}^2$ is homeomorphic to the field $\mathbb{C}$ of complex
numbers with the topology of the metric $|z - w|$.

## Proof

The map $(x, y) \mapsto x + iy$ is a bijection $\mathbb{R}^2 \to \mathbb{C}$, and
$|(x + iy) - (x' + iy')| = \sqrt{(x - x')^2 + (y - y')^2}$. So it is an isometry
from the Euclidean metric of the plane onto the metric of $\mathbb{C}$, and the
Euclidean metric induces the topology of $\mathbb{R}^2$ (see the definition). An
isometric bijection is a homeomorphism. $\blacksquare$
