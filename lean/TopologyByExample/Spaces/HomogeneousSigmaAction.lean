/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaFibres

/-!
# Homogeneity by coordinate permutations

Any permutation carrying one tuple to another preserves their common
class modulo countable differences.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type*} {b : A → X}

/-- Transport a tuple by a permutation matching two members of the Σ-product. -/
def move (u v : sigmaSet b) (σ : Equiv.Perm A) (h : ∀ i, u.val (σ i) = v.val i)
    (x : sigmaSet b) : sigmaSet b :=
  ⟨x.val ∘ σ, by
    have hx : (support b x.val).Countable := x.property
    have hu : (support b u.val).Countable := u.property
    apply modify v ((hx.union hu).preimage σ.injective)
    intro i hi
    have hnx : x.val (σ i) = b (σ i) :=
      not_not.mp fun hn ↦ hi (Or.inl hn)
    have hnu : u.val (σ i) = b (σ i) :=
      not_not.mp fun hn ↦ hi (Or.inr hn)
    exact hnx.trans (hnu.symm.trans (h i))⟩

variable [TopologicalSpace X]

theorem continuous_move (u v : sigmaSet b) (σ : Equiv.Perm A)
    (h : ∀ i, u.val (σ i) = v.val i) : Continuous (move u v σ h) :=
  (continuous_pi fun i ↦ continuous_project (σ i)).subtype_mk _

/-- The coordinate permutation acts by a homeomorphism. -/
def action (u v : sigmaSet b) (σ : Equiv.Perm A) (h : ∀ i, u.val (σ i) = v.val i) :
    sigmaSet b ≃ₜ sigmaSet b where
  toFun := move u v σ h
  invFun := move v u σ.symm fun i ↦ by rw [← h, σ.apply_symm_apply]
  left_inv x := Subtype.ext (funext fun i ↦ congrArg x.val (σ.apply_symm_apply i))
  right_inv x := Subtype.ext (funext fun i ↦ congrArg x.val (σ.symm_apply_apply i))
  continuous_toFun := continuous_move _ _ _ _
  continuous_invFun := continuous_move _ _ _ _

/-- Repetition of each base value on an uncountable fibre yields homogeneity. -/
theorem homogeneous (Y I : Type) [TopologicalSpace Y] [Uncountable I] :
    HomogeneousSpace (Space Y I) := by
  constructor
  intro u v
  obtain ⟨σ, hσ⟩ := matching u v
  exact ⟨action u v σ hσ, Subtype.ext (funext hσ)⟩

end TopologyByExample.HomogeneousSigma
