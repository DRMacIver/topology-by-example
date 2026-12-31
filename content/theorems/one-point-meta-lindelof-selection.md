---
name: 'Selection at infinity for meta-Lindelöf spaces under countable paracompactness or normality'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.meta-lindelof, ~arg1.countably-paracompact, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.meta-lindelof, ~arg1.normal, ~arg1.r0, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.meta-lindelof, ~arg1.countably-paracompact, ~arg1.pointwise-countable-type, ~result.alpha-4, arg1.weakly-locally-compact]
  - [~arg1.meta-lindelof, ~arg1.normal, ~arg1.r0, ~arg1.pointwise-countable-type, ~result.alpha-4, arg1.weakly-locally-compact]
status: lean
lean: TopologyByExample.Alpha.onePoint_meta
lean_proof: >-
  ⟨fun h c ↦ (@TopologyByExample.Alpha.onePoint_meta X t h (.inl c)).1,
  fun h n r ↦ (@TopologyByExample.Alpha.onePoint_meta X t h (.inr ⟨n, r⟩)).1,
  fun h c ↦ (@TopologyByExample.Alpha.onePoint_meta X t h (.inl c)).2,
  fun h n r ↦ (@TopologyByExample.Alpha.onePoint_meta X t h (.inr ⟨n, r⟩)).2⟩
---
## Statement

Let $X$ be [meta-Lindelöf](../properties/meta-lindelof.md) and either
[countably paracompact](../properties/countably-paracompact.md) or
both [normal](../properties/normal.md) and [$R_0$](../properties/r0.md).
Write $X^*$ for its [one-point compactification](../operators/one-point-compactification.md).

* If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), so is $X^*$.
* If $X$ is of [pointwise countable type](../properties/pointwise-countable-type.md)
  and $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then $X$ is
  [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Closed subspaces are meta-Lindelöf. Lift an open cover to $X$, add
the open complement and restrict a point-countable open refinement
back to the subspace. Therefore each closed countably compact subset
is [compact](countably-compact-meta-lindelof-implies-compact.md).
The [closed subspace test](one-point-countably-compact-cover-test.md)
gives both assertions. $\blacksquare$
