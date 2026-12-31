---
name: Tychonoff pseudocompact countably tight F-spaces are finite
kind: implication
hypotheses:
  - completely-regular
  - t2
  - pseudocompact
  - countable-tightness
  - f-space
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_tychonoff_pseudocompact_countablyTight_fSpace
---
## Statement

Every [completely regular](../properties/completely-regular.md), [Hausdorff](../properties/t2.md), [pseudocompact](../properties/pseudocompact.md), [countably tight](../properties/countable-tightness.md) [F-space](../properties/f-space.md) is [finite](../properties/finite.md).

## Proof

*Separated sets have disjoint closures.* Let $A, B \subseteq X$ satisfy $A \cap \overline{B} = \overline{A} \cap B = \emptyset$, and suppose that $x \in \overline{A} \cap \overline{B}$. By countable tightness there are sequences $(a_n)_{n \in \mathbb{N}}$ in $A$ and $(b_n)_{n \in \mathbb{N}}$ in $B$ with $x$ in the closures of both $C = \{a_n : n \in \mathbb{N}\}$ and $D = \{b_n : n \in \mathbb{N}\}$. Since $a_n \notin \overline{D}$ and $b_n \notin \overline{C}$, complete regularity gives continuous functions $\varphi_n, \psi_n : X \to [0, 1]$ with $\varphi_n(a_n) = 0$, $\varphi_n = 1$ on $\overline{D}$, $\psi_n(b_n) = 0$ and $\psi_n = 1$ on $\overline{C}$. Put
$$U_n = \{\varphi_n < \tfrac{1}{2}\} \cap \bigcap_{j \le n} \{\psi_j > \tfrac{1}{2}\}, \qquad V_n = \{\psi_n < \tfrac{1}{2}\} \cap \bigcap_{j \le n} \{\varphi_j > \tfrac{1}{2}\}.$$
Finite intersections and countable unions of cozero sets are cozero sets, so $U = \bigcup_n U_n$ and $V = \bigcup_n V_n$ are cozero sets. They are disjoint: a point of $U_m \cap V_n$ would satisfy $\varphi_m < \tfrac{1}{2} < \varphi_m$ if $m \le n$, and $\psi_n < \tfrac{1}{2} < \psi_n$ if $n \le m$. Also $C \subseteq U$ and $D \subseteq V$, so $x \in \overline{U} \cap \overline{V}$, which is impossible in an F-space.

Suppose towards a contradiction that $X$ is infinite. Since [countably tight completely regular F-spaces are extremally disconnected](countably-tight-completely-regular-f-space-extremally-disconnected.md), $X$ is extremally disconnected. In an extremally disconnected completely regular space, the clopen sets form a base: given $x \in W$ open, a continuous function $f : X \to [0, 1]$ with $f(x) = 0$ and $f = 1$ on $X \setminus W$ produces the clopen neighbourhood $\overline{\{y : f(y) < \tfrac{1}{2}\}} \subseteq W$.

Because $X$ is infinite and Hausdorff, repeated splitting into two nonempty clopen subsets (one of which remains infinite) yields a pairwise disjoint sequence $(V_n)_{n \in \mathbb{N}}$ of nonempty clopen subsets of $X$. For any $I \subseteq \mathbb{N}$, set $O(I) = \bigcup_{n \in I} V_n$. Each $O(I)$ is open, so $\overline{O(I)}$ is clopen, and disjoint subsets $I, J \subseteq \mathbb{N}$ satisfy $\overline{O(I)} \cap \overline{O(J)} = \emptyset$.

*Boundary points from pseudocompactness.* Whenever $(E_n)_{n \in \mathbb{N}}$ are pairwise disjoint clopen sets and $I \subseteq \mathbb{N}$ is infinite with $E_n \ne \emptyset$ for all $n \in I$, the decreasing sequence of nonempty clopen sets $C_N = \overline{\bigcup_{n \in I} E_n} \setminus \bigcup_{n \in I,\, n < N} E_n$ has nonempty intersection by pseudocompactness (otherwise the first $N$ with $y \notin C_N$ would define an unbounded continuous function $X \to \mathbb{R}$). Any point in $\bigcap_N C_N$ lies in $\overline{\bigcup_{n \in I} E_n} \setminus \bigcup_{n \in I} E_n$.

Applying this to $(V_n)$ gives a point $x$ in the boundary $B = \overline{O(\mathbb{N})} \setminus O(\mathbb{N})$. For any $y \in B$, the family $\mathcal{U}_y = \{I \subseteq \mathbb{N} : y \in \overline{O(I)}\}$ is a nonprincipal ultrafilter on $\mathbb{N}$: finite sets are excluded because finite unions of $V_n$ are closed; complements satisfy $I \in \mathcal{U}_y \iff \mathbb{N} \setminus I \notin \mathcal{U}_y$ because $\overline{O(I)}$ and $\overline{O(\mathbb{N} \setminus I)}$ are disjoint clopen sets covering $\overline{O(\mathbb{N})}$; and $\mathcal{U}_y$ is closed under finite intersections and finite modifications. Furthermore, for any clopen neighbourhood $W$ of $y \in B$, the set $J_W = \{n \in \mathbb{N} : W \cap V_n \ne \emptyset\}$ belongs to $\mathcal{U}_y$, and for any infinite $E \subseteq J_W$, applying the boundary claim to $E_n = W \cap V_n$ yields a point $z \in B \cap W$ with $E \in \mathcal{U}_z$.

We split into two cases according to whether $\mathcal{U}_x$ is a P-point ultrafilter.

*Case 1: there exists a sequence $(A_k)_{k \in \mathbb{N}}$ in $\mathcal{U}_x$ with no pseudo-intersection in $\mathcal{U}_x$.* Replacing $A_k$ by $\bigcap_{j \le k} A_j$, we may assume $A_0 \supseteq A_1 \supseteq \cdots$, still with $A_k \in \mathcal{U}_x$ and with $E \setminus A_k$ infinite for some $k$ whenever $E \in \mathcal{U}_x$. Define
$$U_B = \{y \in B : \exists k \in \mathbb{N},\ A_k \notin \mathcal{U}_y\}, \qquad V_B = \{y \in B : \exists E \in \mathcal{U}_y,\ \forall k \in \mathbb{N},\ E \setminus A_k \text{ is finite}\}.$$
These sets are separated: if $y \in U_B$ with $A_k \notin \mathcal{U}_y$, then $\overline{O(\mathbb{N} \setminus A_k)}$ is an open neighbourhood of $y$ disjoint from $V_B$; if $y \in V_B$ with witness $E \in \mathcal{U}_y$, then $\overline{O(E)}$ is an open neighbourhood of $y$ disjoint from $U_B$. Yet $x \in \overline{U_B} \cap \overline{V_B}$: for any clopen neighbourhood $W$ of $x$, the set $J = J_W$ lies in $\mathcal{U}_x$. On one hand, $J \setminus A_k$ is infinite for some $k$, giving a cluster point $z \in B \cap W$ with $J \setminus A_k \in \mathcal{U}_z$ and hence $A_k \notin \mathcal{U}_z$, so $z \in U_B \cap W$. On the other hand, each $J \cap A_k$ is infinite, so picking a strictly increasing sequence $e_k \in J \cap A_k$ yields an infinite set $E = \{e_k : k \in \mathbb{N}\} \subseteq J$ with $E \setminus A_k$ finite for all $k$, giving a cluster point $w \in B \cap W$ with $E \in \mathcal{U}_w$, so $w \in V_B \cap W$. But separated sets have disjoint closures, contradicting $x \in \overline{U_B} \cap \overline{V_B}$.

*Case 2: every sequence in $\mathcal{U}_x$ has a pseudo-intersection in $\mathcal{U}_x$.* Let $S = \{y \in B : \mathcal{U}_y \ne \mathcal{U}_x\}$. For any clopen neighbourhood $W$ of $x$, partition the infinite set $J_W$ into two disjoint infinite subsets $J_0, J_1$ and pick cluster points $z_0, z_1 \in B \cap W$ with $J_i \in \mathcal{U}_{z_i}$. Exactly one of $J_0$ or $\mathbb{N} \setminus J_0$ lies in $\mathcal{U}_x$, so at least one of $z_0, z_1$ belongs to $S \cap W$. Hence $x \in \overline{S}$. By countable tightness, choose a countable subset $C = \{c_k : k \in \mathbb{N}\} \subseteq S$ with $x \in \overline{C}$. For each $k$, choose $A_k \in \mathcal{U}_x \setminus \mathcal{U}_{c_k}$. By the case hypothesis, there exists $E \in \mathcal{U}_x$ with $E \setminus A_k$ finite for every $k$. Then $\overline{O(E)}$ is an open neighbourhood of $x$, so it contains some $c_k$; thus $E \in \mathcal{U}_{c_k}$, and since $E \setminus A_k$ is finite we obtain $A_k \in \mathcal{U}_{c_k}$, a contradiction. $\blacksquare$
