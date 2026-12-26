---
property: alpha-3
value: false
when: [dense]
status: lean
lean: TopologyByExample.VanDouwen.not_alpha_three_of_dense
---
Take $x\in S$. As $S$ is [positive](../results/density.md), there are
distinct branches $A_n$ labelled $x$ such that $T_n=A_n\cap S$ is
infinite for every $n$. Each $T_n$ [converges to $x$](../results/convergence.md)
by almost disjointness.

If $T\subseteq\bigcup_n T_n$ meets infinitely many $T_n$ in infinite
sets, it is positive. It therefore meets a branch with label different
from $x$ in an infinite set. By the same convergence criterion $T$ does
not converge to $x$. $\blacksquare$
