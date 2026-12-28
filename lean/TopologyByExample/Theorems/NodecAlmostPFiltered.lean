/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecCategory
public import TopologyByExample.Theorems.SubmaximalFiltered
import all TopologyByExample.Theorems.SubmaximalFiltered

/-!
# Well-filteredness of nodec almost P-spaces

A compact subset has only finitely many points whose singletons are
nowhere dense. Once those are discarded, interiors of point closures
supply a finite list of tests for saturated sets meeting the compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In Baire almost P-spaces meagre sets are nowhere dense. -/
theorem AlmostPSpace.nowhereDense_of_meagre [BaireSpace X] (ha : AlmostPSpace X)
    {A : Set X} (hm : IsMeagre A) : IsNowhereDense A := by
  obtain ⟨D, hd, hg, hh⟩ := mem_residual.mp hm
  have h : Dense (interior Aᶜ) := (ha.dense_interior hg hh).mono (interior_mono hd)
  rw [interior_compl] at h
  exact interior_eq_empty_iff_dense_compl.mpr h

/-- Each compact set has only finitely many points whose singletons
are nowhere dense. -/
theorem NodecSpace.finite_nowhereDense_singletons (h : NodecSpace X) (ha : AlmostPSpace X)
    {K : Set X} (hk : IsCompact K) : {x ∈ K | IsNowhereDense ({x} : Set X)}.Finite := by
  have := h.baire_of_almostP ha
  by_contra hinf
  obtain ⟨A, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  have hm : IsMeagre A := by
    simpa using isMeagre_biUnion hc (f := fun x ↦ ({x} : Set X))
      (fun x hx ↦ (hs hx).2.isMeagre)
  have hn := ha.nowhereDense_of_meagre hm
  exact hi ((hk.of_isClosed_subset (h A hn) (fun _ hx ↦ (hs hx).1)).finite
    (NodecSpace.iff_discrete.mp h A hn))

/-- If each compact set contains only finitely many points with
nowhere dense singletons, then the space is well-filtered. -/
theorem wellFiltered_of_finite_nowhereDense_singletons
    (hf : ∀ K : Set X, IsCompact K → {x ∈ K | IsNowhereDense ({x} : Set X)}.Finite) :
    WellFilteredSpace X := by
  refine ⟨fun 𝒦 hn hd hk U ho hu ↦ ?_⟩
  obtain ⟨K, hK⟩ := hn
  have hfin := hf (K \ U) ((hk K hK).1.diff ho)
  obtain ⟨L, hL, hdis⟩ := SubmaximalSpace.avoid ⟨K, hK⟩ hd hu hfin fun _ hx ↦ hx.1.2
  obtain ⟨M, hM, hmk, hml⟩ := hd K hK L hL
  let V (x : X) := interior (closure ({x} : Set X))
  have hcov : M \ U ⊆ ⋃ x ∈ M \ U, V x := by
    intro x hx
    refine mem_iUnion₂.mpr ⟨x, hx, ?_⟩
    by_contra hno
    refine disjoint_left.mp hdis ⟨⟨hmk hx.1, hx.2⟩, ?_⟩ (hml hx.1)
    refine isNowhereDense_iff_forall_notMem_nhds.mpr ?_
    rintro _ rfl hn
    exact hno (mem_interior_iff_mem_nhds.mpr hn)
  obtain ⟨F, hs, hf, hF⟩ := ((hk M hM).1.diff ho).elim_finite_subcover_image
    (fun _ _ ↦ isOpen_interior) hcov
  obtain ⟨N, hN, hdis'⟩ := SubmaximalSpace.avoid ⟨K, hK⟩ hd hu hf fun _ hx ↦ (hs hx).2
  obtain ⟨P, hP, hpm, hpn⟩ := hd M hM N hN
  refine ⟨P, hP, fun x hx ↦ ?_⟩
  by_contra hno
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hF ⟨hpm hx, hno⟩)
  exact disjoint_left.mp hdis' hy
    (isSaturated_iff_forall_specLE.mp (hk N hN).2 x (hpn hx) y (interior_subset hxy))

/-- The well-filtered property needs no separation assumption here. -/
theorem NodecSpace.wellFiltered_of_almostP (h : NodecSpace X) (ha : AlmostPSpace X) :
    WellFilteredSpace X :=
  wellFiltered_of_finite_nowhereDense_singletons fun _ hk ↦ h.finite_nowhereDense_singletons ha hk

end TopologyByExample
