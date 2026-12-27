/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermPair
public import TopologyByExample.Spaces.PointwisePermSizes
public import TopologyByExample.Spaces.PointwisePermFinitary
public import TopologyByExample.Theorems.ParacompactRealcompactness

/-!
# Realcompactness at the two extreme support bounds

The discrete set permuted embeds as a closed subspace. In the full
group the converse follows from the closed embedding into a product of
discrete spaces. For the finitary group use paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal

namespace Data

variable (d : Data)

theorem small_of_realcompact (h : RealcompactSpace d.Space) : BelowMeasurable d.I := by
  obtain ⟨x⟩ := (inferInstance : Nonempty d.I)
  let s (z : WithDiscreteTopology d.I) := d.transposition x z.ofTopology
  have hs : Function.LeftInverse (fun g ↦ d.code g x) s := fun z ↦
    congrArg (WithTopology.toTopology ⊥) (d.transposition_apply x z.ofTopology)
  have he := hs.isClosedEmbedding ((continuous_apply x).comp d.embedding.continuous)
    continuous_of_discreteTopology
  have hm := realcompactSpace_iff_belowMeasurable_of_discrete.mp
    (RealcompactSpace.of_closedEmbedding he)
  exact BelowMeasurable.of_injective (WithTopology.equiv d.I ⊥).symm.injective hm

theorem full_realcompact (h : d.Full) :
    RealcompactSpace d.Space ↔ BelowMeasurable d.I := by
  refine ⟨d.small_of_realcompact, fun hi ↦ ?_⟩
  have : RealcompactSpace (WithDiscreteTopology d.I) :=
    realcompactSpace_iff_belowMeasurable_of_discrete.mpr
      (BelowMeasurable.of_injective (WithTopology.equiv d.I ⊥).injective hi)
  exact RealcompactSpace.of_closedEmbedding (d.pair_closed h)

theorem finitary_realcompact (h : d.Finitary) :
    RealcompactSpace d.Space ↔ BelowMeasurable d.I := by
  refine ⟨d.small_of_realcompact, fun hi ↦ ?_⟩
  have := d.finitary_ultraparacompact h
  have := strong_of_ultra (X := d.Space)
  have := paracompact_of_strong (X := d.Space)
  exact realcompactSpace_of_paracompact_of_belowMeasurable
    (BelowMeasurable.of_le (d.finitary_size h).le hi)

theorem full_small (h : d.Full) (hi : #d.I ≤ 𝔠) : RealcompactSpace d.Space :=
  (d.full_realcompact h).mpr (BelowMeasurable.of_le (hi.trans mk_set_nat.ge)
    BelowMeasurable.of_countable.powerset)

theorem finitary_small (h : d.Finitary) (hi : #d.I ≤ 𝔠) : RealcompactSpace d.Space :=
  (d.finitary_realcompact h).mpr (BelowMeasurable.of_le (hi.trans mk_set_nat.ge)
    BelowMeasurable.of_countable.powerset)

end Data

end TopologyByExample.PointwisePerm
