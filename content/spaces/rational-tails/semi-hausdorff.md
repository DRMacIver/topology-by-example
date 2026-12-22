---
value: true
status: lean
lean: TopologyByExample.RationalTails.semiHausdorff
---
For each ordered pair of distinct points we find an open set $U$
containing the first such that the regular open set
$\operatorname{int}\overline{U}$ omits the second.

*Both points in $Y$.* The coordinate map to the Euclidean plane is
a continuous injection, so the points have disjoint open
neighbourhoods in $Y$. These are open in $X$ since $Y$ is open.
Take the neighbourhood of the first point for $U$.

*From $p$ to $(x,t)$.* Take
$$
U=\{p\}\cup\{(y,s)\in Y:y\ne x\text{ or }s>t+1\}.
$$
This is open, with $W=\mathbb{R}\setminus\{x\}$. Every neighbourhood
of $(x,t)$ contains a point $(x,s)$ with $s\ne0$ and $s<t+1$.
Such a point lies outside $\overline{U}$, since a sufficiently short
open interval about it on $L_x$ avoids both $U$ and the origin and
is therefore open in $X$. Thus $(x,t)\notin\operatorname{int}\overline{U}$.

*From $(x,t)$ to $p$.* Take $U=\{(y,s)\in Y:s<t+1\}$. Every
neighbourhood of $p$ contains points of height greater than $t+1$,
which lie in the open set $\{(y,s)\in Y:s>t+1\}$ disjoint from $U$.
Hence $p\notin\operatorname{int}\overline{U}$. $\blacksquare$
