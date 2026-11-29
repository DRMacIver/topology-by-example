---
name: Tychonoff's theorem
kind: general
status: lean
lean: isCompact_univ_pi
concerns:
  properties: [compact]
  operators: [product, countable-power]
references:
  - {source: willard, locator: "17.8", note: "Tychonoff's theorem"}
---
## Statement

Let $(X_i)_{i \in I}$ be a family of spaces and, for each $i$, let
$K_i \subseteq X_i$ be compact. Then $\prod_{i \in I} K_i$ is a compact subset
of the product space $\prod_{i \in I} X_i$.

## Proof

Write $K = \prod_i K_i$ and let $\pi_i$ be the projections. Let $\mathcal{F}$
be a family of relatively closed subsets of $K$ with the finite intersection
property; we show that its intersection is nonempty. By Zorn's lemma, extend
$\mathcal{F}$ to a family $\mathcal{M}$ of subsets of $K$ that is maximal among
families with the finite intersection property. By maximality, $\mathcal{M}$
is closed under finite intersections and contains every subset of $K$ that
meets all its members.

For each $i$, the closures in $K_i$ of the sets $\pi_i(M)$, $M \in \mathcal{M}$,
are closed subsets of the compact space $K_i$ with the finite intersection
property, so some $y_i \in K_i$ lies in all of them. Let $y = (y_i) \in K$.
If $U$ is open in $X_i$ and contains $y_i$, then $U$ meets every $\pi_i(M)$, so
$\pi_i^{-1}(U) \cap K$ meets every $M \in \mathcal{M}$ and therefore belongs to
$\mathcal{M}$. Every basic neighbourhood of $y$ is a finite intersection of
such sets, so its trace on $K$ belongs to $\mathcal{M}$ and meets every member
of $\mathcal{M}$, in particular every $F \in \mathcal{F}$. As $F$ is closed in
$K$, $y \in F$. So $y$ lies in every member of $\mathcal{F}$, and $K$ is
compact. $\blacksquare$
