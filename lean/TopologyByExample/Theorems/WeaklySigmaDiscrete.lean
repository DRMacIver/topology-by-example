/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Tactic.TypeStar

/-!
# Weak σ-discreteness

Each finite initial segment is closed, while the individual layers
need only be discrete. This gives local closedness of every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
/-- A countable cover by discrete layers with closed finite initial segments. -/
class WeaklySigmaDiscreteSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The layers and their initial segments. -/
  out : ∃ D : ℕ → Set X, (∀ n, IsDiscrete (D n)) ∧
    (∀ n, IsClosed (⋃ i < n, D i)) ∧ (⋃ n, D n) = univ

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Finite unions of closed layers are closed. -/
theorem SigmaClosedDiscreteSpace.weaklySigmaDiscrete [SigmaClosedDiscreteSpace X] :
    WeaklySigmaDiscreteSpace X := by
  obtain ⟨D, he, hd⟩ := out (X := X)
  exact ⟨D, fun n ↦ (hd n).2, fun n ↦ (finite_Iio n).isClosed_biUnion
    (f := D) (fun i _ ↦ (hd i).1), he⟩

namespace WeaklySigmaDiscreteSpace

/-- Pull a weakly σ-discrete decomposition back along a continuous injection. -/
theorem of_injective [WeaklySigmaDiscreteSpace Y] {f : X → Y}
    (hf : Continuous f) (hi : Function.Injective f) : WeaklySigmaDiscreteSpace X := by
  obtain ⟨D, hd, hc, he⟩ := out (X := Y)
  refine ⟨fun n ↦ f ⁻¹' D n, fun n ↦ (hd n).preimage hf.continuousOn hi, fun n ↦ ?_,
    by rw [← preimage_iUnion, he, preimage_univ]⟩
  simpa only [preimage_iUnion] using (hc n).preimage hf

/-- Weak σ-discreteness is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) : WeaklySigmaDiscreteSpace X ↔ WeaklySigmaDiscreteSpace Y :=
  ⟨fun _ ↦ of_injective e.symm.continuous e.symm.injective,
    fun _ ↦ of_injective e.continuous e.injective⟩

/-- Forget the initial segment condition. -/
theorem sigmaDiscrete [WeaklySigmaDiscreteSpace X] : SigmaDiscreteSpace X := by
  obtain ⟨D, hd, -, he⟩ := out (X := X)
  exact ⟨D, he, hd⟩

/-- A point in a new layer is isolated within a closed initial segment
after removing the preceding closed initial segment. -/
theorem tD [WeaklySigmaDiscreteSpace X] : TDSpace X := by
  constructor
  intro x
  obtain ⟨D, hd, hc, he⟩ := out (X := X)
  have hw : ∃ i, x ∈ D i := mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ n, D n)
  classical
  let n := Nat.find hw
  let F := ⋃ i < n, D i
  have hx : x ∉ F := by
    intro h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    obtain ⟨hin, hix⟩ := mem_iUnion.mp hi
    exact Nat.find_min hw hin hix
  obtain ⟨U, hu, heq⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd n) x (Nat.find_spec hw)
  have hs : U \ F ∩ (F ∪ D n) = {x} := by
    rw [← heq]
    have h : U ∩ D n ⊆ Fᶜ := heq ▸ singleton_subset_iff.mpr hx
    grind
  exact ⟨U \ F, _, hu.sdiff (hc n), hc (n + 1), by rw [biUnion_lt_succ]; exact hs.symm⟩

end WeaklySigmaDiscreteSpace

end TopologyByExample
