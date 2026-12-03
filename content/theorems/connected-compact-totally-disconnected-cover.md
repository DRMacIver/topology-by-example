---
name: Connected spaces with compact totally disconnected covers
kind: general
status: lean
lean: TopologyByExample.CompactAvoidance.subsingleton_of_preconnected_compact_cover
---
## Statement

Let $X$ be a [connected](../properties/connected.md) normal Hausdorff space. If $X$ is the union of a sequence of compact [totally disconnected](../properties/totally-disconnected.md) subsets, then $X$ has at most one point.

## Proof

Let $X = \bigcup_{n \in \mathbb{N}} K_n$, where each $K_n$ is compact and totally disconnected. Consider the complete metric space $C_b(X)$ of bounded continuous real-valued functions on $X$ with the uniform metric $\|f - g\|_\infty = \sup_{x \in X} |f(x) - g(x)|$. For each $n \in \mathbb{N}$, let $G_n \subseteq C_b(X)$ consist of those functions having no zero on $K_n$.

*Each $G_n$ is open.* If $K_n$ is empty, then $G_n = C_b(X)$ is open. Otherwise, if $f \in G_n$, the continuous positive function $|f|$ attains a positive minimum $m$ on the nonempty compact set $K_n$; every $g \in C_b(X)$ with $\|g - f\|_\infty < m$ then satisfies $|g(x)| > 0$ on $K_n$ and therefore lies in $G_n$.

*Each $G_n$ is dense.* Fix $f \in C_b(X)$ and $\varepsilon > 0$, and put $d = \varepsilon / 2$. The closed subsets $F = \{x \in X : f(x) \le -d / 2\}$ and $H = \{x \in X : f(x) \ge d / 2\}$ are disjoint. In the compact Hausdorff totally disconnected space $K_n$, every connected component is a singleton and coincides with the [intersection of the clopen sets containing it](compact-t2-component-quasi-component.md); hence every point of $F \cap K_n$ has a clopen neighbourhood in $K_n$ disjoint from the closed set $H \cap K_n$. By compactness of $F \cap K_n$, finitely many such clopen sets cover $F \cap K_n$, and their union $C$ is clopen in $K_n$ with $F \cap K_n \subseteq C$ and $C \cap H = \emptyset$.

Since $C$ and $K_n \setminus C$ are closed subsets of the compact set $K_n$, they are compact and therefore closed in the Hausdorff space $X$. Hence $F \cup C$ and $H \cup (K_n \setminus C)$ are disjoint closed subsets of the normal space $X$. By Urysohn's lemma there is a continuous function $u : X \to [0, 1]$ equal to $0$ on $F \cup C$ and $1$ on $H \cup (K_n \setminus C)$. Define $g = f + d(2u - 1) \in C_b(X)$. Since $|2u - 1| \le 1$, we have $\|g - f\|_\infty \le d < \varepsilon$. For $x \in C$, we have $u(x) = 0$ and $x \notin H$, so $f(x) < d / 2$ and $g(x) = f(x) - d < -d / 2 < 0$. For $x \in K_n \setminus C$, we have $u(x) = 1$ and $x \notin F$, so $f(x) > -d / 2$ and $g(x) = f(x) + d > d / 2 > 0$. Thus $g \in G_n$, proving that $G_n$ is dense in $C_b(X)$.

*Conclusion.* By the Baire category theorem, $\bigcap_{n \in \mathbb{N}} G_n$ is dense in $C_b(X)$. Suppose $a$ and $b$ were distinct points of $X$. Since $X$ is normal and Hausdorff, $\{a\}$ and $\{b\}$ are disjoint closed sets, so Urysohn's lemma gives a bounded continuous function $f_0 : X \to [-1/2, 1/2]$ with $f_0(a) = -1/2$ and $f_0(b) = 1/2$. Choose $h \in \bigcap_{n \in \mathbb{N}} G_n$ with $\|h - f_0\|_\infty < 1/4$. Then $h(a) < -1/4 < 0$ and $h(b) > 1/4 > 0$. Because $X$ is connected, $h(X)$ is a connected subset of $\mathbb{R}$ containing both negative and positive values, so $h(x) = 0$ for some $x \in X$. That point $x$ lies in some $K_n$, contradicting $h \in G_n$. Hence $X$ has at most one point. $\blacksquare$
