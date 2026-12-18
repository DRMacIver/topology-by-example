---
name: Interval fans preserve normality
kind: transfer
operator: interval-fan
rule: all-implies
property: normal
status: lean
lean: TopologyByExample.IntervalFan.normal
---
## Statement

If $X$ is [normal](../properties/normal.md), then so is its
[interval fan](../operators/interval-fan.md) $F(X)$.

## Proof

Let $A,B$ be disjoint closed sets in $F(X)$. Choose disjoint open
neighbourhoods $U,V$ of their traces on the base. On each interval
$e_x$, add $0$ to the trace of $A$ if $x\in U$, and to that of $B$
if $x\in V$. These enlarged traces are still closed and disjoint.
Take disjoint open neighbourhoods of them in $[0,1]$. From each
neighbourhood remove any endpoint missing from its enlarged trace.
The neighbourhoods remain open.

The choices at $1$ agree on all intervals, since they record whether
the apex belongs to $A$ or $B$. Thus the two families specify disjoint
sets in the fan containing $A$ and $B$. Their traces on the base are
$U,V$, so they are open. $\blacksquare$
