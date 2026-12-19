/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Category in locally Hausdorff spaces

In a paracompact locally Hausdorff space every nonempty open set contains
a nonempty open set of points admitting neighbourhoods with arbitrarily
small closures. This controls relatively compact sets there. Applied inside
a compact subspace, it also shows that a compact set of empty interior in
any locally Hausdorff space is nowhere dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.LocallyHausdorffSpace

variable {X : Type*} [TopologicalSpace X]

private theorem chart [LocallyHausdorffSpace X] (x : X) :
    ∃ H : Set X, IsOpen H ∧ x ∈ H ∧ T2Space H := by
  obtain ⟨H, hx, ht⟩ := LocallyHausdorffSpace.out x
  exact ⟨interior H, isOpen_interior, mem_interior_iff_mem_nhds.mpr hx,
    (IsEmbedding.inclusion interior_subset).t2Space⟩

private theorem separate {H : Set X} [T2Space H] (ho : IsOpen H)
    {x y : X} (hx : x ∈ H) (hy : y ∈ H) (hne : x ≠ y) :
    ∃ V : Set X, IsOpen V ∧ y ∈ V ∧ x ∉ closure V := by
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ :=
    t2_separation (show (⟨x, hx⟩ : H) ≠ ⟨y, hy⟩ from fun h ↦ hne (congrArg Subtype.val h))
  have hdis := Set.disjoint_image_of_injective Subtype.val_injective hd
  refine ⟨Subtype.val '' V, ho.isOpenMap_subtypeVal _ hv, mem_image_of_mem _ hyv, ?_⟩
  exact disjoint_left.mp (hdis.closure_right (ho.isOpenMap_subtypeVal _ hu))
    (mem_image_of_mem _ hxu)

private def ShrinksAt (x : X) : Prop :=
  ∀ U : Set X, IsOpen U → x ∈ U → ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ closure V ⊆ U

private theorem shrinksAt_of_separate [ParacompactSpace X] {x : X}
    (h : ∀ y, x ≠ y → ∃ V : Set X, IsOpen V ∧ y ∈ V ∧ x ∉ closure V) : ShrinksAt x := by
  intro U ho hx
  choose V hv hy hn using fun y : ↥(Uᶜ) ↦ h y (fun he ↦ y.property (he ▸ hx))
  obtain ⟨W, hw, hcov, hfin, hsub⟩ :=
    precise_refinement_set ho.isClosed_compl V hv fun y hy' ↦ mem_iUnion.mpr ⟨⟨y, hy'⟩, hy _⟩
  let A := ⋃ y, W y
  have hxa : x ∉ closure A := by
    rw [show A = ⋃ y, W y from rfl, hfin.closure_iUnion]
    exact fun hx' ↦ (mem_iUnion.mp hx').elim fun y hy' ↦ hn y (closure_mono (hsub y) hy')
  refine ⟨(closure A)ᶜ, isClosed_closure.isOpen_compl, hxa, ?_⟩
  have hc : IsClosed Aᶜ := (isOpen_iUnion hw).isClosed_compl
  exact (closure_minimal (compl_le_compl subset_closure) hc).trans
    (compl_subset_comm.mp hcov)

private theorem shrink_region [ParacompactSpace X] [LocallyHausdorffSpace X]
    {U : Set X} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ G ⊆ U, IsOpen G ∧ G.Nonempty ∧ ∀ x ∈ G, ShrinksAt x := by
  classical
  choose H hH hxH ht using chart (X := X)
  obtain ⟨V, hv, hc, hf, hsub⟩ := precise_refinement H hH
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, hxH x⟩)
  obtain ⟨a, ha⟩ := hne
  obtain ⟨T, haT, hfin⟩ := hf a
  let F := hfin.toFinset
  let B := ⋃ i ∈ F, frontier (V i)
  have hb : IsNowhereDense B := by
    refine IsNowhereDense.biUnion fun i _ ↦ isClosed_frontier.isNowhereDense_iff.mpr ?_
    rw [← frontier_compl]
    exact interior_frontier (hv i).isClosed_compl
  let W := U ∩ interior T
  have hw : IsOpen W := ho.inter isOpen_interior
  have hn : (W \ closure B).Nonempty := by
    by_contra h
    have hsub : W ⊆ closure B := sdiff_eq_empty.mp (not_nonempty_iff_eq_empty.mp h)
    exact (show a ∉ interior (closure B) from by rw [show interior (closure B) = ∅ from hb]; simp)
      (interior_maximal hsub hw ⟨ha, mem_interior_iff_mem_nhds.mpr haT⟩)
  refine ⟨_, sdiff_subset.trans inter_subset_left, hw.sdiff isClosed_closure, hn, ?_⟩
  rintro x ⟨hx, hxb⟩
  apply shrinksAt_of_separate
  intro y hxy
  obtain ⟨i, hy⟩ := iUnion_eq_univ_iff.mp hc y
  by_cases hxv : x ∈ closure (V i)
  · obtain ⟨z, hzt, hzv⟩ := mem_closure_iff.mp hxv _ isOpen_interior hx.2
    have hi : i ∈ F := hfin.mem_toFinset.mpr ⟨z, hzv, interior_subset hzt⟩
    have hx' : x ∈ V i := by
      by_contra hn'
      exact hxb (subset_closure (mem_iUnion₂.mpr ⟨i, hi, (hv i).frontier_eq.symm ▸ ⟨hxv, hn'⟩⟩))
    have := ht i
    exact separate (hH i) (hsub i hx') (hsub i hy) hxy
  · exact ⟨V i, hv i, hy, hxv⟩

variable [LocallyHausdorffSpace X]

/-- A compact set with empty interior in a locally Hausdorff space is nowhere dense. -/
theorem nowhereDense_of_isCompact {K : Set X} (hk : IsCompact K) (hi : interior K = ∅) :
    IsNowhereDense K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : LocallyHausdorffSpace K := of_embedding IsEmbedding.subtypeVal
  refine isNowhereDense_iff_disjoint.mpr (disjoint_left.mpr fun x hx hx' ↦ ?_)
  obtain ⟨H, ho, hxH, ht⟩ := chart x
  let W := H ∩ interior (closure K)
  have hw : IsOpen W := ho.inter isOpen_interior
  obtain ⟨G, hg, hgo, ⟨y, hy⟩, hreg⟩ :=
    shrink_region (hw.preimage (continuous_subtypeVal (p := (· ∈ K)))) ⟨⟨x, hx⟩, hxH, hx'⟩
  obtain ⟨V, hv, hyv, hvg⟩ := hreg y hy G hgo hy
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp hv
  let C := Subtype.val '' closure V
  have hc : IsCompact C := isClosed_closure.isCompact.image continuous_subtypeVal
  have hch : C ⊆ H := image_subset_iff.mpr fun _ hz ↦ (hg (hvg hz)).1
  have hf : IsCompact ((Subtype.val : H → X) ⁻¹' C) :=
    IsInducing.subtypeVal.isCompact_preimage' hc (by rwa [Subtype.range_val])
  obtain ⟨F, hF, heF⟩ := isClosed_induced_iff.mp hf.isClosed
  have heq (z : X) (hz : z ∈ H) : z ∈ F ↔ z ∈ C := Set.ext_iff.mp heF ⟨z, hz⟩
  have hsub : U ∩ W ⊆ K := by
    have h1 : (U ∩ W) ∩ K ⊆ F := by
      rintro z ⟨⟨hzU, hzW⟩, hzK⟩
      exact (heq z hzW.1).mpr ⟨⟨z, hzK⟩, subset_closure (he ▸
        (show (⟨z, hzK⟩ : K) ∈ Subtype.val ⁻¹' U from hzU)), rfl⟩
    intro z hz
    have h2 := (hu.inter hw).inter_closure ⟨hz, interior_subset hz.2.2⟩
    obtain ⟨a, _, rfl⟩ := (heq z hz.2.1).mp (closure_minimal h1 hF h2)
    exact a.property
  have hyu : y ∈ Subtype.val ⁻¹' U := he.symm ▸ hyv
  exact (show (interior K).Nonempty from ⟨y.val, interior_maximal hsub (hu.inter hw)
    ⟨hyu, hg hy⟩⟩).ne_empty hi

/-- A locally Hausdorff σ-compact space of second category has a compact neighbourhood. -/
theorem not_nowhere_of_sigmaCompact [SigmaCompactSpace X] (h : ¬ IsMeagre (univ : Set X)) :
    ¬ NowhereLocallyCompactSpace X := by
  intro hn
  apply h
  rw [← iUnion_compactCovering]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  have hc := isCompact_compactCovering X n
  exact nowhereDense_of_isCompact hc (hn.out _ hc)

omit [LocallyHausdorffSpace X] in
private theorem compact_of_relative {A V : Set X}
    (hA : ∀ U : Set (Set X), CoverGames.Legal .point U → ∃ F ⊆ U, F.Finite ∧ A ⊆ ⋃₀ F)
    (ho : IsOpen V) (hd : V ⊆ closure A) (hr : ∀ x ∈ closure V, ShrinksAt x) :
    IsCompact (closure V) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hu hcov ↦ ?_
  let L := {W : Set X | IsOpen W ∧ ∃ i, closure W ⊆ U i}
  have hL : CoverGames.Legal .point (insert (closure V)ᶜ L) := by
    refine ⟨insert_nonempty _ _, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro W (rfl | hw)
      · exact isClosed_closure.isOpen_compl
      · exact hw.1
    · rintro _ ⟨x, rfl⟩
      by_cases hx : x ∈ closure V
      · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
        obtain ⟨W, hw, hxw, hwu⟩ := hr x hx (U i) (hu i) hi
        exact ⟨W, mem_insert_of_mem _ ⟨hw, i, hwu⟩, singleton_subset_iff.mpr hxw⟩
      · exact ⟨_, mem_insert _ _, singleton_subset_iff.mpr hx⟩
  obtain ⟨F, hf, hfin, ha⟩ := hA _ hL
  let G := F ∩ L
  let : Fintype G := (hfin.inter_of_left L).fintype
  choose i hi using fun W : G ↦ W.property.2.2
  have hv : V ∩ A ⊆ ⋃ W : G, W.val := by
    rintro x ⟨hx, hxA⟩
    obtain ⟨W, hw, hxw⟩ := mem_sUnion.mp (ha hxA)
    rcases hf hw with rfl | hw'
    · exact (hxw (subset_closure hx)).elim
    · exact mem_iUnion.mpr ⟨⟨W, hw, hw'⟩, hxw⟩
  refine ⟨Finset.univ.image i, ?_⟩
  calc
    closure V ⊆ closure (V ∩ A) :=
      closure_minimal (fun _ hx ↦ ho.inter_closure ⟨hx, hd hx⟩) isClosed_closure
    _ ⊆ closure (⋃ W : G, W.val) := closure_mono hv
    _ = ⋃ W : G, closure W.val := (locallyFinite_of_finite _).closure_iUnion
    _ ⊆ _ := iUnion_subset fun W ↦ (hi W).trans
      (subset_iUnion₂_of_subset (i W) (Finset.mem_image_of_mem _ (Finset.mem_univ W)) subset_rfl)

/-- In a paracompact locally Hausdorff space, σ-relative compactness and second
category give a compact neighbourhood. -/
theorem not_nowhere_of_paracompact_sigmaRelative [ParacompactSpace X]
    [CoverGames.SigmaRelative X] (h : ¬ IsMeagre (univ : Set X)) :
    ¬ NowhereLocallyCompactSpace X := by
  intro hn
  obtain ⟨A, ha, hrel⟩ := CoverGames.SigmaRelative.out (X := X)
  apply h
  rw [← ha]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  by_contra hnd
  obtain ⟨G, hsub, hg, ⟨x, hx⟩, hr⟩ := shrink_region isOpen_interior
    (show (interior (closure (A n))).Nonempty from ne_empty_iff_nonempty.mp hnd)
  obtain ⟨V, hv, hxv, hvg⟩ := hr x hx G hg hx
  have hc := compact_of_relative (hrel n) hv
    (subset_closure.trans (hvg.trans (hsub.trans interior_subset))) (fun y hy ↦ hr y (hvg hy))
  exact (show (interior (closure V)).Nonempty from
    ⟨x, interior_maximal subset_closure hv hxv⟩).ne_empty (hn.out _ hc)

end TopologyByExample.LocallyHausdorffSpace
