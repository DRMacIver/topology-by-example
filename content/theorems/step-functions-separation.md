---
name: Separation in spaces of step functions
kind: general
status: lean
lean: TopologyByExample.StepFunctions.separation
---
## Statement

Let $K$ be a space and let $S(K)$ be the [space of step functions](../glossary/step-functions-omega-one.md) with values in $K$.

1. If $K$ is [Hausdorff](../properties/t2.md), then so is $S(K)$.
2. If $K$ is [completely regular](../properties/completely-regular.md), then so is $S(K)$.
3. If the [clopen](../glossary/clopen-set.md) sets form a base of $K$, then the clopen sets form a base of $S(K)$.

## Proof

Powers and subspaces of Hausdorff spaces are Hausdorff, and powers and subspaces of completely regular spaces are completely regular. This gives (1) and (2).

For (3), let $U$ be a neighbourhood of $f\in S(K)$. It contains a set $\{g:g(x)\in A_x\text{ for all }x\in T\}$ with $T$ finite and $A_x$ an open neighbourhood of $f(x)$. Choose clopen sets $V_x$ with $f(x)\in V_x\subseteq A_x$. The set $\{g:g(x)\in V_x\text{ for all }x\in T\}$ is a finite intersection of clopen sets, it contains $f$, and it is contained in $U$. $\blacksquare$
