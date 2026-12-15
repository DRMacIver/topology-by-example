---
name: The space of components is the Cantor set
status: lean
lean: TopologyByExample.BabelCube.nonempty_homeomorph_connectedComponents
order: 8
---
## Statement

The quotient of $\mathcal{B}$ by its connected components is homeomorphic to the Cantor set
$2^{\mathbb{N}}$.

## Proof

Under a homeomorphism $\varphi : \mathcal{B} \to K \times \mathcal{C}$ with $K = 2^{\mathbb{N}}$
from the [decomposition](results/cantor-decomposition.md), two points lie in the same component
exactly when their images have the same first coordinate, as in the proof that
[the components are copies of the connected cube](results/components.md). So the first projection
induces a continuous bijection from the space of components onto $K$. The space of components is
compact, being a quotient of the compact space $\mathcal{B}$, and $K$ is Hausdorff, so this
bijection is a homeomorphism. $\blacksquare$
