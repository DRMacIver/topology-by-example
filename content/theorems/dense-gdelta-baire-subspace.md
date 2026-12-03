---
name: A dense countable intersection of open sets in a Baire space is Baire
kind: general
status: lean
lean: IsGδ.baireSpace_of_dense
concerns:
  properties: [baire]
---
## Statement

Let $X$ be a [Baire](../properties/baire.md) space, and let $D \subseteq X$ be a dense subset that is a countable intersection of open subsets of $X$. Then $D$ is Baire in its subspace topology.

## Proof

Write $D = \bigcap_{n \in \mathbb{N}} G_n$ with each $G_n$ open in $X$. Because each $G_n$ contains the dense subset $D$, each $G_n$ is dense in $X$.

Let $(V_n)_{n \in \mathbb{N}}$ be a sequence of dense open subsets of $D$, and for each $n \in \mathbb{N}$ choose an open subset $U_n \subseteq X$ with $V_n = D \cap U_n$. Each $U_n$ is dense in $X$: every nonempty open subset $W$ of $X$ meets the dense set $D$ in a nonempty relatively open subset $D \cap W$ of $D$, which in turn meets $V_n \subseteq U_n$.

Since $X$ is Baire and each $G_n \cap U_n$ is open and dense in $X$, the intersection
$$H = \bigcap_{n \in \mathbb{N}} (G_n \cap U_n) = \left(\bigcap_{n \in \mathbb{N}} G_n\right) \cap \left(\bigcap_{n \in \mathbb{N}} U_n\right) = D \cap \bigcap_{n \in \mathbb{N}} U_n = \bigcap_{n \in \mathbb{N}} V_n$$
is dense in $X$. Any nonempty relatively open subset of $D$ has the form $D \cap W$ for a nonempty open set $W \subseteq X$; since $H$ is dense in $X$ and $H \subseteq D$, the set $W$ meets $H$, so $(D \cap W) \cap H = W \cap H \ne \emptyset$. Thus $\bigcap_{n \in \mathbb{N}} V_n$ is dense in $D$, and $D$ is Baire. $\blacksquare$
