/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceApex.Image
public import TopologyByExample.Theorems.SequenceApex.Small

/-!
# Diagonalisation against codes for maps of the graph

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Cardinal hiding univ
open Space

/-- All predictions made at graph entries land on the actual graph. -/
def Safe (d : ℕ → Ambient × Ambient) : Prop :=
  ∀ i z, Predicts d (entry i).seq (e z) → ∃ k, z = (entry k).point

/-- A code with no spurious outputs has fewer than continuum many
labels blocking all its nontrivial predictions. -/
theorem Safe.block {d : ℕ → Ambient × Ambient} (h : Safe d) :
    ∃ B : Set Label, #B < 𝔠 ∧ ∀ i k, i ≠ k →
      Predicts d (entry i).seq (e (entry k).point) → label i ∈ B ∨ label k ∈ B := by
  let r : Request := .inr (.inr d)
  by_contra hn
  have hr : Large Entry.label (options r) := by
    intro B hb
    by_contra ho
    apply hn
    refine ⟨B, hb, fun i k hne hp ↦ ?_⟩
    by_cases hi : label i ∈ B
    · exact Or.inl hi
    right
    by_contra hk
    refine ho ⟨(entry i, label k), ?_, hi, hk⟩
    exact ⟨(entry k).point, rfl, fun he ↦ hne
      (unique_label (congrArg Prod.fst he.symm)), hp⟩
  let i : Index := ⟨r, hr⟩
  obtain ⟨z, hz, hne, hp⟩ := satisfies i
  obtain ⟨k, hk⟩ := h i z hp
  have he : k = i := reserved ((congrArg Prod.fst hk.symm).trans hz)
  exact hne (he ▸ hk)

private theorem small_label_set {B : Set Label} (hb : #B < 𝔠) :
    #(insert apex (node '' (label ⁻¹' B)) : Set Space) < 𝔠 :=
  mk_insert_le.trans_lt (add_lt_of_lt aleph0_le_continuum (mk_image_le.trans
    (mk_preimage_of_injective _ _ unique_label) |>.trans_lt hb)
    (one_le_aleph0.trans_lt aleph0_lt_continuum))

/-- If the code predicts all the values of a map on a set, the image
of the moved points there is small. -/
theorem Safe.small {d : ℕ → Ambient × Ambient} (h : Safe d)
    {A : Set Space} {f : Space → Space} (hp : ∀ x ∈ A, Predicts d (seq x) (j (f x))) :
    #(f '' {x ∈ A | f x ≠ x}) < 𝔠 := by
  obtain ⟨B, hb, hs⟩ := h.block
  let E := insert apex (node '' (label ⁻¹' B))
  have he : #E < 𝔠 := small_label_set hb
  suffices sub : f '' {x ∈ A | f x ≠ x} ⊆ E ∪ f '' E from
    (mk_le_mk_of_subset sub).trans_lt ((mk_union_le _ _).trans_lt
      (add_lt_of_lt aleph0_le_continuum he (mk_image_le.trans_lt he)))
  rintro _ ⟨x, ⟨hx, hm⟩, rfl⟩
  cases x with
  | apex => exact Or.inr (mem_image_of_mem f (Or.inl rfl))
  | node i =>
    have hpi := hp _ hx
    cases hy : f (node i) with
    | apex => exact Or.inl (Or.inl rfl)
    | node k =>
      rw [hy] at hpi hm
      rcases hs i k (fun he ↦ hm (congrArg node he.symm)) hpi with hi | hk
      · exact Or.inr ⟨node i, Or.inr ⟨i, hi, rfl⟩, hy⟩
      exact Or.inl (Or.inr ⟨k, hk, rfl⟩)

/-- Every continuous self-map moves points to fewer than continuum many
distinct values. -/
theorem small {f : Space → Space} (hf : Continuous f) : Small f := by
  have := second_countable
  obtain ⟨d, hd, hp⟩ := trace.code dense (trace.continuous.comp hf)
  have h : Safe d := by
    intro i z hz
    have he : e z = j (f (node i)) := hz.unique (hp (node i)) hd
    cases hm : f (node i) with
    | apex =>
      rw [hm] at he
      exact (e_ne z he.symm).elim
    | node k =>
      rw [hm] at he
      exact ⟨k, e_open.injective he⟩
  simpa [Small] using h.small (A := univ) (f := f) (fun x _ ↦ hp x)

end TopologyByExample.SequenceApex
