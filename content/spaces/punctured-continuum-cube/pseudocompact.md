---
value: true
status: lean
lean: TopologyByExample.PuncturedContinuumCube.pseudocompactSpace
---
Suppose a continuous function $f\colon X\to\mathbb R$ is unbounded.
For each natural number $n$, choose a nonempty basic open set $U_n$
of the cube contained in $\{x\in X:|f(x)|>n\}$. This is possible because
$X$ is open in the cube.

Each $U_n$ restricts only finitely many coordinates. Choose $j\in I$
outside the countable union of these finite sets. The face
$\{x\in I^I:x(j)=1\}$ lies in $X$ and meets every $U_n$, since changing
the $j$th coordinate does not affect membership in $U_n$. The restriction
of $f$ to this compact face would be unbounded, a contradiction.
$\blacksquare$
