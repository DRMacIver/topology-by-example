---
name: A thick family of twisted cylinder functions
kind: general
status: lean
lean: TopologyByExample.TwistedFunctions.isThick_unit
---
## Statement

Let $K$ be a [second countable](../properties/second-countable.md) [scalar ring](../glossary/twisted-cylinder-functions.md). Then the functions $u_t$ with $t\in\mathbb R$ form a [thick family](../glossary/thick-family.md) in the [space of twisted cylinder functions](../glossary/twisted-cylinder-functions.md) $T(K)$.

## Proof

For $p=d_t$ we have $u_t(\{p\})=1$, and $u_{t'}(\{p\})=0$ for $t'\ne t$. So the functions $u_t$ are different. We also see that $E(u_t)=\{d_t\}$.

*Closed sets.* Let $f\in T(K)$. The set $\{g:c_f\in E(g)\}$ is a neighbourhood of $f$. It contains $u_t$ only if $d_t=c_f$, and so it contains at most one of the functions $u_t$. Since $T(K)$ is a $T_1$ space, every set of functions $u_t$ is closed.

*Closures of open sets.* The space $T(K)$ is dense in $K^{\mathcal C}$. So it suffices to check the assumption of the theorem on [almost constant families](dense-subspace-power-almost-constant-families.md). Let $\mathcal J\subseteq\mathcal C$ be countable. The union of $\mathcal J$ is countable. If $d_t$ does not belong to it, then $u_t$ is zero on $\mathcal J$. So this holds for all but countably many $t$. $\blacksquare$
