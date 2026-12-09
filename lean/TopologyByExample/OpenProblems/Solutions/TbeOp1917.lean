/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1916

/-!
# TBE-OP-1917: first-countable `ω`-narrow paratopological groups have countable cellularity

We prove `ArhangelskiiTkachenkoGroups1.At342FirstCountableOmegaNarrowParaCcc` (Open Problem 3.4.2
of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*): every
first-countable `ω`-narrow Hausdorff paratopological group has countable cellularity. Such a
group is separable (`TbeOp1916`), and a separable space has countable cellularity: each member of
a disjoint family of nonempty open sets contains its own point of a fixed countable dense set.
The answer was known: M. Tkachenko's 2019 report on the book's problems (Questions Answers Gen.
Topology 37, item 18) records it as a consequence of the separability results of A. Ravsky and of
P. Y. Li, L. Mou and S. Wang.

The book states the problem without a separation axiom; the catalogue adds `T₂`, but the proof
does not use it (`topCellularity_le_aleph0_of_isLeftOmegaNarrow`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1917

open Set TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- A separable space has countable cellularity. -/
theorem topCellularity_le_aleph0 (X : Type) [TopologicalSpace X] [SeparableSpace X] :
    topCellularity X ≤ Cardinal.aleph0 := by
  refine csSup_le' ?_
  rintro κ ⟨𝒰, hopen, hdisj, rfl⟩
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  have hpick (U : 𝒰) : ∃ d ∈ D, d ∈ (U : Set X) := by
    obtain ⟨d, hd⟩ := hDd.inter_open_nonempty U (hopen U U.property).1 (hopen U U.property).2
    exact ⟨d, hd.2, hd.1⟩
  choose f hfD hfU using hpick
  have hinj : Function.Injective fun U : 𝒰 ↦ (⟨f U, hfD U⟩ : D) := by
    intro U V h
    simp only [Subtype.mk.injEq] at h
    by_contra hne
    have hne' : (U : Set X) ≠ V := fun h' ↦ hne (Subtype.ext h')
    exact Set.disjoint_left.1 (hdisj U.property V.property hne') (hfU U) (h ▸ hfU V)
  calc Cardinal.mk 𝒰 ≤ Cardinal.mk D := Cardinal.mk_le_of_injective hinj
    _ ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hDc.to_subtype

/-- A first-countable left `ω`-narrow paratopological group, with no separation axiom, has
countable cellularity. -/
theorem topCellularity_le_aleph0_of_isLeftOmegaNarrow (G : Type) [Group G] [TopologicalSpace G]
    [FirstCountableTopology G] (hp : IsParatopologicalGroup G) (hn : IsLeftOmegaNarrow G) :
    topCellularity G ≤ Cardinal.aleph0 :=
  have := TbeOp1916.separableSpace_of_isLeftOmegaNarrow G hp hn
  topCellularity_le_aleph0 G

/-- **TBE-OP-1917**: every first-countable `ω`-narrow Hausdorff paratopological group has
countable cellularity. -/
theorem proved : At342FirstCountableOmegaNarrowParaCcc := fun G _ _ hp _ _ hn ↦
  topCellularity_le_aleph0_of_isLeftOmegaNarrow G hp hn

end TopologyByExample.OpenProblems.Solutions.TbeOp1917
