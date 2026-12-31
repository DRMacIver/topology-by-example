---
name: '$\alpha_4$ groups with countably many compact sets testing convergence have $\alpha_1$'
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, compact, alpha-4, alpha-1]
status: lean
lean: TopologyByExample.Alpha.Absorber.one_of_tests
---
## Statement

Let $G$ be a [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with [$\alpha_4$](../properties/alpha-4.md). Suppose there are
[compact](../properties/compact.md) subsets $K_0,K_1,\ldots$ such
that each sequence converging to the identity $e$ has infinitely
many terms in some $K_i$, counted with repetitions. Then $G$ satisfies
[$\alpha_1$](../properties/alpha-1.md).

## Proof

A [finite union](alpha-4-finite-sequence-tests.md) $C$ of these compact
sets eventually contains every sequence tending to $e$. Thus $e$ lies
outside the set $F$ of limits of sequences in $G\setminus C$. By
[idempotence of sequential closure](alpha-4-group-sequential-closure.md),
$F$ is sequentially closed. Its complement is a sequentially open set
containing $e$ and contained in the compact set $C$.

Every compact subgroup [inherits $\alpha_4$](alpha-properties-hereditary.md),
so [its weight is less than $\mathfrak b$](compact-group-alpha-weight.md).
Hence the [ordered product argument](group-small-subgroups-alpha-1.md)
gives $\alpha_1$. $\blacksquare$
