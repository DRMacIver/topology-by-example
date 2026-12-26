---
value: true
status: lean
lean: TopologyByExample.PuncturedDouble.kThree
---
Suppose $V$ meets every compact Hausdorff subspace in a relatively
open set. In the subspace $\{i(1)\}\cup j(S^1)$ the points $j(x)$ are
isolated, since one can take the first trace $S^1\setminus\{1\}$
and add just $j(x)$. Neighbourhoods of $i(1)$ there have finite
complement. This subspace is compact Hausdorff, using [$T_1$](t1.md)
to separate the isolated points from $i(1)$. Thus if $i(1)\in V$ then
$V$ contains almost all points of the second copy.

Take $y=i(x)$ or $y=j(x)$ in $V$. If $i^{-1}(V)$ contains no
punctured neighbourhood of $x$, take distinct $x_n\to x$ outside this
trace and different from $1$ and $x$. Then $i(x_n)\to y$. In the
subspace formed by these terms and $y$, each term is isolated. Indeed,
one can take a small open arc about $x_n$ missing the other terms,
$x$ and $1$, and use its image in the first copy. This convergent
sequence with its limit is compact Hausdorff, contradicting relative
openness of $V$ there. This verifies the punctured neighbourhood
condition and, at every $i(x)\in V$, openness of the first trace.
Hence $V$ is open. $\blacksquare$
