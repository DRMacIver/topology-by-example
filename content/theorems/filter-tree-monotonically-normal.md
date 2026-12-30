---
name: 'Filter trees are monotonically normal if the filter contains the complement of every singleton'
kind: general
concerns: {properties: [monotonically-normal, t1, zero-dimensional]}
status: lean
lean: TopologyByExample.FilterTree.monotonically_normal
references:
  - {source: nyikos-1997-tree-topologies, locator: 'Example 2 and Theorem 4.2', note: 'the filter of cofinite sets, as the fine wedge topology'}
---
## Statement

Let $\mathcal F$ be a [filter](../glossary/filter-and-ultrafilter.md) on
a set $I$, the *alphabet*. Here $\mathcal F$ may contain the empty set, and
is called *proper* if it does not. The **filter tree** $T(\mathcal F)$ is the
set of finite words over $I$, including the empty word, which is the *root*.
Write $C(s)$ for the *cone* of all words with prefix $s$, including $s$
itself. The *child cones* at $s$ are the cones $C(sa)$ of its *children*
$sa$ for $a\in I$. The topology has as a neighbourhood base at $s$ the
*stars*
$$
B(s,A)=\{s\}\cup\bigcup_{a\in A} C(sa),\qquad A\in\mathcal F.
$$

If $I\setminus\{a\}\in\mathcal F$ for each $a\in I$, then $T(\mathcal F)$ is
[monotonically normal](../properties/monotonically-normal.md).

## Proof

The stars define a topology in which they are open. Intersect two label
sets to refine two stars with the same centre. Each other point of a
star has its entire cone in that star.

Each word $s$ can avoid any other word $t$ by omitting at most
one letter, the next letter of $t$ when $s$ is a proper prefix of
$t$. This proves $T_1$. In fact every basic star is clopen. A point
outside the star that is a proper prefix of its centre avoids
the star in the same way. Every other outside point has a cone
disjoint from the star.

For $s\in U$ with $U$ open, assign the largest star centred at
$s$ and contained in $U$, allowing every letter $a$ with
$C(sa)\subseteq U$. If two assigned stars meet, their centres
are both prefixes of a common word. The longer centre lies in the
star of the shorter, giving the required cross-membership. $\blacksquare$
