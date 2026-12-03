---
name: Splitting off the first coordinate
status: lean
lean: TopologyByExample.BoxRealPower.headTailHomeomorph
---
## Statement

The countable box product $X$ of the reals is homeomorphic to $\mathbb{R} \times X$ via the map
separating the first coordinate from the tail sequence.

## Proof

Define $\Phi : X \to \mathbb{R} \times X$ by $\Phi(x) = (x(0), (x(n + 1))_{n \in \mathbb{N}})$
and $\Psi : \mathbb{R} \times X \to X$ by prepending the real coordinate to the sequence. Then
$\Phi$ and $\Psi$ are mutually inverse bijections. Under $\Phi$, a basic open box
$\prod_{n \in \mathbb{N}} U_n$ in $X$ corresponds exactly to the basic open product
$U_0 \times \prod_{n \in \mathbb{N}} U_{n + 1}$ in $\mathbb{R} \times X$. Hence both $\Phi$ and
$\Psi$ are continuous, so $\Phi$ is a homeomorphism. $\blacksquare$
