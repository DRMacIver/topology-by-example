---
name: Density properties of spaces of step functions
kind: general
concerns:
  properties: [separable, first-countable, countable-chain-condition]
status: lean
lean: TopologyByExample.StepFunctions.density
---
## Statement

Let $K$ be a [Hausdorff](../properties/t2.md) space with at least two points, and let $S(K)$ be the [space of step functions](../glossary/step-functions-omega-one.md) with values in $K$.

1. The space $S(K)$ is not [separable](../properties/separable.md).
2. The space $S(K)$ is not [first countable](../properties/first-countable.md).
3. If $K$ is separable, then $S(K)$ satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

*1.* Let $D\subseteq S(K)$ be countable. The functions in $D$ have only countably many jumps altogether. So there is a countable ordinal $a$ that is not a jump of a function in $D$. The set $\{f:a\in J(f)\}$ is open, and it contains $s_a^{p,q}$ for different points $p,q\in K$. So it is a nonempty open set disjoint from $D$.

*2.* Let $f$ be the constant function with the value $k$, and let $U_0,U_1,\dots$ be neighbourhoods of $f$. Each $U_n$ contains a set $\{g:g(x)\in A_x\text{ for all }x\in T_n\}$ with $T_n$ finite and $k\in A_x$. Choose $y\in[0,\omega_1]$ outside all sets $T_n$, a point $l\ne k$ in $K$, and disjoint open sets $O\ni k$ and $O'\ni l$. For every $n$ there is a step function with the value $k$ on $T_n$ and the value $l$ at $y$. It lies in $U_n$, but not in the neighbourhood $\{g:g(y)\in O\}$ of $f$. So the sets $U_n$ do not form a neighbourhood base at $f$.

*3.* The power $K^{[0,\omega_1]}$ [satisfies the countable chain condition](products-separable-spaces-countable-chain-condition.md), and $S(K)$ is dense in it. So the claim follows from the theorem on [dense subspaces](ccc-dense-subspace.md). $\blacksquare$
