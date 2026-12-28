/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Projections.VariableMaps

/-!
# From variable comparisons to monomial comparisons

The labels of two variables agree precisely when their representatives
agree eventually. Since a monomial uses only finitely many variables,
the same criterion applies to monomials, including the constant term.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter

variable {α L : Type*} {D : Filter α} {s t : Finset ℕ}
  {f g : ℕ → ℕ} {u v : ℕ ↪ L}

private theorem image_subset [DecidableEq L] {a b : ℕ → L}
    (he : ∀ i ∈ s, ∀ j ∈ t, f i = g j ↔ a i = b j) :
    s.image f ⊆ t.image g ↔ s.image a ⊆ t.image b := by
  constructor
  · intro h z hz
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hz
    obtain ⟨j, hj, hji⟩ := Finset.mem_image.mp (h (Finset.mem_image_of_mem f hi))
    exact Finset.mem_image.mpr ⟨j, hj, ((he i hi j hj).mp hji.symm).symm⟩
  intro h z hz
  obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hz
  obtain ⟨j, hj, hji⟩ := Finset.mem_image.mp (h (Finset.mem_image_of_mem a hi))
  exact Finset.mem_image.mpr ⟨j, hj, ((he i hi j hj).mpr hji.symm).symm⟩

/-- Agreement of comparisons on a rectangle of positions identifies
equality of the two monomials. -/
theorem image_eq_iff [DecidableEq L] {a b : ℕ → L}
    (he : ∀ i ∈ s, ∀ j ∈ t, f i = g j ↔ a i = b j) :
    s.image f = t.image g ↔ s.image a = t.image b := by
  have h := image_subset he
  have h' := image_subset (f := g) (g := f) (s := t) (t := s) (a := b) (b := a)
    fun j hj i hi ↦ eq_comm.trans ((he i hi j hj).trans eq_comm)
  exact ⟨fun e ↦ Finset.Subset.antisymm (h.mp e.subset) (h'.mp e.symm.subset),
    fun e ↦ Finset.Subset.antisymm (h.mpr e.subset) (h'.mpr e.symm.subset)⟩

/-- Eventual comparisons of representatives determine monomial equality. -/
theorem eventually_image_eq {σ τ : α → ℕ → ℕ}
    (he : ∀ i ∈ s, ∀ j ∈ t, ∀ᶠ x in D, σ x i = τ x j ↔ u i = v j) :
    ∀ᶠ x in D, imageVar σ x s = imageVar τ x t ↔ s.map u = t.map v := by
  classical
  rw [Finset.map_eq_image, Finset.map_eq_image]
  exact (s.finite_toSet.eventually_all.mpr fun i hi ↦ t.finite_toSet.eventually_all.mpr
    (he i hi)).mono fun _ h ↦ image_eq_iff h

/-- Comparison with intermediate labels also decides monomial equality,
even if those intermediate labels have repetitions. -/
theorem decide_image {σ τ : α → ℕ → ℕ} {a b : ℕ → L}
    (he : ∀ i ∈ s, ∀ j ∈ t, ∀ᶠ x in D, σ x i = τ x j ↔ a i = b j) :
    (∀ᶠ x in D, imageVar σ x s = imageVar τ x t) ∨
      ∀ᶠ x in D, imageVar σ x s ≠ imageVar τ x t := by
  classical
  have hh := s.finite_toSet.eventually_all.mpr fun i hi ↦
    t.finite_toSet.eventually_all.mpr (he i hi)
  by_cases h : s.image a = t.image b
  · exact .inl (hh.mono fun _ hx ↦ (image_eq_iff hx).mpr h)
  exact .inr (hh.mono fun _ hx e ↦ h ((image_eq_iff hx).mp e))

end TopologyByExample.Forcing.CaptureSmall.Walsh
