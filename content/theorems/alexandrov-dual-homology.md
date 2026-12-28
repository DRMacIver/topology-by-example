---
name: Dual Alexandrov spaces have isomorphic homology
kind: general
concerns:
  properties: [alexandrov, acyclic, finitely-generated-homology]
status: lean
lean: TopologyByExample.AlexandrovHomology.equivalent
---
## Statement

Let $X$ be [Alexandrov](../properties/alexandrov.md). Give the same
set the topology whose open sets are the closed sets of $X$, obtaining
$X^{\mathrm{op}}$. Then $X$ and $X^{\mathrm{op}}$ have isomorphic
[singular homology](../glossary/singular-homology.md) in every degree
over every commutative ring.

## Proof

Write $x\le y$ if every open neighbourhood of $x$ contains $y$.
This preorder reverses on passing to $X^{\mathrm{op}}$. Consider
$$
Z=\{(x,y):x\le y\}\subseteq X\times X^{\mathrm{op}}.
$$
For the first projection, the inverse image of the least neighbourhood
of $a$ consists of the pairs with $a\le x\le y$. Contract it in two
steps by sending $(x,y)$ first to $(a,y)$ and then to $(a,a)$.
The maps are continuous, and successive maps are homotopic by
[pointwise specialisation](specialization-relative-homotopy.md)
since the first step decreases the pair in the product preorder
and the second increases it.

For the second projection the corresponding pairs satisfy $x\le y\le b$.
Use $(x,y)\mapsto(x,b)\mapsto(b,b)$ in the same way. Thus both
projections induce [homology isomorphisms](alexandrov-homology-principal.md). $\blacksquare$
