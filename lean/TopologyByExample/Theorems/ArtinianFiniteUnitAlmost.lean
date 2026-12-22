/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitDoor
import all TopologyByExample.Theorems.ArtinianFiniteUnitDoor
import Mathlib.Tactic.TypeStar

/-!
# Symmetries of almost discrete extremally disconnected spaces

Only clopen singletons can move. Their transpositions give a nontrivial
symmetry if there are at least four points, and in the abelian case they
give a point with trivial stabilizer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.AlmostDiscreteSpace

variable {X : Type*} [TopologicalSpace X] [AlmostDiscreteSpace X]
  [ExtremallyDisconnected X]

private theorem unique {a b : X} (ha : ¬ IsClosed ({a} : Set X))
    (hb : ¬ IsClosed ({b} : Set X)) : a = b := by
  have : DoorSpace X := DoorSpace.of_almostDiscrete
  obtain ⟨p, _, hp⟩ := exists_not_isOpen_singleton (X := X)
  have hmem (x : X) (hx : ¬ IsClosed ({x} : Set X)) : p ∈ closure ({x} : Set X) := by
    by_contra hn
    apply hx
    rw [← closure_eq_iff_isClosed]
    refine subset_antisymm (fun y hy ↦ ?_) subset_closure
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy {y} (hp _ (ne_of_mem_of_not_mem hy hn))
      (mem_singleton _)
    exact (mem_singleton_iff.mp hz) ▸ hz'
  by_contra hne
  have hd := ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
    (Set.disjoint_singleton.mpr hne) ((DoorSpace.out _).resolve_right ha)
    ((DoorSpace.out _).resolve_right hb)
  exact Set.disjoint_left.mp hd (hmem a ha) (hmem b hb)

private theorem moved (f : X ≃ₜ X) (a : X) (h : f a ≠ a) : IsClopen ({a} : Set X) := by
  obtain ⟨p, _, hp⟩ := exists_not_isOpen_singleton (X := X)
  have im := DoorSpace.same_image f a
  refine ⟨by_contra fun hn ↦ h (unique (mt im.2.mpr hn) hn), ?_⟩
  by_contra hn
  have eq : a = p := by_contra fun ha ↦ hn (hp _ ha)
  exact hn (im.1.mpr (hp _ (fun he ↦ h (he.trans eq.symm))))

omit [AlmostDiscreteSpace X] [ExtremallyDisconnected X] in
private theorem same {a b : X} (ha : IsClopen ({a} : Set X)) (hb : IsClopen ({b} : Set X)) :
    DoorSpace.SameKind a b :=
  ⟨iff_of_true ha.2 hb.2, iff_of_true ha.1 hb.1⟩

/-- Apart from the unique nonisolated point at most one singleton is not clopen. -/
theorem not_rigid (h4 : 4 ≤ Cardinal.mk X) : ¬ RigidSpace X := by
  intro hr
  have : DoorSpace X := DoorSpace.of_almostDiscrete
  have : AbelianHomeomorphismGroup X := HomeoGroups.rigid_abelianHomeomorphismGroup
  have : Finite X := DoorSpace.finite_of_abelian
  obtain ⟨p, _, hp⟩ := exists_not_isOpen_singleton (X := X)
  have h4' : 4 ≤ Nat.card X := by
    rw [← Nat.cast_card] at h4
    exact_mod_cast h4
  have hh := Set.ncard_add_ncard_compl ({p} : Set X)
  rw [Set.ncard_singleton] at hh
  obtain ⟨a, b, c, ha, hb, hc, hab, hac, hbc⟩ := (Set.two_lt_ncard_iff (Set.toFinite _)).mp
    (show 2 < ({p}ᶜ : Set X).ncard by omega)
  have pair (x y : X) (hx : x ≠ p) (hy : y ≠ p) (hxy : x ≠ y)
      (h₁ : IsClosed ({x} : Set X)) (h₂ : IsClosed ({y} : Set X)) : False := by
    obtain ⟨f, hf, _⟩ := (DoorSpace.swap_iff x y).mpr
      (same ⟨h₁, hp _ hx⟩ ⟨h₂, hp _ hy⟩)
    rw [hr.out f] at hf
    exact hxy hf
  by_cases h : IsClosed ({a} : Set X)
  · have hk : ¬ IsClosed ({b} : Set X) := pair a b ha hb hab h
    exact hbc (unique hk (pair a c ha hc hac h))
  exact pair b c hb hc hbc (by_contra fun k ↦ hab (unique h k))
    (by_contra fun k ↦ hac (unique h k))

/-- If the homeomorphisms commute, some point has trivial stabilizer. -/
theorem trivial_stabilizer [AbelianHomeomorphismGroup X] :
    ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  have : DoorSpace X := DoorSpace.of_almostDiscrete
  intro h
  obtain ⟨p, _⟩ := exists_not_isOpen_singleton (X := X)
  obtain ⟨f, _, hf⟩ := h p
  obtain ⟨a, ha⟩ := not_forall.mp (show ¬ ∀ y, f y = y from
    fun he ↦ hf (Homeomorph.ext he))
  obtain ⟨g, hg, hg'⟩ := h a
  obtain ⟨c, hc⟩ := not_forall.mp (show ¬ ∀ y, g y = y from
    fun he ↦ hg' (Homeomorph.ext he))
  have hgf : g (f a) = f a :=
    (DFunLike.congr_fun (AbelianHomeomorphismGroup.out f g) a).trans (congrArg f hg)
  exact DoorSpace.not_three (same (moved f a ha) (moved f (f a) (f.injective.ne ha)))
    (same (moved f a ha) (moved g c hc)) (Ne.symm ha)
    (fun he ↦ hc (he ▸ hg)) (fun he ↦ hc (he ▸ hgf))

end TopologyByExample.AlmostDiscreteSpace
