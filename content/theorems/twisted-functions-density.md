---
name: Density properties of spaces of twisted cylinder functions
kind: general
concerns:
  properties: [separable, countable-tightness, countable-chain-condition]
status: lean
lean: TopologyByExample.TwistedFunctions.density
---
## Statement

Let $K$ be a [scalar ring](../glossary/twisted-cylinder-functions.md), and let $T(K)$ be the [space of twisted cylinder functions](../glossary/twisted-cylinder-functions.md).

1. The space $T(K)$ is not [separable](../properties/separable.md).
2. The space $T(K)$ is not [countably tight](../properties/countable-tightness.md).
3. If $K$ is separable, then $T(K)$ satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

*1.* Let $D\subseteq T(K)$ be countable. The sets $E(f)$ with $f\in D$ are finite. So there is $p\in\mathbb R$ that lies in none of them. The open set $\{f:p\in E(f)\}$ is disjoint from $D$. It is nonempty, because there is $f\in T(K)$ with $f(\varnothing)=0$ and $f(\{p\})=1$.

*2.* Let $d=d_0$ be the code of $u_0$. Let $\varphi$ be the function with the value $1$ at $\{d\}$ and the value $0$ at all other finite sets. For $t\in\mathbb R$ let $e_t$ be the code of the triple $(\{d\},\varphi,t)$. These codes are different for different $t$, and they are different from $d$. So the triple gives a function $a_t\in T(K)$. For $s\in\mathcal C$ we have $\varphi(\{d\}\cap s)=u_0(s)$. So $a_t(s)=u_0(s)+1$ if $e_t\in s$, and $a_t(s)=u_0(s)$ otherwise.

The function $u_0$ lies in the closure of $\{a_t:t\in\mathbb R\}$: for finitely many sets $s_1,\dots,s_n\in\mathcal C$ there is $t$ with $e_t\notin s_1\cup\dots\cup s_n$, and $a_t$ agrees with $u_0$ on these sets. Let $B\subseteq\mathbb R$ be countable, and let $s=\{e_t:t\in B\}$. Then $d\notin s$. So $u_0(s)=0$, and $a_t(s)=1$ for all $t\in B$. Hence $u_0$ is not in the closure of $\{a_t:t\in B\}$.

*3.* The power $K^{\mathcal C}$ [satisfies the countable chain condition](products-separable-spaces-countable-chain-condition.md), and $T(K)$ is dense in it. So the claim follows from the theorem on [dense subspaces](ccc-dense-subspace.md). $\blacksquare$
