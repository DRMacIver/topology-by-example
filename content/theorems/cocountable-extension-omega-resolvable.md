---
name: "ω-resolvability in a co-countable extension"
kind: transfer
operator: cocountable-extension
clauses:
  - [~result.omega-resolvable, arg2.omega-resolvable]
  - [~arg2.omega-resolvable, result.omega-resolvable]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CocountableExtension.omegaResolvable_iff
lean_proof: "⟨TopologyByExample.CocountableExtension.omegaResolvable_iff.mp, TopologyByExample.CocountableExtension.omegaResolvable_iff.mpr⟩"
---
## Statement

Let $X,N$ be nonempty. The [co-countable extension](../operators/cocountable-extension.md)
of $X$ by $N$ is [ω-resolvable](../properties/omega-resolvable.md) if and only if $N$ is.

## Proof

Restrict a sequence of disjoint dense sets to one of the
new clopen copies of $N$. Conversely, repeat a sequence from
$N$ in every new copy, taking unions at each index. The copies
are disjoint and their union is dense, so the resulting sets
are pairwise disjoint and dense. $\blacksquare$
