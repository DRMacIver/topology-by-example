---
name: Open membership tests on finite supports give hereditary metacompactness
kind: general
concerns: {properties: [metacompact]}
status: lean
lean: TopologyByExample.hereditarily_metacompact_of_finite_supports
---
## Statement

Suppose each point $x$ of a space $X$ carries a finite subset
$s(x)$ of a fixed set $M$. Suppose that distinct points carry
different sets and that $\{x:m\in s(x)\}$ is open for every $m\in M$.
Then every subspace of $X$ is [metacompact](../properties/metacompact.md).

## Proof

For each point $x$ choose a member $U_x$ of a given open cover that
contains $x$. Shrink it to
$$
V_x=U_x\cap\bigcap_{m\in s(x)}\{y:m\in s(y)\}.
$$
These are still open neighbourhoods. If $y\in V_x$ then
$s(x)\subseteq s(y)$, leaving only finitely many possibilities for
$s(x)$ and hence for $x$. Thus the $V_x$ form a point-finite open
refinement. Restricting the support map to any subspace preserves
both hypotheses. $\blacksquare$
