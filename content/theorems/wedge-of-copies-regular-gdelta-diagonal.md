---
name: Regular Gδ-diagonals in wedges of copies
kind: transfer
operator: wedge-of-copies
rule: iff-all
property: regular-gdelta-diagonal
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.regularGDeltaDiagonal_iff
---
## Statement

Let $X$ have at least two points and $L$ be nonempty. The [wedge of copies](../operators/wedge-of-copies.md) $X\bowtie L$ has [a regular Gδ-diagonal](../properties/regular-gdelta-diagonal.md) if and only if both $X$ and $L$ do.

## Proof

Fix $l\in L$ and $x\ne x_0$. The maps $u\mapsto[u,l]$ and $v\mapsto[x,v]$ inject $X$ and $L$ continuously into the wedge. The property passes back along these maps by taking inverse images.

Conversely, assume both factors have the property. Then $X$ is T₁, and the complement $D$ of the vertex $*$ is open in the wedge. It inherits the property as a subspace of the [product](product-regular-gdelta-diagonal.md) $X\times L$.

Pull back a countable family of open neighbourhoods of the diagonal of $X$ under $\pi\times\pi$, where $\pi$ is the projection onto $X$. Choose the neighbourhoods so that their closures intersect in the diagonal. A pair in all the closures of the inverse images has equal projections, so it consists of two vertices or two points of $D$.

The singleton $\{x_0\}$ is a regular Gδ by restricting the diagonal condition to $\{x_0\}\times X$. Pulling back under $\pi$ gives open neighbourhoods $V_m$ of $*$ with $\bigcap_m\overline{V_m}=\{*\}$. Let $B_n$ be open neighbourhoods of the diagonal in $D^2$ whose relative closures intersect in that diagonal. Add the countably many open sets
$$
B_n\cup(V_m\times V_m)
$$
to the first family. Each contains the entire diagonal. For any pair in $D^2$ choose $m$ for which the first coordinate lies outside $\overline{V_m}$. If the pair lies in all the new closures, it must lie in every relative closure of $B_n$, so its coordinates coincide. $\blacksquare$
