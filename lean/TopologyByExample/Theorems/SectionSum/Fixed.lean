/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SectionSum.Images
public import TopologyByExample.Theorems.UltrafilterStationary

/-!
# A complete description of continuous self-maps of a marked sum

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SectionSum

noncomputable section

variable {K : Type} [TopologicalSpace K] {p : Ultrafilter ℕ} {a : ℕ → K}

variable [T2Space K] {f : Space p a → Space p a}

/-- First the row numbers are fixed almost everywhere. Then exclude any
incorrect image inside each of the corresponding original rows. -/
theorem fixes_marks (hf : Continuous f) (hn : ∃ x y, f x ≠ f y) :
    {n | f (mark p a n) = mark p a n} ∈ p := by
  have hr := (UltrafilterMotion.map_eq_iff p _).mp (push hf hn)
  let S := {n | f (mark p a n) = mark p a n}
  let V : Set (Space p a) := row ⁻¹' S ∪ {x | x = f (mark p a (row x))}ᶜ
  have hm (n : ℕ) : mark p a n ∈ V := by
    by_cases h : n ∈ S
    · exact Or.inl h
    · exact Or.inr fun he ↦ h (Eq.symm he)
  have hv : IsOpen V := by
    refine open_iff.mpr ⟨?_, fun _ ↦ mem_of_superset univ_mem fun n _ ↦ hm n⟩
    unfold V
    rw [preimage_union, preimage_compl]
    have hc : Continuous (fun y : ℕ × K ↦ val (f (mark p a y.1))) :=
      (continuous_of_discreteTopology (f := val ∘ f ∘ mark p a)).comp continuous_fst
    exact ((isOpen_discrete S).preimage continuous_fst).union
      (isClosed_eq continuous_id hc).isOpen_compl
  refine mem_of_superset (inter_mem hr (large hf hn hv ⟨_, hm 0⟩)) fun n h ↦ ?_
  have he : row (f (mark p a n)) = n := h.1
  have hV : f (mark p a n) ∈ V := h.2
  rcases hV with hV | hV
  · exact (show n ∈ S from he ▸ (show row (f (mark p a n)) ∈ S from hV))
  · exact (hV (congrArg (fun j ↦ f (mark p a j)) he.symm)).elim

/-- On a compactly generated old sum, the sole additional constraint on a
nonconstant map is pointwise fixation of a large set of marks. -/
theorem self_iff [CompactlyGeneratedSpace (ℕ × K)] (hp : (p : Filter ℕ) ≤ cofinite)
    (f : Space p a → Space p a) :
    Continuous f ↔ (∀ x y, f x = f y) ∨
      (Continuous (val ∘ f ∘ put p a) ∧ {n | f (mark p a n) = mark p a n} ∈ p) := by
  constructor
  · intro hf
    by_cases h : ∀ x y, f x = f y
    · exact Or.inl h
    push Not at h
    exact Or.inr ⟨(continuous_iff hp _).mp (hf.comp continuous_put), fixes_marks hf h⟩
  · rintro (h | ⟨ho, hf⟩)
    · rw [show f = fun _ ↦ f (mark p a 0) from funext fun x ↦ h x _]
      exact continuous_const
    · refine of_old ho fun V hv hne ↦ ?_
      refine mem_of_superset (inter_mem ((open_iff.mp hv).2 hne) hf) fun n h ↦ ?_
      change f (mark p a n) ∈ V
      rw [show f (mark p a n) = mark p a n from h.2]
      exact h.1

end

end TopologyByExample.SectionSum
