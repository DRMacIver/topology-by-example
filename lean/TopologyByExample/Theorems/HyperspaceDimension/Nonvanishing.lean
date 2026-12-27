/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.Tietze
import Mathlib.Tactic.TypeStar

/-!
# Extension into the punctured plane

Use the relative form in which the boundary data are restrictions of
globally defined complex functions. Tietze extension allows us to
work with solutions on closed subsets of an ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

/-- Every continuous complex function can be made nonvanishing while
preserving prescribed values on a closed set where it does not vanish. -/
def AvoidsZero (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (A : Set X) (g : C(X, ℂ)), IsClosed A → (∀ x ∈ A, g x ≠ 0) →
    ∃ h : C(X, ℂ), (∀ x, h x ≠ 0) ∧ EqOn h g A

variable {X : Type*} [TopologicalSpace X] {K A : Set X}

theorem avoidsZero_subsingleton [Subsingleton X] : AvoidsZero X := by
  intro B g _ hg
  rcases B.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨1, fun _ ↦ one_ne_zero, eqOn_empty _ _⟩
  · exact ⟨g, fun y ↦ hg y (Subsingleton.elim x y ▸ hx), fun _ _ ↦ rfl⟩

/-- Given a solution on a closed set, extend to an ambient function
which is still nonzero there and preserves all prescribed values. -/
theorem AvoidsZero.near [NormalSpace X] (h : AvoidsZero K)
    (hk : IsClosed K) (g : C(X, ℂ)) (ha : IsClosed A)
    (hg : ∀ x ∈ A, g x ≠ 0) :
    ∃ u : C(X, ℂ), (∀ x ∈ K, u x ≠ 0) ∧ EqOn u g A := by
  classical
  obtain ⟨v, hv, he⟩ := h (Subtype.val ⁻¹' A) (g.restrict K)
    (ha.preimage continuous_subtypeVal) (fun x hx ↦ hg _ hx)
  obtain ⟨u, hu⟩ := v.exists_restrict_eq hk
  have hu' (x : X) (hx : x ∈ K) : u x = v ⟨x, hx⟩ :=
    DFunLike.congr_fun hu ⟨x, hx⟩
  let f := A.piecewise g u
  have hf : EqOn f u K := by
    intro x hx
    by_cases hxa : x ∈ A
    · exact (A.piecewise_eq_of_mem g u hxa).trans
        ((show v ⟨x, hx⟩ = g x from he hxa).symm.trans (hu' x hx).symm)
    · exact A.piecewise_eq_of_notMem g u hxa
  have hf' : EqOn f g A := fun _ hx ↦ A.piecewise_eq_of_mem g u hx
  have hc := (u.continuous.continuousOn.congr hf).union_of_isClosed
    (g.continuous.continuousOn.congr hf') hk ha
  let w : C(↥(K ∪ A), ℂ) := ⟨_, continuousOn_iff_continuous_domRestrict.mp hc⟩
  obtain ⟨z, hz⟩ := w.exists_restrict_eq (hk.union ha)
  have he' : EqOn z f (K ∪ A) := fun x hx ↦ DFunLike.congr_fun hz ⟨x, hx⟩
  refine ⟨z, fun x hx ↦ ?_, fun x hx ↦ (he' (.inr hx)).trans (hf' hx)⟩
  rw [he' (.inl hx), hf hx, hu' x hx]
  exact hv _

end TopologyByExample.HyperspaceDimension
