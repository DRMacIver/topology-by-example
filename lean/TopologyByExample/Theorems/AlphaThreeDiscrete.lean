/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.CountablyGenerated
import Mathlib.Order.Filter.Finite

/-!
# Ultrafilters and discrete layers in completely normal spaces

An ultrafilter containing a countable set and a relatively compact set
has a countably generated subfilter with the same limit. On each discrete
layer the traces of isolating neighbourhoods give a countable family of
partitions separating its points. Complete normality makes the choices of
an ultrafilter on these partitions visible to closed sets in the space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Within a discrete set, the relative closure of any subset adds no points. -/
private theorem trace_closure {D A : Set X} (hd : IsDiscrete D) (ha : A ⊆ D) :
    closure A ∩ D ⊆ A := by
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isClosed.mp hd _ ha
  exact (inter_subset_inter (closure_minimal (he.symm.subset.trans inter_subset_left) hu)
    Subset.rfl).trans he.subset

/-- One closed set in the ultrafilter selects a side of a partition of a discrete set. -/
private theorem select_side [CompletelyNormalSpace X] (p : Ultrafilter X)
    {D A : Set X} (hd : IsDiscrete D) (ha : A ⊆ D) :
    ∃ P ∈ p, IsClosed P ∧ (Disjoint P A ∨ Disjoint P (D \ A)) := by
  have h₁ : Disjoint (closure A) (D \ A) :=
    Set.disjoint_left.mpr fun _ h h' ↦ h'.2 (trace_closure hd ha ⟨h, h'.1⟩)
  have h₂ : Disjoint A (closure (D \ A)) :=
    Set.disjoint_left.mpr fun _ h h' ↦ (trace_closure hd sdiff_subset ⟨h', ha h⟩).2 h
  obtain ⟨U, V, hu, hv, hau, hbv, hdj⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal h₁ h₂)
  by_cases h : U ∈ p
  · exact ⟨Vᶜ, mem_of_superset h (Set.disjoint_left.mp hdj), hv.isClosed_compl,
      .inr (Set.disjoint_left.mpr fun _ hz hk ↦ hz (hbv hk))⟩
  exact ⟨Uᶜ, Ultrafilter.compl_mem_iff_notMem.mpr h, hu.isClosed_compl,
    .inl (Set.disjoint_left.mpr fun _ hz hk ↦ hz (hau hk))⟩

/-- A countable family of closed sets of the ultrafilter excludes every point
of one discrete layer except possibly the limit. -/
private theorem exclude_layer [CompletelyNormalSpace X] [T1Space X]
    {p : Ultrafilter X} {x : X} (hp : (p : Filter X) ≤ 𝓝 x)
    {C D : Set X} (hc : C.Countable) (hd : IsDiscrete D) (hs : D ⊆ closure C) :
    ∃ B : Set (Set X), B.Countable ∧ (∀ P ∈ B, P ∈ p ∧ IsClosed P) ∧
      ∀ y ∈ D, y ≠ x → ∃ P ∈ B, y ∉ P := by
  have hu (y : X) : ∃ U : Set X, U ∈ 𝓝 y ∧ IsClosed U ∧ (y ∈ D → U ∩ D ⊆ {y}) := by
    by_cases hy : y ∈ D
    · obtain ⟨W, hw, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd y hy
      have hyw : y ∈ W := (he.symm.subset (mem_singleton y)).1
      obtain ⟨U, hu, hcl, hsub⟩ := exists_mem_nhds_isClosed_subset (hw.mem_nhds hyw)
      exact ⟨U, hu, hcl, fun _ ↦ (inter_subset_inter hsub Subset.rfl).trans he.subset⟩
    exact ⟨univ, univ_mem, isClosed_univ, fun h ↦ (hy h).elim⟩
  choose U hu hcl hsep using hu
  let A (c : X) := {y ∈ D | c ∈ U y}
  choose P hm hclosed hside using fun c ↦ select_side p hd (show A c ⊆ D from
    fun _ hy ↦ hy.1)
  let E := {y ∈ D | ∀ c ∈ C, y ∈ P c}
  have hsub : E.Subsingleton := by
    intro a ha b hb
    by_contra hne
    have hab : a ∉ U b := fun h ↦ hne (hsep b hb.1 ⟨h, ha.1⟩)
    obtain ⟨c, ⟨hca, hcb⟩, hc'⟩ := mem_closure_iff_nhds.mp (hs ha.1) _
      (inter_mem (hu a) ((hcl b).isOpen_compl.mem_nhds hab))
    rcases hside c with h | h
    · exact Set.disjoint_left.mp h (ha.2 c hc') ⟨ha.1, hca⟩
    exact Set.disjoint_left.mp h (hb.2 c hc') ⟨hb.1, fun h ↦ hcb h.2⟩
  obtain ⟨W, hw, hcw, hwe⟩ := exists_mem_nhds_isClosed_subset
    ((hsub.finite.sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds
      (show x ∉ E \ {x} from fun h ↦ h.2 rfl))
  refine ⟨insert W (P '' C), (hc.image P).insert _, ?_, ?_⟩
  · rintro _ (rfl | ⟨c, -, rfl⟩)
    · exact ⟨hp hw, hcw⟩
    exact ⟨hm c, hclosed c⟩
  intro y hy hyx
  by_contra! h
  exact hwe (h W (mem_insert _ _)) ⟨⟨hy, fun c hc' ↦
    h (P c) (mem_insert_of_mem _ ⟨c, hc', rfl⟩)⟩, hyx⟩

/-- In a completely normal σ-discrete T₁ space an ultrafilter converging to
a point and containing both a countable set and a relatively compact set
contains a countably generated filter converging to that point. -/
theorem countablyGenerated_of_discrete_cover [CompletelyNormalSpace X] [T1Space X]
    [SigmaDiscreteSpace X] {p : Ultrafilter X} {x : X} (hp : (p : Filter X) ≤ 𝓝 x)
    {C V : Set X} (hc : C.Countable) (hpc : C ∈ p) (hv : WayBelowOpen V univ) (hpv : V ∈ p) :
    ∃ f : Filter X, f.IsCountablyGenerated ∧ (p : Filter X) ≤ f ∧ f ≤ 𝓝 x := by
  obtain ⟨D, he, hd⟩ := SigmaDiscreteSpace.out (X := X)
  choose B hb hm hmiss using fun n ↦ exclude_layer hp hc
    ((hd n).mono (inter_subset_left (t := closure C))) inter_subset_right
  let G := insert (closure C) (⋃ n, B n)
  have hg : G.Countable := (countable_iUnion hb).insert _
  have hgp : ∀ P ∈ G, P ∈ p ∧ IsClosed P := by
    rintro P (rfl | h)
    · exact ⟨mem_of_superset hpc subset_closure, isClosed_closure⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact hm n P hn
  let f := generate (insert V G)
  have hf : (p : Filter X) ≤ f := by
    refine le_generate_iff.mpr ?_
    rintro P (rfl | h)
    · exact hpv
    exact (hgp _ h).1
  refine ⟨f, ⟨_, hg.insert _, rfl⟩, hf, ?_⟩
  intro U hu
  obtain ⟨W, hwu, hw, hx⟩ := mem_nhds_iff.mp hu
  let 𝒰 := insert W ((fun P : Set X ↦ Pᶜ) '' G)
  have ho : ∀ P ∈ 𝒰, IsOpen P := by
    rintro P (rfl | ⟨Q, hq, rfl⟩)
    · exact hw
    exact (hgp Q hq).2.isOpen_compl
  have hcov : univ ⊆ ⋃₀ 𝒰 := by
    intro y _
    by_cases hy : y = x
    · exact mem_sUnion.mpr ⟨W, mem_insert _ _, hy.symm ▸ hx⟩
    have hsep : ∃ P ∈ G, y ∉ P := by
      by_cases hyc : y ∈ closure C
      · obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ y))
        obtain ⟨P, hP, h⟩ := hmiss n y ⟨hn, hyc⟩ hy
        exact ⟨P, mem_insert_of_mem _ (mem_iUnion.mpr ⟨n, hP⟩), h⟩
      exact ⟨_, mem_insert _ _, hyc⟩
    obtain ⟨P, hP, h⟩ := hsep
    exact mem_sUnion.mpr ⟨Pᶜ, mem_insert_of_mem _ ⟨P, hP, rfl⟩, h⟩
  obtain ⟨F, hF, hfin, hsub⟩ := hv.2 𝒰 ho hcov
  have hi : (⋂ P ∈ F, Pᶜ ∪ W) ∈ f := by
    refine (biInter_mem hfin).mpr fun P hP ↦ ?_
    rcases hF hP with rfl | ⟨Q, hq, rfl⟩
    · rw [compl_union_self]
      exact univ_mem
    rw [compl_compl]
    exact mem_of_superset (mem_generate_of_mem (mem_insert_of_mem _ hq)) subset_union_left
  have hfV : V ∈ f := mem_generate_of_mem (mem_insert _ _)
  refine mem_of_superset (inter_mem hfV hi) fun y hy ↦ hwu ?_
  obtain ⟨P, hP, h⟩ := mem_sUnion.mp (hsub hy.1)
  exact (mem_iInter₂.mp hy.2 P hP).resolve_left (fun hn ↦ hn h)

end TopologyByExample.Alpha
