---
name: A thick family of step functions
kind: general
status: lean
lean: TopologyByExample.StepFunctions.isThick_step
---
## Statement

Let $K$ be a [second countable](../properties/second-countable.md) [Hausdorff](../properties/t2.md) space, and let $p,q\in K$ be different points. Then the functions $s_a^{p,q}$, where $a$ runs through the countable ordinals, form a [thick family](../glossary/thick-family.md) in the [space of step functions](../glossary/step-functions-omega-one.md) $S(K)$.

## Proof

We write $s_a$ for $s_a^{p,q}$. These functions are different, and there are uncountably many of them.

*Closed sets.* We show that every $f\in S(K)$ has a neighbourhood that contains at most one of the functions $s_a$. Since $S(K)$ is a $T_1$ space, it follows that every set of functions $s_a$ is closed. If $f$ has a jump $a$, then $\{g:a\in J(g)\}$ is a neighbourhood of $f$, and $s_a$ is the only one of the functions that lies in it. If $f$ has no jump, then $f$ is constant with some value $k$. If $k\ne p$, then no $s_a$ lies in the neighbourhood $\{g:g(0)\ne p\}$ of $f$. If $k=p$, then $k\ne q$, and no $s_a$ lies in the neighbourhood $\{g:g(\omega_1)\ne q\}$ of $f$.

*Closures of open sets.* The space $S(K)$ is dense in $K^{[0,\omega_1]}$. So it suffices to check the assumption of the theorem on [almost constant families](dense-subspace-power-almost-constant-families.md). Let $J\subseteq[0,\omega_1]$ be countable. There is a countable ordinal $b$ that is an upper bound of $J\setminus\{\omega_1\}$. Let $c$ be the function with the value $p$ on $[0,\omega_1)$ and the value $q$ at $\omega_1$. For all $a\ge b$ the functions $s_a$ and $c$ agree on $J$, and there are only countably many ordinals $a<b$. $\blacksquare$
