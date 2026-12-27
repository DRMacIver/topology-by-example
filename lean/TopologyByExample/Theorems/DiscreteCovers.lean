/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.DiscreteSubset
import Mathlib.Tactic.TypeStar

/-!
# Spaces covered by countably many discrete subspaces

Discreteness of the layers is relative to those subspaces. When the layers
are additionally closed, every subset of a layer is closed in the space.
Both conditions pull back along continuous injections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
/-- A space covered by countably many discrete subspaces. -/
class SigmaDiscreteSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- A cover by discrete sets. -/
  out : ∃ A : ℕ → Set X, (⋃ n, A n) = univ ∧ ∀ n, IsDiscrete (A n)

/-- A space covered by countably many closed discrete subspaces. -/
class SigmaClosedDiscreteSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- A cover by closed discrete sets. -/
  out : ∃ A : ℕ → Set X, (⋃ n, A n) = univ ∧ ∀ n, IsClosed (A n) ∧ IsDiscrete (A n)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Pull a discrete covering back along a continuous injection. -/
theorem SigmaDiscreteSpace.of_injective [SigmaDiscreteSpace Y] {f : X → Y}
    (hf : Continuous f) (hi : Function.Injective f) : SigmaDiscreteSpace X := by
  obtain ⟨A, hc, hd⟩ := SigmaDiscreteSpace.out (X := Y)
  exact ⟨fun n ↦ f ⁻¹' A n, by rw [← preimage_iUnion, hc, preimage_univ],
    fun n ↦ (hd n).preimage hf.continuousOn hi⟩

/-- Pull a closed discrete covering back along a continuous injection. -/
theorem SigmaClosedDiscreteSpace.of_injective [SigmaClosedDiscreteSpace Y] {f : X → Y}
    (hf : Continuous f) (hi : Function.Injective f) : SigmaClosedDiscreteSpace X := by
  obtain ⟨A, hc, hd⟩ := SigmaClosedDiscreteSpace.out (X := Y)
  exact ⟨fun n ↦ f ⁻¹' A n, by rw [← preimage_iUnion, hc, preimage_univ],
    fun n ↦ ⟨(hd n).1.preimage hf, (hd n).2.preimage hf.continuousOn hi⟩⟩

/-- Homeomorphism invariance of σ-discreteness. -/
theorem SigmaDiscreteSpace.invariant (e : X ≃ₜ Y) : SigmaDiscreteSpace X ↔ SigmaDiscreteSpace Y :=
  ⟨fun _ ↦ of_injective e.symm.continuous e.symm.injective,
    fun _ ↦ of_injective e.continuous e.injective⟩

/-- Homeomorphism invariance of σ-closed-discreteness. -/
theorem SigmaClosedDiscreteSpace.invariant (e : X ≃ₜ Y) :
    SigmaClosedDiscreteSpace X ↔ SigmaClosedDiscreteSpace Y :=
  ⟨fun _ ↦ of_injective e.symm.continuous e.symm.injective,
    fun _ ↦ of_injective e.continuous e.injective⟩

/-- Every countable space is σ-discrete. -/
theorem SigmaDiscreteSpace.of_countable [Countable X] : SigmaDiscreteSpace X := by
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat X
  refine ⟨fun n ↦ f ⁻¹' {n}, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨f x, rfl⟩, fun n ↦ ?_⟩
  exact (subsingleton_singleton.preimage hf).isDiscrete

/-- Countable T₁ spaces are σ-closed-discrete. -/
theorem SigmaClosedDiscreteSpace.of_countable [Countable X] [T1Space X] :
    SigmaClosedDiscreteSpace X := by
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat X
  refine ⟨fun n ↦ f ⁻¹' {n}, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨f x, rfl⟩, fun n ↦ ?_⟩
  have hs : (f ⁻¹' {n}).Subsingleton := subsingleton_singleton.preimage hf
  exact ⟨hs.isClosed, hs.isDiscrete⟩

/-- One closed discrete layer suffices in a discrete space. -/
theorem SigmaClosedDiscreteSpace.of_discrete [DiscreteTopology X] :
    SigmaClosedDiscreteSpace X :=
  ⟨fun _ ↦ univ, iUnion_const _, fun _ ↦ ⟨isClosed_univ, IsDiscrete.univ⟩⟩

/-- Dropping closedness gives a σ-discrete cover. -/
theorem SigmaClosedDiscreteSpace.sigmaDiscrete [SigmaClosedDiscreteSpace X] :
    SigmaDiscreteSpace X := by
  obtain ⟨A, hc, hd⟩ := out (X := X)
  exact ⟨A, hc, fun n ↦ (hd n).2⟩

/-- A singleton is closed in any closed discrete layer containing it. -/
theorem SigmaClosedDiscreteSpace.t1 [SigmaClosedDiscreteSpace X] : T1Space X := by
  obtain ⟨A, hc, hd⟩ := out (X := X)
  constructor
  intro x
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ n, A n)
  exact isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr hn) (hd n).2 (hd n).1

end TopologyByExample
