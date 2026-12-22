---
name: Covering dimension bounds the number of limits of a sequence
kind: general
status: lean
lean: TopologyByExample.limits_of_dimension
concerns:
  properties: [finite-dimensional, t1, unique-sequential-limits]
---
## Statement

Suppose a [$T_1$ space](../properties/t1.md) $X$ has
[covering dimension](../properties/finite-dimensional.md) at most $n$.
Then no sequence in $X$ has more than $n+1$ distinct limits.

## Proof

Suppose $p_0,\ldots,p_{n+1}$ are distinct limits of a sequence.
For each $i$ delete all of these points except $p_i$, obtaining an open
set $U_i$ since finite sets are closed. The $U_i$ cover $X$.

Take any open shrinking $V_i\subseteq U_i$ still covering $X$. Only
$V_i$ can contain $p_i$, so it must contain it. Thus every $V_i$
contains a tail of the sequence. Some term lies in all $n+2$ sets,
contradicting the dimension bound. $\blacksquare$
