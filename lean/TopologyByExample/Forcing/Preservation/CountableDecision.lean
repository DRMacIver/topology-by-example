/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable decisions by a ccc poset

Let `R` be a definable property of the conditions of a ccc poset which passes to stronger
conditions. If every generic filter contains a condition with the property, then one countable set
of conditions with the property meets every generic filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- If every generic filter of a ccc poset contains a condition with the property `R`, which is
inherited by stronger conditions, then countably many conditions with this property suffice. -/
theorem HasCCC.exists_countable_deciding {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {R : ZFSet.{u} → Prop} (hc : HasCCC M.carrier P) (hd : Definable1 M.carrier R)
    (hdown : ∀ p q, P.Le q p → R p → R q) (h : ∀ G, IsGeneric P G → ∃ p ∈ G, R p) :
    ∃ D ∈ M.carrier, D ⊆ P.P ∧ IsCountableIn M.carrier D ∧
      (∀ p ∈ D, R p) ∧ ∀ G, IsGeneric P G → ∃ p ∈ D, p ∈ G := by
  have hv := sep_mem_of_definable hd P.P_mem
  obtain ⟨D, hd, hs, hh⟩ := exists_max_antichain_in_subset P hv ZFSet.sep_subset
  obtain ⟨hdv, ha⟩ := (mem_antichainsIn P).mp hd
  refine ⟨_, hdv, ha.1, hc _ hdv ha, fun _ h ↦ (ZFSet.mem_sep.mp (hs h)).2, fun G hg ↦ ?_⟩
  have he : Definable1 M.carrier fun q ↦ ∃ p ∈ D, P.Le q p := by zfdef [definable_le P]
  obtain ⟨q, hq, ⟨p, hp, hqp⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem he
    fun u hu _ ↦ by
      obtain ⟨H, hH, hu'⟩ := exists_generic M P hu
      obtain ⟨v, hv, hr⟩ := h H hH
      obtain ⟨w, hw, hwu, hwv⟩ := hH.directed hu' hv
      obtain ⟨d, hd, r, hr, hrw, hrd⟩ := hh w
        (ZFSet.mem_sep.mpr ⟨hH.subset hw, hdown _ _ hwv hr⟩)
      exact ⟨_, hr, hrw.trans hwu, _, hd, hrd⟩
  exact ⟨_, hp, hg.upward hq (ha.1 hp) hqp⟩

end TopologyByExample.Forcing
