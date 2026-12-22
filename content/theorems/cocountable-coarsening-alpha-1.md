---
name: 'Cocountable coarsenings of metrizable spaces are $\alpha_1$'
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.metrizable, result.alpha-1]
status: lean
lean: TopologyByExample.CocountableAt.alphaOne
lean_proof: "fun h ↦ by let := h; exact (TopologyByExample.CocountableAt.alphaOne (p := Classical.choice))"
---
## Statement

The [cocountable coarsening](../operators/cocountable-coarsening.md) $\mathcal{C}(X)$ of a [metrizable](../properties/metrizable.md) space $X$
has [property $\alpha_1$](../properties/alpha-1.md).

## Proof

Convergent sequences and their limits are [the same in $X$ and in $\mathcal{C}(X)$](cocountable-coarsening-sequences.md).
Enumerating a countably infinite set shows that it converges to a point in one
topology exactly when it does so in the other. So property $\alpha_1$ passes from $X$
to $\mathcal{C}(X)$, and $X$ has it because [metrizable spaces are first
countable](metrizable-implies-first-countable.md) and
[first countable spaces have property $\alpha_1$](first-countable-implies-alpha-1.md). $\blacksquare$
