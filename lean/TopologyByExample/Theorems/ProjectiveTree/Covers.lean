/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.Presentation
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Countable subfamilies above a single level

For each basic colour neighbourhood take the minimal nodes whose
extensions in that neighbourhood are covered together. They form a
countable antichain. Above a bound for all these antichains only
countably many cover members are needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace Presentation

variable (P : Presentation X Y) [SecondCountableTopology Y]

/-- Above some level, every open family can be replaced by a countable
subfamily with the same union and a local refinement on each cone by
open conditions on the colour alone. -/
theorem control {ι : Type*} (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) :
    ∃ (a : OmegaOne) (I : Set ι), I.Countable ∧ ∀ s, a ≤ P.tree.height s →
      ∀ x, P.tree.Prefix s x → P.point x ∈ ⋃ i, U i →
      ∃ i ∈ I, ∃ V, IsOpen V ∧ P.colour (P.point x) ∈ V ∧
        ∀ z, P.tree.Prefix s z → P.colour (P.point z) ∈ V → P.point z ∈ U i := by
  obtain ⟨B,hb⟩ := exists_seq_basis Y
  let A (n : ℕ) := {s | ∃ i, ∀ z, P.tree.Prefix s z →
    P.colour (P.point z) ∈ B n → P.point z ∈ U i}
  choose M hs hc hm using fun n ↦ first_nodes P.tree (A n)
  let (n : ℕ) : Countable ↥(M n) := (hc n).to_subtype
  let J := Σ n, ↥(M n)
  have ex (p : J) : ∃ i, ∀ z, P.tree.Prefix p.2.val z →
      P.colour (P.point z) ∈ B p.1 → P.point z ∈ U i :=
    hs p.1 p.2.property
  choose f hf using ex
  obtain ⟨a,ha⟩ := OmegaOne.bddAbove_of_countable ((countable_iUnion hc).image P.tree.height)
  refine ⟨a,range f,countable_range f,fun s ha' x hx hmem ↦ ?_⟩
  obtain ⟨i,hi⟩ := mem_iUnion.mp hmem
  obtain ⟨u,W,hu,hw,hw',hsub⟩ := P.refine_open _ (ho i) _ hi
  obtain ⟨_,⟨n,rfl⟩,hn,hn'⟩ := hb.exists_subset_of_mem_open hw' hw
  have hu' : u ∈ A n := ⟨i,fun z hz ht ↦ hsub z hz (hn' ht)⟩
  obtain ⟨v,hv,hvu⟩ := hm n u hu'
  let p : J := ⟨n,v,hv⟩
  have hv' : P.tree.height v ≤ a := ha (mem_image_of_mem _ (mem_iUnion.mpr ⟨n,hv⟩))
  have hvs := P.tree.compare hvu (P.tree.trans hx hu) (hv'.trans ha')
  exact ⟨_,mem_range_self p,_,hb.isOpen (mem_range_self n),hn,
    fun z hz ↦ hf p z (P.tree.trans hvs hz)⟩

include P in
/-- A presentation with a second-countable colour space is hereditarily
Lindelöf. -/
theorem hereditarily_lindelof : HereditarilyLindelofSpace X := by
  refine ⟨fun S _ ↦ isLindelof_iff_countable_subcover.mpr fun {ι} U ho hcov ↦ ?_⟩
  obtain ⟨a,I,hi,h⟩ := P.control U ho
  have hc : (S \ ⋃ i ∈ I, U i).Countable := by
    refine ((P.tree.countable_below a).image P.point).mono fun x hx ↦ ?_
    obtain ⟨s,rfl⟩ := P.onto x
    refine ⟨s,show P.tree.height s ≤ a from le_of_not_gt fun hn ↦ ?_,rfl⟩
    obtain ⟨i,hi',V,-,hm,hs⟩ := h s hn.le s (P.tree.refl _) (hcov hx.1)
    exact hx.2 (mem_iUnion₂.mpr ⟨i,hi',hs s (P.tree.refl _) hm⟩)
  obtain ⟨J,hJ,hj⟩ := hc.isLindelof.elim_countable_subcover U ho (fun _ hx ↦ hcov hx.1)
  refine ⟨I ∪ J,hi.union hJ,fun x hx ↦ ?_⟩
  by_cases hu : x ∈ ⋃ i ∈ I, U i
  · obtain ⟨i,hi',hm⟩ := mem_iUnion₂.mp hu
    exact mem_iUnion₂.mpr ⟨i,Or.inl hi',hm⟩
  obtain ⟨i,hi',hm⟩ := mem_iUnion₂.mp (hj ⟨hx,hu⟩)
  exact mem_iUnion₂.mpr ⟨i,Or.inr hi',hm⟩

end Presentation

end TopologyByExample.ProjectiveTree
