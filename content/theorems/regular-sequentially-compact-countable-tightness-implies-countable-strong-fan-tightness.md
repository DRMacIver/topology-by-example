---
name: Regular sequentially compact countably tight spaces have countable strong fan tightness
kind: implication
hypotheses:
  - regular
  - sequentially-compact
  - countable-tightness
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.countableStrongFanTightness_of_regular_seqCompact_countablyTight
---
## Statement

Every [regular](../properties/regular.md), [sequentially compact](../properties/sequentially-compact.md), [countably tight](../properties/countable-tightness.md) space has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Let $x \in X$ and let $(A_n)_{n \in \mathbb{N}}$ be a sequence of subsets of $X$ with $x \in \overline{A_n}$ for all $n$. By countable tightness, for each $n$ choose a countable subset $B_n \subseteq A_n$ with $x \in \overline{B_n}$.

*Assigning almost-disjoint supports to choice functions.* Fix injections $q_n : B_n \to \mathbb{N}$ and an injection $\mathrm{enc} : \bigsqcup_{k \in \mathbb{N}} \mathbb{N}^k \to \mathbb{N}$. For each $f \in \prod_{n \in \mathbb{N}} B_n$ and $k \in \mathbb{N}$, define
$$I(f, k) = \mathrm{enc}\bigl(k,\ (q_0(f(0)), \dots, q_{k-1}(f(k-1)))\bigr).$$
Whenever $f \ne g$ in $\prod_n B_n$, choose $n$ with $f(n) \ne g(n)$; then for every $k > n$, $I(f, k)$ does not lie in $\{I(g, l) : l \in \mathbb{N}\}$ because $\mathrm{enc}$ and $q_n$ are injective.

*Approximating $x$ by cluster points of thinned sequences.* For $f \in \prod_n B_n$, define the sequence $F_f(k) = f(I(f, k))$, and let $S$ be the set of all $y \in X$ that are cluster points of $F_f$ for some $f \in \prod_n B_n$. We show that $x \in \overline{S}$. Given an open neighbourhood $U$ of $x$, regularity provides a closed neighbourhood $K \subseteq U$ of $x$. For each $n$, pick $a_n \in K \cap B_n$, defining $f \in \prod_n B_n$. By sequential compactness, $F_f$ has a convergent subsequence with limit $y \in K \subseteq U$. Then $y$ is a cluster point of $F_f$, so $y \in U \cap S$.

*Diagonalising over a countable witness set.* By countable tightness, choose a countable subset $C \subseteq S$ with $x \in \overline{C}$. For each $y \in C$, fix $f_y \in \prod_n B_n$ such that $y$ is a cluster point of $F_{f_y}$. Fix an injection $e : C \to \mathbb{N}$ and a default choice $d \in \prod_n B_n$. Define $g \in \prod_n B_n$ as follows: if $D_n = \{y \in C : n \in \{I(f_y, k) : k \in \mathbb{N}\}\}$ is nonempty, let $z \in D_n$ minimise $e(z)$ and set $g(n) = f_z(n)$; otherwise set $g(n) = d(n)$.

For any $y \in C$, there are only finitely many $z \in C$ with $e(z) \le e(y)$. For each such $z$ with $f_z \ne f_y$, eventually $I(f_y, k) \notin \{I(f_z, l) : l \in \mathbb{N}\}$. Hence for all sufficiently large $k$, the minimal $z \in D_{I(f_y, k)}$ satisfies $f_z = f_y$, so $g(I(f_y, k)) = f_y(I(f_y, k)) = F_{f_y}(k)$. Since $y$ is a cluster point of $F_{f_y}$, every open neighbourhood of $y$ contains $F_{f_y}(k) = g(I(f_y, k))$ for arbitrarily large $k$, showing $y \in \overline{\{g(n) : n \in \mathbb{N}\}}$. Therefore $C \subseteq \overline{\{g(n) : n \in \mathbb{N}\}}$, and hence $x \in \overline{C} \subseteq \overline{\{g(n) : n \in \mathbb{N}\}}$ with $g(n) \in B_n \subseteq A_n$. $\blacksquare$
