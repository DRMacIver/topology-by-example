---
name: Normal spaces smaller than the continuum have dimension at most one
kind: implication
hypotheses: [normal, cardinality-less-than-c]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.PolishSpaces.dimAtMostOne_of_normal_small
---
## Statement

A [normal](../properties/normal.md) space $X$ of [cardinality less than the continuum](../properties/cardinality-less-than-c.md) has [covering dimension](../properties/dim-at-most-one.md) at most one. In fact, $\dim X\le 0$.

## Proof

Let $U_1,\dots,U_m$ be an open cover. Shrink its members one at a time, keeping a cover at each step. The complement of the union of the other current members is closed and contained in $U_i$, so normality gives an open set $W_i$ containing that complement with $\overline{W_i}\subseteq U_i$.

By Urysohn's lemma there is a continuous $f_i\colon X\to[0,1]$ equal to zero on $\overline{W_i}$ and one off $U_i$. Choose $r_i\in(0,1)$ outside $f_i(X)$, possible since $|X|<\mathfrak c$. The sets $C_i=\{f_i<r_i\}=\{f_i\le r_i\}$ are clopen and satisfy $W_i\subseteq C_i\subseteq U_i$. Now $C_i\setminus\bigcup_{j<i}C_j$ form a pairwise disjoint open shrinking covering $X$. $\blacksquare$
