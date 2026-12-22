/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTwinActions
import all TopologyByExample.Theorems.ArtinianTwinActions
import all TopologyByExample.Theorems.ArtinianBranchActions

/-!
# Applying a motion inside a single unbounded branch

With a rigid compact part and one branch, the whole homeomorphism group
acts inside the branch.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.Branches

universe u

variable {X T : Type u}

/-- Attach one branch at the point x. -/
abbrev Solo (x : X) (T : Type u) := Branches (fun _ : PUnit.{u + 1} ↦ x) T

private def remap {x : X} (g : T → T) : Solo x T → Solo x T
  | old y => old y
  | joint i => joint i
  | tip i t => tip i (g t)

variable [TopologicalSpace X] [TopologicalSpace T] {x : X}

private theorem continuous_remap {g : T → T} (hg : Continuous g) :
    Continuous (remap (x := x) g) :=
  continuous_of_parts old_closed.continuous (fun i ↦ (tip_closed i).continuous.comp hg)
    (fun _ ↦ to_mark _) (fun _ _ ↦ to_tip _ _)

private def solo_action (g : T ≃ₜ T) : Solo x T ≃ₜ Solo x T where
  toFun := remap g
  invFun := remap g.symm
  left_inv := by rintro (y | i | ⟨i, t⟩) <;> simp [remap]
  right_inv := by rintro (y | i | ⟨i, t⟩) <;> simp [remap]
  continuous_toFun := continuous_remap g.continuous
  continuous_invFun := continuous_remap g.symm.continuous

/-- The homeomorphism group is the group of the single unbounded branch. -/
theorem solo_actions [CompactSpace X] [T0Space X] [RigidSpace X] [Nonempty T]
    (ht : ¬HasClosedPoint T) (x : X) :
    ∃ F : (T ≃ₜ T) ≃* (Solo x T ≃ₜ Solo x T), (∀ g y, F g (old y) = old y) ∧
      (∀ g i, F g (joint i) = joint i) ∧ (∀ g i t, F g (tip i t) = tip i (g t)) := by
  let a : PUnit.{u + 1} → X := fun _ ↦ x
  let i := PUnit.unit.{u + 1}
  have h := compact_preserves (a := a) ht
  let G : (T ≃ₜ T) →* (Solo x T ≃ₜ Solo x T) :=
    { toFun := solo_action
      map_one' := by apply Homeomorph.ext; rintro (y | j | ⟨j, t⟩) <;> rfl
      map_mul' _ _ := by apply Homeomorph.ext; rintro (y | j | ⟨j, t⟩) <;> rfl }
  have hin : Injective G := fun f g he ↦ Homeomorph.ext fun t ↦
    (tip_closed (a := a) i).injective (DFunLike.congr_fun he (tip i t))
  have hs : Surjective G := by
    intro e
    obtain ⟨d, hd⟩ := restrict h e
    rw [RigidSpace.out d] at hd
    have hj (v : Solo x T ≃ₜ Solo x T) : v (joint i) = joint i := by
      obtain ⟨s, hs⟩ := joint_permutation h v
      exact (hs i).trans (congrArg joint (Subsingleton.elim _ _))
    choose f hf using moves_tip h e (hj e)
    choose g hg using moves_tip h e.symm (hj e.symm)
    have hc (d : Solo x T ≃ₜ Solo x T) (u : T → T)
        (he : ∀ t, d (tip i t) = tip i (u t)) : Continuous u := by
      rw [(tip_closed (a := a) i).isEmbedding.continuous_iff,
        show tip i ∘ u = d ∘ tip i from funext fun t ↦ (he t).symm]
      exact d.continuous.comp (tip_closed i).continuous
    let v : T ≃ₜ T :=
      { toFun := f
        invFun := g
        left_inv := fun t ↦ (tip_closed (a := a) i).injective
          (by rw [← hg, ← hf, e.symm_apply_apply])
        right_inv := fun t ↦ (tip_closed (a := a) i).injective
          (by rw [← hf, ← hg, e.apply_symm_apply])
        continuous_toFun := hc e f hf
        continuous_invFun := hc e.symm g hg }
    refine ⟨v, Homeomorph.ext ?_⟩
    rintro (y | ⟨⟩ | ⟨⟨⟩, t⟩)
    · exact (hd y).symm
    · exact (hj e).symm
    exact (hf t).symm
  exact ⟨MulEquiv.ofBijective G ⟨hin, hs⟩, fun _ _ ↦ rfl, fun _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩

end TopologyByExample.Branches
