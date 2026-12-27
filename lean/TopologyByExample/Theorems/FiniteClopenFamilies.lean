/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Data.Set.Pairwise.Lattice
import Mathlib.Order.Zorn

/-!
# Detecting open components by disjoint clopen sets

If each point has a neighbourhood meeting only finitely many members
of any disjoint family of clopen sets then the components are open.
A maximal family of clopen sets avoiding a point distinguishes that
point's quasicomponent from all other points nearby.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- At a point with local finiteness of disjoint clopen sets, the
intersection of all its clopen neighbourhoods is a neighbourhood. -/
theorem clopen_intersection_mem_nhds {x : X} {V : Set X} (hv : V ∈ 𝓝 x)
    (h : ∀ 𝒜 : Set (Set X), 𝒜.PairwiseDisjoint id →
      (∀ A ∈ 𝒜, IsClopen A ∧ (A ∩ V).Nonempty) → 𝒜.Finite) :
    {y | ∀ A : Set X, IsClopen A → x ∈ A → y ∈ A} ∈ 𝓝 x := by
  let P : Set (Set X) := {A | IsClopen A ∧ x ∉ A ∧ (A ∩ V).Nonempty}
  let Q : Set (Set (Set X)) := {𝒜 | 𝒜.PairwiseDisjoint id ∧ 𝒜 ⊆ P}
  have hz : ∃ 𝒜, Maximal (· ∈ Q) 𝒜 := by
    apply zorn_subset
    intro c hc he
    exact ⟨⋃₀ c, ⟨(pairwiseDisjoint_sUnion he.directedOn).mpr fun _ ha ↦ (hc ha).1,
      sUnion_subset fun _ ha ↦ (hc ha).2⟩, fun _ ha ↦ subset_sUnion_of_mem ha⟩
  obtain ⟨𝒜, hh, hmax⟩ := hz
  have hfin := h 𝒜 hh.1 fun _ ha ↦ ⟨(hh.2 ha).1, (hh.2 ha).2.2⟩
  have hcl : IsClopen (⋃₀ 𝒜) :=
    ⟨hfin.isClosed_sUnion fun _ ha ↦ (hh.2 ha).1.isClosed,
      isOpen_sUnion fun _ ha ↦ (hh.2 ha).1.isOpen⟩
  have hnx : x ∉ ⋃₀ 𝒜 := fun ⟨_, ha, hx⟩ ↦ (hh.2 ha).2.1 hx
  refine mem_of_superset (inter_mem hv (hcl.isClosed.isOpen_compl.mem_nhds hnx)) ?_
  rintro y ⟨hy, hy'⟩ A ha hx
  by_contra hn
  let B := Aᶜ ∩ (⋃₀ 𝒜)ᶜ
  have hB : B ∈ P := ⟨ha.compl.inter hcl.compl, fun hb ↦ hb.1 hx, ⟨y, ⟨hn, hy'⟩, hy⟩⟩
  have hadd : insert B 𝒜 ∈ Q := by
    refine ⟨hh.1.insert (fun D hd _ ↦ ?_), insert_subset hB hh.2⟩
    exact disjoint_left.mpr fun _ hb hw ↦ hb.2 (mem_sUnion.mpr ⟨D, hd, hw⟩)
  have hb : B ∈ 𝒜 := hmax hadd (subset_insert _ _) (mem_insert _ _)
  exact hy' (mem_sUnion.mpr ⟨B, hb, hn, hy'⟩)

/-- A local finiteness condition on clopen families makes all
quasicomponents open and equal to the connected components. -/
theorem isOpen_connectedComponent_of_finite_clopens
    (h : ∀ x : X, ∃ V ∈ 𝓝 x, ∀ 𝒜 : Set (Set X), 𝒜.PairwiseDisjoint id →
      (∀ A ∈ 𝒜, IsClopen A ∧ (A ∩ V).Nonempty) → 𝒜.Finite)
    (x : X) : IsOpen (connectedComponent x) := by
  let Q := {y | ∀ A : Set X, IsClopen A → x ∈ A → y ∈ A}
  have hx : x ∈ Q := fun _ _ hx ↦ hx
  have ho : IsOpen Q := by
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    obtain ⟨V, hv, hf⟩ := h y
    exact mem_of_superset (clopen_intersection_mem_nhds hv hf)
      fun _ hz A ha hA ↦ hz A ha (hy A ha hA)
  have hc : IsClosed Q := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    change ¬ ∀ A : Set X, IsClopen A → x ∈ A → y ∈ A at hy
    push Not at hy
    obtain ⟨A, ha, hx, hn⟩ := hy
    exact mem_of_superset (ha.isClosed.isOpen_compl.mem_nhds hn)
      fun _ hz hq ↦ hz (hq A ha hx)
  have hQ : IsClopen Q := ⟨hc, ho⟩
  have hp : IsPreconnected Q := by
    rw [hQ.isPreconnected_iff]
    rintro A B ha hb ⟨a, ha'⟩ ⟨b, hb'⟩ hd he
    have haQ : a ∈ Q := he.symm ▸ (show a ∈ A ∪ B from Or.inl ha')
    have hbQ : b ∈ Q := he.symm ▸ (show b ∈ A ∪ B from Or.inr hb')
    rcases (show x ∈ A ∪ B from he ▸ hx) with hA | hB
    · exact disjoint_left.mp hd (hbQ A ha hA) hb'
    · exact disjoint_left.mp hd ha' (haQ B hb hB)
  rwa [Subset.antisymm (hQ.connectedComponent_subset hx) (hp.subset_connectedComponent hx)]

end TopologyByExample
