/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactCpImages
import TopologyByExample.Theorems.LindelofCharacterBound
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Compact images of pointwise function spaces over first-countable or separable compacta

For TBE-OP-0447 the cardinal bound on first-countable compact Hausdorff spaces suffices.
For TBE-OP-1113 a continuous function is determined by its values on a countable dense
set, so again there are too few functions for a nonmetrizable compact image under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompactCpImages

/-- TBE-OP-0447 follows from the cardinality bound for first-countable compacta. -/
theorem firstCountable_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TkachukCpVol4.FirstCountableCompactCpCompactImageMetrizable := by
  intro K Y _ _ ht hc hh _
  exact metrizable_of_ch h K Y ht hc hh
    (CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof (X := K))

/-- Restriction to a countable dense set gives a bound independent of the size of K. -/
theorem cp_card_le_of_separable (K : Type) [TopologicalSpace K] [SeparableSpace K] :
    #(CpSpace K) ≤ 𝔠 := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense K
  let r : CpSpace K → D → ℝ := fun g x => g.val x.val
  have hr : Function.Injective r := by
    intro g k he
    exact Subtype.ext (hd.denseRange_subtypeVal.equalizer g.property k.property he)
  have : Countable D := hD.to_subtype
  refine (mk_le_of_injective hr).trans ?_
  rw [mk_arrow, lift_id, lift_id, mk_real]
  exact (power_le_power_left continuum_ne_zero mk_le_aleph0).trans_eq continuum_power_aleph0

/-- TBE-OP-1113 under CH, using only separability of the compactum. -/
theorem hereditarilySeparable_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TkachukCpVol4.HereditarilySeparableCompactCpCompactImageMetrizable := by
  rintro K Y _ _ _ _ _ _ _ _ ⟨f, hf, hs⟩
  have : SeparableSpace K := CompactHausdorff.hereditarilySeparable_separable
  by_contra hm
  exact (h.trans_lt (Cardinal.cantor _)).not_ge ((large_image hf hs hm).trans
    ((mk_le_of_surjective hs).trans (cp_card_le_of_separable K)))

end TopologyByExample.OpenProblems.Resolved.CompactCpImages
