---
name: Connectedness of spaces of step functions
kind: general
concerns:
  properties: [connected, locally-connected, path-connected, locally-path-connected, totally-path-disconnected]
status: lean
lean: TopologyByExample.StepFunctions.connectedness
---
## Statement

Let $K$ be a space and let $S(K)$ be the [space of step functions](../glossary/step-functions-omega-one.md) with values in $K$.

1. If $K$ is [connected](../properties/connected.md), then so is $S(K)$.
2. If $K$ is connected and [locally connected](../properties/locally-connected.md), then $S(K)$ is locally connected.
3. If $K$ is [path connected](../properties/path-connected.md), then so is $S(K)$.
4. If $K$ is path connected and [locally path connected](../properties/locally-path-connected.md), then $S(K)$ is locally path connected.
5. If $K$ is [totally path disconnected](../properties/totally-path-disconnected.md), then so is $S(K)$.

## Proof

*Claim.* Let $K$ be connected, let $T\subseteq[0,\omega_1]$ be finite, and let $A_x\subseteq K$ be connected for $x\in T$. Then the set $B=\{f\in S(K):f(x)\in A_x\text{ for all }x\in T\}$ is empty or connected. If $K$ and the sets $A_x$ are path connected, then $B$ is empty or path connected.

Let $f,g\in B$. Choose finitely many countable ordinals $a_1<\dots<a_n$ that include all jumps of $f$ and $g$ and all elements of $T$ other than $\omega_1$. Then $f$ and $g$ are constant on each of the $n+1$ intervals that end at $a_1,\dots,a_n,\omega_1$, and each of these intervals contains at most one element of $T$. The set $P$ of all functions that are constant on each of these intervals is homeomorphic to $K^{n+1}$. In the same way $P\cap B$ is homeomorphic to a product of $n+1$ factors, each of which is $K$ or one of the sets $A_x$. So $P\cap B$ is connected, or path connected in the second case, and it contains $f$ and $g$.

*1 and 3.* Apply the claim to $T=\varnothing$. The constant functions show that $S(K)$ is nonempty.

*2 and 4.* Let $U$ be a neighbourhood of $f\in S(K)$. It contains a set $\{g:g(x)\in A_x\text{ for all }x\in T\}$ with $T$ finite and $A_x$ an open neighbourhood of $f(x)$. Let $A_x'$ be the component of $f(x)$ in $A_x$, or its path component in the case of (4). It is open in $K$. By the claim, $\{g:g(x)\in A_x'\text{ for all }x\in T\}$ is a connected, or path connected, open neighbourhood of $f$ in $U$.

*5.* Let $\gamma$ be a path in $S(K)$. For every $x\le\omega_1$ the map $t\mapsto\gamma(t)(x)$ is a path in $K$, and so it is constant. Hence $\gamma$ is constant. $\blacksquare$
