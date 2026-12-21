---
name: 'A Sierpiński set yields a crowded Hurewicz meagre non-Rothberger non-$\sigma$-compact subspace of the real line'
kind: general
status: lean
axioms: [exists-sierpinski-set]
lean: TopologyByExample.CohenAndRandomTopology.existsSierpinskiSet_exists_crowded_hurewicz_firstCategory_not_rothberger
concerns:
  properties: [has-isolated-point, menger, rothberger, second-category, sigma-compact, cardinality-aleph-one]
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 5 (Miller), §2, pp. 205–208
- source: just-miller-scheepers-szeptycki-1995
  locator: §2
---
## Statement

A space $X$ is *Hurewicz* if for every sequence $(\mathcal{U}_n)_{n \in \mathbb{N}}$ of open covers of $X$ with no finite subcover, there exist finite subfamilies $\mathcal{F}_n \subseteq \mathcal{U}_n$ such that every $x \in X$ belongs to $\bigcup \mathcal{F}_n$ for all but finitely many $n \in \mathbb{N}$.

Assume the [existence of a Sierpiński set](../axioms/exists-sierpinski-set.md). There exists a subspace $S \subseteq \mathbb{R}$ of cardinality $\aleph_1$ with [no isolated points](../properties/has-isolated-point.md) that is Hurewicz (hence [Menger](../properties/menger.md)) and meagre in itself ([not of second category](../properties/second-category.md)), yet [not Rothberger](../properties/rothberger.md) and [not $\sigma$-compact](../properties/sigma-compact.md).

## Proof

Let $S_0 \subseteq \mathbb{R}$ be a Sierpiński set and pick a subset $S_1 \subseteq S_0$ of cardinality $\aleph_1$. Removing from $S_1$ the union of all basic open sets of $\mathbb{R}$ meeting $S_1$ countably leaves a subset $S \subseteq S_1$ of cardinality $\aleph_1$ that remains a Sierpiński set and has no isolated points.

*Hurewicz and Menger.* Let $(\mathcal{U}_n)_{n \in \mathbb{N}}$ be a sequence of open covers of $S$ with no finite subcover. Since $S \subseteq \mathbb{R}$ is Lindelöf, extract countable subcovers $(U_{n,k})_{k \in \mathbb{N}}$ of each $\mathcal{U}_n$ and open sets $W_{n,k} \subseteq \mathbb{R}$ with $U_{n,k} = S \cap W_{n,k}$; set $G_n = \bigcup_{k \in \mathbb{N}} W_{n,k}$. By continuity from above of Lebesgue measure $\mu$ on the finite-measure sets $G_n \cap [-m, m]$, choose $K(n, m) \in \mathbb{N}$ such that $\mu((G_n \cap [-m, m]) \setminus \bigcup_{k \le K(n,m)} W_{n,k}) \le 2^{-(n+m+1)}$. Putting $K_n = \max_{m \le n} K(n, m)$ and $V_n = \bigcup_{k \le K_n} W_{n,k}$, the Borel–Cantelli set $E_m = \bigcap_{N \in \mathbb{N}} \bigcup_{n \ge \max(N, m)} ((G_n \cap [-m, m]) \setminus V_n)$ has Lebesgue measure zero for each $m \in \mathbb{N}$, so $E = \bigcup_{m \in \mathbb{N}} E_m$ is Lebesgue null. Since $S$ is a Sierpiński set, $S \cap E$ is countable. Enumerating $S \cap E$ (if nonempty) as $(e_i)_{i \in \mathbb{N}}$ and adding to $\{U_{n,k} : k \le K_n\}$ one member of $\mathcal{U}_n$ covering each $e_i$ ($i \le n$) yields finite subfamilies $\mathcal{F}_n \subseteq \mathcal{U}_n$ such that every $x \in S$ belongs to $\bigcup \mathcal{F}_n$ for all sufficiently large $n$ (and enlarging each $\mathcal{F}_n$ finitely if needed keeps the unions pairwise distinct). Hence $S$ is Hurewicz, and therefore Menger.

*Meagre in itself.* Fix a countable dense sequence $(d_k)_{k \in \mathbb{N}}$ in $S$, and for each $n \in \mathbb{N}$ put $O_n = \bigcup_{k \in \mathbb{N}} B(d_k, 2^{-(n+k+2)})$. Then $G = \bigcap_{n \in \mathbb{N}} O_n$ has Lebesgue measure zero, so $S \cap G$ is countable; since $S$ has no isolated points, each singleton in $S$ is nowhere dense in $S$, making $S \cap G$ meagre in $S$. Meanwhile each $S \setminus O_n$ is closed and nowhere dense in $S$ because $S \cap O_n$ is open and dense in $S$. Thus $S = (S \cap G) \cup \bigcup_{n \in \mathbb{N}} (S \setminus O_n)$ is meagre in itself.

*Not Rothberger.* Since [every Rothberger subset of $\mathbb{R}$ has Lebesgue measure zero](rothberger-real-subset-lebesgue-null.md) while an uncountable Sierpiński set cannot be Lebesgue null, $S$ is not Rothberger.

*Not $\sigma$-compact.* If $S$ were $\sigma$-compact, some compact subset $K \subseteq S$ would be uncountable. Removing the union of all basic open sets of $\mathbb{R}$ meeting $K$ countably produces a nonempty compact subset $P \subseteq K$ with no isolated points that is still a Sierpiński set. By the previous argument $P$ is meagre in itself, contradicting the Baire category theorem for the compact Hausdorff space $P$. $\blacksquare$
