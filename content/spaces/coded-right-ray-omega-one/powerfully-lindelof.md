---
value: true
status: lean
lean: TopologyByExample.CodedRightRay.powerfullyLindelof
---
Write $X$ for the space. Given an open cover of $X^{\mathbb N}$,
choose at each sequence $z$ a cover member containing it. Inside
that member choose a basic neighbourhood of $z$ given by
$$
q\circ w\in B,\qquad w(i)\in T_{\alpha_i}\quad(i\in F),
$$
where $F\subseteq\mathbb N$ is finite and $B$ belongs to a fixed
countable base of $\mathbb R^{\mathbb N}$. Indeed, first restrict
finitely many coordinates to basic neighbourhoods in $X$, then
shrink the real restrictions to a basic open set about $q\circ z$.

Group sequences by the countably many possible pairs $(F,B)$.
Within one group, finitely many sequences suffice to give threshold
tuples below all the others, in the sense that each tuple is
coordinatewise at least one of the chosen tuples. Otherwise one
could successively choose tuples so that no earlier tuple is
coordinatewise below a later one. This is impossible since any sequence
of ordinals has an infinite nondecreasing subsequence, and we
can thin successively for the finitely many coordinates.

The cover members attached to these finitely many sequences cover
the group, because lowering thresholds enlarges tails. Taking them
for every group gives a countable subcover. $\blacksquare$
