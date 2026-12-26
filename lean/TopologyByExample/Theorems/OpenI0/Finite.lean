/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.OpenI0.Glue

/-!
# Finite unions and finite exceptions

For any fixed finite index type, a small enough neighbourhood will work
simultaneously for arbitrary pieces indexed by this type.


This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section


variable {E : Set ℤ} {V : Set Circle}

theorem characters_empty (hv : V ∈ 𝓝 (1 : Circle)) : Characters (∅ : Set E) V := by
  exact ⟨1, zero_le_one, fun _ _ _ ↦ ⟨Trig.atom 1, Trig.inside_atom (mem_of_mem_nhds hv),
    (Trig.mass_atom _).le, fun _ h ↦ h.elim⟩⟩

theorem characters_singleton (hv : V ∈ 𝓝 (1 : Circle)) (x : E) :
    Characters ({x} : Set E) V := by
  refine ⟨1, zero_le_one, fun z ε hε ↦ ⟨(Trig.atom 1).scale (wave z x.val),
    (Trig.inside_atom (mem_of_mem_nhds hv)).scale _, ?_, ?_⟩⟩
  · rw [Trig.mass_scale, norm_wave, Trig.mass_atom, one_mul]
  · rintro n rfl
    simpa [Trig.eval_scale] using hε.le

theorem characters_finite (hv : V ∈ 𝓝 (1 : Circle)) {S : Set E} (hs : S.Finite) :
    Characters S V := by
  induction S, hs using Set.Finite.induction_on generalizing V with
  | empty => exact characters_empty hv
  | @insert x S _ _ ih =>
    obtain ⟨W, hw, h⟩ := union_neighborhood (E := E) hv
    rw [← singleton_union]
    exact h _ _ (characters_singleton hw x) (ih hw)

theorem biUnion_neighborhood {I : Type} {s : Set I} (hs : s.Finite) (hv : V ∈ 𝓝 (1 : Circle)) :
    ∃ W ∈ 𝓝 (1 : Circle), ∀ S : I → Set E, (∀ i ∈ s, Characters (S i) W) →
      Characters (⋃ i ∈ s, S i) V := by
  induction s, hs using Set.Finite.induction_on generalizing V with
  | empty =>
    exact ⟨V, hv, fun S _ ↦ by simpa using (characters_empty (E := E) hv)⟩
  | @insert i s _ _ ih =>
    obtain ⟨W, hw, h⟩ := union_neighborhood (E := E) hv
    obtain ⟨D, hd, hd'⟩ := ih hw
    refine ⟨W ∩ D, inter_mem hw hd, fun S hs ↦ ?_⟩
    rw [biUnion_insert]
    exact h _ _ ((hs i (mem_insert _ _)).mono inter_subset_left)
      (hd' _ fun j hj ↦ (hs j (mem_insert_of_mem _ hj)).mono inter_subset_right)

theorem iUnion_neighborhood (I : Type) [Finite I] (hv : V ∈ 𝓝 (1 : Circle)) :
    ∃ W ∈ 𝓝 (1 : Circle), ∀ S : I → Set E, (∀ i, Characters (S i) W) →
      Characters (⋃ i, S i) V := by
  simpa using biUnion_neighborhood (E := E) (finite_univ (α := I)) hv

end
end TopologyByExample.OpenI0
