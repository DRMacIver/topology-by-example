---
name: Core-compact spaces that are not Baire contain sequences converging to all their terms
kind: general
status: lean
lean: TopologyByExample.CoreCompactBaire.exists_injective_tendsto
concerns:
  properties: [core-compact, baire, has-nontrivial-convergent-sequence]
---
## Statement

Let $X$ be a [core-compact](../properties/core-compact.md) space that is not a [Baire space](../properties/baire.md). Then there is a sequence $(x_n)_{n\in\mathbb N}$ of pairwise different points of $X$ that converges to each of its terms $x_m$.

## Proof

For open sets $V$ and $U$ write $V\ll U$ if [$V$ is way below $U$](../glossary/way-below-relation.md), that is, if $V\subseteq U$ and every open cover of $U$ has a finite subfamily that covers $V$.

*Step 1.* There are dense open sets $D_n$ and a nonempty open set $E_0$ with $E_0\cap\bigcap_nD_n=\emptyset$. If $E_n$ is a nonempty open set, then so is $E_n\cap D_n$. As $X$ is core-compact, there is a nonempty open set $E_{n+1}\ll E_n\cap D_n$. We obtain a decreasing sequence of nonempty open sets $E_n$ with $\bigcap_nE_n=\emptyset$.

*Step 2.* By Zorn's lemma there is a maximal family $\mathcal I$ of open sets such that $\emptyset\in\mathcal I$, the union of two members of $\mathcal I$ belongs to $\mathcal I$, and no member of $\mathcal I$ contains any of the sets $E_n$. It has the following property.

- (P) If $V$ is open and $V\notin\mathcal I$, then there are $W\in\mathcal I$ and $n\in\mathbb N$ with $E_n\subseteq W\cup V$.

Indeed, the family of all sets $W$ and $W\cup V$ with $W\in\mathcal I$ contains $\mathcal I$ properly and is closed under unions of two members. So one of its members contains some $E_n$.

*Step 3.* For each $n$ there is a point $x_n\in E_n\cap D_n$ that belongs to no member of $\mathcal I$. Otherwise $\mathcal I$ covers $E_n\cap D_n$, and finitely many members of $\mathcal I$ cover $E_{n+1}$. Their union belongs to $\mathcal I$ and contains $E_{n+1}$, a contradiction.

*Step 4.* The sequence $(x_n)$ converges to each $x_m$. Let $V$ be an open neighbourhood of $x_m$. Then $V\notin\mathcal I$. Let $W\in\mathcal I$ and $n$ be as in (P). For $k\ge n$ we have $x_k\in E_k\subseteq E_n\subseteq W\cup V$ and $x_k\notin W$, so $x_k\in V$.

*Step 5.* No point occurs infinitely often in the sequence, since it would belong to $\bigcap_nE_n=\emptyset$. So there is a subsequence of pairwise different points, and it also converges to each of its terms. $\blacksquare$
