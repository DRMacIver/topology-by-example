---
name: 'The closure of a point $x$ is $\{y : y \le x\}$'
status: lean
lean: Topology.IsUpper.specializes_iff
order: 3
---
## Statement

Let $X$ be a linearly ordered set with its right order topology, and let $x, y \in X$. Every open
set containing $y$ contains $x$ if and only if $y \le x$. Equivalently, the closure of $\{x\}$ is
$\{y : y \le x\}$.

## Proof

If $y \le x$ and $U$ is an open set containing $y$, then $x \in U$, since
[every open set is an upper set](open-sets-chain.md). If $y > x$, the open ray $(x, \to)$
contains $y$ but not $x$. $\blacksquare$
