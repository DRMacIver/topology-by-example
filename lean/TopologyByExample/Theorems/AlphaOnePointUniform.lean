/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.AlphaOnePointFilters
import Mathlib.Topology.UniformSpace.Cauchy

/-!
# The third α-property at infinity from a complete uniformity

A countably supported ultrafilter going to infinity cannot be Cauchy
when each point has a compact neighbourhood. The complements of small
balls centred on its support generate a countable filter base avoiding
every compact set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*}

/-- A non-Cauchy ultrafilter on a countable support contains a countably
generated filter eventually outside every compact set. -/
private theorem uniform_filter [UniformSpace X] {p : Ultrafilter X}
    (hn : ¬ Cauchy (p : Filter X)) {C : Set X} (hc : C.Countable) (hpc : C ∈ p) :
    ∃ f : Filter X, f.IsCountablyGenerated ∧ (p : Filter X) ≤ f ∧ f ≤ coclosedCompact X := by
  rw [cauchy_iff, and_iff_right (inferInstance : (p : Filter X).NeBot)] at hn
  push Not at hn
  obtain ⟨D, hd, hn⟩ := hn
  obtain ⟨R, hr, hsym, hsub⟩ := comp_symm_of_uniformity hd
  let G (y : X) := {x | (x, y) ∈ R}ᶜ
  have hg (y : X) : G y ∈ p := by
    apply Ultrafilter.compl_mem_iff_notMem.mpr
    intro hm
    exact hn _ hm fun q hq ↦ hsub ⟨y, hq.1, hsym hq.2⟩
  let f := generate (insert C (G '' C))
  refine ⟨f, ⟨_, (hc.image G).insert _, rfl⟩, le_generate_iff.mpr ?_,
    hasBasis_coclosedCompact.ge_iff.mpr ?_⟩
  · rintro P (rfl | ⟨y, -, rfl⟩)
    · exact hpc
    exact hg y
  intro K hk
  obtain ⟨T, ht, hfin, hcov⟩ :=
    (hk.2.totallyBounded.subset (inter_subset_right (s := C))).exists_subset hr
  have hft : (⋂ y ∈ T, G y) ∈ f := (biInter_mem hfin).mpr fun y hy ↦
    mem_generate_of_mem (mem_insert_of_mem _ ⟨y, (ht hy).1, rfl⟩)
  have hfc : C ∈ f := mem_generate_of_mem (mem_insert _ _)
  refine mem_of_superset (inter_mem hfc hft) fun x hx hxk ↦ ?_
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov ⟨hx.1, hxk⟩)
  exact mem_iInter₂.mp hx.2 y hy hxy

/-- Dieudonné completeness and weak local compactness suffice for preservation
of the third α-property under one-point compactification. -/
theorem three_onePoint_dieudonne [t : TopologicalSpace X] [DieudonneCompleteSpace X]
    [WeaklyLocallyCompactSpace X] [h : Space .three X] : Space .three (OnePoint X) := by
  obtain ⟨u, he, hu⟩ := DieudonneCompleteSpace.out (X := X)
  subst t
  apply three_onePoint_of_filter
  intro q hq C hpc hc
  apply uniform_filter _ hc hpc
  intro h
  obtain ⟨x, hx⟩ := cauchy_iff_exists_le_nhds.mp h
  obtain ⟨K, hk, hkn⟩ := exists_compact_mem_nhds x
  have hm : closure K ∈ q := hx (mem_of_superset hkn subset_closure)
  exact Ultrafilter.compl_mem_iff_notMem.mp
    (hasBasis_coclosedCompact.ge_iff.mp hq _ ⟨isClosed_closure, hk.closure⟩) hm

end TopologyByExample.Alpha
