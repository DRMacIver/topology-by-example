/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsLeadingCylinders
import all TopologyByExample.Theorems.CoverGames

/-!
# Both fan tightness tests on all dense subspaces of countable powers

In row n require agreement on nonroot marks in the first n coordinates.
The selection in the dense set still accumulates after any finite number
of rows is deleted, so it controls every finite set of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.Leading

variable {X : Type*} [TopologicalSpace X] [T1Space X] {r : X}
  {e : ℕ ≃ {x : X // x ≠ r}} {I : Type*} [Countable I] {D : Set (I → Group e)}
  {k : CoverGames.Size}

private theorem fan_from_dense [Nonempty I] (hd : Dense D)
    (hn : ¬IsOpen ({r} : Set X)) (h : FanTightness k D) :
    FanTightness k (I → Group e) := by
  constructor
  intro x A hA
  obtain ⟨b, hb⟩ := Countable.exists_injective_nat I
  obtain ⟨a, ha⟩ := hd.nonempty
  let p : D := ⟨a, ha⟩
  let L n := b ⁻¹' Iic n
  let B (n : ℕ) := {y : D | y ≠ p ∧ ∃ z ∈ A n, respects x a (L n) z y.val}
  have hc n : p ∈ closure (B n) :=
    closure_lift hd hn p (hA n) ((finite_Iic _).preimage hb.injOn)
  obtain ⟨C, hs, hk, hp⟩ := h.out p B hc
  choose g hg he using fun n (y : C n) ↦ (hs n y.property).2
  refine ⟨fun n ↦ range (g n), fun n ↦ range_subset_iff.mpr (hg n),
    fun n ↦ CoverGames.Size.allows_range (hk n) _, mem_closure_iff_nhds.mpr fun V hv ↦ ?_⟩
  obtain ⟨F, U, hF, hu, hU⟩ := cylinder_inside hv
  obtain ⟨N, hN⟩ := (hF.image b).bddAbove
  have hfin n : (C n).Finite := by
    have hn := hk n
    cases k
    · obtain ⟨y, hy⟩ := hn
      rw [hy]
      exact finite_singleton _
    exact hn
  have hm : (⋃ n < N, C n)ᶜ ∈ 𝓝 p := by
    refine ((finite_Iio N).biUnion fun n _ ↦ hfin n).isClosed.isOpen_compl.mem_nhds ?_
    intro h'
    obtain ⟨n, -, h'⟩ := mem_iUnion₂.mp h'
    exact (hs n h').1 rfl
  have hV : (Subtype.val : D → I → Group e) ⁻¹' cylinder a F U ∈ 𝓝 p :=
    continuous_subtypeVal.continuousAt.preimage_mem_nhds (cylinder_mem a hF hu)
  obtain ⟨y, ⟨hy, hn⟩, hy'⟩ := mem_closure_iff_nhds.mp hp _ (inter_mem hV hm)
  obtain ⟨n, hyC⟩ := mem_iUnion.mp hy'
  have hn' : N ≤ n := le_of_not_gt fun h ↦ hn (mem_iUnion₂.mpr ⟨n, h, hyC⟩)
  let t : C n := ⟨y, hyC⟩
  refine ⟨g n t, hU ?_, mem_iUnion.mpr ⟨n, mem_range_self t⟩⟩
  intro i hi
  by_cases ho : marked (x i) (g n t i) = r
  · rw [ho]
    exact mem_of_mem_nhds (hu i)
  have hL : i ∈ L n := (hN (mem_image_of_mem b hi)).trans hn'
  rw [← he n t i hL ho]
  exact hy i hi

private theorem fan_first {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y] :
    FanTightness k Y := by
  cases k
  · exact FanTightness.of_firstCountable
  exact FanTightness.of_strong FanTightness.of_firstCountable

omit [T1Space X] in
/-- With an isolated root, every group element is isolated. -/
theorem discrete_of_root (hn : IsOpen ({r} : Set X)) (e : ℕ ≃ {x : X // x ≠ r}) :
    DiscreteTopology (Group e) := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ isOpen_iff_mem_nhds.mpr ?_
  rintro y (hy : y = x)
  subst y
  refine mem_of_superset (basic_mem x (hn.mem_nhds rfl)) ?_
  rintro z (h | ⟨i, hi, -⟩)
  · exact h
  exact ((e i).property hi).elim

/-- Both fan tightness conditions agree on any countable power of a
leading-index group and each of its dense subspaces. -/
theorem dense_power_fan_iff (hd : Dense D) (k : CoverGames.Size) :
    FanTightness k D ↔ FanTightness k (I → Group e) := by
  refine ⟨fun h ↦ ?_, FanTightness.of_isEmbedding IsEmbedding.subtypeVal⟩
  rcases isEmpty_or_nonempty I with hi | hi
  · exact fan_first
  by_cases hn : IsOpen ({r} : Set X)
  · have := discrete_of_root hn e
    exact fan_first
  exact fan_from_dense hd hn h

end TopologyByExample.Alpha.Leading
