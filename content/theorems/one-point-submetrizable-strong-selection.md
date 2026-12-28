---
name: 'Strong Fréchet selection at infinity for submetrizable spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.weakly-locally-compact, ~arg1.submetrizable, result.strongly-frechet-urysohn]
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.onePoint_of_submetrizable
lean_proof: "fun h k ↦ @TopologyByExample.StronglyFrechetUrysohn.onePoint_of_submetrizable X _ h k"
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of a [weakly locally compact](../properties/weakly-locally-compact.md)
[submetrizable](../properties/submetrizable.md) space is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

Choose a continuous injection into a nonempty metric space. The domain
is Hausdorff, so its compact neighbourhoods give local compactness.
The injection also yields
[first countability](locally-compact-compression-first-countable.md)
and hence [even strict selection](first-countable-implies-strictly-frechet-urysohn.md).

The fibres are compact and the range space is first countable and
[paracompact](metrizable-implies-paracompact.md), hence metacompact.
The [selection criterion](strong-selection-metacompact-fibres.md)
therefore applies. $\blacksquare$
