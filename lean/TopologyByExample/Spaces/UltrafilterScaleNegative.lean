/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleProjection

/-!
# Obstructions inherited from a single coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics MichaelModification ScaleSets SelectionPrinciples CoverGames

namespace Pair

variable (p : Pair)

open OpenProblems.Solutions.ClopenTranslationSwap

variable {I : Type} (c : I → Bool) [Nonempty I]

theorem not_hurewicz_product : ¬Hurewicz (p.Product c) := by
  let i := Classical.arbitrary I
  exact fun h ↦ (p.side (c i)).not_hurewicz (h.image (continuous_apply i) (p.onto c i))

theorem not_productive : ¬ProductivelyLindelof (p.Product c) := by
  let i := Classical.arbitrary I
  let t := (p.side (c i)).fst
  exact fun h ↦ t.family.not_productive t.large (h.image (continuous_apply i) (p.onto c i))

theorem not_powerfully : ¬PowerfullyLindelof (p.Product c) := by
  let i := Classical.arbitrary I
  let t := (p.side (c i)).fst
  exact fun h ↦ t.family.power_not_lindelof t.large ℕ (h.image (continuous_apply i) (p.onto c i))

theorem not_ccc :
    ¬(∀ S : Set (Set (p.Product c)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro h
  let i := Classical.arbitrary I
  have hx := ccc_of_continuous_surjective (continuous_apply i) (p.onto c i) h
  exact uncountable_isolated countable_finiteSupport (p.side (c i)).codes_large
    ((DispersionIsolated.countable_of_ccc hx).mono fun _ hp ↦ open_singleton hp)

theorem not_completelyBaire : ¬CompletelyBaire (p.Product c) := by
  classical
  intro h
  obtain ⟨z⟩ := p.nonempty c
  have (i : I) : T2Space (p.side (c i)).Space := hausdorff
  exact core_not_baire (h.baire_of_closedEmbedding
    ((isClosedEmbedding_update z (Classical.arbitrary I)).comp closedEmbedding_keep))

theorem not_gdelta : ¬GDeltaSpace (p.Product c) := by
  classical
  intro h
  obtain ⟨z⟩ := p.nonempty c
  let i := Classical.arbitrary I
  let A := (p.side (c i)).fst.family
  have hc := A.closed_retained.preimage (show Continuous
    (fun x : p.Product c ↦ x i) from continuous_apply i)
  have he := (h.out hc).preimage (show Continuous (Function.update z i)
    from continuous_const.update i continuous_id)
  apply (p.side (c i)).unbounded
  apply A.bounded_of_gdelta
  simpa only [Set.preimage_preimage, Function.comp_def, Function.update_self, preimage_id'] using he

end Pair

end TopologyByExample.MichaelScale
