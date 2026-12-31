---
name: 'Selection at infinity for countably paracompact submetacompact spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.submetacompact, ~arg1.countably-paracompact, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.submetacompact, ~arg1.countably-paracompact, ~arg1.pointwise-countable-type, ~result.alpha-4, arg1.weakly-locally-compact]
status: lean
lean: TopologyByExample.Alpha.onePoint_submeta
lean_proof: >-
  ⟨fun h c ↦ (@TopologyByExample.Alpha.onePoint_submeta X t h c).1,
  fun h c ↦ (@TopologyByExample.Alpha.onePoint_submeta X t h c).2⟩
---
## Statement

Let $X$ be [submetacompact](../properties/submetacompact.md) and
[countably paracompact](../properties/countably-paracompact.md).
Write $X^*$ for its [one-point compactification](../operators/one-point-compactification.md).

* If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), so is $X^*$.
* If $X$ is of [pointwise countable type](../properties/pointwise-countable-type.md)
  and $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then $X$ is
  [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

A closed subspace inherits submetacompactness. Lift an open cover
to $X$, add the open complement and restrict the refining covers
back to the subspace, discarding empty sets. Point finiteness at
a given point in any one level is preserved. Thus closed countably
compact subsets of $X$ are [compact](countably-compact-submetacompact-implies-compact.md).
Apply the [closed subspace test](one-point-countably-compact-cover-test.md).
$\blacksquare$
