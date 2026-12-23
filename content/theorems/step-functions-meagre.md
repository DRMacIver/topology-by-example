---
name: Spaces of step functions are meagre
kind: general
concerns:
  properties: [second-category]
status: lean
lean: TopologyByExample.StepFunctions.meagre
---
## Statement

Let $K$ be a [Hausdorff](../properties/t2.md) space with at least two points. Then the [space of step functions](../glossary/step-functions-omega-one.md) $S(K)$ is [meagre in itself](../properties/second-category.md).

## Proof

For $n\ge1$ let $M_n$ be the set of all $f\in S(K)$ with fewer than $n$ jumps. These sets cover $S(K)$. We show that $M_n$ is closed and has empty interior.

If $f\notin M_n$, then $f$ has $n$ different jumps $a_1,\dots,a_n$, and the open neighbourhood $\{g:a_1,\dots,a_n\in J(g)\}$ of $f$ is disjoint from $M_n$. So $M_n$ is closed.

Let $U$ be a nonempty open set and let $f\in U$. The set $U$ contains a set $\{g:g(x)\in A_x\text{ for all }x\in T\}$ with $T$ finite and $f(x)\in A_x$. Let $b$ be a countable ordinal larger than all elements of $T\setminus\{\omega_1\}$. Let $p,q\in K$ be different points. There is a step function $g$ that agrees with $f$ on $T$ and has the values $g(b+2i)=p$ and $g(b+2i+1)=q$ for $0\le i<n$. It has the jumps $b+2i$ for $0\le i<n$. So $g\in U\setminus M_n$. $\blacksquare$
