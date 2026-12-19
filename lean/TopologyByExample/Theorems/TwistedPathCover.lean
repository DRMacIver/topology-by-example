/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedPathLight
import TopologyByExample.Theorems.ForcingBaseTwin092
import Mathlib.Topology.Baire.Lemmas

/-!
# Countable transversals on closed covers

A countable closed cover of a nondegenerate continuum has a member containing
a nondegenerate subcontinuum. Thus the countable sets meeting the subcontinua of
individual pieces can be assembled without requiring any agreement on overlaps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Crossing

/-- A nonempty open subset of a nondegenerate continuum contains a nondegenerate
subcontinuum, by boundary bumping. -/
theorem exists_subcontinuum_of_open {K : Type*} [TopologicalSpace K] [CompactSpace K]
    [ConnectedSpace K] [T2Space K] [Nontrivial K] {U : Set K} (ho : IsOpen U)
    (hu : U.Nonempty) :
    ∃ L : Set K, L ⊆ U ∧ IsCompact L ∧ IsConnected L ∧ L.Nontrivial := by
  obtain ⟨x, hx⟩ := hu
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨H, hh, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    ((ho.inter isClosed_singleton.isOpen_compl).mem_nhds
      (show x ∈ U ∩ ({y} : Set K)ᶜ from ⟨hx, hy.symm⟩))
  let C := connectedComponentIn ((univ : Set K) \ Hᶜ) x
  have hx' : x ∈ (univ : Set K) \ Hᶜ := ⟨trivial, fun h ↦ h (mem_of_mem_nhds hh)⟩
  have hy' : y ∈ Hᶜ := fun h ↦ (hs h).2 rfl
  obtain ⟨z, hz, hz'⟩ := connectedComponentIn_diff_inter_closure_nonempty
    isPreconnected_univ isCompact_univ hc.isOpen_compl ⟨y, trivial, hy'⟩ hx'
  have hxC : x ∈ C := mem_connectedComponentIn hx'
  have hCH : C ⊆ H := fun a ha ↦ not_not.mp (connectedComponentIn_subset _ _ ha).2
  have hne : z ≠ x := by
    rintro rfl
    exact (mem_closure_iff_nhds.mp hz' H hh).elim fun _ h ↦ h.2 h.1
  exact ⟨closure C, (closure_minimal hCH hc).trans (hs.trans inter_subset_left),
    isClosed_closure.isCompact,
    ⟨⟨x, subset_closure hxC⟩, isPreconnected_connectedComponentIn.closure⟩,
    z, subset_closure hz, x, subset_closure hxC, hne⟩

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- A countable closed cover of a set by pieces with countable transversals
gives a countable transversal of that set. -/
theorem HasCountableTransversal.of_closed_cover {ι : Type*} [Countable ι]
    {F : Set X} {P : ι → Set X} (hc : ∀ i, IsClosed (P i)) (hs : F ⊆ ⋃ i, P i)
    (ht : ∀ i, HasCountableTransversal (P i)) : HasCountableTransversal F := by
  choose D _ cd hit using ht
  refine ⟨(⋃ i, D i) ∩ F, inter_subset_right, (countable_iUnion cd).mono inter_subset_left, ?_⟩
  rintro K hk hkc hkn ⟨a, ha, b, hb, hn⟩
  let : CompactSpace K := isCompact_iff_compactSpace.mp hkc
  let : ConnectedSpace K := isConnected_iff_connectedSpace.mp hkn
  let : Nontrivial K := ⟨⟨⟨a, ha⟩, ⟨b, hb⟩, fun e ↦ hn (congrArg Subtype.val e)⟩⟩
  have hcover : (⋃ i, (Subtype.val : K → X) ⁻¹' P i) = univ := by
    rw [← preimage_iUnion]
    exact eq_univ_of_forall fun x ↦ hs (hk x.property)
  obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed
    (fun i ↦ (hc i).preimage continuous_subtypeVal) hcover
  obtain ⟨L, hl, hcl, hcn, hnl⟩ := exists_subcontinuum_of_open isOpen_interior hi
  have hsub : Subtype.val '' L ⊆ P i :=
    image_subset_iff.mpr (hl.trans interior_subset)
  obtain ⟨x, hx, hxL⟩ := hit i _ hsub (hcl.image continuous_subtypeVal)
    (hcn.image _ continuous_subtypeVal.continuousOn) (hnl.image Subtype.val_injective)
  have hxK := Subtype.coe_image_subset K L hxL
  exact ⟨x, ⟨mem_iUnion_of_mem i hx, hk hxK⟩, hxK⟩

/-- Under open colouring it suffices that each fibre is covered by countably
many closed sets, each separately admitting a light real function with
countable level sets at a dense set of heights. -/
theorem locallyPathConnectedSpace_of_piecewise_light [CompactSpace X]
    [PerfectlyNormalSpace X] [LocallyConnectedSpace X]
    {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y] {p : X → Y}
    (oca : SetTheory.OCA) (hp : Continuous p)
    (h : ∀ y, ∃ P : ℕ → Set X, (∀ n, IsClosed (P n)) ∧ p ⁻¹' {y} ⊆ ⋃ n, P n ∧
      ∀ n, ∃ g : P n → ℝ, Continuous g ∧ (∀ r, IsTotallyDisconnected (g ⁻¹' {r})) ∧
        Dense {r | (g ⁻¹' {r}).Countable}) : LocallyPathConnectedSpace X := by
  apply locallyPathConnectedSpace_of_countable_transversals oca hp
  intro y
  obtain ⟨P, hc, hs, hP⟩ := h y
  apply HasCountableTransversal.of_closed_cover hc hs
  intro n
  obtain ⟨g, hg, hl, hd⟩ := hP n
  exact HasCountableTransversal.of_light hg hl hd

end TopologyByExample.Crossing
