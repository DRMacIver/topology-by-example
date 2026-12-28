---
name: A retract with isolated complement has the same covering dimension
kind: general
concerns: {properties: [dim-at-most-one, finite-dimensional]}
status: lean
lean: TopologyByExample.CoveringDimLe.iff_isolated_retract
---
## Statement

Suppose $X$ is a retract of $Y$ and every point of $Y\setminus X$
is isolated in $Y$. For every natural number $n$, the space $Y$ has
[covering dimension](../properties/finite-dimensional.md) at most $n$
if and only if $X$ does.

## Proof

One direction is the [retract theorem](retract-covering-dimension.md).
For the converse, let $r:Y\to X$ be the retraction. Take a finite open
cover $(U_i)$ of $Y$ and shrink its traces on $X$ to an open cover
$(V_i)$ of multiplicity at most $n+1$.

Put $W_i=U_i\cap r^{-1}(V_i)$. These sets cover $X$, and each point
of $Y$ lies in at most $n+1$ of them. For each point outside their
union choose one $U_i$ containing it and add it to the corresponding
$W_i$. All the added points are isolated, so the resulting sets are
open and give the required shrinking. $\blacksquare$
