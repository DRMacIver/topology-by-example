/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.SigmaCompact
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Paracompactness

/-!
# Covering properties of products

Let `Y` be a sigma-compact, locally compact Hausdorff space. If `X` is metacompact, countably
metacompact or countably paracompact, then so is `X × Y`. The last two statements also hold if `X`
is sequential and `Y` is countably compact, because the projection to `X` is then closed.

The space `Y` has a locally finite open cover `S` whose members lie in compact sets `K n`. The
sets of points `x` for which finitely many members of a given cover of `X × Y` contain
`{x} × K n` form an open cover of `X`. A refinement of that cover, for each `n`, cuts the strips
`X × S n` into the required refinement of the original cover.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.ProductCovering

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The points whose slice over `K` is covered by the family `F`. -/
def tube (K : Set Y) (F : Set (Set (X × Y))) : Set X := {x | ∀ y ∈ K, (x, y) ∈ ⋃₀ F}

theorem isOpen_tube {K : Set Y} (hK : IsCompact K) {F : Set (Set (X × Y))}
    (hF : ∀ u ∈ F, IsOpen u) : IsOpen (tube K F) := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨u, v, hu, -, hxu, hKv, h⟩ := generalized_tube_lemma (isCompact_singleton (x := x)) hK
    (isOpen_sUnion hF) (by rintro ⟨a, y⟩ ⟨rfl, hy⟩; exact hx y hy)
  exact Filter.mem_of_superset (hu.mem_nhds (hxu rfl)) fun a ha y hy ↦ h ⟨ha, hKv hy⟩

/-- The finite subfamilies of a family. -/
def finiteFamilies (U : Set (Set (X × Y))) : Set (Set (Set (X × Y))) := {F | F.Finite ∧ F ⊆ U}

theorem sUnion_tubes {K : Set Y} (hK : IsCompact K) {U : Set (Set (X × Y))}
    (hUo : ∀ u ∈ U, IsOpen u) (hU : ⋃₀ U = univ) :
    ⋃₀ (tube K '' finiteFamilies U) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨F, hFU, hFf, hF⟩ := (isCompact_singleton (x := x)).prod hK
    |>.elim_finite_subcover_image (c := id) hUo
      (by simpa only [id, ← sUnion_eq_biUnion, hU] using subset_univ _)
  refine ⟨_, mem_image_of_mem _ ⟨hFf, hFU⟩, fun y hy ↦ ?_⟩
  simpa only [id, ← sUnion_eq_biUnion] using hF (show (x, y) ∈ ({x} : Set X) ×ˢ K from ⟨rfl, hy⟩)

/-- The pieces of the strips `X × S n` cut out by families `W n` of subsets of `X` and the
finite families of sets assigned to their members. -/
def pieces (S : ℕ → Set Y) (W : ℕ → Set (Set X)) (F : ℕ → Set X → Set (Set (X × Y))) :
    Set (Set (X × Y)) :=
  {r | ∃ n, ∃ w ∈ W n, ∃ u ∈ F n w, r = w ×ˢ S n ∩ u}

variable {S K : ℕ → Set Y} {W : ℕ → Set (Set X)} {F : ℕ → Set X → Set (Set (X × Y))}
  {U : Set (Set (X × Y))}

theorem isOpen_pieces (hS : ∀ n, IsOpen (S n)) (hW : ∀ n, ∀ w ∈ W n, IsOpen w)
    (hUo : ∀ u ∈ U, IsOpen u) (hF : ∀ n, ∀ w ∈ W n, F n w ⊆ U) :
    ∀ r ∈ pieces S W F, IsOpen r := by
  rintro _ ⟨n, w, hw, u, hu, rfl⟩
  exact ((hW n w hw).prod (hS n)).inter (hUo u (hF n w hw hu))

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem sUnion_pieces (hSK : ∀ n, S n ⊆ K n) (hS : ⋃ n, S n = univ)
    (hW : ∀ n, ⋃₀ W n = univ) (hF : ∀ n, ∀ w ∈ W n, w ⊆ tube (K n) (F n w)) :
    ⋃₀ pieces S W F = univ := by
  refine eq_univ_of_forall fun ⟨x, y⟩ ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hS.symm ▸ mem_univ y : y ∈ ⋃ n, S n)
  obtain ⟨w, hw, hxw⟩ := mem_sUnion.mp (hW n ▸ mem_univ x : x ∈ ⋃₀ W n)
  obtain ⟨u, hu, hxu⟩ := hF n w hw hxw y (hSK n hn)
  exact ⟨_, ⟨n, w, hw, u, hu, rfl⟩, ⟨hxw, hn⟩, hxu⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem pieces_refine (hF : ∀ n, ∀ w ∈ W n, F n w ⊆ U) :
    ∀ r ∈ pieces S W F, ∃ u ∈ U, r ⊆ u := by
  rintro _ ⟨n, w, hw, u, hu, rfl⟩
  exact ⟨u, hF n w hw hu, inter_subset_right⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem finite_pieces_meeting {A : Set X} {B : Set Y} (hB : {n | (S n ∩ B).Nonempty}.Finite)
    (hA : ∀ n ∈ {n | (S n ∩ B).Nonempty}, {w ∈ W n | (w ∩ A).Nonempty}.Finite)
    (hF : ∀ n, ∀ w ∈ W n, (F n w).Finite) :
    {r ∈ pieces S W F | (r ∩ A ×ˢ B).Nonempty}.Finite := by
  refine (hB.biUnion fun n hn ↦ (hA n hn).biUnion fun w hw ↦
    (hF n w hw.1).image fun u ↦ w ×ˢ S n ∩ u).subset ?_
  rintro _ ⟨⟨n, w, hw, u, hu, rfl⟩, ⟨x, y⟩, ⟨⟨hx, hy⟩, -⟩, hxA, hyB⟩
  exact mem_biUnion (x := n) ⟨y, hy, hyB⟩ (mem_biUnion (x := w) ⟨hw, x, hx, hxA⟩ ⟨u, hu, rfl⟩)

/-- A sigma-compact, locally compact Hausdorff space has a locally finite open cover by sets
contained in compact sets. -/
theorem exists_strips [T2Space Y] [SigmaCompactSpace Y] [WeaklyLocallyCompactSpace Y] :
    ∃ S K : ℕ → Set Y, (∀ n, IsOpen (S n)) ∧ (∀ n, IsCompact (K n)) ∧ (∀ n, S n ⊆ K n) ∧
      ⋃ n, S n = univ ∧ LocallyFinite S := by
  let E : CompactExhaustion Y := default
  let J : ℕ → Set Y := fun n ↦ n.casesOn ∅ E
  have hJc : ∀ n, IsClosed (J n) := fun n ↦ by
    cases n with
    | zero => exact isClosed_empty
    | succ n => exact (E.isCompact n).isClosed
  have hJ : ∀ n, J n ⊆ interior (E n) := fun n ↦ by
    cases n with
    | zero => exact empty_subset _
    | succ n => exact E.subset_interior_succ n
  refine ⟨fun n ↦ interior (E (n + 1)) \ J n, fun n ↦ E (n + 1),
    fun n ↦ isOpen_interior.sdiff (hJc n), fun n ↦ E.isCompact _,
    fun n ↦ sdiff_subset.trans interior_subset, eq_univ_of_forall fun y ↦ ?_, fun y ↦ ?_⟩
  · refine mem_iUnion.mpr ⟨E.find y, E.subset_interior_succ _ (E.mem_find y), fun hy ↦ ?_⟩
    generalize hn : E.find y = n at hy
    cases n with
    | zero => exact hy
    | succ n => exact absurd (E.mem_iff_find_le.mp hy) (by omega)
  · obtain ⟨m, hm⟩ := E.exists_mem_nhds y
    refine ⟨E m, hm, (finite_le_nat m).subset ?_⟩
    rintro n ⟨z, ⟨-, hz⟩, hzm⟩
    by_contra hlt
    refine hz ?_
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt (not_le.mp hlt)
    exact E.subset (by omega) hzm

omit [TopologicalSpace Y] in
/-- The strips, tubes and refinements needed for all three theorems. -/
theorem exists_choice (hKo : ∀ n, ∀ F ∈ finiteFamilies U, IsOpen (tube (K n) F))
    (hKU : ∀ n, ⋃₀ (tube (K n) '' finiteFamilies U) = univ)
    {P : Set (Set X) → Prop}
    (h : ∀ V : Set (Set X), (U.Countable → V.Countable) → (∀ v ∈ V, IsOpen v) → ⋃₀ V = univ →
      ∃ W : Set (Set X), (∀ w ∈ W, IsOpen w) ∧ ⋃₀ W = univ ∧ P W ∧ ∀ w ∈ W, ∃ v ∈ V, w ⊆ v) :
    ∃ (W : ℕ → Set (Set X)) (F : ℕ → Set X → Set (Set (X × Y))),
      (∀ n, ∀ w ∈ W n, IsOpen w) ∧ (∀ n, ⋃₀ W n = univ) ∧ (∀ n, P (W n)) ∧
      (∀ n, ∀ w ∈ W n, F n w ⊆ U) ∧ (∀ n, ∀ w ∈ W n, (F n w).Finite) ∧
      ∀ n, ∀ w ∈ W n, w ⊆ tube (K n) (F n w) := by
  choose W hWo hW hP hWV using fun n ↦ h (tube (K n) '' finiteFamilies U)
    (fun hc ↦ (countable_ofPred_finite_subset hc).image _)
    (forall_mem_image.mpr (hKo n)) (hKU n)
  have : ∀ n, ∀ w ∈ W n, ∃ F ∈ finiteFamilies U, w ⊆ tube (K n) F := fun n w hw ↦ by
    simpa using hWV n w hw
  choose! F hF hwF using this
  exact ⟨W, F, hWo, hW, hP, fun n w hw ↦ (hF n w hw).2, fun n w hw ↦ (hF n w hw).1, hwF⟩

omit [TopologicalSpace X] in
private theorem pointFinite {W : Set (Set X)} (hW : ∀ x, {w : W | x ∈ (w : Set X)}.Finite)
    (x : X) : {w ∈ W | (w ∩ {x}).Nonempty}.Finite := by
  refine ((hW x).image Subtype.val).subset ?_
  rintro w ⟨hw, y, hy, rfl⟩
  exact ⟨⟨w, hw⟩, hy, rfl⟩

omit [TopologicalSpace X] in
private theorem pointFinite_pieces (hS : LocallyFinite S)
    (hW : ∀ n x, {w : W n | x ∈ (w : Set X)}.Finite) (hF : ∀ n, ∀ w ∈ W n, (F n w).Finite)
    (z : X × Y) : {r : pieces S W F | z ∈ (r : Set (X × Y))}.Finite := by
  have h := finite_pieces_meeting (A := {z.1}) (B := {z.2})
    ((hS.point_finite z.2).subset fun n ⟨y, hy, hz⟩ ↦ (mem_singleton_iff.mp hz) ▸ hy)
    (fun n _ ↦ pointFinite (hW n) z.1) hF
  exact (h.preimage Subtype.val_injective.injOn).subset fun r hr ↦ ⟨r.property, z, hr, rfl, rfl⟩

private theorem locallyFinite_pieces (hSf : LocallyFinite S)
    (hW : ∀ n, LocallyFinite fun w : W n ↦ (w : Set X)) (hF : ∀ n, ∀ w ∈ W n, (F n w).Finite) :
    LocallyFinite fun r : pieces S W F ↦ (r : Set (X × Y)) := by
  refine locallyFinite_subtype_iff.mpr fun ⟨x, y⟩ ↦ ?_
  obtain ⟨B, hB, hBf⟩ := hSf y
  choose A hA hAf using fun n ↦ locallyFinite_subtype_iff.mp (hW n) x
  refine ⟨(⋂ n ∈ {n | (S n ∩ B).Nonempty}, A n) ×ˢ B,
    prod_mem_nhds ((Filter.biInter_mem hBf).mpr fun n _ ↦ hA n) hB,
    finite_pieces_meeting hBf (fun n hn ↦ (hAf n).subset fun w hw ↦ ⟨hw.1, hw.2.mono ?_⟩) hF⟩
  exact inter_subset_inter_right _ (biInter_subset_of_mem hn)

section Strips

variable [T2Space Y] [SigmaCompactSpace Y] [WeaklyLocallyCompactSpace Y]

/-- The product of a metacompact space and a sigma-compact, locally compact Hausdorff space is
metacompact. -/
theorem metacompactSpace_prod [hX : MetacompactSpace X] : MetacompactSpace (X × Y) := by
  obtain ⟨S, K, hSo, hK, hSK, hS, hSf⟩ := exists_strips (Y := Y)
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨W, F, hWo, hW, hP, hFU, hFf, hwF⟩ := exists_choice
    (fun n F hF ↦ isOpen_tube (hK n) fun u hu ↦ hUo u (hF.2 hu))
    (fun n ↦ sUnion_tubes (hK n) hUo hU)
    (P := fun W ↦ ∀ x, {w : W | x ∈ (w : Set X)}.Finite)
    fun V _ hVo hV ↦ hX.pointFinite_refinement V hVo hV
  exact ⟨pieces S W F, isOpen_pieces hSo hWo hUo hFU, sUnion_pieces hSK hS hW hwF,
    pointFinite_pieces hSf hP hFf, pieces_refine hFU⟩

/-- The product of a countably metacompact space and a sigma-compact, locally compact Hausdorff
space is countably metacompact. -/
theorem countablyMetacompactSpace_prod [hX : CountablyMetacompactSpace X] :
    CountablyMetacompactSpace (X × Y) := by
  obtain ⟨S, K, hSo, hK, hSK, hS, hSf⟩ := exists_strips (Y := Y)
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  obtain ⟨W, F, hWo, hW, hP, hFU, hFf, hwF⟩ := exists_choice
    (fun n F hF ↦ isOpen_tube (hK n) fun u hu ↦ hUo u (hF.2 hu))
    (fun n ↦ sUnion_tubes (hK n) hUo hU)
    (P := fun W ↦ ∀ x, {w : W | x ∈ (w : Set X)}.Finite)
    fun V hVc hVo hV ↦ hX.pointFinite_refinement V (hVc hUc) hVo hV
  exact ⟨pieces S W F, isOpen_pieces hSo hWo hUo hFU, sUnion_pieces hSK hS hW hwF,
    pointFinite_pieces hSf hP hFf, pieces_refine hFU⟩

/-- The product of a countably paracompact space and a sigma-compact, locally compact Hausdorff
space is countably paracompact. -/
theorem countablyParacompactSpace_prod [hX : CountablyParacompactSpace X] :
    CountablyParacompactSpace (X × Y) := by
  obtain ⟨S, K, hSo, hK, hSK, hS, hSf⟩ := exists_strips (Y := Y)
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  obtain ⟨W, F, hWo, hW, hP, hFU, hFf, hwF⟩ := exists_choice
    (fun n F hF ↦ isOpen_tube (hK n) fun u hu ↦ hUo u (hF.2 hu))
    (fun n ↦ sUnion_tubes (hK n) hUo hU)
    (P := fun W ↦ LocallyFinite fun w : W ↦ (w : Set X))
    fun V hVc hVo hV ↦ hX.locallyFinite_refinement V (hVc hUc) hVo hV
  exact ⟨pieces S W F, isOpen_pieces hSo hWo hUo hFU, sUnion_pieces hSK hS hW hwF,
    locallyFinite_pieces hSf hP hFf, pieces_refine hFU⟩

end Strips

/-! ### Countably compact factors -/

section CountablyCompact

variable [SequentialSpace X] [CountablyCompactSpace Y]

/-- The projection along a countably compact factor onto a sequential space is closed. -/
theorem isClosedMap_fst_of_countablyCompactSpace : IsClosedMap (Prod.fst : X × Y → X) := by
  intro A hA
  refine IsSeqClosed.isClosed fun x a hx ha ↦ ?_
  choose p hp hpx using hx
  obtain ⟨y, -, hy⟩ := isCountablyCompact_iff_seq_clusterPt.mp
    (isCountablyCompact_univ_iff.mpr ‹CountablyCompactSpace Y›) (fun n ↦ (p n).2)
    (Filter.Eventually.of_forall fun _ ↦ mem_univ _)
  refine ⟨(a, y), hA.closure_subset (mem_closure_iff_nhds.mpr fun t ht ↦ ?_), rfl⟩
  obtain ⟨u, hu, v, hv, h⟩ := mem_nhds_prod_iff.mp ht
  obtain ⟨n, hnv, hnu⟩ := ((mapClusterPt_iff_frequently.mp hy v hv).and_eventually
    (ha.eventually hu)).exists
  exact ⟨p n, h ⟨by simpa [hpx] using hnu, hnv⟩, hp n⟩

private theorem isOpen_tube_univ {F : Set (Set (X × Y))} (hF : ∀ u ∈ F, IsOpen u) :
    IsOpen (tube univ F) := by
  have h : tube univ F = (Prod.fst '' (⋃₀ F)ᶜ)ᶜ := by
    ext x
    simp [tube]
  rw [h]
  exact (isClosedMap_fst_of_countablyCompactSpace _ (isOpen_sUnion hF).isClosed_compl).isOpen_compl

omit [SequentialSpace X] in
private theorem sUnion_tubes_univ (hUc : U.Countable) (hUo : ∀ u ∈ U, IsOpen u)
    (hU : ⋃₀ U = univ) : ⋃₀ (tube univ '' finiteFamilies U) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨F, hFU, hFf, hF⟩ :=
    (isCountablyCompact_univ_iff.mpr ‹CountablyCompactSpace Y›).elim_finite_subcover_image hUc
      (U := fun u ↦ Prod.mk x ⁻¹' u) (fun u hu ↦ (hUo u hu).preimage (Continuous.prodMk_right x))
      (fun y _ ↦ by
        obtain ⟨u, hu, hy⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ (x, y) : (x, y) ∈ ⋃₀ U)
        exact mem_biUnion hu hy)
  refine ⟨_, mem_image_of_mem _ ⟨hFf, hFU⟩, fun y hy ↦ ?_⟩
  obtain ⟨u, hu, h⟩ := mem_iUnion₂.mp (hF hy)
  exact ⟨u, hu, h⟩

private def one : ℕ → Set Y := fun n ↦ if n = 0 then univ else ∅

omit [CountablyCompactSpace Y] in
private theorem locallyFinite_one : LocallyFinite (one : ℕ → Set Y) := fun _ ↦
  ⟨univ, Filter.univ_mem, (finite_singleton 0).subset fun n ⟨_, h, _⟩ ↦ by
    by_contra hn
    simp [one, show n ≠ 0 from hn] at h⟩

omit [TopologicalSpace Y] [CountablyCompactSpace Y] in
private theorem iUnion_one : ⋃ n, (one n : Set Y) = univ :=
  eq_univ_of_forall fun _ ↦ mem_iUnion.mpr ⟨0, by simp [one]⟩

omit [CountablyCompactSpace Y] in
private theorem isOpen_one (n : ℕ) : IsOpen (one n : Set Y) := by
  unfold one
  split_ifs <;> simp

/-- The product of a sequential countably metacompact space and a countably compact space is
countably metacompact. -/
theorem countablyMetacompactSpace_prod_of_countablyCompactSpace
    [hX : CountablyMetacompactSpace X] : CountablyMetacompactSpace (X × Y) := by
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  obtain ⟨W, F, hWo, hW, hP, hFU, hFf, hwF⟩ := exists_choice (K := fun _ ↦ univ)
    (fun _ F hF ↦ isOpen_tube_univ fun u hu ↦ hUo u (hF.2 hu))
    (fun _ ↦ sUnion_tubes_univ hUc hUo hU) (P := fun W ↦ ∀ x, {w : W | x ∈ (w : Set X)}.Finite)
    fun V hVc hVo hV ↦ hX.pointFinite_refinement V (hVc hUc) hVo hV
  exact ⟨pieces one W F, isOpen_pieces isOpen_one hWo hUo hFU,
    sUnion_pieces (fun _ ↦ subset_univ _) iUnion_one hW hwF,
    pointFinite_pieces locallyFinite_one hP hFf, pieces_refine hFU⟩

/-- The product of a sequential countably paracompact space and a countably compact space is
countably paracompact. -/
theorem countablyParacompactSpace_prod_of_countablyCompactSpace
    [hX : CountablyParacompactSpace X] : CountablyParacompactSpace (X × Y) := by
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  obtain ⟨W, F, hWo, hW, hP, hFU, hFf, hwF⟩ := exists_choice (K := fun _ ↦ univ)
    (fun _ F hF ↦ isOpen_tube_univ fun u hu ↦ hUo u (hF.2 hu))
    (fun _ ↦ sUnion_tubes_univ hUc hUo hU) (P := fun W ↦ LocallyFinite fun w : W ↦ (w : Set X))
    fun V hVc hVo hV ↦ hX.locallyFinite_refinement V (hVc hUc) hVo hV
  exact ⟨pieces one W F, isOpen_pieces isOpen_one hWo hUo hFU,
    sUnion_pieces (fun _ ↦ subset_univ _) iUnion_one hW hwF,
    locallyFinite_pieces locallyFinite_one hP hFf, pieces_refine hFU⟩

/-- The product of a sequential countably compact space and a countably compact space is
countably compact. -/
theorem countablyCompactSpace_prod_of_sequentialSpace [hX : CountablyCompactSpace X] :
    CountablyCompactSpace (X × Y) := by
  refine isCountablyCompact_univ_iff.mp (isCountablyCompact_iff_countable_open_cover'.mpr ?_)
  intro G hGo hG
  have hUo : ∀ u ∈ range G, IsOpen u := forall_mem_range.mpr hGo
  have hU : ⋃₀ range G = univ := by rwa [sUnion_range, ← univ_subset_iff]
  obtain ⟨T, hT, hTf, hTU⟩ := (isCountablyCompact_univ_iff.mpr hX).elim_finite_subcover_image
    (countable_ofPred_finite_subset (countable_range G)) (U := tube univ)
    (fun F hF ↦ isOpen_tube_univ fun u hu ↦ hUo u (hF.2 hu))
    (by rw [← sUnion_image]; exact (sUnion_tubes_univ (countable_range G) hUo hU).ge)
  have hsub : ∀ u ∈ ⋃ F ∈ T, F, ∃ i, G i = u := fun u hu ↦ by
    obtain ⟨F, hF, h⟩ := mem_iUnion₂.mp hu
    exact (hT hF).2 h
  choose! g hg using hsub
  refine ⟨g '' ⋃ F ∈ T, F, (hTf.biUnion fun F hF ↦ (hT hF).1).image g, fun ⟨x, y⟩ _ ↦ ?_⟩
  obtain ⟨F, hF, hx⟩ := mem_iUnion₂.mp (hTU (mem_univ x))
  obtain ⟨u, hu, hxu⟩ := hx y (mem_univ y)
  have hu' : u ∈ ⋃ F ∈ T, F := mem_biUnion hF hu
  exact mem_biUnion (mem_image_of_mem g hu') (by rwa [hg u hu'])

end CountablyCompact

end TopologyByExample.ProductCovering
