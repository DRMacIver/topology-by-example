---
name: Monotone normality of filter trees
kind: general
concerns: {properties: [monotonically-normal, t1, zero-dimensional]}
status: lean
lean: TopologyByExample.FilterTree.monotonically_normal
---
## Statement

Let $\mathcal F$ be a filter on an alphabet $I$. Its **filter tree**
$T(\mathcal F)$ consists of the finite words over $I$, including the
empty word. Write $C(s)$ for the cone of words with prefix $s$,
including $s$ itself. A neighbourhood base at $s$ consists of the stars
$$
B(s,A)=\{s\}\cup\bigcup_{a\in A} C(sa),\qquad A\in\mathcal F.
$$
These give a topology. Intersect two label sets to refine two stars
with the same centre. Each other point of a star has its entire
cone in that star.

If $I\setminus\{a\}\in\mathcal F$ for each $a\in I$, the tree is
[monotonically normal](../properties/monotonically-normal.md).

## Proof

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
