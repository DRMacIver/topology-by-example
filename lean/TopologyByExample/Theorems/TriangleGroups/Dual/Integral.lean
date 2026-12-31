/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.OrientationClass
import Mathlib.LinearAlgebra.Isomorphisms

/-!
# Integral homology of aspherical quotients of triangle products

The third group vanishes and the second has no torsion for a
perfect acting group. The fourth group is infinite cyclic with
no assumption of perfectness, and higher groups vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Diagram

open Product

variable {t u : Signature} {G : Type} [Group G] (R : Diagram t u G)
  [Infinite t.W] [Infinite u.W] {X : Type} [TopologicalSpace X]
  [PathConnectedSpace X] [AsphericalSpace X] (x : X) (iso : G ≃* FundamentalGroup X x)

include R x iso

theorem high (n : ℕ) (hn : 4 < n) : Subsingleton (SingularHomology ℤ X n) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
  obtain ⟨q, hq, -⟩ := R.presentation x iso (k + 4)
  have : Subsingleton (Ch (Cells t u (k + 4 + 1))) := inferInstanceAs (Subsingleton (Ch Empty))
  exact hq.subsingleton

theorem fourth (fin : R.Cocompact) :
    Nonempty (SingularHomology ℤ X 4 ≃ₗ[ℤ] ℤ) := by
  obtain ⟨q, hs, hk⟩ := R.presentation x iso 3
  have ker (z) : q z = 0 ↔ R.degree z = 0 := by
    rw [hk, degree_zero]
    constructor
    · rintro ⟨w, hw⟩
      exact hw.trans (map_zero _)
    · intro h
      exact ⟨0, h.trans (map_zero _).symm⟩
  have le : LinearMap.ker q ≤ LinearMap.ker R.degree := fun z hz ↦ (ker z).mp hz
  let f := q.liftOfSurjective hs ⟨R.degree, le⟩
  have he (z) : f (q z) = R.degree z := LinearMap.equivOfSurjective_apply hs le
  refine ⟨LinearEquiv.ofBijective f ⟨?_, ?_⟩⟩
  · apply (injective_iff_map_eq_zero _).mpr
    intro a ha
    obtain ⟨z, rfl⟩ := hs a
    rw [he] at ha
    exact (ker z).mpr ha
  · intro a
    obtain ⟨z, hz⟩ := R.degree_surjective fin a
    exact ⟨q z, (he z).trans hz⟩

variable [Group.IsPerfect G] (ht : ∀ i, orderOf (t.rot i) = t.n i)
  (hu : ∀ j, orderOf (u.rot j) = u.n j) (fin : R.Cocompact)

include ht hu fin

theorem third : Subsingleton (SingularHomology ℤ X 3) := by
  obtain ⟨q, hs, hk⟩ := R.presentation x iso 2
  have zero (a) : a = (0 : SingularHomology ℤ X 3) := by
    obtain ⟨z, rfl⟩ := hs a
    exact (hk z).mpr (R.fill_integral ht hu fin z.val ((R.cycle_iff _ _).mp z.property))
  exact ⟨fun a b ↦ (zero a).trans (zero b).symm⟩

theorem second (a : SingularHomology ℤ X 2) (m : ℕ) (hm : m ≠ 0) (ha : m • a = 0) :
    a = 0 := by
  obtain ⟨q, hs, hk⟩ := R.presentation x iso 1
  obtain ⟨z, rfl⟩ := hs a
  have h : q ((m : ℤ) • z) = 0 := by rw [natCast_zsmul, map_nsmul, ha]
  obtain ⟨y, hy⟩ := (hk _).mp h
  exact (hk z).mpr (R.cancel_multiple ht hu fin m hm z.val y hy)

end TopologyByExample.TriangleGroups.Dual.Diagram
