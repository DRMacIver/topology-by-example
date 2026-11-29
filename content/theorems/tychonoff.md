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

Write $K = \prod_i K_i$, and let $\pi_i$ be the projections. If $K$ is empty, it
is compact. Otherwise let $\mathcal{F}$ be a family of relatively closed subsets
of $K$ with the finite intersection property. We show that its intersection
(which is $K$ if $\mathcal{F}$ is empty) is nonempty, which proves that $K$ is
compact.

*A maximal family.* By Zorn's lemma, extend $\mathcal{F}$ to a family
$\mathcal{M}$ of subsets of $K$ that is maximal among the families with the
finite intersection property; the union of a chain of such families has the
property, since any finitely many of its members lie in one family of the chain.
By maximality, $\mathcal{M}$ is closed under finite intersections, since adding
the finite intersections of its members keeps the finite intersection property.
Hence a subset of $K$ that meets every member of $\mathcal{M}$ meets every finite
intersection of members, so adding it keeps the property, and by maximality it
belongs to $\mathcal{M}$.

*A candidate point.* For each $i$, the closures in $K_i$ of the sets $\pi_i(M)$,
$M \in \mathcal{M}$, are closed subsets of the compact space $K_i$ with the
finite intersection property. So some $y_i \in K_i$ lies in all of them. Let
$y = (y_i) \in K$.

*The point lies in every member of $\mathcal{F}$.* Let $U$ be open in $X_i$ with
$y_i \in U$. Then $U$ meets every $\pi_i(M)$, so $\pi_i^{-1}(U) \cap K$ meets
every $M \in \mathcal{M}$, and therefore belongs to $\mathcal{M}$. Every basic
neighbourhood of $y$ is a finite intersection of sets $\pi_i^{-1}(U)$ of this
kind, so its trace on $K$ belongs to $\mathcal{M}$, and so meets every member of
$\mathcal{M}$, in particular every $F \in \mathcal{F}$. As $F$ is closed in $K$,
$y \in F$. So $y$ lies in every member of $\mathcal{F}$. $\blacksquare$
