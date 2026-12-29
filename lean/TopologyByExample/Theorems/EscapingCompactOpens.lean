/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.Bases
import Mathlib.Tactic.TypeStar

/-!
# Compact open sets escaping to infinity

A continuous map with compact fibres into a first countable compact Hausdorff space
lets us test noncompactness of closed sets by sequences of compact opens.
Find a point in the target at which every neighbourhood sees the closed
set even after the removal of a compact open neighbourhood of the fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A sequence of compact opens eventually missing every compact set. -/
structure CompactEscape (X : Type*) [TopologicalSpace X] where
  /-- The terms of the sequence. -/
  part : ℕ → Set X
  /-- Each term is open. -/
  isOpen : ∀ n, IsOpen (part n)
  /-- Each term is compact. -/
  isCompact : ∀ n, IsCompact (part n)
  /-- Every compact set is missed from some stage on. -/
  escapes : ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, Disjoint K (part n)

namespace CompactEscape

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

instance : Inhabited (CompactEscape X) :=
  ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ ↦ isCompact_empty,
    fun _ _ ↦ Eventually.of_forall fun _ ↦ disjoint_empty _⟩

variable [PrespectralSpace X] [CompactSpace Y]

/-- For some fibre, removing its compact open neighbourhood still leaves
the image of the given closed set accumulating at the fibre's label. -/
theorem exists_fibre {f : X → Y} (hi : ∀ y, IsCompact (f ⁻¹' {y}))
    {F : Set X} (hc : IsClosed F) (hn : ¬ IsCompact F) :
    ∃ (y : Y) (V : Set X), IsOpen V ∧ IsCompact V ∧ f ⁻¹' {y} ⊆ V ∧
      y ∈ closure (f '' (F \ V)) := by
  choose V hk ho hs _ using fun y : Y ↦
    PrespectralSpace.exists_isCompact_and_isOpen_between (hi y) isOpen_univ (subset_univ _)
  by_contra! h
  let U (y : Y) := (closure (f '' (F \ V y)))ᶜ
  have hm (y : Y) : y ∈ U y := h y _ (ho y) (hk y) (hs y)
  obtain ⟨s, hcov⟩ := isCompact_univ.elim_finite_subcover U
    (fun _ ↦ isClosed_closure.isOpen_compl) fun y _ ↦ mem_iUnion.mpr ⟨y, hm y⟩
  refine hn ((s.finite_toSet.isCompact_biUnion fun y _ ↦ hk y).of_isClosed_subset hc ?_)
  intro x hx
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov (mem_univ (f x)))
  exact mem_iUnion₂.mpr ⟨y, hy, by_contra fun h ↦ hxy (subset_closure ⟨x, ⟨hx, h⟩, rfl⟩)⟩

/-- A closed noncompact set meets every term of some escaping sequence. -/
theorem exists_meeting [T2Space X] [T2Space Y] [FirstCountableTopology Y]
    {f : X → Y} (hf : Continuous f) (hi : ∀ y, IsCompact (f ⁻¹' {y}))
    {F : Set X} (hc : IsClosed F) (hn : ¬ IsCompact F) :
    ∃ E : CompactEscape X, ∀ n, (F ∩ E.part n).Nonempty := by
  obtain ⟨y, V, ho, hk, hs, hy⟩ := exists_fibre hi hc hn
  obtain ⟨U, hu, hb⟩ := (nhds_basis_opens y).exists_antitone_subbasis
  have h (n : ℕ) : ∃ W : Set X, IsOpen W ∧ IsCompact W ∧ W ⊆ (f ⁻¹' U n) \ V ∧
      (F ∩ W).Nonempty := by
    obtain ⟨_, hU, x, ⟨hx, hv⟩, rfl⟩ := mem_closure_iff.mp hy _ (hu n).2 (hu n).1
    obtain ⟨W, hw, hm, hs⟩ := PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
      (show x ∈ (f ⁻¹' U n) \ V from ⟨hU, hv⟩) (((hu n).2.preimage hf).sdiff hk.isClosed)
    exact ⟨W, hw.1, hw.2, hs, x, hx, hm⟩
  choose W hw hcomp hsub hmeet using h
  refine ⟨⟨W, hw, hcomp, ?_⟩, hmeet⟩
  intro K hK
  have hd : y ∈ (f '' (K \ V))ᶜ := by
    rintro ⟨x, hx, hxy⟩
    exact hx.2 (hs hxy)
  obtain ⟨m, hm⟩ := hb.mem_iff.mp
    (((hK.diff ho).image hf).isClosed.isOpen_compl.mem_nhds hd)
  filter_upwards [eventually_ge_atTop m] with n hn
  exact disjoint_left.mpr fun x hx hxW ↦
    hm (hb.antitone hn (hsub n hxW).1) ⟨x, ⟨hx, (hsub n hxW).2⟩, rfl⟩

end CompactEscape

end TopologyByExample
