---
value: true
status: lean
lean: TopologyByExample.HausdorffBranchSpace.sequentialSpace
---
Let $F$ be a subset that contains the limits of all convergent sequences in $F$, and let $a\notin F$ be an ordinal. We verify the two conditions for the complement of $F$ at $a$.

Suppose that for every $m$ there is an ordinal $e_m\le a$ in $F$ whose code agrees with $c(a)$ in the first $m$ places. Every open set that contains $a$ contains $e_m$ for all sufficiently large $m$, so the sequence $(e_m)$ converges to $a$ and $a\in F$, a contradiction. Suppose that $b_k(a)\in F$ for infinitely many $k$. The sequence of these nodes converges to $a$, and again $a\in F$. So the complement of $F$ is open. $\blacksquare$
