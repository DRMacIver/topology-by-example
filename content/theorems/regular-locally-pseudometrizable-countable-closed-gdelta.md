---
name: 'Countable closed sets in regular locally pseudometrizable spaces are $G_\delta$'
kind: general
concerns: {properties: [regular, locally-pseudometrizable, countable]}
status: lean
lean: TopologyByExample.isGδ_of_countable_closed_locallyPseudoMetrizable
---
## Statement

Every countable closed subset of a [regular](../properties/regular.md)
[locally pseudometrizable](../properties/locally-pseudometrizable.md)
space is a $G_\delta$.

## Proof

Let $A$ be countable and closed. For each $x \in A$, choose a closed
neighbourhood $F_x$ inside a pseudometrizable neighbourhood of $x$.
In the subspace $F_x$ the set $A \cap F_x$ is closed, so it is a
$G_\delta$. Indeed, it is the intersection over $n \ge 1$ of the
unions of the balls of radius $1/n$ centred at its points.

Extend each of these relative open sets to an open set of the whole
space and adjoin the complement of $F_x$. Their intersection is
$A \cup (X \setminus F_x)$, so this set is a $G_\delta$. Now
$$
A = \left(\bigcup_{x \in A} \operatorname{int} F_x\right)
\cap \bigcap_{x \in A} \bigl(A \cup (X \setminus F_x)\bigr)
$$
is a countable intersection of $G_\delta$ sets. $\blacksquare$
