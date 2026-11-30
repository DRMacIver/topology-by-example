---
name: '$\omega_1$ is a sequential limit without a countable neighbourhood base'
status: lean
lean: TopologyByExample.OmegaOnePlusOnePlusReverseOmega.tendsto_ofNat_and_not_isCountablyGenerated
order: 1
---
## Statement

The sequence $0^*, 1^*, 2^*, \dots$ of points of $\omega^*$ converges to $\omega_1$, but $\omega_1$
has no countable neighbourhood base.

## Proof

*Convergence.* A neighbourhood of $\omega_1$ contains an open interval $(a, b)$ around it. The upper
end $b$ is a point $m^*$ of $\omega^*$, since every other point lies at or below $\omega_1$. For
$n > m$ we have $\omega_1 < n^* < m^*$, so $n^* \in (a, b)$.

*No countable base.* Suppose $U_0, U_1, \dots$ were a countable neighbourhood base at $\omega_1$.
Replacing $U_n$ by $U_0 \cap \dots \cap U_n$ we may assume it decreasing. Let $A$ be the set of
countable ordinals; $\omega_1$ lies in its closure (see [the proof that the space is not
sequential](../sequential.md)), so each $U_n$ contains a point $x_n \in A$. Every neighbourhood of
$\omega_1$ contains some $U_n$ and hence every $x_m$ with $m \ge n$, so $x_n \to \omega_1$. But $A$ is
sequentially closed, by the same proof, so $\omega_1 \in A$, which is false. $\blacksquare$
