/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Baire
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Closed sets detecting finite-dimensional complements

For a lower hemicontinuous field of subspaces, the points where a
given subspace makes a uniformly positive angle with the field form
a closed set. A finite-dimensional complement always satisfies such
a bound at the given fiber, with a constant depending on the
point. Countably many possible complements can therefore be treated
by the Baire theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach

variable {X E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : X → Submodule ℝ E} {U : Submodule ℝ E}

/-- A bound on the component from `U` in differences of vectors in
`U` and the fiber. -/
def transverseSet (H : X → Submodule ℝ E) (U : Submodule ℝ E) (C : ℝ) : Set X :=
  {x | ∀ u ∈ U, ∀ y ∈ H x, ‖u‖ ≤ C * ‖u - y‖}

theorem disjoint_of_mem_transverseSet {x : X} {C : ℝ} (hx : x ∈ transverseSet H U C) :
    Disjoint (H x) U := by
  rw [Submodule.disjoint_def]
  intro y hy hu
  have h := hx y hu y hy
  rw [sub_self, norm_zero, mul_zero] at h
  exact norm_le_zero_iff.mp h

/-- A finite-dimensional algebraic complement to a closed subspace has
bounded projection. The bounds can be taken to be positive integers. -/
theorem exists_mem_transverseSet {x : X} (hcl : IsClosed (H x : Set E))
    (hU : FiniteDimensional ℝ U) (hc : IsCompl (H x) U) :
    ∃ n : ℕ, x ∈ transverseSet H U ((n : ℝ) + 1) := by
  let ht := (Submodule.IsCompl.isTopCompl_of_isClosed_of_finiteDimensional hc hcl).symm
  let P := U.projectionL (H x) ht
  obtain ⟨n, hn⟩ := exists_nat_gt ‖P‖
  refine ⟨n, fun u hu y hy ↦ ?_⟩
  have he : P (u - y) = u := by
    rw [map_sub, show P u = u from Submodule.projection_apply_of_mem_left _ hu,
      show P y = 0 from Submodule.projection_apply_of_mem_right _ hy, sub_zero]
  have hb := P.le_opNorm (u - y)
  rw [he] at hb
  exact hb.trans (mul_le_mul_of_nonneg_right (by linarith only [hn]) (norm_nonneg _))

/-- The complementary subspace to a finite-dimensional summand in an
infinite-dimensional space must itself be infinite-dimensional. -/
theorem infiniteDimensional_of_isCompl_finite (hi : ¬ FiniteDimensional ℝ E)
    {V : Submodule ℝ E} (hU : FiniteDimensional ℝ U) (hc : IsCompl V U) :
    ¬ FiniteDimensional ℝ V := by
  intro hV
  have h : FiniteDimensional ℝ ↥(V ⊔ U : Submodule ℝ E) := inferInstance
  rw [hc.sup_eq_top] at h
  exact hi (Submodule.topEquiv.finiteDimensional)

variable [TopologicalSpace X]

/-- A projection bound is a closed condition for lower hemicontinuous fields. -/
theorem isClosed_transverseSet (hH : LowerHemicontinuous fun x ↦ (H x : Set E))
    (U : Submodule ℝ E) (C : ℝ) : IsClosed (transverseSet H U C) := by
  let V (u : E) := {y | C * ‖u - y‖ < ‖u‖}
  have hV (u : E) : IsOpen (V u) := isOpen_lt
    (continuous_const.mul (continuous_const.sub continuous_id).norm) continuous_const
  have he : (transverseSet H U C)ᶜ =
      ⋃ u : U, {x | ((H x : Set E) ∩ V u.val).Nonempty} := by
    ext x
    simp only [transverseSet, mem_compl_iff, mem_ofPred_eq, mem_iUnion]
    push Not
    exact ⟨by rintro ⟨u, hu, y, hy, he⟩; exact ⟨⟨u, hu⟩, y, hy, he⟩,
      by rintro ⟨u, y, hy, he⟩; exact ⟨u.val, u.property, y, hy, he⟩⟩
  rw [← isOpen_compl_iff, he]
  exact isOpen_iUnion fun u ↦ lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hH _ (hV u.val)

variable [ParacompactSpace X] [T2Space X] [CompleteSpace E]

/-- It suffices to have a countable list of finite-dimensional
candidate complements, each accompanied by a closed set where
disjointness guarantees that the subspaces span the ambient space. -/
theorem exists_nonzero_selection_of_finite_complements {ι : Type*} [Countable ι]
    (hH : LowerHemicontinuous fun x ↦ (H x : Set E))
    (hcl : ∀ x, IsClosed (H x : Set E)) (hi : ¬ FiniteDimensional ℝ E)
    {s : ι → Set X} (hs : ∀ i, IsClosed (s i))
    {W : ι → Submodule ℝ E} (hW : ∀ i, FiniteDimensional ℝ (W i))
    (hfull : ∀ i x, x ∈ s i → Disjoint (H x) (W i) → IsCompl (H x) (W i))
    (hcover : ∀ x, ∃ i, x ∈ s i ∧ IsCompl (H x) (W i)) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ H x ∧ g x ≠ 0 := by
  let t (a : ι × ℕ) := s a.1 ∩ transverseSet H (W a.1) ((a.2 : ℝ) + 1)
  have ht (a : ι × ℕ) : IsClosed (t a) := (hs _).inter (isClosed_transverseSet hH _ _)
  refine exists_nonzero_selection_of_complements hH hcl (fun x ↦ ?_) ht (fun a ↦ ?_)
    (fun x ↦ ?_)
  · obtain ⟨i, _, hc⟩ := hcover x
    exact infiniteDimensional_of_isCompl_finite hi (hW i) hc
  · exact ⟨W a.1, a.2 + 1, by positivity,
      fun x ↦ hfull _ _ x.property.1 (disjoint_of_mem_transverseSet x.property.2),
      fun x ↦ x.property.2⟩
  · obtain ⟨i, hxi, hci⟩ := hcover x
    obtain ⟨n, hn⟩ := exists_mem_transverseSet (hcl x) (hW i) hci
    exact ⟨(i, n), hxi, hn⟩

end TopologyByExample.Banach
