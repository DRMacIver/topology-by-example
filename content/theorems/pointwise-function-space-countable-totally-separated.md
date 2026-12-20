---
name: Countability of a totally separated domain from first countability
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.totally-separated, ~arg2.t1, ~result.first-countable, arg1.countable, arg2.subsingleton]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.countable_of_totallySeparated
---
## Statement

Suppose $X$ is [totally separated](../properties/totally-separated.md)
and $Y$ is [$T_1$](../properties/t1.md) with at least two points.
If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [first countable](../properties/first-countable.md),
then $X$ is [countable](../properties/countable.md).

## Proof

Choose distinct $a,b\in Y$. For each member $U_n$ of a countable
local base at the constant function $a$, choose a finite $F_n\subseteq X$
such that every continuous map equal to $a$ on $F_n$ belongs to $U_n$.
If $x$ belongs to none of the $F_n$, some $U_n$ lies in the open
neighbourhood of maps whose value at $x$ differs from $b$. But
[clopen interpolation](pointwise-function-space-dense-clopen.md)
gives a continuous map taking $F_n$ to $a$ and $x$ to $b$, a
contradiction. Hence $X=\bigcup_n F_n$. $\blacksquare$
