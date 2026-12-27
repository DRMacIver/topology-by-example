/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Coordinate
public import TopologyByExample.Theorems.CellLike.Split

/-!
# The generators in a family of coordinates

Pull a family of classes back from each individual cocycle space. Taking
one coordinate out of the array realizes this family as a reindexing of
the joint family on the two projected factors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {K : Type} {I : K → Type*} {g : K → ℕ}

namespace EM

/-- All the coordinate families, pulled back to the whole cocycle space. -/
def parts (g : K → ℕ) (U : ∀ k, Family (Space (g k)) (I k)) : Family (EM g) (Σ k, I k) where
  deg z := (U z.1).deg z.2
  val z := act (proj g z.1) ((U z.1).val z.2)
  pure z := pure_act _ ((U z.1).pure z.2)

variable (U : ∀ k, Family (Space (g k)) (I k))

theorem parts_deg (z : Σ k, I k) : (parts g U).deg z = (U z.1).deg z.2 := rfl

theorem parts_val (z : Σ k, I k) :
    (parts g U).val z = act (proj g z.1) ((U z.1).val z.2) := rfl

/-- Separate the indices of one coordinate from the rest. -/
def cut (I : K → Type*) (k : K) : ((Σ j : {j // j ≠ k}, I j.val) ⊕ I k) ≃ Σ j, I j := by
  classical
  refine {
    toFun := Sum.elim (fun z ↦ ⟨z.1.val, z.2⟩) (fun i ↦ ⟨k, i⟩)
    invFun := fun z ↦ if h : z.1 = k then .inr (h ▸ z.2) else .inl ⟨⟨_, h⟩, z.2⟩
    left_inv := ?_
    right_inv := ?_
  }
  · rintro (⟨⟨j, hj⟩, i⟩ | i)
    · simp [hj]
    · simp
  · rintro ⟨j, i⟩
    by_cases h : j = k
    · subst j
      simp
    · simp [h]

/-- The combined family on a subcollection of the coordinates. -/
abbrev restricted (p : K → Prop) :=
  parts (I := fun k : Subtype p ↦ I k.val) (g ∘ (Subtype.val : Subtype p → K))
    (fun k : Subtype p ↦ U k.val)

theorem restr_val (p : K → Prop) (z : Σ k : Subtype p, I k.val) :
    (parts g U).val ⟨z.1.val, z.2⟩ =
      act (restrict g (Subtype.val : Subtype p → K)) ((restricted U p).val z) := by
  unfold restricted
  rw [parts_val, parts_val, ← act_comp, restrict_proj]

theorem split_basis (k : K) (h₁ : (restricted U fun j ↦ j ≠ k).simple.Basis)
    (h₂ : (U k).simple.Basis) (hf : (U k).LocallyFinite) : (parts g U).simple.Basis := by
  have h := (split g k).simple_basis h₁ h₂ hf
  refine (parts g U).simple_basis_equiv _ (cut I k) ?_ ?_ h
  · rintro (_ | _) <;> rfl
  · rintro (z | i)
    · dsimp only [cut, Equiv.coe_fn_mk, Sum.elim_inl, Family.joint, Family.pull]
      rw [parts_val, parts_val, ← act_comp, restrict_proj]
    · rfl

end EM

end TopologyByExample.CellLike
