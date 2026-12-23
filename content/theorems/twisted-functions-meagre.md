---
name: Spaces of twisted cylinder functions are meagre
kind: general
concerns:
  properties: [second-category]
status: lean
lean: TopologyByExample.TwistedFunctions.meagre
---
## Statement

Let $K$ be a [scalar ring](../glossary/twisted-cylinder-functions.md). Then the [space of twisted cylinder functions](../glossary/twisted-cylinder-functions.md) $T(K)$ is [meagre in itself](../properties/second-category.md).

## Proof

For $n\ge1$ let $M_n$ be the set of all $f\in T(K)$ for which $E(f)$ has fewer than $n$ elements. These sets cover $T(K)$. We show that $M_n$ is closed and has empty interior.

If $f\notin M_n$, then $E(f)$ contains $n$ different numbers $p_1,\dots,p_n$, and the open neighbourhood $\{g:p_1,\dots,p_n\in E(g)\}$ of $f$ is disjoint from $M_n$. So $M_n$ is closed.

Let $U$ be a neighbourhood of $f\in T(K)$. There is a finite set $\mathcal T\subseteq\mathcal C$ such that $U$ contains all $g\in T(K)$ that agree with $f$ on $\mathcal T$. Choose $n$ different numbers $p_1,\dots,p_n$ with $\{p_i\}\notin\mathcal T$. There is $g\in T(K)$ that agrees with $f$ on $\mathcal T\cup\{\varnothing\}$ and has the value $f(\varnothing)+1$ at the sets $\{p_1\},\dots,\{p_n\}$. So $g\in U\setminus M_n$. $\blacksquare$
