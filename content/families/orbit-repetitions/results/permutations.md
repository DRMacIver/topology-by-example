---
name: 'Faithful action by coordinate permutations'
status: lean
lean: TopologyByExample.OrbitRepetition.permute_injective
order: 5
---
## Statement

Distinct permutations $\sigma$ of $\mathbb N$ induce distinct
homeomorphisms $x\mapsto(x_{\sigma(i)})_i$ of $R(X)$.

## Proof

A permutation preserves the number of visits to each orbit and acts
continuously in both directions by the product topology. If two
permutations differ at $i$, assign distinct values in $X$ to the two
corresponding coordinates of [a repetition](../values/nonempty.md).
This finite change preserves membership in $R(X)$, and the two images
now differ at $i$. $\blacksquare$
