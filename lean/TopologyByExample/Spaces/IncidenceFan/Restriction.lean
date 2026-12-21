/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceFan.Base

/-!
# Recognising the original points of the incidence fan

The only strict specialisations go from leaves to their original points.
Every homeomorphism therefore fixes the tip, restricts to a homeomorphism
of the original space and acts by the same permutation on leaves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.IncidenceFan

open Space

private theorem base_closed : IsClosedEmbedding base := by
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr fun _ h ↦ h.1)
    (fun _ _ h ↦ base.inj h) fun U hu ↦ isOpen_compl_iff.mp ⟨?_, by simp, by simp⟩
  rw [preimage_compl, preimage_image_eq _ (show Function.Injective base from
    fun _ _ h ↦ base.inj h)]
  exact hu.isOpen_compl

private theorem closed_pair (x : X) : IsClosed ({base x, leaf x} : Set Space) := by
  refine isOpen_compl_iff.mp ⟨?_, by simp, fun _ i ↦ ?_⟩
  · have h : base ⁻¹' ({base x, leaf x} : Set Space) = {x} := by ext; simp
    rw [preimage_compl, h]
    exact isClosed_singleton.isOpen_compl
  apply (finite_singleton (x.val.2 : G)).subset
  intro j hj
  have h : point i j = x := by simpa using hj
  exact congrArg (fun y : X ↦ y.val.2) h

private theorem strict_pair {a b : Space} (hs : a ⤳ b) (hne : a ≠ b) :
    ∃ x, a = leaf x ∧ b = base x := by
  cases a with
  | leaf x =>
    have h := hs.mem_closed (closed_pair x) (by simp)
    exact ⟨x, rfl, (mem_insert_iff.mp h).resolve_right hne.symm⟩
  | base x =>
    have h : IsClosed ({base x} : Set Space) := by
      simpa only [image_singleton] using base_closed.isClosedMap _ (isClosed_singleton (x := x))
    exact (hne.symm (hs.mem_closed h rfl)).elim
  | tip =>
    have h : IsClosed ({tip} : Set Space) :=
      isOpen_compl_iff.mp ⟨by simp [preimage], by simp, by simp⟩
    exact (hne.symm (hs.mem_closed h rfl)).elim

private theorem paired (f : Space ≃ₜ Space) (x : X) :
    ∃ y, f (leaf x) = leaf y ∧ f (base x) = base y := by
  have hs : leaf x ⤳ base x :=
    specializes_iff_forall_open.mpr fun _ hu ↦ hu.2.1 x
  exact strict_pair (hs.map f.continuous) (f.injective.ne (by simp))

/-- The tip is the only point outside all strict specialisation pairs. -/
theorem map_tip (f : Space ≃ₜ Space) : f tip = tip := by
  cases h : f tip with
  | tip => rfl
  | base x =>
    obtain ⟨y, _, hy⟩ := paired f.symm x
    rw [← h, f.symm_apply_apply] at hy
    cases hy
  | leaf x =>
    obtain ⟨y, hy, _⟩ := paired f.symm x
    rw [← h, f.symm_apply_apply] at hy
    cases hy

private def induced (f : Space ≃ₜ Space) (x : X) : X := (paired f x).choose

private theorem induced_base (f : Space ≃ₜ Space) (x : X) :
    f (base x) = base (induced f x) := (paired f x).choose_spec.2

private theorem induced_inverse (f : Space ≃ₜ Space) :
    Function.LeftInverse (induced f.symm) (induced f) := by
  intro x
  apply base.inj
  rw [← induced_base, ← induced_base, f.symm_apply_apply]

private theorem continuous_induced (f : Space ≃ₜ Space) : Continuous (induced f) := by
  apply base_closed.isEmbedding.isInducing.continuous_iff.mpr
  rw [show base ∘ induced f = f ∘ base from funext fun x ↦ (induced_base f x).symm]
  exact f.continuous.comp base_closed.continuous

/-- Restriction to the original incidence space. -/
def restrict (f : Space ≃ₜ Space) : X ≃ₜ X where
  toFun := induced f
  invFun := induced f.symm
  left_inv := induced_inverse f
  right_inv := induced_inverse f.symm
  continuous_toFun := continuous_induced f
  continuous_invFun := continuous_induced f.symm

/-- The base inclusion intertwines a homeomorphism with its restriction. -/
theorem map_base (f : Space ≃ₜ Space) (x : X) : f (base x) = base (restrict f x) :=
  induced_base f x

/-- A leaf moves with its original point. -/
theorem map_leaf (f : Space ≃ₜ Space) (x : X) : f (leaf x) = leaf (restrict f x) :=
  (paired f x).choose_spec.1

end TopologyByExample.IncidenceFan
