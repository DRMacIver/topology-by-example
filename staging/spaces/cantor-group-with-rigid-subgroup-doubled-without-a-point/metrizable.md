---
value: false
status: lean
lean: TopologyByExample.RigidSplit.Punctured.not_metrizableSpace
---
The set $C=\{q\in S:\pi(q)_0=1\}$ is compact and open and does not contain $b$. Suppose that $S\setminus\{b\}$ is metrizable. Then $C$ is a compact metrizable space. It has a countable base, and each open and closed subset is a finite union of members of this base. So $C$ has only countably many open and closed subsets.

For $t\in G$ with $t_0=1$ let $E_t$ be the open and closed set of all $(x,s)\in C$ with $s(t)=1$. By the first property of the [rigid subgroup](../cantor-group-with-rigid-subgroup-doubled/results/rigid-subgroup.md) there are uncountably many such $t$. We show that the sets $E_t$ are different. Let $t,t'\in G$ be different with $t_0=t'_0=1$. The set $E_t$ contains $t^1$ but not $t^0$. The function $s$ has the same value $\sigma(t+t')$
at $t'$ for both points. So $E_{t'}$ contains both points or none. $\blacksquare$
