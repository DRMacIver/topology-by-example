/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionBasic
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# A finite cover from a fixed-point-free move

If no finite family sufficed, one could choose a sequence of marked moves
whose endpoints all avoid the previous neighbourhoods. At a cluster point
the crossing property forces a later endpoint back into a previous one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
  {e f : Y → X} {p : Y} {C : Set Y}

/-- On a countably compact set without fixed points, finitely many of the
original neighbourhoods cover all marked endpoints. -/
theorem finite_cover (m : Operator X) (he : Continuous e) (hf : Continuous f)
    (hc : IsCountablyCompact C) (hn : ∀ x ∈ C, f x ≠ e x) (p : Y) :
    ∃ V : Set Y, IsOpen V ∧ p ∉ closure V ∧
      ∀ x ∈ C, (∃ U, Mark m e f p x U) → x ∈ V := by
  classical
  let P (a : Y × Set X) := a.1 ∈ C ∧ Mark m e f p a.1 a.2
  let R (a b : Y × Set X) := f b.1 ∉ a.2
  by_contra h
  have step (S : Finset (Y × Set X)) (hs : ∀ a ∈ S, P a) :
      ∃ b, P b ∧ ∀ a ∈ S, R a b := by
    by_contra! hall
    let V := f ⁻¹' ⋃ a ∈ S, a.2
    have ho : IsOpen V :=
      (isOpen_biUnion fun a ha ↦ (hs a ha).2.isOpen).preimage hf
    have hn' : p ∉ closure V := by
      have hsub : V ⊆ f ⁻¹' ⋃ a ∈ S, closure a.2 := by
        intro x hx
        obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp hx
        exact mem_iUnion₂.mpr ⟨a, ha, subset_closure hxa⟩
      have hcl : IsClosed (f ⁻¹' ⋃ a ∈ S, closure a.2) :=
        (isClosed_biUnion_finset fun _ _ ↦ isClosed_closure).preimage hf
      intro hmem
      obtain ⟨a, ha, hpa⟩ := mem_iUnion₂.mp (closure_minimal hsub hcl hmem)
      exact (hs a ha).2.avoid_image hpa
    apply h
    refine ⟨V, ho, hn', ?_⟩
    rintro x hx ⟨U, hu⟩
    obtain ⟨a, ha, hr⟩ := hall (x, U) ⟨hx, hu⟩
    exact mem_iUnion₂.mpr ⟨a, ha, not_not.mp hr⟩
  obtain ⟨a, ha, hr⟩ := exists_seq_of_forall_finset_exists P R step
  let x (n) := (a n).1
  obtain ⟨z, hz, hcl⟩ := hc.seq_clusterPt x (Eventually.of_forall fun n ↦ (ha n).1)
  obtain ⟨V, W, hv, hw, hzv, hzw, hd⟩ := t2_separation (hn z hz)
  obtain ⟨hopen, hmem⟩ := m.tend _ _ hv hzv
  have ht : IsOpen (e ⁻¹' W ∩ f ⁻¹' m.act (f z) V) :=
    (hw.preimage he).inter (hopen.preimage hf)
  obtain ⟨i, hi, hi'⟩ := (hcl.frequently (ht.mem_nhds ⟨hzw, hmem⟩)).exists
  have hu := (ha i).2
  have hy : f z ∈ (a i).2 := (m.cross _ _ hu.isOpen hu.mem _ _ hv hzv
    ⟨_, hu.hit, hi'⟩).resolve_left fun h' ↦ disjoint_left.mp hd h' hi
  have hc' : z ∈ closure (x '' Ici (i + 1)) :=
    mapClusterPt_atTop_iff_forall_mem_closure.mp hcl _
  obtain ⟨_, hfw, j, hj, rfl⟩ := mem_closure_iff.mp hc' _
    (hu.isOpen.preimage hf) hy
  exact hr i j hj hfw

end TopologyByExample.MonotoneContraction
