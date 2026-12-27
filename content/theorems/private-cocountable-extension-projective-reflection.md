---
name: A map from the private co-countable extension onto the sum
kind: transfer
operator: private-cocountable-extension
clauses:
  - [~result.projectively-sigma-compact, arg1.projectively-sigma-compact]
  - [~result.projectively-sigma-compact, arg2.projectively-sigma-compact]
  - [~result.projectively-menger, arg1.projectively-menger]
  - [~result.projectively-menger, arg2.projectively-menger]
  - [~result.projectively-hurewicz, arg1.projectively-hurewicz]
  - [~result.projectively-hurewicz, arg2.projectively-hurewicz]
  - [~result.projectively-rothberger, arg1.projectively-rothberger]
  - [~result.projectively-rothberger, arg2.projectively-rothberger]
  - [~result.projectively-gamma, arg1.projectively-gamma]
  - [~result.projectively-gamma, arg2.projectively-gamma]
  - [~result.functionally-countable, arg1.functionally-countable]
  - [~result.functionally-countable, arg2.functionally-countable]
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.Projectively.sigmaCompact_stable.summands (TopologyByExample.PrivateCocountableExtension.projective_sum h)).1,
  fun h ↦ (TopologyByExample.Projectively.sigmaCompact_stable.summands (TopologyByExample.PrivateCocountableExtension.projective_sum h)).2,
  fun h ↦ (TopologyByExample.Projectively.menger_stable.summands (TopologyByExample.PrivateCocountableExtension.projective_sum h)).1,
  fun h ↦ (TopologyByExample.Projectively.menger_stable.summands (TopologyByExample.PrivateCocountableExtension.projective_sum h)).2,
  fun h ↦ (TopologyByExample.Projectively.hurewicz_stable.summands (TopologyByExample.PrivateCocountableExtension.projective_sum h)).1,
  fun h ↦ (TopologyByExample.Projectively.hurewicz_stable.summands (TopologyByExample.PrivateCocountableExtension.projective_sum h)).2,
  fun h ↦ (TopologyByExample.Projectively.rothberger_stable.summands (TopologyByExample.PrivateCocountableExtension.projective_sum h)).1,
  fun h ↦ (TopologyByExample.Projectively.rothberger_stable.summands (TopologyByExample.PrivateCocountableExtension.projective_sum h)).2,
  fun h ↦ (TopologyByExample.Projectively.gamma_stable.summands (TopologyByExample.PrivateCocountableExtension.projective_sum h)).1,
  fun h ↦ (TopologyByExample.Projectively.gamma_stable.summands (TopologyByExample.PrivateCocountableExtension.projective_sum h)).2,
  fun h ↦ (TopologyByExample.FunctionallyCountable.sum_iff.mp (let ⟨_, hf, hs⟩ := TopologyByExample.PrivateCocountableExtension.onto_sum (X := X) (N := Y); h.image hf hs)).1,
  fun h ↦ (TopologyByExample.FunctionallyCountable.sum_iff.mp (let ⟨_, hf, hs⟩ := TopologyByExample.PrivateCocountableExtension.onto_sum (X := X) (N := Y); h.image hf hs)).2⟩
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.onto_sum
---
## Statement

Let $X$ be nonempty. The [sum](../operators/sum.md) $X\sqcup N$ is a
continuous image of the [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$. In particular, each of the [five projective covering properties](projective-selection-continuous-images.md)
and [functional countability](../properties/functionally-countable.md)
passes from $P(X,N)$ to both $X$ and $N$.

## Proof

Choose one copy of $N$ and map it identically onto the second summand.
Use the projection to $X$ everywhere else. These maps are continuous,
and the chosen copy is clopen. Thus the map onto the sum is continuous.
A nonempty summand is a continuous image of the sum, and an empty summand
has all the properties. Apply preservation under continuous surjections
for the projective properties and for
[functional countability](functionally-countable-continuous-images.md). $\blacksquare$
