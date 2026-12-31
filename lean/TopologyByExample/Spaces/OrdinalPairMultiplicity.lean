/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPairLimits

/-!
# Only two simultaneous limits on the ordinal pair

Separate three proposed limits in the two Hausdorff source topologies.
A point can belong to at most two of the resulting patches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter TopologicalSpace Topology Function

namespace TopologyByExample.OrdinalPair

noncomputable section


open OrdinalGrid (Label label)

private theorem separate {Y : Type*} [TopologicalSpace Y] [T2Space Y] (f : Fin 3 → Y)
    (hf : Injective f) :
    ∃ V : Fin 3 → Set Y, (∀ i, V i ∈ 𝓝 (f i)) ∧ Pairwise (Disjoint on V) := by
  obtain ⟨A, B, ha, hb, hfa, hfb, hd⟩ := t2_separation (hf.ne (by decide : (0 : Fin 3) ≠ 1))
  obtain ⟨C, D, hc, he, hfc, hfd, he'⟩ := t2_separation (hf.ne (by decide : (0 : Fin 3) ≠ 2))
  obtain ⟨E, F, hg, hh, hfe, hff, hh'⟩ := t2_separation (hf.ne (by decide : (1 : Fin 3) ≠ 2))
  let V : Fin 3 → Set Y := ![A ∩ C, B ∩ E, D ∩ F]
  have h₁ : Disjoint (V 0) (V 1) := hd.mono inter_subset_left inter_subset_left
  have h₂ : Disjoint (V 0) (V 2) := he'.mono inter_subset_right inter_subset_left
  have h₃ : Disjoint (V 1) (V 2) := hh'.mono inter_subset_right inter_subset_right
  refine ⟨V, ?_, ?_⟩
  · intro i
    fin_cases i
    · exact inter_mem (ha.mem_nhds hfa) (hc.mem_nhds hfc)
    · exact inter_mem (hb.mem_nhds hfb) (hg.mem_nhds hfe)
    · exact inter_mem (he.mem_nhds hfd) (hh.mem_nhds hff)
  · intro i j hij
    fin_cases i <;> fin_cases j <;>
      first | exact (hij rfl).elim | exact h₁ | exact h₂ | exact h₃ |
        exact h₁.symm | exact h₂.symm | exact h₃.symm

/-- No infinite set converges to three distinct points. -/
theorem at_most_two (S : Set Space) (p : Fin 3 → Space) (hi : S.Infinite)
    (hp : Injective p) (hc : ∀ i, Alpha.Converges (p i) S) : False := by
  have h (i) : ∃ a, p i = base a := (cases (p i)).resolve_left
    (fun he ↦ hi (finite_at_top (he ▸ hc i)))
  choose f hf using h
  have hinj : Injective f := fun i j hij ↦
    hp ((hf i).trans ((congrArg base hij).trans (hf j).symm))
  obtain ⟨U, hu, hd⟩ := separate f hinj
  obtain ⟨V, hv, he⟩ := separate (label ∘ f) (label.injective.comp hinj)
  have hfin (i) : (S \ patch (U i) (V i)).Finite :=
    absorbs (hf i ▸ hc i) (hu i) (hv i)
  obtain ⟨x, hx, hx'⟩ := (hi.sdiff (finite_iUnion hfin)).nonempty
  have hm (i) : x ∈ patch (U i) (V i) :=
    by_contra fun h ↦ hx' (mem_iUnion.mpr ⟨i, hx, h⟩)
  obtain ⟨a, -, rfl⟩ := hm 0
  have hr (i) : a ∈ U i ∨ label a ∈ V i := base_inj.mem_set_image.mp (hm i)
  have hu' {i j} (h : i ≠ j) (hx : a ∈ U i) := disjoint_left.mp (hd h) hx
  have hv' {i j} (h : i ≠ j) (hx : label a ∈ V i) := disjoint_left.mp (he h) hx
  rcases hr 0 with ha | ha
  · have hb := (hr 1).resolve_left (hu' (by decide) ha)
    exact (hr 2).elim (hu' (by decide) ha) (hv' (by decide) hb)
  · have hb := (hr 1).resolve_right (hv' (by decide) ha)
    exact (hr 2).elim (hu' (by decide) hb) (hv' (by decide) ha)

end

end TopologyByExample.OrdinalPair
