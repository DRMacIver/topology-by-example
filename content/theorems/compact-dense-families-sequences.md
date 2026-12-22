---
name: Sequential compactness from ultrafilters meeting dense families
kind: general
status: lean
lean: TopologyByExample.MeetsDenseFamilies.seqCompactSpace
concerns:
  properties: [compact, sequentially-compact]
---
## Statement

Let $\kappa$ be a cardinal. Suppose that for any collection of at most $\kappa$ families of infinite subsets of $\mathbb N$, each dense under inclusion, there is a free [ultrafilter](../glossary/filter-and-ultrafilter.md) on $\mathbb N$ containing a member of each family. Then every [compact](../properties/compact.md) space of size at most $\kappa$ is [sequentially compact](../properties/sequentially-compact.md).

A family is dense under inclusion if every infinite subset of $\mathbb N$ has an infinite subset in the family.

## Proof

Let $(x_n)$ be a sequence in such a space $X$. Suppose it has no convergent subsequence. For $x\in X$, let $\mathcal D_x$ consist of all infinite sets $B\subseteq\mathbb N$ for which some neighbourhood of $x$ misses every $x_n$ with $n\in B$. Given an infinite $A\subseteq\mathbb N$, the subsequence on $A$ fails to converge to $x$. Some neighbourhood of $x$ misses infinitely many of its terms, so $\mathcal D_x$ is dense under inclusion.

Choose a free ultrafilter $p$ containing a member of each $\mathcal D_x$. By compactness the image of $p$ under $n\mapsto x_n$ converges to some $y\in X$. Then $p$ contains the indices of the terms in each neighbourhood of $y$. It also contains a member of $\mathcal D_y$, disjoint from one of these sets of indices. This is impossible. $\blacksquare$

## Consequence

The [tower number suffices for meeting dense families](tower-number-dense-families.md). Thus every compact space of size at most $\mathfrak t$ is sequentially compact, without a separation assumption.
