---
name: 'Thinning an infinite set without acquiring further limits'
kind: general
concerns:
  properties: [unique-sequential-limits, has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.WeakLimits.FiniteLimits.stable
---
## Statement

Write $L(S)$ for the set of points whose every neighbourhood contains
all but finitely many points of $S$. Suppose $L(S)$ is finite for every
infinite $S\subseteq X$. Then every infinite subset of $X$ contains an
infinite set $T$ such that $L(V)=L(T)$ for all infinite $V\subseteq T$.

## Proof

If not, there are decreasing infinite sets $T_n$ with
$L(T_n)\subsetneq L(T_{n+1})$. Indeed, taking subsets preserves all
existing limits, and a counterexample to the statement lets us gain
another one at each step. Pick distinct $t_n\in T_n$.
The set $\{t_n:n\in\mathbb N\}$ is almost contained in each $T_n$,
so its limit set contains the infinite union of all the $L(T_n)$.
This is a contradiction. $\blacksquare$
