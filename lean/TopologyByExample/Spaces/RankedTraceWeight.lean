/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceLocal
public import TopologyByExample.Spaces.RankedTraceCharacter

/-!
# The weight with first countable traces

Countably many choices at the point suffice for each of continuum many motions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

open Cardinal Cardinals

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

omit [TopologicalSpace X] in
theorem size : #(Space r) = 𝔠 :=
  (mk_congr out).trans mk_real

theorem motions : #Motion ≤ 𝔠 := by
  let f (g : Motion) := g.val ∘ denseSeq ℝ
  have h : Injective f := by
    intro g h he
    exact Subtype.ext (Homeomorph.ext fun x ↦ congrFun
      ((denseRange_denseSeq ℝ).equalizer g.val.continuous h.val.continuous he) x)
  refine (mk_le_of_injective h).trans_eq ?_
  rw [mk_arrow, lift_id, lift_id, mk_real, mk_nat, continuum_power_aleph0]

theorem list_bound : #(List (Motion × ℕ)) ≤ 𝔠 := by
  have : Nonempty Motion := ⟨Motion.unit⟩
  rw [mk_list_eq_mk, mk_prod, lift_id, lift_id, mk_nat]
  exact Cardinal.mul_le_of_le aleph0_le_continuum motions aleph0_le_continuum

theorem weight_upper [FirstCountableTopology X] : weight (Space r) ≤ 𝔠 := by
  have hs : card (Space r) ≤ 𝔠 :=
    max_le aleph0_le_continuum size.le
  refine (weight_le_max_card_character _).trans (max_le hs ?_)
  refine (character_le_iff aleph0_le_continuum).mpr fun x ↦ ?_
  obtain ⟨T, ht, hm⟩ := bounded_patches (r := r) (out x)
  obtain ⟨U, hu⟩ := (𝓝 (out x)).exists_antitone_basis
  let B (i : ℕ × List (Motion × ℕ)) := out (r := r) ⁻¹' (interior (U i.1) \ T i.2)
  refine ⟨range B, ?_, ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨basic isOpen_interior (ht _).1, mem_interior_iff_mem_nhds.mpr (hu.mem i.1), (ht _).2⟩
  · intro W hw hx
    obtain ⟨V, hv, h, E, he, h', hs⟩ := open_iff.mp hw _ hx
    obtain ⟨L, hL⟩ := hm E he h'
    obtain ⟨n, hn⟩ := hu.mem_iff.mp (hv.mem_nhds h)
    exact ⟨B (n, L), mem_range_self _, fun y hy ↦
      hs ⟨hn (interior_subset hy.1), fun h ↦ hy.2 (hL h)⟩⟩
  rw [mk_prod, lift_id, lift_id, mk_nat]
  exact Cardinal.mul_le_of_le aleph0_le_continuum aleph0_le_continuum list_bound

end TopologyByExample.RankedTrace
