/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Cardinals.Inequalities

/-!
# Cardinal arithmetic from diamond for stationary systems

At a successor cardinal the constant stationary system already gives
the expected power set bound on its predecessor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.DiamondCovers

open Set Cardinal Order OrdinalCombinatorics

universe u

/-- Functional guessing at κ⁺ gives GCH at κ. Code a subset on a bounded
copy of κ. Any correct guess beyond this copy determines the whole subset. -/
theorem power_of_guesses {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ)
    (h : DiamondForStationarySystemsAt (succ κ)) : 2 ^ κ = succ κ := by
  classical
  let I := (succ κ).ord.ToType
  have he : #I = succ κ := mk_ord_toType _
  have : NoMaxOrder I := Cardinal.noMaxOrder (hk.trans (lt_succ κ).le)
  obtain ⟨e⟩ : Nonempty (κ.out ↪ I) := by
    rw [← Cardinal.le_def, mk_out, he]
    exact (lt_succ κ).le
  have hn : ¬IsCofinal (range e) := by
    intro hc
    have hle : Order.cof I ≤ #κ.out := (Order.cof_le hc).trans mk_range_le
    rw [mk_out] at hle
    change Order.cof (succ κ).ord.ToType ≤ κ at hle
    rw [Ordinal.cof_toType, (isRegular_succ hk).cof_ord] at hle
    exact (lt_succ κ).not_ge hle
  obtain ⟨b, hb⟩ := not_isCofinal_iff_bddAbove.mp hn
  obtain ⟨a, ha⟩ := exists_gt b
  have : Nonempty I := ⟨b⟩
  obtain ⟨γ, hγ⟩ := h (fun _ ↦ Set.univ) ⟨fun _ ↦ IsStationary.univ, fun _ _ _ _ ↦ Iff.rfl⟩
  let code (A : Set κ.out) (i : I) := if i ∈ e '' A then a else b
  let decode (α : I) := {x | ∃ hx : e x < α, γ α ⟨e x, hx⟩ = a}
  have hd (A : Set κ.out) : ∃ α, decode α = A := by
    obtain ⟨α, ⟨-, hg⟩, hα⟩ := (hγ (code A)).isCofinal a
    refine ⟨α, Set.ext fun x ↦ ?_⟩
    have hx : e x < α := (lt_of_le_of_lt (hb (mem_range_self x)) ha).trans_le hα
    have hv := hg ⟨e x, hx⟩
    change code A (e x) = _ at hv
    constructor
    · rintro ⟨hx', hp⟩
      have heq : code A (e x) = a := hv.trans hp
      simpa [code, ha.ne] using heq
    · exact fun hm ↦ ⟨hx, hv.symm.trans (ite_eq_left (mem_image_of_mem e hm))⟩
  have hle := Cardinal.mk_le_of_surjective (f := decode) hd
  rw [mk_set, mk_out, he] at hle
  exact le_antisymm hle (succ_le_of_lt (cantor _))

/-- Diamond for stationary systems implies the generalized continuum hypothesis. -/
theorem gch (h : DiamondForStationarySystemsUniv.{u}) : Cardinals.GCH.{u} :=
  fun κ hk ↦ power_of_guesses hk (h _ (hk.trans_lt (lt_succ κ)) (isRegular_succ hk))

end TopologyByExample.DiamondCovers
