---
name: Homogeneous Polish spaces with a cut point
kind: characterisation
hypotheses: [homogeneous, polish, has-cut-point]
spaces: [real-line]
status: lean
lean: TopologyByExample.Characterisations.homogeneous_polish_cutPoint
---
## Statement

Every [homogeneous](../properties/homogeneous.md)
[Polish](../properties/polish.md) space with a
[cut point](../properties/has-cut-point.md) is homeomorphic to the
[real line](../spaces/real-line/index.md).

## Proof

Let $X$ be such a space. Removing any point of $X$ leaves
[two open connected components](homogeneous-spaces-cut-point-punctures.md).
There is a [linear order](homogeneous-spaces-cut-point-order.md) on $X$ whose two
open rays at each point are exactly these components.

Write $L$ for the same set with the order topology. The identity from
$X$ to $L$ is continuous, so $L$ is connected and separable. Each
homeomorphism $e$ of $X$ is still a homeomorphism of $L$. Indeed, it
takes the two components of $X\setminus\{p\}$ onto the two components of
$X\setminus\{e(p)\}$, so both $e$ and its inverse take rays to rays.

Thus $L$ is homogeneous. It is nontrivial because $X$ has a cut point.
By the [characterisation of the line among ordered spaces](connected-separable-lots-homogeneous-nontrivial-characterisation.md),
$L$ is homeomorphic to $\mathbb R$. In particular it is metrizable and
Baire. The same homeomorphisms act transitively on both $X$ and $L$, so
the [open mapping theorem for homogeneous bijections](homogeneous-bijection-open.md)
makes the identity from $X$ to $L$ open. The two topologies coincide.
$\blacksquare$
