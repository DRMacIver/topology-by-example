---
name: Countable closed pseudocharacter in wedges of copies
kind: transfer
operator: wedge-of-copies
rule: iff-all
property: countable-closed-pseudocharacter
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.closedPseudocharacter_iff
---
## Statement

Let $X$ have at least two points and $L$ be nonempty. The [wedge of copies](../operators/wedge-of-copies.md) $X\bowtie L$ has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md) if and only if both $X$ and $L$ do.

## Proof

Fix $l\in L$ and $x\ne x_0$. The maps $u\mapsto[u,l]$ and $v\mapsto[x,v]$ inject $X$ and $L$ continuously into the wedge. The property passes back along these maps by taking inverse images.

Conversely, assume both factors have the property. Then $X$ is T₁, and the complement $D$ of the vertex $*$ is open in the wedge. It inherits the property as a subspace of the [product](product-countable-closed-pseudocharacter.md) $X\times L$.

The singleton $\{*\}$ is the inverse image of $\{x_0\}$ under the continuous projection $\pi$, so there are open neighbourhoods $V_n$ of $*$ with $\bigcap_n\overline{V_n}=\{*\}$. For $p\in D$ take open neighbourhoods of $p$ in $D$ whose relative closures intersect in $\{p\}$. These are open in the wedge. Choose $n$ with $p\notin\overline{V_n}$ and add the complement of $\overline{V_n}$ to the family. Its closure misses the vertex, so the closures in the wedge now intersect in $\{p\}$. $\blacksquare$
