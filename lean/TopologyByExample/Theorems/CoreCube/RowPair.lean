/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Restriction
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Independent actions on the two attachments

Homeomorphisms of the two attached spaces extend simultaneously over
the base and the rows by the identity. When the rows and the T₀ base
are fixed and the attachment sites distinct, this accounts for every
homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreCube.Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- Act on the two attachments independently and fix everything else. -/
def pairAction (g : (S ≃ₜ S) × (T ≃ₜ T)) : Space A S T → Space A S T
  | left s => left (g.1 s)
  | right t => right (g.2 t)
  | x => x

/-- Acting independently preserves the open traces and all tail requirements. -/
theorem continuous_pairAction (g : (S ≃ₜ S) × (T ≃ₜ T)) :
    Continuous (pairAction (A := A) g) := by
  refine continuous_def.mpr fun U hu ↦ ?_
  have h := open_iff.mp hu
  refine open_iff.mpr ⟨h.trace, h.first.preimage g.1.continuous,
    h.second.preimage g.2.continuous, ?_, h.lower, h.tails⟩
  intro x hx
  have hs := h.site (pairAction g x) hx
  cases x <;> exact hs

/-- Extend a pair of homeomorphisms by the identity on the rows and base. -/
def pairExtension (A : Design) (g : (S ≃ₜ S) × (T ≃ₜ T)) : Space A S T ≃ₜ Space A S T where
  toFun := pairAction g
  invFun := pairAction (g.1.symm, g.2.symm)
  left_inv := by
    rintro (_ | ⟨_, _⟩ | _ | _) <;> simp only [pairAction, Homeomorph.symm_apply_apply]
  right_inv := by
    rintro (_ | ⟨_, _⟩ | _ | _) <;> simp only [pairAction, Homeomorph.apply_symm_apply]
  continuous_toFun := continuous_pairAction _
  continuous_invFun := continuous_pairAction _

/-- The two extended actions determine both factors. -/
theorem injective_pairExtension (A : Design) :
    Injective (pairExtension (S := S) (T := T) A) := by
  intro f g he
  refine Prod.ext (Homeomorph.ext fun s ↦ ?_) (Homeomorph.ext fun t ↦ ?_)
  · exact left.inj (congrArg (fun e : Space A S T ≃ₜ Space A S T ↦ e (left s)) he)
  · exact right.inj (congrArg (fun e : Space A S T ≃ₜ Space A S T ↦ e (right t)) he)

/-- Composition acts coordinatewise. -/
theorem pairExtension_trans (A : Design) (f g : (S ≃ₜ S) × (T ≃ₜ T)) :
    (pairExtension A f).trans (pairExtension A g) =
      pairExtension A (f.1.trans g.1, f.2.trans g.2) := by
  ext x
  cases x <;> rfl

/-- Inversion acts coordinatewise. -/
theorem pairExtension_symm (A : Design) (f : (S ≃ₜ S) × (T ≃ₜ T)) :
    (pairExtension A f).symm = pairExtension A (f.1.symm, f.2.symm) := by
  ext x
  cases x <;> rfl

variable [T0Space A.B]

/-- Fixing the base preserves the projection of every point. -/
theorem foot_image_of_base_fixed
    (hb : ∀ e : Space A S T ≃ₜ Space A S T, ∀ b, e (base b) = base b)
    (e : Space A S T ≃ₜ Space A S T) (x : Space A S T) : foot (e x) = foot x := by
  have h := (foot_specializes x).map e.continuous
  have k := (foot_specializes (e x)).map e.symm.continuous
  rw [hb] at h
  rw [hb, e.symm_apply_apply] at k
  exact ((base_specializes.mp k).antisymm (base_specializes.mp h)).eq

/-- If the sites are distinct and the base and rows are fixed, both
attachments are invariant and the pair of restrictions recovers the map. -/
theorem surjective_pairExtension_of_fixed (hpq : A.p ≠ A.q)
    (hb : ∀ e : Space A S T ≃ₜ Space A S T, ∀ b, e (base b) = base b)
    (hr : ∀ e : Space A S T ≃ₜ Space A S T, ∀ r i, e (row r i) = row r i) :
    Surjective (pairExtension (S := S) (T := T) A) := by
  have hl (e : Space A S T ≃ₜ Space A S T) (s : S) : e (left s) ∈ range left := by
    have h := foot_image_of_base_fixed hb e (left s)
    cases he : e (left s) with
    | base b => cases e.injective (he.trans (hb e b).symm)
    | row r i => cases e.injective (he.trans (hr e r i).symm)
    | left t => exact mem_range_self t
    | right t =>
      rw [he] at h
      exact (hpq (Subtype.ext h.symm)).elim
  have ht (e : Space A S T ≃ₜ Space A S T) (t : T) : e (right t) ∈ range right := by
    have h := foot_image_of_base_fixed hb e (right t)
    cases he : e (right t) with
    | base b => cases e.injective (he.trans (hb e b).symm)
    | row r i => cases e.injective (he.trans (hr e r i).symm)
    | left s =>
      rw [he] at h
      exact (hpq (Subtype.ext h)).elim
    | right s => exact mem_range_self s
  intro e
  obtain ⟨f, hf⟩ := exists_restriction closed_left.isEmbedding hl e
  obtain ⟨g, hg⟩ := exists_restriction closed_right.isEmbedding ht e
  refine ⟨(f, g), ?_⟩
  ext x
  cases x with
  | base b => exact (hb e b).symm
  | row r i => exact (hr e r i).symm
  | left s => exact hf s
  | right t => exact hg t

/-- The original marking hypotheses suffice without rigidity of either attachment. -/
theorem surjective_pairExtension (M : Marking A S T) :
    Surjective (pairExtension (S := S) (T := T) A) :=
  surjective_pairExtension_of_fixed (fun h ↦ M.not_pq (by rw [h]))
    (base_fixed M) (row_fixed M.toChainData)

end TopologyByExample.CoreCube.Space
