/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Hyperplane
public import TopologyByExample.Theorems.Banach.Selection.Codimension
public import TopologyByExample.Theorems.Banach.Dimension
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-!
# Cases of Michael's nowhere-zero selection questions

TBE-OP-1380 implies TBE-OP-0800, which also occurs as TBE-OP-1058.
For separable Banach targets the hyperplane question has an affirmative
answer. The same holds for fields of any fixed finite codimension,
and more generally with constant codimension on countably many closed
pieces. The number of defining equations need not be minimal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace Set Module
open TopologyByExample.Banach TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

namespace TopologyByExample.OpenProblems.Solutions.MichaelSelections

/-- The general finite-codimensional question includes the hyperplane question. -/
theorem op1380_implies_op0800 (h : MichaelSelectionFiniteCodimensionNonzero) :
    MichaelSelectionCodimensionOneNonzero := by
  intro X E _ _ _ hp ht hc hi φ hφ hh
  refine h X E hp ht hc hi φ hφ fun x ↦ ?_
  obtain ⟨L, _, he⟩ := hh x
  exact ⟨1, fun _ ↦ L, by rw [he]; ext; simp⟩

variable {X E : Type} [TopologicalSpace X] [ParacompactSpace X] [T2Space X]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] {φ : X → Set E}

/-- TBE-OP-0800 and TBE-OP-1058 when the target is separable. -/
theorem op0800_separable [SeparableSpace E] (hi : IsInfiniteDimRealSpace E)
    (hφ : IsLowerSemicontinuousMulti φ)
    (hh : ∀ x, ∃ L : E →L[ℝ] ℝ, L ≠ 0 ∧ φ x = {y | L y = 0}) :
    ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ φ x ∧ f x ≠ 0 := by
  choose L hne he using hh
  have heq : φ = fun x ↦ ((L x).ker : Set E) := funext he
  rw [heq] at hφ ⊢
  exact exists_nonzero_kernel_selection (infiniteDimensional_iff_outside_finset.mpr hi)
    (lowerHemicontinuous_iff_isOpen_inter_nonempty.mpr hφ) hne

omit [CompleteSpace E] in
/-- A finite list of defining equations gives a finite-dimensional quotient. -/
theorem finite_quotient_of_equations {V : Submodule ℝ E}
    (h : ∃ (n : ℕ) (L : Fin n → (E →L[ℝ] ℝ)), (V : Set E) = {y | ∀ i, L i y = 0}) :
    IsClosed (V : Set E) ∧ FiniteDimensional ℝ (E ⧸ V) := by
  obtain ⟨n, L, he⟩ := h
  let T : E →L[ℝ] (Fin n → ℝ) := ContinuousLinearMap.pi L
  have hV : V = T.ker := by
    ext y
    change y ∈ (V : Set E) ↔ T y = 0
    rw [he, funext_iff]
    rfl
  rw [hV]
  exact ⟨T.isClosed_ker, T.toLinearMap.quotKerEquivRange.symm.finiteDimensional⟩

/-- TBE-OP-1380 for a separable target and a countable closed cover
on each member of which the quotient dimension is constant. -/
theorem op1380_closed_rank_cover [SeparableSpace E] (hi : IsInfiniteDimRealSpace E)
    (hφ : IsLowerSemicontinuousMulti φ)
    (hh : ∀ x, ∃ (n : ℕ) (L : Fin n → (E →L[ℝ] ℝ)), φ x = {y | ∀ i, L i y = 0})
    {s : ℕ → Set X} (hs : ∀ j, IsClosed (s j)) (hcover : ∀ x, ∃ j, x ∈ s j)
    {n : ℕ → ℕ}
    (hd : ∀ j x, x ∈ s j → ∀ V : Submodule ℝ E, (V : Set E) = φ x →
      finrank ℝ (E ⧸ V) = n j) :
    ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ φ x ∧ f x ≠ 0 := by
  have hsub (x : X) : ∃ V : Submodule ℝ E, (V : Set E) = φ x := by
    obtain ⟨m, L, he⟩ := hh x
    refine ⟨(ContinuousLinearMap.pi L).ker, ?_⟩
    rw [he]
    ext y
    change (ContinuousLinearMap.pi L) y = 0 ↔ _
    rw [funext_iff]
    rfl
  choose H he using hsub
  have hH : LowerHemicontinuous fun x ↦ (H x : Set E) := by
    rw [funext he]
    exact lowerHemicontinuous_iff_isOpen_inter_nonempty.mpr hφ
  have hprop (x : X) := finite_quotient_of_equations (V := H x) (by rw [he]; exact hh x)
  rw [← funext he]
  exact exists_nonzero_selection_of_closed_rank_cover
    (infiniteDimensional_iff_outside_finset.mpr hi) hH (fun x ↦ (hprop x).1)
    (fun x ↦ (hprop x).2) hs hcover (n := n) (fun j x hx ↦ hd j x hx _ (he x))

end TopologyByExample.OpenProblems.Solutions.MichaelSelections
