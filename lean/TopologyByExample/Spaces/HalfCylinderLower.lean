/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfCylinderTopology
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.ShrinkingLemma
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# A lower bound on the dimension of a half-cylinder remainder

A shrinking of a finite open cover on the remainder extends, with the same
order bound, to an open family covering a neighbourhood of the remainder.
Such a neighbourhood contains a whole section of the cylinder. Application
to covers pulled back along the extended projection yields the lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology unitInterval

namespace TopologyByExample.HalfCylinder

private theorem shrink_near_closed {Y : Type*} [TopologicalSpace Y] [NormalSpace Y]
    {S : Set Y} [NormalSpace S] (hs : IsClosed S) {n : ℕ} (hd : CoveringDimLe S n)
    {m : ℕ} (U : Fin m → Set Y) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ V : Fin m → Set Y, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧ S ⊆ ⋃ i, V i ∧
      ∀ y, {i | y ∈ V i}.ncard ≤ n + 1 := by
  obtain ⟨V, hV, hVU, hVc, hVo⟩ := hd m (fun i ↦ Subtype.val ⁻¹' U i)
    (fun i ↦ (ho i).preimage continuous_subtypeVal) (by rw [← preimage_iUnion, hc, preimage_univ])
  obtain ⟨T, hTc, -, hTV⟩ := exists_iUnion_eq_closure_subset hV (fun _ ↦ toFinite _) hVc
  let F (i : Fin m) := Subtype.val '' closure (T i)
  have hF (i) : IsClosed (F i) := hs.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
  have hFU (i) : F i ⊆ U i := image_subset_iff.mpr ((hTV i).trans (hVU i))
  have hFo (y : Y) : {i | y ∈ F i}.ncard ≤ n + 1 := by
    by_cases hy : y ∈ S
    · refine (ncard_le_ncard ?_ (toFinite _)).trans (hVo ⟨y, hy⟩)
      rintro i ⟨z, hz, rfl⟩
      exact hTV i hz
    · have he : {i | y ∈ F i} = ∅ := by
        refine eq_empty_of_forall_notMem ?_
        rintro i ⟨z, _, rfl⟩
        exact hy z.property
      rw [he, ncard_empty]
      exact Nat.zero_le _
  obtain ⟨W, hW, hFW, hWU, hWo⟩ := CWComplexes.normal_open_swelling F U hF ho hFU hFo
  refine ⟨W, hW, hWU, fun y hy ↦ ?_, hWo⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hTc ⟨y, hy⟩
  exact mem_iUnion.mpr ⟨i, hFW i ⟨⟨y, hy⟩, subset_closure hi, rfl⟩⟩

/-- A neighbourhood of the remainder contains all points on some horizontal section. -/
theorem exists_section (K : Type) [TopologicalSpace K] [CompactSpace K]
    {W : Set (StoneCech (Base K))} (ho : IsOpen W) (hs : (range stoneCechUnit)ᶜ ⊆ W) :
    ∃ t : Ici (0 : ℝ), ∀ x : K, stoneCechUnit (t, x) ∈ W := by
  let T (r : ℝ) := closure (stoneCechUnit '' {x : Base K | r ≤ x.1.val})
  have ha : Antitone T := fun _ _ h ↦ closure_mono (image_mono fun _ hx ↦ h.trans hx)
  rw [remainder_eq_iInter K] at hs
  obtain ⟨r, hr⟩ := ho.isClosed_compl.isCompact.elim_directed_family_closed T
    (fun _ ↦ isClosed_closure) (disjoint_compl_left_iff_subset.mpr hs) ha.directed_ge
  refine ⟨⟨max r 0, le_max_right _ _⟩, fun x ↦ (disjoint_compl_left_iff_subset.mp hr) ?_⟩
  exact subset_closure (mem_image_of_mem _ (show r ≤ max r 0 from le_max_left _ _))

/-- The dimension of the cross section is bounded by that of the remainder. -/
theorem coveringDimLe_section (K : Type) [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {n : ℕ} (hd : CoveringDimLe (Space K) n) : CoveringDimLe K n := by
  intro m U ho hc
  have hp : Continuous (Prod.snd : Base K → K) := continuous_snd
  let π := stoneCechExtend hp
  obtain ⟨V, hV, hVU, hVc, hVo⟩ := shrink_near_closed (isClosed_remainder K) hd
    (fun i ↦ π ⁻¹' U i) (fun i ↦ (ho i).preimage (continuous_stoneCechExtend hp))
    (by rw [← preimage_iUnion, hc, preimage_univ])
  obtain ⟨t, ht⟩ := exists_section K (isOpen_iUnion hV) hVc
  let j : K → StoneCech (Base K) := fun x ↦ stoneCechUnit (t, x)
  have hj : Continuous j := continuous_stoneCechUnit.comp (continuous_const.prodMk continuous_id)
  have he (x : K) : π (j x) = x := congrFun (stoneCechExtend_extends hp) (t, x)
  refine ⟨fun i ↦ j ⁻¹' V i, fun i ↦ (hV i).preimage hj, fun i x hx ↦ ?_,
    ?_, fun x ↦ hVo (j x)⟩
  · have h : π (j x) ∈ U i := hVU i hx
    rwa [he] at h
  · rw [← preimage_iUnion]
    exact eq_univ_of_forall ht

/-- The remainders of half-cylinders over finite cubes have unbounded covering dimension. -/
theorem not_coveringDimLe (n : ℕ) :
    ¬CoveringDimLe (Space (Fin (n + 1) → I)) n :=
  fun h ↦ PolishSpaces.not_coveringDimLe_fin_unitInterval n (coveringDimLe_section _ h)

/-- The remainder over the square has dimension at least two. -/
theorem not_dimAtMostOne : ¬DimAtMostOneSpace (Space (Fin 2 → I)) :=
  fun h ↦ not_coveringDimLe 1 h.out

end TopologyByExample.HalfCylinder
