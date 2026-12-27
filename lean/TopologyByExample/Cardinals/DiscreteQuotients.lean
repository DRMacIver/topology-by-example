/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Tactic.TypeStar

/-!
# Clopen algebras and discrete quotients

A discrete quotient contributes a power set to the clopen algebra.
In particular a space with countably many clopen sets has no infinite
discrete quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem clopen_preimage_injective {D : Type*} {f : X → D} (hf : IsLocallyConstant f)
    (hs : Surjective f) :
    Injective (fun U : Set D ↦ (⟨f ⁻¹' U, ⟨hf Uᶜ⟩, hf U⟩ : {V : Set X | IsClopen V})) :=
  fun _ _ h ↦ preimage_injective.mpr hs (congrArg Subtype.val h)

universe u

/-- Every discrete quotient contributes the full power set of the quotient to the clopen algebra. -/
theorem Cardinals.two_pow_le_clopenCount {X D : Type u} [TopologicalSpace X] {f : X → D}
    (hf : IsLocallyConstant f) (hs : Surjective f) : 2 ^ #D ≤ clopenCount X := by
  rw [← Cardinal.mk_set]
  exact (mk_le_of_injective (clopen_preimage_injective hf hs)).trans (le_max_right _ _)

namespace CountablyManyClopenSets

/-- A finite clopen algebra is countable. -/
theorem of_finite (h : Finite (Clopens X)) : CountablyManyClopenSets X := by
  let f : {U : Set X | IsClopen U} → Clopens X := fun U ↦ ⟨U.val, U.property⟩
  exact Injective.countable (f := f) fun _ _ e ↦
    Subtype.ext (congrArg (fun U : Clopens X ↦ (U : Set X)) e)

/-- A discrete quotient of a space with countably many clopen sets is finite. -/
theorem finite_of_surjective [CountablyManyClopenSets X] {D : Type*} {f : X → D}
    (hf : IsLocallyConstant f) (hs : Surjective f) : Finite D := by
  have hc : #(Set D) ≤ ℵ₀ := mk_le_aleph0_iff.mpr (clopen_preimage_injective hf hs).countable
  rw [Cardinal.mk_set] at hc
  by_contra! hi
  exact (Cardinal.cantor #D).not_ge (hc.trans (aleph0_le_mk D))

/-- Locally constant maps on a space with countably many clopen sets take finitely many values. -/
theorem finite_range [CountablyManyClopenSets X] {D : Type*} {f : X → D}
    (hf : IsLocallyConstant f) : (range f).Finite := by
  have h : IsLocallyConstant (rangeFactorization f) :=
    (IsLocallyConstant.iff_eventually_eq _).mpr fun x ↦
      (hf.eventually_eq x).mono fun _ e ↦ Subtype.ext e
  exact finite_of_surjective h rangeFactorization_surjective

/-- An infinite discrete space has uncountably many clopen subsets. -/
theorem finite_of_discrete [CountablyManyClopenSets X] [DiscreteTopology X] : Finite X :=
  finite_of_surjective (IsLocallyConstant.of_discrete id) surjective_id

end CountablyManyClopenSets

end TopologyByExample
