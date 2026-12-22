/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CpInterpolation
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.TinyBundle001

/-!
# The countable chain condition for pointwise function spaces

Every product of separable spaces satisfies the countable chain condition.
Finite interpolation lets us apply this to the pointwise function space as a
dense subspace of the product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The countable chain condition is inherited by spaces with a dense continuous
image of a space satisfying the condition. -/
theorem ccc_of_continuous_denseRange {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hd : DenseRange f)
    (h : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set Y), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S hS hp
  refine (countable_setOf_preimage_nonempty_of_ccc hf h (fun s hs ↦ (hS s hs).1) hp).mono ?_
  intro U hu
  obtain ⟨x, hx⟩ := hd.exists_mem_open (hS U hu).1 (hS U hu).2
  exact ⟨hu, x, hx⟩

/-- Every product of separable spaces satisfies the countable chain condition,
without a restriction on the size of the index set. -/
theorem ccc_pi_of_separable {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    [∀ i, SeparableSpace (Y i)] :
    ∀ S : Set (Set (∀ i, Y i)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  classical
  cases isEmpty_or_nonempty (∀ i, Y i) with
  | inl h => exact countableChainCondition_of_separableSpace
  | inr h =>
    let (i : ι) : Nonempty (Y i) := ⟨h.some i⟩
    let d (i : ι) := denseSeq (Y i)
    have hc : Continuous (Pi.map d) := continuous_pi fun i ↦
      (continuous_of_discreteTopology (f := d i)).comp (continuous_apply i)
    exact ccc_of_continuous_denseRange hc (DenseRange.piMap fun i ↦ denseRange_denseSeq (Y i))
      DiscreteNaturalsPower.countableChainCondition

namespace PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Finite interpolation implies density among all functions in the topology
of pointwise convergence. -/
theorem denseRange_toFun [CompletelyRegularSpace X] [T1Space X] [PathPreconnectedSpace Y] :
    DenseRange (toFun (X := X) (Y := Y)) := by
  intro f
  cases isEmpty_or_nonempty Y with
  | inl h =>
    have : IsEmpty X := ⟨fun x ↦ isEmptyElim (f x)⟩
    exact subset_closure ⟨⟨⟨f, continuous_of_discreteTopology⟩⟩, rfl⟩
  | inr h =>
    have : PathConnectedSpace Y := ⟨h, PathPreconnectedSpace.joined⟩
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨s, A, ha, hs⟩ := isOpen_pi_iff.mp ho f hu
    obtain ⟨g, hg⟩ := exists_interpolant s.finite_toSet f
    exact ⟨g.toFun, hs fun i hi ↦ (hg i hi).symm ▸ (ha i hi).2, mem_range_self g⟩

/-- For a Tychonoff domain and a separable path connected target the pointwise
function space satisfies the countable chain condition. -/
theorem countableChainCondition (hx : CompletelyRegularSpace X) (ht : T1Space X)
    (hy : SeparableSpace Y) (hp : PathPreconnectedSpace Y) :
    ∀ S : Set (Set (PointwiseFunctionSpace X Y)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  ccc_of_isDenseInducing ⟨isEmbedding_toFun.isInducing, denseRange_toFun⟩
    (ccc_pi_of_separable (Y := fun _ : X ↦ Y))

end PointwiseFunctionSpace

end TopologyByExample
