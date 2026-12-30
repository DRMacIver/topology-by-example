---
value: true
status: lean
lean: TopologyByExample.SplitBernsteinStack.lindelof
---
Let $S$ be either summand and fix an open cover of $S$. For each
$x\in S$ choose a cover member $V_x$ containing $x$ and a Euclidean
open neighbourhood $U_x$ of $x$ such that $V_x$ contains every
point of $S\cap U_x$ of lower level than $x$.

Consider a level $X_n$ in $S$. Choose $m>n$ with $X_m$ also in $S$.
The Euclidean open set
$$
W=\bigcup_{x\in X_m}U_x
$$
has countable complement, since its closed complement misses the
Bernstein set $X_m$. By second countability, countably many of
these $U_x$ cover $W$. The corresponding $V_x$ cover $X_n\cap W$.
Add one cover member for each of the countably many remaining
points of $X_n$.

Taking these selections over all levels shows that $S$ is Lindelöf.
The [sum is Lindelöf](../../theorems/sum-lindelof.md) as well.
$\blacksquare$
