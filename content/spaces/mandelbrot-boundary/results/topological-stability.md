---
name: 'Local constancy of the Julia homeomorphism type'
status: lean
lean: TopologyByExample.eventually_homeomorph_juliaSet_iff
order: 49
---
## Statement

For $c\in\mathbb C$, there is a neighbourhood of $c$ on which all the
Julia sets are homeomorphic to $J_c$ if and only if $c\notin B$.

## Proof

*Off the boundary.* The [local product chart](../../../families/quadratic-julia-sets/results/product.md)
identifies the Julia sets with $J_c$.

*On the boundary.* The Julia set is [connected](../../../families/quadratic-julia-sets/results/connectedness.md)
since $c\in M$. Every neighbourhood meets the complement of $M$, where
the Julia sets are [Cantor spaces](../../../families/quadratic-julia-sets/results/cantor.md).
These are disconnected. $\blacksquare$
