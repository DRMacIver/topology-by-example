---
name: Collectionwise Hausdorff spaces of finite Cantor–Bendixson rank are metacompact
kind: implication
hypotheses:
  - collectionwise-hausdorff
  - finite-cantor-bendixson-rank
conclusion: metacompact
status: lean
lean: TopologyByExample.metacompactSpace_of_collectionwiseHausdorff_of_finiteCBRank
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) space of [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) is [metacompact](../properties/metacompact.md).

## Proof

Write $s'$ for the derived set of a subset $s \subseteq X$, and $s^{(n)}$ for its $n$-th iterate ($s^{(0)} = s$, $s^{(n+1)} = (s^{(n)})'$). We prove by induction on $n \in \mathbb{N}$ that for every open cover $\mathcal{U}$ of $X$ and every closed set $F \subseteq X$ with $F^{(n)} = \emptyset$, there exists a point-finite family $\mathcal{V}$ of open sets covering $F$ and refining $\mathcal{U}$.

*Base case $n = 0$.* Here $F = \emptyset$, so $\mathcal{V} = \emptyset$ works.

*Inductive step.* Assume the claim holds for $n$, and let $F$ be closed with $F^{(n+1)} = \emptyset$. Set $D = F^{(n)}$. For any closed set $s$, its derived set $s'$ is closed: if $x \in \overline{s'}$, then $x \in \overline{s} = s$, and every open neighbourhood $O$ of $x$ contains some $y \in s'$; if $y \neq x$ then $y \in O \cap (s \setminus \{x\})$, and if $y = x$ then $x \in \overline{s \setminus \{x\}}$ again gives $O \cap (s \setminus \{x\}) \neq \emptyset$, so $x \in s'$. By induction, $D$ is closed in $X$, and also $s^{(k)} \subseteq s$ for every $k \in \mathbb{N}$ (from $s' \subseteq s$), so $D \subseteq F \subseteq \bigcup \mathcal{U}$. Moreover, $D' = F^{(n+1)} = \emptyset$, so every point $x \in D$ satisfies $x \notin \overline{D \setminus \{x\}}$, showing that $D$ is discrete.

By the collectionwise Hausdorff property, there exists a pairwise disjoint family $(W_x)_{x \in D}$ of open sets in $X$ with $x \in W_x$ for each $x \in D$. For each $x \in D$, pick $U_x \in \mathcal{U}$ with $x \in U_x$, and put $\mathcal{S} = \{W_x \cap U_x : x \in D\}$. Then $\mathcal{S}$ is a family of open sets refining $\mathcal{U}$, covering $D$, and pairwise disjoint (hence point-finite).

Consider the closed set $F' = F \setminus \bigcup \mathcal{S}$. By monotonicity of iterated derived sets, $(F')^{(n)} \subseteq F^{(n)} = D$, and also $(F')^{(n)} \subseteq F'$. Since $D \subseteq \bigcup \mathcal{S}$, this forces $(F')^{(n)} = \emptyset$. By the induction hypothesis, there is a point-finite family $\mathcal{T}$ of open sets covering $F'$ and refining $\mathcal{U}$. Then $\mathcal{V} = \mathcal{S} \cup \mathcal{T}$ is a point-finite open refinement of $\mathcal{U}$ covering $F$.

Applying this claim to $F = X$ with an index $n$ such that $X^{(n)} = \emptyset$ yields a point-finite open refinement of any open cover of $X$. $\blacksquare$
