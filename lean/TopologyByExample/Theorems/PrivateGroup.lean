/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.RigidT0
import TopologyByExample.Theorems.PrivateConvergence
import Mathlib.Order.WellFounded

/-!
# Homeomorphisms of the private extension of a rigid space

A homeomorphism preserves the original points since these are precisely the
nonisolated points. Rigidity fixes each such point, and specialisation then
determines the pair of leaves above it. Thus inversion is the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

namespace PrivateExtension

variable {X : Type*} [TopologicalSpace X]

private theorem maps_base (e : PrivateExtension X ≃ₜ PrivateExtension X) (x : X) :
    base (proj (e (base x))) = e (base x) := by
  cases he : e (base x) with
  | base _ => rfl
  | leaf y i =>
    have h : IsOpen ({base x} : Set (PrivateExtension X)) := by
      rw [← e.isOpen_image, image_singleton, he]
      exact open_leaf y i
    exact absurd (h.2 x rfl true) (by simp)

private theorem restrict_inverse (e : PrivateExtension X ≃ₜ PrivateExtension X) (x : X) :
    proj (e.symm (base (proj (e (base x))))) = x := by
  rw [maps_base, e.symm_apply_apply]
  rfl

/-- Every homeomorphism of the extension fixes each point of the rigid base. -/
theorem fix_base [RigidSpace X] (e : PrivateExtension X ≃ₜ PrivateExtension X) (x : X) :
    e (base x) = base x := by
  let f : X ≃ₜ X := {
    toFun := fun y ↦ proj (e (base y))
    invFun := fun y ↦ proj (e.symm (base y))
    left_inv := restrict_inverse e
    right_inv := restrict_inverse e.symm
    continuous_toFun := continuous_proj.comp (e.continuous.comp embedding.continuous)
    continuous_invFun := continuous_proj.comp (e.symm.continuous.comp embedding.continuous) }
  exact (maps_base e x).symm.trans (congrArg base
    (show f x = x by rw [RigidSpace.out f]; rfl))

private theorem projection_specializes (e : PrivateExtension X ≃ₜ PrivateExtension X)
    (fix : ∀ x, e (base x) = base x)
    (z : PrivateExtension X) : proj (e z) ⤳ proj z := by
  have hs : z ⤳ base (proj z) :=
    specializes_iff_forall_open.mpr fun _ ho hz ↦ expand_subset ho hz
  have h := hs.map e.continuous
  rw [fix] at h
  exact h.map continuous_proj

private theorem other_leaf [T0Space X] (e : PrivateExtension X ≃ₜ PrivateExtension X)
    (fix : ∀ x, e (base x) = base x)
    (x : X) (i : Bool) (h : e (leaf x i) ≠ leaf x i) : e (leaf x i) = leaf x (!i) := by
  have he : proj (e (leaf x i)) = x := by
    have hr := projection_specializes e.symm
      (fun y ↦ e.symm_apply_eq.mpr (fix y).symm) (e (leaf x i))
    rw [e.symm_apply_apply] at hr
    exact inseparable_iff_eq.mp ((projection_specializes e fix (leaf x i)).antisymm hr)
  cases hm : e (leaf x i) with
  | base y =>
    rw [← fix y] at hm
    exact absurd (e.injective hm) (by simp)
  | leaf y j =>
    rw [hm] at he h
    change y = x at he
    subst y
    cases i <;> cases j <;> simp_all

/-- A homeomorphism fixing a T₀ base pointwise acts by independent swaps of leaf pairs. -/
theorem symm_eq_of_fix [T0Space X] (e : PrivateExtension X ≃ₜ PrivateExtension X)
    (fix : ∀ x, e (base x) = base x) : e.symm = e := by
  have back (x : X) : e.symm (base x) = base x := e.symm_apply_eq.mpr (fix x).symm
  ext z
  cases z with
  | base x => rw [fix, back]
  | leaf x i =>
    by_cases h : e (leaf x i) = leaf x i
    · exact (e.symm_apply_eq.mpr h.symm).trans h.symm
    have hn : e.symm (leaf x i) ≠ leaf x i := fun he ↦ h (e.symm_apply_eq.mp he).symm
    exact (other_leaf e.symm back x i hn).trans (other_leaf e fix x i h).symm

variable [RigidSpace X]

/-- Over a rigid base, each autohomeomorphism is its own inverse. -/
theorem symm_eq (e : PrivateExtension X ≃ₜ PrivateExtension X) : e.symm = e := by
  have : T0Space X := RigidT0.t0Space_of_rigidSpace
  exact symm_eq_of_fix e (fix_base e)

/-- The private extension of a rigid locally compact space has a topological
homeomorphism group in the compact-open topology. -/
theorem compactOpen_of_rigid [LocallyCompactSpace X] :
    CompactOpenHomeoGroup (PrivateExtension X) := by
  have : LocallyCompactSpace (PrivateExtension X) := locallyCompact_iff.mpr inferInstance
  let Y := PrivateExtension X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  constructor
  · rw [continuous_induced_rng]
    have hc : Continuous (fun p : (Y ≃ₜ Y) × (Y ≃ₜ Y) ↦
        (p.1.toContinuousMap, p.2.toContinuousMap)) :=
      (continuous_induced_dom.comp continuous_fst).prodMk
        (continuous_induced_dom.comp continuous_snd)
    exact ContinuousMap.continuous_comp'.comp hc
  exact continuous_id.congr fun e ↦ (symm_eq e).symm

end PrivateExtension

/-- The specialization order on the upper naturals has no nontrivial automorphism. -/
theorem NatUpperSpace.rigidSpace : RigidSpace NatUpperSpace := by
  have h (e : NatUpperSpace ≃ₜ NatUpperSpace) : StrictMono (fun n : ℕ ↦ (e ⟨n⟩).val) := by
    apply Monotone.strictMono_of_injective
    · intro a b hab
      have hs : (⟨b⟩ : NatUpperSpace) ⤳ ⟨a⟩ :=
        specLE_iff_specializes.mp (NatUpperSpace.specLE_iff.mpr hab)
      exact NatUpperSpace.specLE_iff.mp (specLE_iff_specializes.mpr (hs.map e.continuous))
    exact fun a b he ↦ congrArg NatUpperSpace.val (e.injective (NatUpperSpace.ext he))
  refine ⟨fun e ↦ Homeomorph.ext fun x ↦ NatUpperSpace.ext ?_⟩
  have hl : (e x).val ≤ (e.symm (e x)).val := (h e.symm).id_le (e x).val
  rw [e.symm_apply_apply] at hl
  exact hl.antisymm ((h e).id_le x.val)

/-- The private extension of the upper naturals has a compact-open topological
homeomorphism group. -/
theorem NatUpperSpace.privateCompactOpen : CompactOpenHomeoGroup (PrivateExtension NatUpperSpace) :=
  have := NatUpperSpace.rigidSpace
  PrivateExtension.compactOpen_of_rigid

end TopologyByExample
