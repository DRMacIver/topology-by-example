---
name: Brown's monotone union theorem
kind: general
status: lean
lean: TopologyByExample.BrownMonotone.nonempty_homeomorph_of_open_exhaustion
references:
- source: daverman-venema-embeddings
  locator: Lemma 6.2.3 and Theorem 6.2.4, pp. 285–286; historical notes, p. 292
  note: Radial engulfing method and the relative closed-cell version
---
## Statement

Let $E$ be a real normed vector space whose closed balls are compact. If a topological space $X$ has an increasing sequence $(U_n)_{n \in \mathbb{N}}$ of open subsets covering $X$, each homeomorphic to $E$, then $X$ is homeomorphic to $E$.

## Proof

Any two points of $X$ lie in a single open subspace $U_n$, which is Hausdorff (being homeomorphic to $E$), so $X$ is Hausdorff. For each $n \in \mathbb{N}$, the images under a homeomorphism $E \cong U_n$ of the closed balls $\overline{B}(0, m)$ ($m \in \mathbb{N}$) are compact subsets covering $U_n$. Collecting these over all $n$ gives a countable family of compact subsets covering $X$, which we enumerate as $(K_n)_{n \in \mathbb{N}}$.

We construct recursively open embeddings $f_n : E \to X$ whose images each lie in some $U_{j_n}$. Start with an open embedding $f_0 : E \to X$ with image $U_0$. Given $f_n$ with $f_n(E) \subseteq U_{j_n}$, the increasing open cover $(U_k)$ of the compact set $K_n$ contains some $U_m \supseteq K_n$; let $j = \max(j_n, m)$, so that $f_n(E) \cup K_n \subseteq U_j$. Applying [compact engulfing](open-cell-compact-engulfing.md) inside the open copy $U_j$ of $E$ produces a homeomorphism $h : U_j \to U_j$ that fixes $f_n(\overline{B}(0, n))$ pointwise and maps $f_n(B(0, n + 1))$ onto a set containing $K_n$. Setting $f_{n+1} = h \circ f_n$ gives an open embedding $E \to X$ with $f_{n+1}(E) \subseteq U_j$ such that
$$
f_{n+1} = f_n \quad \text{on } \overline{B}(0, n),
\qquad K_n \subseteq f_{n+1}\bigl(B(0, n + 1)\bigr).
$$

For each $x \in E$, the sequence $(f_n(x))_{n \in \mathbb{N}}$ stabilises once $n \ge \|x\|$, defining a map $f : E \to X$ that agrees with the open embedding $f_n$ on the open ball $B(0, n)$ for every $n$. Because these open balls cover $E$, the map $f$ is continuous and open. Any two points of $E$ lie in a common ball $B(0, n)$ on which $f = f_n$ is injective, so $f$ is injective; and $K_n \subseteq f_{n+1}(B(0, n + 1)) = f(B(0, n + 1))$ for every $n$, so $f$ is surjective. Thus $f$ is a homeomorphism. $\blacksquare$
