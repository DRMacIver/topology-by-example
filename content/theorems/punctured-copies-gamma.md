---
name: The γ property for a sum of punctured copies
kind: general
concerns: {properties: [gamma-space, gdelta-diagonal]}
status: lean
lean: TopologyByExample.PuncturedCopies.gamma
---
## Statement

Let $X$ be a [γ-space](../properties/gamma-space.md) with a
[$G_\delta$-diagonal](../properties/gdelta-diagonal.md) and
$(d_n)$ a sequence in $X$. Then the topological sum of
$X\setminus\{d_n\}$ over $n\in\mathbb N$ is a γ-space.

## Proof

Give $\mathbb N$ the discrete topology. Then $\mathbb N\times X$
is a [union of countably many continuous images](gamma-space-countable-images.md)
of $X$, so it has the γ property. The graph of $n\mapsto d_n$ is
the inverse image of the diagonal under the continuous map
$(n,x)\mapsto(x,d_n)$, hence is a $G_\delta$. Its complement is the
required sum, and [$F_\sigma$ subspaces inherit the γ property](gamma-space-fsigma-subspaces.md).
$\blacksquare$
