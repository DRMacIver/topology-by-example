/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPRows
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# Separation and countable intersections of tests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {I : Type} {F : Set (Set I)}

theorem test_clopen (i : I) : IsClopen {x : Row F | i ∈ x.val} := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff.mpr ?_), isOpen_iff.mpr ?_⟩
  · exact fun x hx ↦ ⟨{i}, countable_singleton _, fun y hy h ↦ hx ((hy i rfl).mp h)⟩
  exact fun x hx ↦ ⟨{i}, countable_singleton _, fun y hy ↦ (hy i rfl).mpr hx⟩

instance : T1Space (Row F) where
  t1 x := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff.mpr
    intro y hy
    have : ¬ ∀ i, i ∈ x.val ↔ i ∈ y.val := fun h ↦ hy (Row.ext (Set.ext h).symm)
    obtain ⟨i, hi⟩ := not_forall.mp this
    refine ⟨{i}, countable_singleton i, fun z hz h ↦ ?_⟩
    rw [mem_singleton_iff.mp h] at hz
    exact hi (hz i rfl)

instance : ZeroDimensionalSpace (Row F) := by
  apply zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mpr
  intro x
  refine ⟨fun V ↦ ⟨fun hv ↦ ?_, ?_⟩⟩
  · obtain ⟨K, hk, hs⟩ := basic hv
    exact ⟨box x K, ⟨box_clopen x hk, mem_box⟩, hs⟩
  rintro ⟨U, ⟨hu, hx⟩, hs⟩
  exact mem_of_superset (hu.isOpen.mem_nhds hx) hs

instance : PSpace (Row F) where
  isOpen_of_isGδ S hs := by
    obtain ⟨U, ho, rfl⟩ := hs.eq_iInter_nat
    apply isOpen_iff.mpr
    intro x hx
    choose K hk ht using fun n ↦ isOpen_iff.mp (ho n) x (mem_iInter.mp hx n)
    exact ⟨⋃ n, K n, countable_iUnion hk, fun y (h : Agree y.val x.val _) ↦
      mem_iInter.mpr fun n ↦ ht n (h.mono (subset_iUnion K n))⟩

theorem tychonoff : T35Space (Row F) := by infer_instance

end TopologyByExample.RankedP
