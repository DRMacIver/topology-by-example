---
name: Closure of a subspace with the countable chain condition in a monotonically normal space
kind: general
concerns: {properties: [monotonically-normal, countable-chain-condition, countable-tightness]}
status: lean
lean: TopologyByExample.MonotoneContraction.closure_of_ccc
---
## Statement

Let $A$ be a subspace of a [monotonically normal](../properties/monotonically-normal.md)
space $X$. If $A$ satisfies the [countable chain condition](../properties/countable-chain-condition.md),
then each $x\in\overline A$ belongs to the closure of some countable $B\subseteq A$.

## Proof

Suppose $x\notin A$, since otherwise one can take $B=\{x\}$.
Write $m(y,U)$ for the open neighbourhoods given by monotone normality, and put $V=X\setminus\{x\}$.
The sets $W_a=A\cap m(a,V)$ for $a\in A$ form an open cover of $A$.
Take a maximal disjoint family of nonempty open subsets of $A$,
each contained in some $W_a$. This family is countable and its union
is dense in $A$ by maximality. Choosing one such $a$ per member gives
a countable $B\subseteq A$ with $\bigcup_{b\in B}W_b$ dense in $A$.

If $x$ lay in $U=X\setminus\overline B$, then $m(x,U)$ would meet
$A$, hence some $W_b$ with $b\in B$. The operator would give $x\in V$
or $b\in U$, both impossible. $\blacksquare$
