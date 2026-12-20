/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.TypeStar

/-!
# Amalgamating converging sets

We use the expanded formulation of the α₁ property throughout the constructions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Topology Set TopologicalSpace

namespace TopologyByExample.Pilot

/-- The α₁ condition for the cofinite filter on each converging set. -/
def AlphaOne (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (s : ℕ → Set X),
    (∀ n, (s n).Countable ∧ (s n).Infinite ∧ ∀ U ∈ 𝓝 x, (s n \ U).Finite) →
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧
      (∀ U ∈ 𝓝 x, (A \ U).Finite) ∧ ∀ n, (s n \ A).Finite

/-- First countability suffices for α₁. -/
theorem alphaOne_of_firstCountable {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] : AlphaOne X := by
  intro x s hs
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  let D := ⋃ n, s n ∩ U n
  have hd : D ⊆ ⋃ n, s n := iUnion_mono fun _ ↦ inter_subset_left
  have hfin (n : ℕ) : (s n \ D).Finite :=
    ((hs n).2.2 _ (hu.mem n)).subset fun z hz ↦
      ⟨hz.1, fun h ↦ hz.2 (mem_iUnion.mpr ⟨n, hz.1, h⟩)⟩
  refine ⟨D, hd, (countable_iUnion fun n ↦ (hs n).1).mono hd,
    ((hs 0).2.1.sdiff (hfin 0)).mono
      (fun _ hz ↦ by by_contra k; exact hz.2 ⟨hz.1, k⟩), ?_, hfin⟩
  intro V hv
  obtain ⟨N, hn⟩ := hu.mem_iff.mp hv
  refine ((finite_Iio N).biUnion (t := fun n ↦ s n \ V) fun n _ ↦
    (hs n).2.2 V hv).subset ?_
  rintro z ⟨hz, hzv⟩
  obtain ⟨n, hzn, hzu⟩ := mem_iUnion.mp hz
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge (fun h ↦ hzv (hn (hu.antitone h hzu))), hzn, hzv⟩

end TopologyByExample.Pilot
