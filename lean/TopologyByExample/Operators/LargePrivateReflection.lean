/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.LargePrivateTests
public import TopologyByExample.Operators.LargePrivateDiagonal
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.PairLoops
import TopologyByExample.Theorems.Subspaces.Refinements
import TopologyByExample.Theorems.StrongZeroDimensionalRetracts

/-!
# Covering and separation for large private extensions

The original points form a closed retract. Normality extends by using
the projection and adjusting the separators on isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.LargePrivateExtension

open Space

variable {X : Type*} [TopologicalSpace X]

/-- Compact subsets contain only finitely many leaves. -/
theorem finite_leaves {K : Set (Space X)} (hk : IsCompact K) :
    (K \ range root).Finite := by
  by_contra hn
  obtain ⟨D, hD, hd, hi⟩ := Set.Infinite.exists_subset_countable_infinite hn
  have hc := closed_small_leaves (A := D) (fun x hx ↦ (hD hx).2 (mem_range_self x))
    (hd.le_aleph0.trans Cardinal.aleph0_le_continuum)
  exact hi ((hk.of_isClosed_subset hc (hD.trans sdiff_subset)).finite
    (discrete_leaves fun _ h ↦ (hD h).2))

/-- Countability of compact subsets is preserved and reflected. -/
theorem compactSetsCountable_iff : CompactSetsCountable (Space X) ↔ CompactSetsCountable X := by
  refine ⟨fun h ↦ h.of_injective embedding.continuous embedding.injective, fun h K hk ↦ ?_⟩
  have hc := (h _ (hk.image continuous_proj)).image root
  refine (hc.union (finite_leaves hk).countable).mono fun p hp ↦ ?_
  rcases p with x | ⟨x, d⟩
  · exact .inl (mem_image_of_mem _ (mem_image_of_mem _ hp))
  exact .inr ⟨hp, by simp⟩

/-- Semilocal simple connectedness descends by retraction. -/
theorem semiSimple (h : LocalHomotopy.SemiSimple (Space X)) : LocalHomotopy.SemiSimple X :=
  h.of_retract ⟨root, embedding.continuous⟩ ⟨proj, continuous_proj⟩ (fun _ ↦ rfl)

/-- Clopen separators of components descend to the original copy. -/
theorem connectedQuasicomponents [ConnectedQuasicomponents (Space X)] :
    ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  have hn : root y ∉ connectedComponent (root x) := fun h ↦ hy
    (continuous_proj.image_connectedComponent_subset (root x) (mem_image_of_mem _ h))
  obtain ⟨s, hs, hx, hys⟩ := ConnectedQuasicomponents.out hn
  exact ⟨_, hs.preimage embedding.continuous, hx, hys⟩

/-- Point-countable open refinements descend to the original copy. -/
theorem metaLindelof (h : MetaLindelofSpace (Space X)) : MetaLindelofSpace X :=
  Subspaces.metaLindelof embedding h

/-- Locally countable open refinements descend to the original copy. -/
theorem paraLindelof (h : ParaLindelofSpace (Space X)) : ParaLindelofSpace X :=
  Subspaces.paraLindelof embedding h

/-- Submetacompactness descends to the original copy. -/
theorem submetacompact (h : SubmetacompactSpace (Space X)) : SubmetacompactSpace X :=
  Subspaces.submetacompact embedding h

/-- The van Douwen D-property descends to the original copy. -/
theorem vanDouwenD (h : VanDouwenDSpace (Space X)) : VanDouwenDSpace X :=
  h.of_closedEmbedding embedding

/-- Countable paracompactness descends to the original copy. -/
theorem countablyParacompact [CountablyParacompactSpace (Space X)] :
    CountablyParacompactSpace X :=
  embedding.countablyParacompactSpace

/-- The extension of a T₁ space is T₁. -/
theorem t1 [T1Space X] : T1Space (Space X) where
  t1 p := by
    rcases p with x | ⟨x, d⟩
    · simpa using embedding.isClosedMap {x} isClosed_singleton
    exact (clopen_leaf x d).isClosed

/-- A clopen separator of zero sets extends across the isolated complement. -/
theorem stronglyZeroDimensional_iff :
    StronglyZeroDimensionalSpace (Space X) ↔ StronglyZeroDimensionalSpace X :=
  StronglyZeroDimensionalSpace.iff_of_isolated_compl continuous_proj
    embedding.continuous (fun _ ↦ rfl) outside

/-- Disjoint neighbourhoods of closed sets extend across the isolated complement. -/
theorem normal [NormalSpace X] : NormalSpace (Space X) := by
  constructor
  intro A B ha hb hd
  obtain ⟨U, V, hu, hv, hau, hbv, huv⟩ := normal_separation
    (ha.preimage embedding.continuous) (hb.preimage embedding.continuous) (hd.preimage _)
  have open_extra (C : Set (Space X)) : IsOpen (C \ range root) :=
    isOpen_iff_forall_mem_open.mpr fun p hp ↦
      ⟨_, singleton_subset_iff.mpr hp, outside p hp.2, rfl⟩
  refine ⟨_, _, ((hu.preimage continuous_proj).sdiff hb).union (open_extra A),
    ((hv.preimage continuous_proj).sdiff ha).union (open_extra B), ?_, ?_, ?_⟩
  · rintro (x | ⟨x, d⟩) hx
    · exact .inl ⟨hau hx, disjoint_left.mp hd hx⟩
    exact .inr ⟨hx, by simp⟩
  · rintro (x | ⟨x, d⟩) hx
    · exact .inl ⟨hbv hx, disjoint_left.mp hd.symm hx⟩
    exact .inr ⟨hx, by simp⟩
  refine disjoint_left.mpr ?_
  rintro p (h | h) (k | k)
  · exact disjoint_left.mp huv h.1 k.1
  · exact h.2 k.1
  · exact k.2 h.1
  exact disjoint_left.mp hd h.1 k.1

/-- Dowker spaces have Dowker extensions. -/
theorem dowker (h : DowkerSpace X) : DowkerSpace (Space X) := by
  obtain ⟨⟨hn, ht⟩, hp⟩ := h
  exact ⟨⟨normal, t2⟩, fun _ ↦ hp countablyParacompact⟩

end TopologyByExample.LargePrivateExtension
