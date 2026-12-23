---
name: Spaces of step functions without countable dispersion sets
kind: general
concerns:
  properties: [has-countable-dispersion-set]
status: lean
lean: TopologyByExample.StepFunctions.not_hasCountableDispersionSet
---
## Statement

Let $K$ be a connected space with at least two points. Then the [space of step functions](../glossary/step-functions-omega-one.md) $S(K)$ has no [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Let $p,q\in K$ be different points. For a countable ordinal $a$ and $k\in K$ let $e_a(k)$ be the step function with the value $k$ on $[0,a]$, the value $p$ at $a+1$ and the value $q$ on $(a+1,\omega_1]$. The map $e_a\colon K\to S(K)$ is continuous, since every value of $e_a(k)$ is constant or equal to $k$. It is injective. So its image $C_a$ is a connected set with more than one point. The largest jump of every function in $C_a$ is $a+1$. Hence the sets $C_a$ are pairwise disjoint.

Let $D\subseteq S(K)$ be countable. Then $D$ is disjoint from $C_a$ for some $a$. So the complement of $D$ is not totally disconnected. $\blacksquare$
