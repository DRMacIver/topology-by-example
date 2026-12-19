---
name: Detecting separability of the generators by real homomorphisms
kind: general
concerns:
  properties: [completely-regular, separable]
  operators: [free-topological-group, free-abelian-topological-group]
status: lean
lean: TopologyByExample.MarkovFree.separable_of_group
---
## Statement

Let $\iota\colon X\to G$ map a [completely regular](../properties/completely-regular.md)
space into a group with a [separable](../properties/separable.md) topology.
Suppose the image generates $G$ and every continuous real function on
$X$ has the form $h\circ\iota$ for some continuous homomorphism
$h\colon G\to(\mathbb R,+)$. Then $X$ is separable.

## Proof

For each element of a countable dense set $D\subseteq G$, choose a
word representing it. Collect all letters used into a countable set
$A\subseteq X$. If $x\notin\overline A$, there is a continuous real
function on $X$ equal to one at $x$ and zero on $\overline A$.
Its corresponding homomorphism vanishes on the generators in
$\iota(A)$ and hence on $D$. By continuity it vanishes everywhere,
contradicting its value at $\iota(x)$. $\blacksquare$
