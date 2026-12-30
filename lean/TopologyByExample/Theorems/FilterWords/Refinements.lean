/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Predecessors
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Refinements

/-!
# Disjoint refinements in every subspace of a filter tree

Choose a clopen star at each point of the subspace. Cut away
all the stars of strict ancestors. Only finitely many are
removed, and the surviving pieces form a disjoint refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- In an arbitrary subspace, the traces of the large stars at a
point still form a local base. -/
theorem trace_base {S : Set (Tree F)} {U : Set S} (hu : IsOpen U)
    {s : S} (hs : s ∈ U) : ∃ A ∈ F, Subtype.val ⁻¹' star s.val A ⊆ U := by
  obtain ⟨V,hv,rfl⟩ := isOpen_induced_iff.mp hu
  exact ⟨_,allowed_mem hv hs,preimage_mono (star_subset hs Subset.rfl)⟩

/-- Every subspace of the tree of a free filter is ultraparacompact. -/
theorem subspace_ultraparacompact (h : OmitsPoints F) (S : Set (Tree F)) :
    UltraparacompactSpace S := by
  classical
  constructor
  intro U ho hc
  have aux (x : S) : ∃ A ∈ F, ∃ u ∈ U, Subtype.val ⁻¹' star x.val A ⊆ u := by
    obtain ⟨u,hu,hx⟩ := Refinements.member hc x
    obtain ⟨A,ha,hs⟩ := trace_base (ho u hu) hx
    exact ⟨A,ha,u,hu,hs⟩
  choose A ha href using aux
  let W (x : S) := (Subtype.val ⁻¹' star x.val (A x) : Set S)
  have hw (x : S) : IsClopen (W x) :=
    (show IsClopen (star x.val (A x)) from
      ⟨closed_star h _ _,isOpen_star _ (ha x)⟩).preimage continuous_subtypeVal
  let level (x : S) := List.length x.val
  let P (x : S) := {y : S | x.val ∈ cone y.val ∧ level y < level x}
  have hp (x : S) : (P x).Finite :=
    ((finite_ancestors x.val).preimage Subtype.val_injective.injOn).subset fun _ hy ↦ hy.1
  let V (x : S) := W x \ ⋃ y ∈ P x, W y
  have hv (x : S) : IsOpen (V x) := (hw x).2.sdiff
    ((hp x).isClosed_biUnion fun y _ ↦ (hw y).1)
  refine ⟨fun _ ↦ range V,fun _ ↦ ⟨forall_mem_range.mpr hv,
    eq_univ_of_forall fun x ↦ ?_,forall_mem_range.mpr fun x ↦ ?_⟩,fun z ↦ ?_⟩
  · have ex : ∃ n, ∃ y : S, level y = n ∧ x ∈ W y := ⟨_,x,rfl,centre _ _⟩
    obtain ⟨y,he,hy⟩ := Nat.find_spec ex
    refine mem_sUnion.mpr ⟨_,mem_range_self y,hy,fun hn ↦ ?_⟩
    obtain ⟨t,ht,hm⟩ := mem_iUnion₂.mp hn
    exact Nat.find_min ex (ht.2.trans_eq he) ⟨t,rfl,hm⟩
  · obtain ⟨u,hu,hsub⟩ := href x
    exact ⟨u,hu,sdiff_subset.trans hsub⟩
  rintro _ ⟨⟨x,rfl⟩,hx,hx'⟩ _ ⟨⟨y,rfl⟩,hy,hy'⟩
  have hxz : z.val ∈ cone x.val := star_subset_cone _ _ hx
  have hyz : z.val ∈ cone y.val := star_subset_cone _ _ hy
  rcases lt_trichotomy (level x) (level y) with hl | he | hl
  · exact (hy' (mem_iUnion₂.mpr
      ⟨x,⟨List.suffix_of_suffix_length_le hxz hyz hl.le,hl⟩,hx⟩)).elim
  · exact congrArg V (Subtype.ext
      ((List.suffix_of_suffix_length_le hxz hyz (le_of_eq he)).eq_of_length he))
  exact (hx' (mem_iUnion₂.mpr
    ⟨y,⟨List.suffix_of_suffix_length_le hyz hxz hl.le,hl⟩,hy⟩)).elim

/-- In particular these filter trees are hereditarily paracompact. -/
theorem hereditarily_paracompact (h : OmitsPoints F) :
    HereditarilyParacompactSpace (Tree F) := by
  refine ⟨fun S ↦ ?_⟩
  have := subspace_ultraparacompact h S
  have : StronglyParacompactSpace S := strong_of_ultra
  exact paracompact_of_strong

end TopologyByExample.FilterTree
