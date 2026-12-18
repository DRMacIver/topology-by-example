---
value: true
status: lean
lean: instance
---
## Proof

Every open input occurs [by some stage](t2.md), so each closed subset of
$X$ is the zero set of a continuous function $f_i$ with the complementary
input. Comparing the absolute values of two such functions by strict
inequalities separates disjoint closed sets by disjoint open neighbourhoods.

The map $q$ is closed since saturating a closed set adds at most the
closed set $F_0$. For disjoint closed sets in $Y$, separate their preimages
by disjoint open sets in $X$. For each such open set $U$ take
$Y\setminus q(X\setminus U)$. This is the open set of points whose whole
fibre lies in $U$, so these two neighbourhoods are disjoint.

Every open subset of $Y$ has preimage $\{x:|f_i(x)|>0\}$ for some $i$.
It is thus the union over positive integers $n$ of the closed images of
$\{x:|f_i(x)|\geq 1/n\}$. Taking complements gives the $G_\delta$
property for every closed set. $\blacksquare$
