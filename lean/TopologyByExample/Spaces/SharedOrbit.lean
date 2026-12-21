/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedFort
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomeomorphismGroupExamples

/-!
# Orbits in the extension by shared and private intervals

Homeomorphisms of the original space act on the indices of the private
intervals. Independent reparametrization of the interval coordinate gives
a finite set meeting every orbit whenever the original space has one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.Fortissimo

variable {A : Type*}

private theorem continuous_permute (e : Equiv.Perm A) :
    Continuous (X := Fortissimo A) (Y := Fortissimo A) e.optionCongr := by
  apply continuous_def.mpr
  intro U hu hp
  exact (hu hp).preimage e.injective

private def permute (e : Equiv.Perm A) : Fortissimo A ≃ₜ Fortissimo A where
  toEquiv := e.optionCongr
  continuous_toFun := continuous_permute e
  continuous_invFun := continuous_permute e.symm

/-- Permutations fixing the distinguished point act transitively on the original set. -/
theorem finitelyManyOrbits [Nonempty A] : FinitelyManyOrbitsSpace (Fortissimo A) := by
  classical
  obtain ⟨a⟩ := ‹Nonempty A›
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨{point, (a : Fortissimo A)}, by simp, ?_⟩
  intro y
  cases y with
  | point => exact ⟨point, by simp, Homeomorph.refl _, rfl⟩
  | coe b =>
    refine ⟨a, by simp, permute (Equiv.swap a b), ?_⟩
    exact congrArg Fortissimo.some (Equiv.swap_apply_left a b)

end TopologyByExample.Fortissimo

namespace TopologyByExample.SharedInterval

open Space

variable {K : Type} [TopologicalSpace K]

local notation "Layer" => (Space (univ : Set K))

private def act (h : K ≃ₜ K) (e : I ≃ₜ I) : Layer → Layer
  | old x => old (h x)
  | strip i t => strip (i.map fun d ↦ ⟨h d.val, trivial⟩) (e t)

private theorem continuous_act (h : K ≃ₜ K) (e : I ≃ₜ I) : Continuous (act h e) := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨hu.1.preimage h.continuous, ?_, ?_, ?_⟩
  · intro i
    exact (hu.2.1 (i.map fun d : (univ : Set K) ↦ ⟨h d.val, trivial⟩)).preimage e.continuous
  · exact fun x hx t ↦ hu.2.2.1 (h x) hx (e t)
  · exact fun d hd t ↦ hu.2.2.2 ⟨h d.val, trivial⟩ hd (e t)

private def liftAction (h : K ≃ₜ K) (e : I ≃ₜ I) : Layer ≃ₜ Layer where
  toFun := act h e
  invFun := act h.symm e.symm
  left_inv := by rintro (x | ⟨(_ | d), t⟩) <;> simp [act]
  right_inv := by rintro (x | ⟨(_ | d), t⟩) <;> simp [act]
  continuous_toFun := continuous_act _ _
  continuous_invFun := continuous_act _ _

/-- Adding a shared interval and a private interval at every point preserves
finiteness of the set of homeomorphism orbits. -/
theorem finitelyManyOrbits_univ [h : FinitelyManyOrbitsSpace K] :
    FinitelyManyOrbitsSpace Layer := by
  obtain ⟨S, hs, hm⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  obtain ⟨T, ht, hn⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    HomeoGroups.unitInterval_finitelyManyOrbits
  let p (z : K × I) : Layer := strip (some ⟨z.1, trivial⟩) z.2
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨old '' S ∪ strip none '' T ∪ p '' (S ×ˢ T),
    ((hs.image _).union (ht.image _)).union ((hs.prod ht).image p), ?_⟩
  rintro (x | ⟨(_ | d), t⟩)
  · obtain ⟨y, hy, f, hf⟩ := hm x
    exact ⟨old y, Or.inl (Or.inl (mem_image_of_mem _ hy)), liftAction f (Homeomorph.refl _),
      congrArg old hf⟩
  · obtain ⟨u, hu, e, he⟩ := hn t
    exact ⟨strip none u, Or.inl (Or.inr (mem_image_of_mem _ hu)),
      liftAction (Homeomorph.refl _) e, congrArg (strip none) he⟩
  · obtain ⟨y, hy, f, hf⟩ := hm d.val
    obtain ⟨u, hu, e, he⟩ := hn t
    refine ⟨p (y, u), Or.inr ⟨(y, u), ⟨hy, hu⟩, rfl⟩, liftAction f e, ?_⟩
    change strip (some ⟨f y, trivial⟩) (e u) = strip (some d) t
    rw [hf, he]

/-- The Fortissimo layer has two orbits, and the interval coordinates
also have finitely many orbits. -/
theorem Fort.finitelyManyOrbits : FinitelyManyOrbitsSpace Fort := by
  have := FortissimoCardinalities.alephOne_uncountable
  have : FinitelyManyOrbitsSpace (Fortissimo FortissimoCardinalities.AlephOne) :=
    Fortissimo.finitelyManyOrbits
  exact finitelyManyOrbits_univ

end TopologyByExample.SharedInterval
