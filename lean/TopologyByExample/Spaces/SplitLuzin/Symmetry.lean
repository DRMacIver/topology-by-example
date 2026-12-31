/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplitLuzin.Topology
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Translations and reflections of split additive subgroups

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

variable {S : Set ℝ}

theorem lift_continuous (e : S ≃ₜ S) (b : Bool ≃ Bool)
    (h : ∀ (s t : S) (u : Bool), t ∈ cone ⟨s, u⟩ → e t ∈ cone ⟨e s, b u⟩) :
    Continuous (fun x : Twin S ↦ (⟨e x.label, b x.side⟩ : Twin S)) := by
  refine continuous_def.mpr fun U ho ↦ open_iff.mpr fun x hx ↦ ?_
  obtain ⟨V, C, hv, hxv, hc, hs⟩ := open_iff.mp ho _ hx
  refine ⟨e ⁻¹' V, e ⁻¹' C, hv.preimage e.continuous, hxv, hc.preimage e.injective, ?_⟩
  rintro y (rfl | ⟨hy, hi, hn⟩)
  · exact hx
  exact hs (.inr ⟨hy, h _ _ _ hi, hn⟩)

/-- A homeomorphism of the labels which respects the directions after
permuting the sides gives a homeomorphism of the split refinement. -/
def lift (e : S ≃ₜ S) (b : Bool ≃ Bool)
    (h : ∀ (s t : S) (u : Bool), t ∈ cone ⟨s, u⟩ ↔ e t ∈ cone ⟨e s, b u⟩) :
    Twin S ≃ₜ Twin S where
  toFun x := ⟨e x.label, b x.side⟩
  invFun x := ⟨e.symm x.label, b.symm x.side⟩
  left_inv x := by simp
  right_inv x := by simp
  continuous_toFun := lift_continuous e b fun s t u ↦ (h s t u).mp
  continuous_invFun := lift_continuous e.symm b.symm fun s t u h' ↦ by
    apply (h _ _ _).mpr
    simpa using h'

variable {H : AddSubgroup ℝ}

/-- Translations preserve each side. -/
def translate (a : H) : Twin (H : Set ℝ) ≃ₜ Twin (H : Set ℝ) :=
  lift (Homeomorph.addLeft a) (Equiv.refl _) (by
    intro s t b
    cases b <;> simp [cone])

/-- Reflection interchanges the sides. -/
def reflect (H : AddSubgroup ℝ) : Twin (H : Set ℝ) ≃ₜ Twin (H : Set ℝ) :=
  lift (Homeomorph.neg H) ⟨not, not, Bool.not_not, Bool.not_not⟩ (by
    intro s t b
    cases b <;> simp [cone])

/-- All split additive subgroups are homogeneous in this refinement. -/
theorem homogeneous : HomogeneousSpace (Twin (H : Set ℝ)) := by
  constructor
  rintro ⟨x, b⟩ ⟨y, c⟩
  by_cases h : b = c
  · subst c
    refine ⟨translate ((y : H) - x), ?_⟩
    change (⟨(y : H) - x + x, b⟩ : Twin (H : Set ℝ)) = ⟨y, b⟩
    rw [sub_add_cancel]
  have h' : (!b) = c := by cases b <;> cases c <;> simp_all
  refine ⟨(reflect H).trans (translate ((y : H) + x)), ?_⟩
  change (⟨(y : H) + x + -x, !b⟩ : Twin (H : Set ℝ)) = ⟨y, c⟩
  rw [add_neg_cancel_right, h']

end TopologyByExample.SplitLuzin
