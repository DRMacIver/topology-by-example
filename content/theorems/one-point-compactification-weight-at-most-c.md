---
name: One-point compactification of a weakly locally compact Hausdorff space preserves and reflects weight at most continuum
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.weakly-locally-compact, ~arg1.t2, ~arg1.weight-at-most-c, result.weight-at-most-c]
  - [~arg1.weakly-locally-compact, ~arg1.t2, ~result.weight-at-most-c, arg1.weight-at-most-c]
status: lean
lean: TopologyByExample.CompactHausdorff.onePoint_weightAtMostContinuum_iff_of_locallyCompact_t2
lean_proof: "⟨fun _ _ h ↦ TopologyByExample.CompactHausdorff.onePoint_weightAtMostContinuum_iff_of_locallyCompact_t2.2 h, fun _ _ h ↦ TopologyByExample.CompactHausdorff.onePoint_weightAtMostContinuum_iff_of_locallyCompact_t2.1 h⟩"
---
## Statement

For a [weakly locally compact](../properties/weakly-locally-compact.md) [Hausdorff](../properties/t2.md) space $X$, the [one-point compactification](../operators/one-point-compactification.md) $\alpha(X)$ has [weight at most continuum](../properties/weight-at-most-c.md) if and only if $X$ does.

## Proof

Weight is hereditary to subspaces, giving the reflection. Conversely, given a basis $\mathcal{B}$ of $X$ of size at most $\mathfrak{c}$, the precompact members of $\mathcal{B}$ still form a basis, and complements of closures of finite unions of precompact basic open sets form a neighbourhood basis at infinity of cardinality at most $\mathfrak{c}$. $\blacksquare$
