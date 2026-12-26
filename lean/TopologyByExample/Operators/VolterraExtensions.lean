/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalVolterra
public import TopologyByExample.Operators.SparseTwin001
import Mathlib.Tactic.TypeStar

/-!
# Volterra and almost P properties in countable powers and point extensions

The open extension only adds a point with the whole space as its sole
neighbourhood. The closed extension has an open dense singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace AlmostPSpace

private theorem mem_open_of_power (h : AlmostPSpace (ℕ → X)) {U : Set X} (ho : IsOpen U)
    {x : X} (hx : x ∈ U) (y : X) : y ∈ U := by
  have hg : IsGδ (⋂ n : ℕ, {f : ℕ → X | f n ∈ U}) :=
    IsGδ.iInter_of_isOpen fun n ↦ ho.preimage (continuous_apply n)
  obtain ⟨f, hf⟩ := h _ hg ⟨fun _ ↦ x, mem_iInter.mpr fun _ ↦ hx⟩
  let g (k i : ℕ) := if i = k then y else f i
  have ht : Tendsto g atTop (𝓝 f) := tendsto_pi_nhds.mpr fun i ↦
    tendsto_const_nhds.congr' ((eventually_ne_atTop i).mono fun k hk ↦ (ite_eq_right hk.symm).symm)
  obtain ⟨n, hn⟩ := (ht.eventually (mem_interior_iff_mem_nhds.mp hf)).exists
  have he : g n n ∈ U := mem_iInter.mp hn n
  simpa [g] using he

/-- An almost P countable power forces indiscreteness of the base. -/
theorem indiscrete_of_power (h : AlmostPSpace (ℕ → X)) : IndiscreteTopology X :=
  indiscrete_iff_forall_inseparable.mpr fun x y ↦ inseparable_iff_forall_isOpen.mpr fun _ ho ↦
    ⟨fun hx ↦ mem_open_of_power h ho hx y, fun hy ↦ mem_open_of_power h ho hy x⟩

/-- An open dense singleton witnesses the almost P property. -/
theorem of_dense_singleton {x : X} (ho : IsOpen ({x} : Set X)) (hd : Dense ({x} : Set X)) :
    AlmostPSpace X := by
  intro A ha hn
  obtain ⟨U, hu, rfl⟩ := ha.eq_iInter_nat
  obtain ⟨a, ha⟩ := hn
  have hx (n : ℕ) : x ∈ U n := by
    obtain ⟨_, hm, rfl⟩ := dense_iff_inter_open.mp hd _ (hu n) ⟨a, mem_iInter.mp ha n⟩
    exact hm
  exact ⟨x, interior_maximal (singleton_subset_iff.mpr (mem_iInter.mpr hx)) ho rfl⟩

/-- Hyperconnected spaces with an isolated point are almost P-spaces. -/
theorem of_hyperconnected [PreirreducibleSpace X] [hi : HasIsolatedPoint X] :
    AlmostPSpace X := by
  obtain ⟨x, hx⟩ := hi
  refine of_dense_singleton hx (dense_iff_inter_open.mpr fun U hu hn ↦ ?_)
  obtain ⟨y, _, hy⟩ := PreirreducibleSpace.isPreirreducible_univ U {x} hu hx
    (by simpa using hn) ⟨x, trivial, rfl⟩
  exact ⟨y, hy⟩

end AlmostPSpace

/-- A Volterra countable power has a Volterra base. -/
theorem VolterraSpace.of_power : VolterraSpace (ℕ → X) → VolterraSpace X :=
  map (continuous_apply 0) (isOpenMap_eval 0)
    (Function.Surjective.denseRange fun x ↦ ⟨fun _ ↦ x, rfl⟩)

/-- A weakly Volterra countable power has a weakly Volterra base. -/
theorem WeaklyVolterraSpace.of_power : WeaklyVolterraSpace (ℕ → X) → WeaklyVolterraSpace X :=
  map (continuous_apply 0) (isOpenMap_eval 0)

/-- Every closed extension is an almost P-space. -/
theorem ClosedExtension.almostP : AlmostPSpace (ClosedExtension X) :=
  AlmostPSpace.of_dense_singleton isOpen_singleton_point dense_singleton_point

namespace OpenExtension

/-- The open extension preserves and reflects the almost P property. -/
theorem almostP_iff : AlmostPSpace (OpenExtension X) ↔ AlmostPSpace X := by
  refine ⟨AlmostPSpace.of_isOpenEmbedding isOpenEmbedding_some, ?_⟩
  rintro h A ha ⟨z, hz⟩
  cases z with
  | coe x => exact h.interior_of_mem_image continuous_some isOpenMap_some ha hz
  | point =>
    obtain ⟨U, hu, rfl⟩ := ha.eq_iInter_nat
    have he (n : ℕ) := eq_univ_of_isOpen_of_point_mem (hu n) (mem_iInter.mp hz n)
    simp [he]

private theorem almostP_of_empty [IsEmpty X] : AlmostPSpace (OpenExtension X) := by
  refine almostP_iff.mpr fun _ _ hn ↦ ?_
  obtain ⟨x, _⟩ := hn
  exact isEmptyElim x

/-- The open extension preserves and reflects the Volterra property. -/
theorem volterra_iff : VolterraSpace (OpenExtension X) ↔ VolterraSpace X := by
  refine ⟨VolterraSpace.of_isOpenEmbedding isOpenEmbedding_some, fun h ↦ ?_⟩
  cases isEmpty_or_nonempty X with
  | inl => exact almostP_of_empty.volterra
  | inr => exact h.map continuous_some isOpenMap_some denseRange_some

/-- For the weak Volterra property the sole exception is an empty base. -/
theorem weaklyVolterra_iff : WeaklyVolterraSpace (OpenExtension X) ↔
    WeaklyVolterraSpace X ∨ IsEmpty X := by
  cases isEmpty_or_nonempty X with
  | inl he =>
    exact iff_of_true almostP_of_empty.volterra.weakly (Or.inr he)
  | inr hn =>
    exact (WeaklyVolterraSpace.dense_open_iff isOpenEmbedding_some denseRange_some).trans
      (or_iff_left (not_isEmpty_of_nonempty X)).symm

end OpenExtension

end TopologyByExample
