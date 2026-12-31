---
name: Normal spaces of finite Cantor–Bendixson rank are ultranormal
kind: implication
hypotheses:
  - normal
  - finite-cantor-bendixson-rank
conclusion: ultranormal
status: lean
lean: TopologyByExample.ultranormalSpace_of_normalSpace_of_finiteCBRank
---
## Statement

Every [normal](../properties/normal.md) space of [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) is [ultranormal](../properties/ultranormal.md).

## Proof

Write $s'$ for the derived set of $s \subseteq X$ and $s^{(n)}$ for its $n$-th iterate ($s^{(0)} = s$, $s^{(n+1)} = (s^{(n)})'$). We prove by induction on $n \in \mathbb{N}$ that every normal space $Y$ (with no T₁ assumption) satisfying $Y^{(n)} = \emptyset$ is ultranormal.

*Base case $n = 0$.* Here $Y = \emptyset$, so $\emptyset$ is a clopen separator for any pair of closed subsets.

*Inductive step.* Assume the statement holds for $n$, and let $Y$ be a normal space with $Y^{(n+1)} = \emptyset$. Let $A, B \subseteq Y$ be disjoint closed sets. Set $D = Y'$. A point $z \in Y$ lies outside $D$ if and only if $\{z\}$ is open in $Y$; hence $D$ is closed in $Y$. Being a closed subspace of a normal space, $D$ is normal. For any subset $s \subseteq D$, its derived set in $D$ agrees with its derived set in $Y$ (since $s'_Y \subseteq \overline{s} \subseteq D$ and $\overline{s \setminus \{x\}}^D = \overline{s \setminus \{x\}}^Y \cap D$), so by induction $D^{(n)} = Y^{(n+1)} = \emptyset$.

By the induction hypothesis applied to the disjoint closed subsets $A \cap D$ and $B \cap D$ of $D$, there exists a clopen subset $K$ of $D$ containing $A \cap D$ and disjoint from $B \cap D$. Since $D$ is closed in $Y$, both $K$ and $D \setminus K$ are closed in $Y$, and the closed sets $A \cup K$ and $B \cup (D \setminus K)$ are disjoint.

By normality of $Y$, choose disjoint open sets $G, H \subseteq Y$ with $A \cup K \subseteq G$ and $B \cup (D \setminus K) \subseteq H$. We claim that $G$ is closed. Take $z \in \overline{G}$:

- If $z \in D$, then $z \notin H$ (if $z \in H$, then $H$ would be an open neighbourhood of $z$ disjoint from $G$, contradicting $z \in \overline{G}$), so $z \notin D \setminus K$; thus $z \in K \subseteq G$.
- If $z \notin D$, then $\{z\}$ is open in $Y$, so $z \in \overline{G}$ forces $z \in G$.

Hence $G$ is clopen, contains $A$, and is disjoint from $B$. $\blacksquare$
