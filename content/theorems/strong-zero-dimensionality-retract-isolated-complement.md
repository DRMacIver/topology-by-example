---
name: 'Strong zero-dimensionality at a retract with isolated complement'
kind: general
concerns:
  properties: [strongly-zero-dimensional]
status: lean
lean: TopologyByExample.StronglyZeroDimensionalSpace.iff_of_isolated_compl
---
## Statement

Let $p:Y\to X$ and $s:X\to Y$ be continuous with $p\circ s=\mathrm{id}_X$.
If each point of $Y\setminus s(X)$ is isolated, then $Y$ is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md) if and only
if $X$ is. The [implication from $Y$ to $X$](strong-zero-dimensionality-retracts.md) holds for any such retraction.

## Proof

For two disjoint zero sets in $X$, their inverse images under $p$ are disjoint
zero sets in $Y$. Pulling a clopen separator back under $s$ separates the original
sets.

Conversely let $A,B$ be disjoint zero sets in $Y$. In $X$ choose a clopen
$W$ containing $s^{-1}(A)$ and missing $s^{-1}(B)$. Put
$$
U=(p^{-1}(W)\setminus B)\cup A.
$$
Then $A\subseteq U$ and $U$ misses $B$. The points of $s(X)$ in $U$ are precisely
those of $s(W)$. At these points $p^{-1}(W)\setminus B$ is an open neighbourhood
contained in $U$. At the remaining points of $s(X)$ the open neighbourhood
$p^{-1}(X\setminus W)\setminus A$ misses $U$. All points outside $s(X)$ are
isolated, so $U$ is clopen. $\blacksquare$
