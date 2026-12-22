/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DecoratedSuspension
public import TopologyByExample.Operators.SparseTwin001
import TopologyByExample.Theorems.FiniteCovers
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.SpecializationContractions

/-!
# A suspension homotopy equivalent to the pseudocircle

After collapsing the extra pole, collapse the open extension to its
excluded point. The remaining two base points and two poles form a
pseudocircle, so the Euler characteristic vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CircleExtension

open Pseudocircle

universe u

variable (X : Type u) [TopologicalSpace X]

private def collapse : C(TwoPoleExtension (OpenExtension X ⊕ Unit), Pseudocircle) where
  toFun
    | .pole false => a₀
    | .pole true => a₁
    | .base (.inl _) => b₀
    | .base (.inr _) => b₁
  continuous_toFun := by
    refine continuous_def.mpr fun U hu ↦ ⟨?_, ?_⟩
    · let f : OpenExtension X ⊕ Unit → Pseudocircle := Sum.elim (fun _ ↦ b₀) (fun _ ↦ b₁)
      have hf : Continuous f := continuous_sum_dom.mpr ⟨continuous_const, continuous_const⟩
      exact hu.preimage hf
    · rintro b hb (x | u)
      · cases b
        · exact (Pseudocircle.isOpen_iff.mp hu) (show a₀ ≤ b₀ by decide) hb
        · exact (Pseudocircle.isOpen_iff.mp hu) (show a₁ ≤ b₀ by decide) hb
      · cases b
        · exact (Pseudocircle.isOpen_iff.mp hu) (show a₀ ≤ b₁ by decide) hb
        · exact (Pseudocircle.isOpen_iff.mp hu) (show a₁ ≤ b₁ by decide) hb

private def includeCircle : C(Pseudocircle, TwoPoleExtension (OpenExtension X ⊕ Unit)) where
  toFun
    | a₀ => .pole false
    | a₁ => .pole true
    | b₀ => .base (.inl OpenExtension.point)
    | b₁ => .base (.inr ())
  continuous_toFun := by
    refine continuous_def.mpr fun U hu ↦ Pseudocircle.isOpen_iff.mpr fun x y hxy hx ↦ ?_
    rcases le_def.mp hxy with rfl | ⟨hl, hh⟩
    · exact hx
    cases x <;> cases y <;> simp [IsLow] at hl hh
    · exact hu.2 false hx (.inl OpenExtension.point)
    · exact hu.2 false hx (.inr ())
    · exact hu.2 true hx (.inl OpenExtension.point)
    · exact hu.2 true hx (.inr ())

private def circleEquiv :
    ContinuousMap.HomotopyEquiv (TwoPoleExtension (OpenExtension X ⊕ Unit)) Pseudocircle where
  toFun := collapse X
  invFun := includeCircle X
  left_inv := by
    symm
    apply SpecializationContractions.homotopic_of_specializes
    rintro ((x | u) | b)
    · exact (OpenExtension.specializes_point x).map
        (TwoPoleExtension.openEmbedding.continuous.comp continuous_inl)
    · exact specializes_rfl
    · cases b <;> exact specializes_rfl
  right_inv := by
    have he : (collapse X).comp (includeCircle X) = ContinuousMap.id _ := by
      ext x
      cases x <;> rfl
    rw [he]

/-- The asymmetric suspension of an open extension and one disjoint point
has Euler characteristic zero. -/
theorem euler : EulerCharacteristicZeroSpace
    (DecoratedSuspension.AsymmetricSuspension (OpenExtension X ⊕ Unit)) := by
  apply (CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    DecoratedSuspension.homotopyEquivTwoPole).mpr
  let e : ULift.{u} Pseudocircle ≃ₜ Pseudocircle := Homeomorph.ulift
  exact (CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    ((circleEquiv X).trans e.symm.toHomotopyEquiv)).mpr
    ((Homeomorph.eulerCharacteristicZeroSpace_iff e).mpr Pseudocircle.eulerZero)

end TopologyByExample.CircleExtension
