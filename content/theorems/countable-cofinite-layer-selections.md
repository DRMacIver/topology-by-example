---
name: Selecting from open sets in a countable cofinite layer extension
kind: transfer
operator: countable-cofinite-layer
clauses:
  - [result.compact-bounded]
  - [result.countably-pracompact]
  - [result.selectively-sequentially-pseudocompact]
status: lean
lean: TopologyByExample.CofiniteLayer.selectivelySequentiallyPseudocompact
lean_proof: >-
  ⟨TopologyByExample.CofiniteLayer.compactBounded,
   TopologyByExample.CofiniteLayer.countablyPracompact,
   TopologyByExample.CofiniteLayer.selectivelySequentiallyPseudocompact⟩
---
## Statement

Every [countable cofinite layer extension](../operators/countable-cofinite-layer.md)
is [compact-bounded](../properties/compact-bounded.md),
[countably pracompact](../properties/countably-pracompact.md) and
[selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

The added layer is compact in the cofinite topology and meets
every nonempty open set of the extension, proving compact
boundedness. Every sequence drawn from the layer either repeats a
point infinitely often or eventually avoids each finite set. In
the latter case it converges to every point of the layer. Thus
the layer witnesses countable pracompactness, and choosing from
it in any sequence of nonempty open sets gives a sequence with
a convergent subsequence. $\blacksquare$
