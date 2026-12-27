/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemBounds
public import TopologyByExample.Spaces.LadderSystemScreens

/-!
# Bounded families of tips and pseudonormality

All sufficiently late rungs of a ladder above a given bound lie
above the bound. Within the initial part the chosen disjoint tails
already separate any partition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Ladders

open Set Cardinal Order

variable {Γ T : Type} [LinearOrder Γ] {S : Set Γ} {L : Ladders S} {tag : ℕ → T}

theorem SeparatesInitial.screens (h : L.SeparatesInitial tag) {B : Set S}
    {b : Γ} (hb : ∀ i ∈ B, i.val ≤ b) : (L.system tag).Screens B := by
  obtain ⟨f, hf⟩ := h b
  have aux (i : S) : ∃ k, b < i.val → ∀ n ≥ k, b < (L i).rung n := by
    by_cases hi : b < i.val
    · obtain ⟨k, hk⟩ := (L i).cofinal b hi
      exact ⟨k, fun _ _ hn ↦ hk.trans_le ((L i).strict.monotone hn)⟩
    exact ⟨0, fun he ↦ (hi he).elim⟩
  choose k hk using aux
  let g (i : S) := max (f i) (k i)
  have hg : (L.system tag).Cuts {i | i.val ≤ b} g := hf.increase fun _ ↦ le_max_left _ _
  refine ⟨g, fun i hi j hj ↦ ?_⟩
  have hne : i ≠ j := fun he ↦ hj (he ▸ hi)
  rcases le_or_gt j.val b with hl | hl
  · exact hg.disjoint (hb _ hi) hl hne
  apply disjoint_left.mpr
  rintro (a | u) hp hq
  · exact hne ((Data.tip_mem_basic.mp hp).symm.trans (Data.tip_mem_basic.mp hq))
  obtain ⟨n, _, rfl⟩ := Data.node_mem_basic.mp hp
  obtain ⟨m, hm, he⟩ := Data.node_mem_basic.mp hq
  have heq : (L j).rung m = (L i).rung n := congrArg Prod.fst he
  have hu := hk j hl m ((le_max_right _ _).trans hm)
  exact (hu.trans (heq.trans_lt ((L i).below n))).not_ge (hb i hi)

theorem SeparatesInitial.screens_small (h : L.SeparatesInitial tag) {B : Set S}
    (hb : #B < Order.cof Γ) : (L.system tag).Screens B := by
  have hB : #(Subtype.val '' B) < Order.cof Γ := mk_image_le.trans_lt hb
  obtain ⟨b, hbound⟩ := bounded hB
  exact h.screens (b := b) fun i hi ↦ (hbound _ ⟨i, hi, rfl⟩).le

theorem SeparatesInitial.pseudonormal (h : L.SeparatesInitial tag)
    (hc : ℵ₀ < Order.cof Γ) : PseudonormalSpace (L.system tag).Space :=
  (L.system tag).pseudonormal_iff.mpr fun _ hb ↦
    h.screens_small ((le_aleph0_iff_set_countable.mpr hb).trans_lt hc)

end TopologyByExample.LadderSystems.Ladders
