---
name: Balancing the Euler characteristic of a rationally acyclic space
kind: transfer
lean_universe: shared
operator: sum
conditions: [arg2.euler-minus-one]
clauses:
  - [~arg1.rationally-acyclic, result.euler-characteristic-zero]
status: lean
lean: TopologyByExample.eulerZero_sum_of_minus_one
lean_proof: TopologyByExample.eulerZero_sum_of_minus_one c1
---
## Statement

If $X$ is [rationally acyclic](../properties/rationally-acyclic.md)
and $Y$ has Euler characteristic $-1$, their
[disjoint sum](../operators/sum.md) has
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

Rational homology splits degree by degree as the direct sum of
the homology of the summands. Both have finite-dimensional total
rational homology. The contribution from $X$ is one generator in
degree zero, so the alternating sum is $1+(-1)=0$. $\blacksquare$
