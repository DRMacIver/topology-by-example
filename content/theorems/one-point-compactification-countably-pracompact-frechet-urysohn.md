---
name: 'Countable pracompactness and Fréchet–Urysohn selection at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.countably-pracompact, ~result.t2, ~result.frechet-urysohn, arg1.compact]
status: lean
lean: TopologyByExample.CountablyPracompactSpace.compact_of_onePoint
lean_proof: 'fun h _ _ ↦ TopologyByExample.CountablyPracompactSpace.compact_of_onePoint h'
---
## Statement

If $X$ is [countably pracompact](../properties/countably-pracompact.md)
and its [one-point compactification](../operators/one-point-compactification.md)
is [Hausdorff](../properties/t2.md) and
[Fréchet–Urysohn](../properties/frechet-urysohn.md), then $X$ is
[compact](../properties/compact.md).

## Proof

If $X$ were noncompact, its inclusion in $X^*$ would have dense range,
since every neighbourhood of $\infty$ omits only a compact subset of $X$.
The [dense image theorem](dense-countably-pracompact-image-hausdorff-frechet-urysohn.md)
would make the inclusion onto, a contradiction. $\blacksquare$
