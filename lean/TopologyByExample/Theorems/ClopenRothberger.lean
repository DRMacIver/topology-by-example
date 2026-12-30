/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenCantor
public import TopologyByExample.Theorems.ChainBases
public import TopologyByExample.Theorems.ProjectiveProperties
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.BiconnectedPCoherent
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Clopen components and projective Rothberger spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ClopenCantor

noncomputable section

variable {X : Type*} [TopologicalSpace X] [PseudocompactSpace X]

/-- Every nonempty clopen set contains a nonempty connected clopen set. -/
theorem connected (h : ProjectivelyRothberger X) {U : Set X}
    (hu : IsClopen U) (hne : U.Nonempty) :
    ∃ V : Set X, IsClopen V ∧ V.Nonempty ∧ V ⊆ U ∧ IsPreconnected V := by
  by_contra! bad
  obtain ⟨f, hf, hs⟩ := surjection hu hne bad
  exact cantor_not_rothberger (h _ f hf hs)

variable [TotallyDisconnectedSpace X]

/-- In the totally disconnected case the clopen connected sets are singletons. -/
theorem isolated (h : ProjectivelyRothberger X) {U : Set X}
    (hu : IsClopen U) (hne : U.Nonempty) : ∃ x ∈ U, IsOpen ({x} : Set X) := by
  obtain ⟨V, hv, ⟨x, hx⟩, hs, hc⟩ := connected h hu hne
  exact ⟨x, hs hx, hc.subsingleton.eq_singleton_of_mem hx ▸ hv.isOpen⟩

/-- Nonempty totally disconnected examples have an isolated point. -/
theorem point [Nonempty X] (h : ProjectivelyRothberger X) : HasIsolatedPoint X := by
  obtain ⟨x, _, hx⟩ := isolated h isClopen_univ univ_nonempty
  exact ⟨x, hx⟩

/-- A clopen basis makes isolated points dense. -/
theorem dense [ZeroDimensionalSpace X] (h : ProjectivelyRothberger X) :
    DenseIsolatedPoints X := by
  refine DenseIsolatedPoints.iff.mpr ?_
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, hxv, hs⟩ := isTopologicalBasis_isClopen.mem_nhds_iff.mp (hu.mem_nhds hx)
  obtain ⟨y, hy, ho⟩ := isolated h hv ⟨x, hxv⟩
  exact ⟨y, hs hy, ho⟩

/-- If countable sets are closed then there are only finitely many isolated
points, and their complement cannot contain any more points. -/
theorem finite [hcc : CountableSetsClosed X] (h : ProjectivelyRothberger X) : Finite X := by
  classical
  let I : Set X := {x | IsOpen ({x} : Set X)}
  have hif : I.Finite := by
    by_contra hi
    obtain ⟨D, hd, hc, he⟩ := BiconnectedPCoherent.exists_countable_infinite hi
    exact not_pseudocompactSpace_of_isClosed_of_isOpen_singleton he
      (hcc.out D hc) (fun x hx ↦ hd hx) inferInstance
  have ho : IsOpen I :=
    isOpen_iff_forall_mem_open.mpr fun x hx ↦ ⟨{x}, singleton_subset_iff.mpr hx, hx, rfl⟩
  have hc : IsClopen I := ⟨hcc.out _ hif.countable, ho⟩
  refine finite_univ_iff.mp (hif.subset fun x _ ↦ ?_)
  by_contra hx
  obtain ⟨y, hy, hy'⟩ := isolated h hc.compl ⟨x, hx⟩
  exact hy hy'

end

end TopologyByExample.ClopenCantor
