---
name: Under CH, regular sequentially compact spaces of weight at most continuum are pseudoradial
kind: implication
hypotheses: [regular, sequentially-compact, weight-at-most-c]
conclusion: pseudoradial
axioms: [ch]
status: lean
lean: TopologyByExample.RadialMore.pseudo_of_small_weight_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). A
[regular](../properties/regular.md)
[sequentially compact](../properties/sequentially-compact.md) space of
[weight at most the continuum](../properties/weight-at-most-c.md)
is [pseudoradial](../properties/pseudoradial.md).

## Proof

Let $A$ be radially closed. Every sequence in $A$ has a subsequence
converging in the ambient space, and its limit lies in $A$ by radial
closedness. Thus $A$ is sequentially compact, hence countably compact.

Fix $x\in\overline A$. By CH we can give the members of a base distinct
indices in $\omega_1$. For each basic neighbourhood of $x$ choose a
closed neighbourhood of $x$ contained in it. Any countable family of
these closed neighbourhoods has intersection meeting $A$. Otherwise
their complements cover $A$ and finitely many suffice. This is impossible
since every finite intersection is a neighbourhood of $x$.

For each $\alpha<\omega_1$ take $x_\alpha\in A$ in all the chosen
closed neighbourhoods with indices at most $\alpha$. There are only
countably many of them. Each basic neighbourhood of $x$ contains every
$x_\alpha$ from its index onwards. Hence this transfinite sequence
converges to $x$, so $x\in A$. Thus $A$ is closed. $\blacksquare$
