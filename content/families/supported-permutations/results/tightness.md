---
name: 'Tightness from the supports'
order: 12
status: lean
lean: TopologyByExample.PointwisePerm.Data.tightness_iff
---
## Statement

For every infinite cardinal $\lambda$,
$$
t(G)\le\lambda\quad\Longleftrightarrow\quad
|\operatorname{supp}(g)|\le\lambda\ \text{for all }g\in G.
$$

## Proof

*Support bound implies tightness bound.* Suppose $g\in\overline A$.
Start with $S_0=\operatorname{supp}(g)$. For each finite
$D\subseteq S_n$ choose a point of $A$ agreeing with $g$ on $D$.
Adjoin all supports of these choices to $S_n$ to form $S_{n+1}$.
At most $\lambda$ points are chosen in each round and
$|S_n|\le\lambda$ throughout.

Put $S=\bigcup_n S_n$. Given any finite test set $F$, its
intersection with $S$ is contained in some $S_n$. The choice
for $F\cap S$ then agrees with $g$ on all of $F$, since both
fix the points outside $S$. Thus the chosen points have $g$
in their closure.

*Tightness bound implies support bound.* By [density of the finitary
subgroup](approximation.md), each $g$ lies in the closure of at
most $\lambda$ finitary permutations. Outside the union of their
supports they all fix each input, a closed condition. That union
therefore contains the support of $g$. $\blacksquare$
