/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Order.Zorn
public import Mathlib.Topology.Connected.Clopen

/-!
# Subcontinua in a hereditarily unicoherent continuum

We work with closed connected subsets of a compact Hausdorff space, allowing
singletons. A continuum spanning two points is the least one containing them.
We also use compactness to retain intersections with the graph of a map when
taking decreasing intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0250

variable {X : Type} [TopologicalSpace X] {A B C D : Set X} {a b : X}

/-- A subcontinuum in the ambient compact space, possibly a singleton. -/
structure Cont (C : Set X) : Prop where
  /-- Closed in the ambient space. -/
  closed : IsClosed C
  /-- Nonempty and preconnected. -/
  conn : IsConnected C

/-- The least subcontinuum containing a given pair of points. -/
structure Span (a b : X) (C : Set X) : Prop extends Cont C where
  /-- First point. -/
  left : a ∈ C
  /-- Second point. -/
  right : b ∈ C
  /-- Minimality among all continua containing these two points. -/
  least : ∀ ⦃D : Set X⦄, Cont D → a ∈ D → b ∈ D → C ⊆ D

/-- A point of the given set maps into it. -/
def Hit (f : X → X) (C : Set X) : Prop := ∃ x ∈ C, f x ∈ C

/-- Two intersecting continua have a connected union. -/
theorem Cont.union (ha : Cont A) (hb : Cont B) (h : (A ∩ B).Nonempty) : Cont (A ∪ B) :=
  ⟨ha.closed.union hb.closed, ha.conn.union h hb.conn⟩

/-- A continuum meeting both members of a closed cover meets the overlap. -/
theorem Cont.cross (hc : Cont C) (ha : IsClosed A) (hb : IsClosed B)
    (h : C ⊆ A ∪ B) (hca : (C ∩ A).Nonempty) (hcb : (C ∩ B).Nonempty) :
    (C ∩ (A ∩ B)).Nonempty :=
  isPreconnected_closed_iff.mp hc.conn.2 _ _ ha hb h hca hcb

/-- The two members of a cover by subcontinua must meet. -/
theorem Cont.touch (hc : Cont C) (ha : Cont A) (hb : Cont B)
    (h : C ⊆ A ∪ B) (hac : A ⊆ C) (hbc : B ⊆ C) : (A ∩ B).Nonempty := by
  obtain ⟨x, hx⟩ := ha.conn.nonempty
  obtain ⟨y, hy⟩ := hb.conn.nonempty
  obtain ⟨z, _, hz⟩ := hc.cross ha.closed hb.closed h ⟨x, hac hx, hx⟩ ⟨y, hbc hy, hy⟩
  exact ⟨z, hz⟩

omit [TopologicalSpace X] in
/-- A chain under inclusion is directed under reverse inclusion. -/
theorem chain_down {c : Set (Set X)} (h : IsChain (· ⊆ ·) c) :
    Directed (· ⊇ ·) (fun i : c ↦ i.val) := by
  intro i j
  rcases h.total i.property j.property with h | h
  · exact ⟨i, subset_rfl, h⟩
  · exact ⟨j, h, subset_rfl⟩

variable [CompactSpace X] [T2Space X]

/-- A continuous self-map sends a subcontinuum to a subcontinuum. -/
theorem Cont.image {f : X → X} (hc : Cont C) (hf : Continuous f) : Cont (f '' C) :=
  ⟨(hc.closed.isCompact.image hf).isClosed, hc.conn.image f hf.continuousOn⟩

omit [T2Space X] in
/-- Hereditary unicoherence gives subcontinua at nonempty intersections. -/
theorem Cont.inter (ha : Cont A) (hb : Cont B) (hu : IsHereditarilyUnicoherent X)
    (h : (A ∩ B).Nonempty) : Cont (A ∩ B) :=
  ⟨ha.closed.inter hb.closed, h,
    hu.2 _ _ ⟨ha.closed.isCompact, ha.conn⟩ ⟨hb.closed.isCompact, hb.conn⟩⟩

omit [T2Space X] in
/-- A continuum meeting two intersecting subcontinua meets their intersection. -/
theorem Cont.bridge (hc : Cont C) (hu : IsHereditarilyUnicoherent X)
    (ha : Cont A) (hb : Cont B) (hab : (A ∩ B).Nonempty)
    (hca : (C ∩ A).Nonempty) (hcb : (C ∩ B).Nonempty) :
    (C ∩ (A ∩ B)).Nonempty := by
  obtain ⟨x, hx, hx'⟩ := hca
  obtain ⟨y, hy, hy'⟩ := hcb
  have h := hc.inter (ha.union hb hab) hu ⟨x, hx, .inl hx'⟩
  obtain ⟨z, hz, hz'⟩ := h.cross ha.closed hb.closed inter_subset_right
    ⟨x, ⟨hx, .inl hx'⟩, hx'⟩ ⟨y, ⟨hy, .inr hy'⟩, hy'⟩
  exact ⟨z, hz.1, hz'⟩

variable {ι : Type} [Nonempty ι] {S : ι → Set X}

/-- Directed intersections of subcontinua are subcontinua. -/
theorem cont_iInter (hd : Directed (· ⊇ ·) S) (hs : ∀ i, Cont (S i)) :
    Cont (⋂ i, S i) := by
  have hcl := fun i ↦ (hs i).closed
  have hcp := fun i ↦ (hcl i).isCompact
  have hc := isClosed_iInter hcl
  refine ⟨hc, IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    S hd (fun i ↦ (hs i).conn.nonempty) hcp hcl,
    (isPreconnected_iff_subset_of_fully_disjoint_closed hc).mpr ?_⟩
  intro A B ha hb h hdj
  by_contra! hn
  obtain ⟨a, ha', ha''⟩ := not_subset.mp hn.2
  obtain ⟨b, hb', hb''⟩ := not_subset.mp hn.1
  obtain ⟨U, V, hu, hv, hau, hbv, huv⟩ := normal_separation ha hb hdj
  obtain ⟨i, hi⟩ := exists_subset_nhds_of_isCompact' hd hcp hcl
    ((hu.union hv).mem_nhdsSet.mpr (h.trans (union_subset_union hau hbv)))
  obtain ⟨_, _, hx, hy⟩ := (hs i).conn.2 _ _ hu hv hi
    ⟨a, mem_iInter.mp ha' i, hau ((h ha').resolve_right ha'')⟩
    ⟨b, mem_iInter.mp hb' i, hbv ((h hb').resolve_left hb'')⟩
  exact huv.notMem_of_mem_left hx hy

omit [T2Space X] in
/-- Compactness preserves intersection with the graph along a directed family. -/
theorem hit_iInter {f : X → X} (hf : Continuous f) (hd : Directed (· ⊇ ·) S)
    (hs : ∀ i, IsClosed (S i)) (hh : ∀ i, Hit f (S i)) : Hit f (⋂ i, S i) := by
  let K := fun i ↦ S i ∩ f ⁻¹' S i
  have hk (i) : IsClosed (K i) := (hs i).inter ((hs i).preimage hf)
  have hm {i j} (h : S i ⊆ S j) : K i ⊆ K j := inter_subset_inter h (preimage_mono h)
  have hkd : Directed (· ⊇ ·) K := by
    intro i j
    obtain ⟨k, hi, hj⟩ := hd i j
    exact ⟨k, hm hi, hm hj⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    K hkd hh (fun i ↦ (hk i).isCompact) hk
  exact ⟨x, mem_iInter.mpr fun i ↦ (mem_iInter.mp hx i).1,
    mem_iInter.mpr fun i ↦ (mem_iInter.mp hx i).2⟩

/-- Two points of a hereditarily unicoherent continuum span a continuum. -/
theorem exists_span (hu : IsHereditarilyUnicoherent X) (a b : X) : ∃ C, Span a b C := by
  let 𝒜 := {C : Set X | Cont C ∧ a ∈ C ∧ b ∈ C}
  have : Nonempty 𝒜 := ⟨⟨univ, ⟨isClosed_univ,
    @isConnected_univ _ _ hu.1.2.2.1⟩, mem_univ _, mem_univ _⟩⟩
  have hd : Directed (· ⊇ ·) (fun i : 𝒜 ↦ i.val) := by
    intro i j
    exact ⟨⟨i.val ∩ j.val, i.property.1.inter j.property.1 hu
      ⟨a, i.property.2.1, j.property.2.1⟩, ⟨i.property.2.1, j.property.2.1⟩,
      i.property.2.2, j.property.2.2⟩, inter_subset_left, inter_subset_right⟩
  exact ⟨_, cont_iInter hd (fun i ↦ i.property.1), mem_iInter.mpr fun i ↦ i.property.2.1,
    mem_iInter.mpr fun i ↦ i.property.2.2,
    fun D hD hA hB ↦ iInter_subset (fun i : 𝒜 ↦ i.val) ⟨D, hD, hA, hB⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0250
