/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import all TopologyByExample.Theorems.PrivateGroup

/-!
# Homeomorphism orbits of a private extension

Every homeomorphism of the base lifts by carrying each leaf to the leaf
with the same label. Conversely, the base is precisely the set of
nonisolated points, so every homeomorphism of the extension restricts to
a homeomorphism of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

private def liftMap (e : X ≃ₜ X) : PrivateExtension X → PrivateExtension X
  | base x => base (e x)
  | leaf x i => leaf (e x) i

private theorem continuous_liftMap (e : X ≃ₜ X) : Continuous (liftMap e) :=
  continuous_def.mpr fun _ ho ↦
    ⟨ho.1.preimage e.continuous, fun x hx i ↦ ho.2 (e x) hx i⟩

/-- Carry a homeomorphism of the base to the extension, preserving leaf labels. -/
def liftHomeomorph (e : X ≃ₜ X) : PrivateExtension X ≃ₜ PrivateExtension X where
  toFun := liftMap e
  invFun := liftMap e.symm
  left_inv z := by cases z <;> simp [liftMap]
  right_inv z := by cases z <;> simp [liftMap]
  continuous_toFun := continuous_liftMap e
  continuous_invFun := continuous_liftMap e.symm

/-- A finite set meeting every orbit gives one upstairs after adjoining
both leaves over each representative. -/
theorem finitelyManyOrbits [FinitelyManyOrbitsSpace X] :
    FinitelyManyOrbitsSpace (PrivateExtension X) := by
  obtain ⟨S, hS, h⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨base '' S ∪ ⋃ i, (fun x ↦ leaf x i) '' S,
      (hS.image _).union (finite_iUnion fun _ ↦ hS.image _), ?_⟩
  rintro (x | ⟨x, i⟩)
  · obtain ⟨s, hs, e, rfl⟩ := h x
    exact ⟨base s, .inl (mem_image_of_mem _ hs), liftHomeomorph e, rfl⟩
  · obtain ⟨s, hs, e, rfl⟩ := h x
    exact ⟨leaf s i, .inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ hs⟩), liftHomeomorph e, rfl⟩

/-- Restrict a homeomorphism of the extension to the original space. -/
def restrictHomeomorph (e : PrivateExtension X ≃ₜ PrivateExtension X) : X ≃ₜ X where
  toFun x := proj (e (base x))
  invFun x := proj (e.symm (base x))
  left_inv := restrict_inverse e
  right_inv := restrict_inverse e.symm
  continuous_toFun := continuous_proj.comp (e.continuous.comp embedding.continuous)
  continuous_invFun := continuous_proj.comp (e.symm.continuous.comp embedding.continuous)

/-- Projecting a finite set of representatives suffices since each orbit
meeting the base is contained in it. -/
theorem finitelyManyOrbits_of_extension [FinitelyManyOrbitsSpace (PrivateExtension X)] :
    FinitelyManyOrbitsSpace X := by
  obtain ⟨S, hS, h⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace (PrivateExtension X))
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr ⟨proj '' S, hS.image _, fun x ↦ ?_⟩
  obtain ⟨s, hs, e, he⟩ := h (base x)
  refine ⟨proj s, mem_image_of_mem _ hs, restrictHomeomorph e, ?_⟩
  change proj (e (base (proj s))) = x
  rw [← e.symm_apply_eq.mpr he.symm, maps_base, e.apply_symm_apply]
  rfl

/-- Private extension preserves and reflects finiteness of the orbit space. -/
theorem finitelyManyOrbits_iff :
    FinitelyManyOrbitsSpace (PrivateExtension X) ↔ FinitelyManyOrbitsSpace X :=
  ⟨fun _ ↦ finitelyManyOrbits_of_extension, fun _ ↦ finitelyManyOrbits⟩

/-- A period on the T₀ base doubles to a period on its private extension. -/
theorem torsion [T0Space X] [TorsionHomeomorphismGroup X] :
    TorsionHomeomorphismGroup (PrivateExtension X) := by
  refine ⟨fun e ↦ ?_⟩
  let f := restrictHomeomorph e
  obtain ⟨n, hn, he⟩ := TorsionHomeomorphismGroup.out f
  have act (m : ℕ) (x : X) : e^[m] (base x) = base (f^[m] x) := by
    induction m with
    | zero => rfl
    | succ m ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
      exact (maps_base e _).symm
  have iter (m : ℕ) : ⇑(e ^ m) = e^[m] := by
    induction m with
    | zero => rfl
    | succ m ih =>
      funext z
      rw [pow_succ', Homeomorph.mul_apply, ih, Function.iterate_succ_apply']
  have hs := symm_eq_of_fix (e ^ n) (fun x ↦ by rw [iter, act, he]; rfl)
  refine ⟨n + n, by omega, ?_⟩
  funext z
  rw [Function.iterate_add_apply, ← iter]
  exact (congrArg (fun g : PrivateExtension X ≃ₜ PrivateExtension X ↦ g ((e ^ n) z))
    hs.symm).trans ((e ^ n).symm_apply_apply z)

end TopologyByExample.PrivateExtension
