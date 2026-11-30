---
value: true
status: lean
lean: TopologyByExample.OmegaOnePlusOnePlusReverseOmega.exists_completeLinearOrder_orderTopology
---
The space carries the order topology of $\omega_1 + 1 + \omega^*$, so it suffices to show that this
order is complete: every subset $S$ has a least upper bound (a greatest lower bound is then the least
upper bound of the set of lower bounds of $S$).

*If $S$ contains a point of $\omega^*$.* Let $n$ be the least natural number with $n^* \in S$. Then
$n^*$ is the greatest element of $S$: every ordinal lies below $n^*$, and a point $m^* \in S$ has
$m \ge n$, so $m^* \le n^*$. A greatest element is a least upper bound.

*Otherwise.* Then $S$ is a set of ordinals at most $\omega_1$. Let $s$ be its supremum among these
ordinals, which exists since every set of ordinals at most $\omega_1$ is bounded by $\omega_1$ and
has a least upper bound among the ordinals ($s$ is the least element of the set of upper bounds;
for $S$ empty, $s = 0$). Then $s$ is an upper bound of $S$ in $\omega_1 + 1 + \omega^*$, and every
upper bound of $S$ is either a point of $\omega^*$, which lies above $s$, or an ordinal bounding
$S$, which is at least $s$. So $s$ is the least upper bound. $\blacksquare$
