/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleSize
public import TopologyByExample.Cardinals.StandardLimits
public import TopologyByExample.Cardinals.Operators
public import TopologyByExample.Cardinals.SparseTwin002

/-!
# Weights and hereditary cardinal invariants

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open MichaelModification Cardinal CardinalCharacteristics Cardinals Cardinals.Standard

namespace Scale

variable (s : Scale) (I : Type)

theorem weight_upper : weight (s.Power I) ≤ max boundingNumber #I := by
  have hb := aleph0_lt_aleph_one.le.trans aleph_one_le_boundingNumber
  refine Cardinals.Standard.weight_power_le (le_max_right _ _)
    (le_max_of_le_left (weight_le_of_card_character ?_ ?_))
  · exact (card_le_iff hb).mpr s.cardinal.le
  · exact (character_eq_aleph0_iff.mpr MichaelModification.first_countable).trans_le hb

variable [Nonempty I]

theorem cellularity_lower : boundingNumber ≤ cellularity (s.Power I) := by
  refine le_trans ?_ (cellularity_le_of_continuous_surjective
    (continuous_apply (Classical.arbitrary I)) (fun p ↦ ⟨fun _ ↦ p, rfl⟩))
  let f : s.family.codes → s.Space := fun x ↦ point x.val (.inr x.property)
  have hf : Function.Injective f := fun _ _ h ↦ Subtype.ext (congrArg out h)
  rw [← s.cardinal_codes]
  exact mk_le_cellularity_of_isolated hf fun x ↦ open_singleton
    (disjoint_left.mp s.family.disjoint x.property)

/-- Both global base invariants see the isolated family and all coordinates. -/
theorem weights :
    piWeight (s.Power I) = max boundingNumber #I ∧
    weight (s.Power I) = max boundingNumber #I := by
  have : T2Space s.Space := hausdorff
  have := s.nontrivial
  have he : max boundingNumber #I ≤ piWeight (s.Power I) :=
    max_le ((s.cellularity_lower I).trans
      ((cellularity_le_density _).trans (density_le_piWeight _)))
      ((coords_le_power I s.Space).2.1.trans (piCharacter_le_piWeight _))
  have hp := piWeight_le_weight (s.Power I)
  exact ⟨le_antisymm (hp.trans (s.weight_upper I)) he,
    le_antisymm (s.weight_upper I) (he.trans hp)⟩

/-- The same formula holds for the three hereditary invariants. -/
theorem hereditary :
    Cardinals.spread (s.Power I) = max boundingNumber #I ∧
    hereditaryDensity (s.Power I) = max boundingNumber #I ∧
    hereditaryLindelof (s.Power I) = max boundingNumber #I := by
  have : T2Space s.Space := hausdorff
  have := s.nontrivial
  have he : max boundingNumber #I ≤ Cardinals.spread (s.Power I) :=
    max_le ((s.cellularity_lower I).trans (cellularity_le_spread _))
      (coords_le_power I s.Space).1
  have hd := (hereditaryDensity_le_weight _).trans (s.weight_upper I)
  exact ⟨le_antisymm ((spread_le_hereditaryDensity _).trans hd) he,
    le_antisymm hd (he.trans (spread_le_hereditaryDensity _)),
    le_antisymm ((hereditaryLindelof_le_weight _).trans (s.weight_upper I))
      (he.trans (spread_le_hereditaryLindelof _))⟩

theorem small_density (hi : #I ≤ boundingNumber) :
    cellularity (s.Power I) = boundingNumber ∧ density (s.Power I) = boundingNumber := by
  have hw := (s.weights I).1.trans (max_eq_left hi)
  have hd := (density_le_piWeight _).trans_eq hw
  have hc := cellularity_le_density (s.Power I)
  exact ⟨le_antisymm (hc.trans hd) (s.cellularity_lower I),
    le_antisymm hd ((s.cellularity_lower I).trans hc)⟩

end Scale

end TopologyByExample.MichaelScale
