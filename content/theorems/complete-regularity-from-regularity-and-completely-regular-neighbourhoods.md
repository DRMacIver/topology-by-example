---
name: Complete regularity from completely regular neighbourhoods
kind: general
concerns: {properties: [regular, completely-regular]}
status: lean
lean: TopologyByExample.OrbitRefinements.completelyRegular_of_local
---
## Statement

Suppose $X$ is [regular](../properties/regular.md) and each point has a
[completely regular](../properties/completely-regular.md) neighbourhood
in the subspace topology. Then $X$ is completely regular.

## Proof

Let $V$ be an open neighbourhood of $x$ and $U$ a completely regular
neighbourhood of $x$. By regularity there is a closed neighbourhood
$K$ of $x$ contained in $U\cap V$.

The subspace $K$ is completely regular. Indeed, a closed subset of $K$
is closed in $U$, so a separating function on $U$ restricts to one on
$K$. Thus there is a continuous function $f:K\to[0,1]$ taking the value
$0$ at $x$ and $1$ on $K\setminus\operatorname{int}_X K$.

Extend $f$ by $1$ on $X\setminus\operatorname{int}_X K$. The two
definitions agree on the overlap of these closed sets, so the extension
is continuous. It separates $x$ from $X\setminus V$. $\blacksquare$
