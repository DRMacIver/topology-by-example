---
name: Closed countably compact covers give countable metacompactness
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_closed_countablyCompact_cover
references:
- source: nyikos-antidiamond-draft
  locator: p. 7, first listed basic fact
---
## Statement

If a space $X$ is covered by a sequence $(F_n)_{n \in \mathbb{N}}$ of closed [countably compact](../properties/countably-compact.md) subsets, then $X$ is [countably metacompact](../properties/countably-metacompact.md).

## Proof

Let $\mathcal{U}$ be a countable open cover of $X$. For each $n \in \mathbb{N}$, the sets $\{U \cap F_n : U \in \mathcal{U}\}$ form a countable open cover of the countably compact subspace $F_n$, so we may choose a finite subfamily $\mathcal{U}_n \subseteq \mathcal{U}$ covering $F_n$. For each $n \in \mathbb{N}$ and each $U \in \mathcal{U}_n$, set
$$V_{n, U} = U \setminus \bigcup_{k < n} F_k.$$
Because $\bigcup_{k < n} F_k$ is a finite union of closed sets, each $V_{n, U}$ is open and satisfies $V_{n, U} \subseteq U$.

Every point $x \in X$ belongs to $F_n$ for some least index $n \in \mathbb{N}$. Choosing $U \in \mathcal{U}_n$ with $x \in U$, we have $x \notin F_k$ for all $k < n$ and therefore $x \in V_{n, U}$, so the family $\{V_{n, U} : n \in \mathbb{N},\ U \in \mathcal{U}_n\}$ covers $X$. Moreover, $x \notin V_{m, U}$ whenever $m > n$, so $x$ can belong only to sets with $m \le n$, of which there are at most $\sum_{m \le n} |\mathcal{U}_m|$ (finitely many). Thus the refinement is point finite. $\blacksquare$
