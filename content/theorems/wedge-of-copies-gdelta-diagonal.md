---
name: Gδ-diagonals in wedges of copies
kind: transfer
operator: wedge-of-copies
rule: iff-all
property: gdelta-diagonal
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.gdeltaDiagonal_iff
---
## Statement

Let $X$ have at least two points and $L$ be nonempty. The [wedge of copies](../operators/wedge-of-copies.md) $X\bowtie L$ has [a Gδ-diagonal](../properties/gdelta-diagonal.md) if and only if both $X$ and $L$ do.

## Proof

Fix $l\in L$ and $x\ne x_0$. The maps $u\mapsto[u,l]$ and $v\mapsto[x,v]$ inject $X$ and $L$ continuously into the wedge. The property passes back along these maps by taking inverse images.

Conversely, assume both factors have the property. Then $X$ is T₁, and the complement $D$ of the vertex $*$ is open in the wedge. It inherits the property as a subspace of the [product](product-gdelta-diagonal.md) $X\times L$.

The singleton $\{x_0\}$ is Gδ by restricting the diagonal condition to $\{x_0\}\times X$. Thus $\{*\}$ is Gδ by continuity of the projection $\pi$ onto $X$. The diagonal of $D$ is Gδ in the square of the wedge because $D$ is open. Its union with the Gδ singleton $\{(*,*)\}$ gives the diagonal of the wedge. $\blacksquare$
