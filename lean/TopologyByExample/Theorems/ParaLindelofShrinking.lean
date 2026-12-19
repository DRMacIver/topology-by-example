/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LayerRefinement
public import TopologyByExample.Theorems.MinimalSeparation
import all TopologyByExample.ForbiddenTriples.Games
import all TopologyByExample.Theorems.NetworkMultiplicity

/-!
# Subparacompactness via shrinking near a closed specialisation class

To obtain an open refinement with subordinate closures, it suffices to shrink
around a minimal closed set inside each point closure. Countable such sets
allow pseudonormality to take the place of normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Burke

variable {X : Type*} [TopologicalSpace X] [SubmetacompactSpace X] [ParaLindelofSpace X]

private theorem of_shrinking (shrink : ∀ x : X, ∃ y : X, ∀ U : Set X, IsOpen U → y ∈ U →
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ closure W ⊆ U) : SubparacompactSpace X := by
  apply subparacompact_of_layers
  apply closedLayers
  intro U ho hc
  refine ⟨{W | IsOpen W ∧ ∃ u ∈ U, closure W ⊆ u}, fun _ h ↦ h.1,
    eq_univ_of_forall fun x ↦ ?_, fun _ h ↦ h.2⟩
  obtain ⟨y, hy⟩ := shrink x
  obtain ⟨u, hu, hyu⟩ := Refinements.member hc y
  obtain ⟨W, hw, hx, hs⟩ := hy u (ho u hu) hyu
  exact mem_sUnion.mpr ⟨W, ⟨hw, u, hu, hs⟩, hx⟩

/-- Burke's theorem for regular spaces. -/
theorem of_regular [RegularSpace X] : SubparacompactSpace X := by
  apply of_shrinking
  intro x
  refine ⟨x, fun U ho hx ↦ ?_⟩
  obtain ⟨B, hb, hcl, hbu⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hx)
  exact ⟨interior B, isOpen_interior, mem_interior_iff_mem_nhds.mpr hb,
    (closure_minimal interior_subset hcl).trans hbu⟩

/-- Normality suffices without any separation assumption on points. -/
theorem of_normal [NormalSpace X] : SubparacompactSpace X := by
  apply of_shrinking
  intro x
  obtain ⟨y, F, hy, hf, hs, he⟩ :=
    MinimalSeparation.minimal x (isCompact_closure_singleton_of_submetacompact x)
  refine ⟨y, fun U ho hyu ↦ ?_⟩
  have hfu : F ⊆ U := fun z hz ↦ (he z hz).specializes.mem_open ho hyu
  obtain ⟨W, hw, hfw, hwu⟩ := normal_exists_closure_subset hf ho hfu
  exact ⟨W, hw, (specializes_iff_mem_closure.mpr (hs hy)).mem_open hw (hfw hy), hwu⟩

variable [PseudonormalSpace X]

private theorem of_tests (test : ∀ x : X, ∃ y : X, ∃ F : Set X, y ∈ F ∧ IsClosed F ∧
    F ⊆ closure ({x} : Set X) ∧ F.Countable ∧ ∀ z ∈ F, Inseparable z y) :
    SubparacompactSpace X := by
  apply of_shrinking
  intro x
  obtain ⟨y, F, hy, hf, hs, hc, he⟩ := test x
  refine ⟨y, fun U ho hyu ↦ ?_⟩
  have hfu : F ⊆ U := fun z hz ↦ (he z hz).specializes.mem_open ho hyu
  obtain ⟨W, V, hw, hv, hfw, hcv, hd⟩ :=
    PseudonormalSpace.out hc hf ho.isClosed_compl (disjoint_compl_right.mono_left hfu)
  refine ⟨W, hw, (specializes_iff_mem_closure.mpr (hs hy)).mem_open hw (hfw hy), ?_⟩
  exact fun z hz ↦ by_contra fun h ↦ disjoint_left.mp (hd.closure_left hv) hz (hcv h)

/-- The minimal closed sets are countable if the indistinguishability classes are. -/
theorem of_small (small : ∀ x : X, {z | Inseparable z x}.Countable) :
    SubparacompactSpace X := by
  apply of_tests
  intro x
  obtain ⟨y, F, hy, hf, hs, he⟩ :=
    MinimalSeparation.minimal x (isCompact_closure_singleton_of_submetacompact x)
  exact ⟨y, F, hy, hf, hs, (small y).mono fun z hz ↦ he z hz, he⟩

/-- In a D-space each point specialises to a closed point. -/
theorem of_dSpace (h : VanDouwenDSpace X) : SubparacompactSpace X := by
  apply of_tests
  intro x
  obtain ⟨y, hy, hs⟩ := ForbiddenTriples.closed_specialization X h x
  exact ⟨y, {y}, rfl, hy, singleton_subset_iff.mpr hs, countable_singleton y,
    fun z hz ↦ (mem_singleton_iff.mp hz).symm ▸ Inseparable.rfl⟩

/-- In a T₀ space indistinguishability classes are singletons. -/
theorem of_t0 [T0Space X] : SubparacompactSpace X :=
  of_small fun x ↦ (countable_singleton x).mono fun _ h ↦ (show Inseparable _ x from h).eq

/-- Countably many homeomorphisms force countable classes. -/
theorem of_countable [CountableHomeomorphismGroup X] : SubparacompactSpace X :=
  of_small NetworkMultiplicity.countable

/-- Commuting homeomorphisms force classes of size at most two. -/
theorem of_abelian [AbelianHomeomorphismGroup X] : SubparacompactSpace X :=
  of_small NetworkMultiplicity.abelian

/-- Torsion forces finite classes. -/
theorem of_torsion [TorsionHomeomorphismGroup X] : SubparacompactSpace X :=
  of_small NetworkMultiplicity.torsion

/-- A countable dispersion set forces countable classes. -/
theorem of_dispersion [HasCountableDispersionSet X] : SubparacompactSpace X :=
  of_small NetworkMultiplicity.dispersion

/-- Infinite classes contain nontrivial convergent sequences. -/
theorem of_sequence (h : ¬ HasNontrivialConvergentSequence X) : SubparacompactSpace X :=
  of_small (NetworkMultiplicity.sequence h)

end TopologyByExample.Burke
