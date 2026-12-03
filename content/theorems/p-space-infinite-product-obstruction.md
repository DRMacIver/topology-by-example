---
name: Infinite products of nontrivial T1 spaces are not P-spaces
kind: general
status: lean
lean: TopologyByExample.not_pSpace_pi_infinite
references:
- source: misra-1972
  locator: Discussion after Proposition 2.2
concerns:
  properties:
  - p-space
---
## Statement

If $J$ is an infinite index set and each $X_i$ ($i \in J$) is a [T₁](../properties/t1.md) space with at least two points, then $\prod_{i \in J} X_i$ is not a [P-space](../properties/p-space.md).

## Proof

Because each $X_i$ has at least two points, choose distinct points $a_i, b_i \in X_i$ for each $i \in J$, and because $J$ is infinite, choose a sequence $(i_n)_{n \in \mathbb{N}}$ of pairwise distinct indices in $J$. Let $a = (a_i)_{i \in J} \in \prod_{i \in J} X_i$, and for each $n \in \mathbb{N}$ define $u_n \in \prod_{i \in J} X_i$ to agree with $a$ in every coordinate except $i_n$, where $(u_n)_{i_n} = b_{i_n}$.

For every $i \in J$, the $i$-th coordinate of $u_n$ equals $a_i$ for all but at most one $n$, so $u_n \to a$ in the product topology. Yet $u_n \ne a$ for all $n \in \mathbb{N}$. Since $\prod_{i \in J} X_i$ is T₁ as a product of T₁ spaces, this contradicts the theorem that [every T₁ P-space is sequentially discrete](p-space-sequentially-discrete.md). Hence $\prod_{i \in J} X_i$ is not a P-space. $\blacksquare$
