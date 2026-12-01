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

If $I$ is infinite and each $X_i$ is a T₁ space with at least two points, then $\prod_{i\in I}X_i$ is not a P-space.

## Proof

Choose distinct points $a_i,b_i\in X_i$ and distinct indices $i_n$ for $n\in\mathbb N$. Let $u_n$ agree with $a=(a_i)$ except at coordinate $i_n$, where it takes the value $b_{i_n}$. Each coordinate is eventually equal to the corresponding coordinate of $a$, so $u_n\to a$ in the product topology. No $u_n$ equals $a$. This contradicts [sequential discreteness of T₁ P-spaces](p-space-sequentially-discrete.md). $\blacksquare$
