/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveTestsPower
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.DispersionSetOnlyMainClosures

/-!
# Compact tests by countable separation at closed points

Only countable closed discrete sets occur in the sequential argument for varying
a closed specialisation continuously. The resulting compact set of closed points
inherits the ambient dimension bound even when it is not closed. Moving to this
set at the last instant gives a factorisation up to homotopy.

The sequence argument is adapted from the one for arbitrary closed discrete sets
in `OrbitIntervals.continuous_closed_specializations`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CurveTests

variable {X : Type*} [TopologicalSpace X]

/-- Separate a closed point from each countable closed discrete set missing it. -/
@[expose] def Separates (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (D : Set X), IsClosed ({x} : Set X) → IsClosed D → IsDiscrete D →
    D.Countable → x ∉ D → SeparatedNhds ({x} : Set X) D

/-- Pseudonormality suffices since the singleton is countable. -/
theorem separates_of_pseudonormal [PseudonormalSpace X] : Separates X :=
  fun x _ hx hd _ _ hn ↦ PseudonormalSpace.out (countable_singleton x) hx hd
    (disjoint_singleton_left.mpr hn)

/-- Collectionwise Hausdorffness suffices by expanding the union with the point. -/
theorem separates_of_collectionwiseHausdorff [CollectionwiseHausdorffSpace X] :
    Separates X := by
  intro x D hx hd hi _ hn
  let E := D ∪ {x}
  have he : IsDiscrete E := hi.union subsingleton_singleton.isDiscrete hd hx
  obtain ⟨U, ho, hu, hdis⟩ := CollectionwiseHausdorffSpace.expand E (hd.union hx) he
  let i : E := ⟨x, Or.inr rfl⟩
  refine ⟨U i, ⋃ j ≠ i, U j, ho i, isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ho j,
    singleton_subset_iff.mpr (hu i), fun y hy ↦ ?_, disjoint_left.mpr ?_⟩
  · let j : E := ⟨y, Or.inl hy⟩
    have hji : j ≠ i := fun eq ↦ hn ((show y = x from congrArg Subtype.val eq) ▸ hy)
    exact mem_iUnion₂.mpr ⟨j, hji, hu j⟩
  · intro y hy hy'
    obtain ⟨j, hji, hj⟩ := mem_iUnion₂.mp hy'
    exact disjoint_left.mp (hdis hji) hj hy

private theorem Separates.pair (hs : Separates X) {x y : X}
    (hx : IsClosed ({x} : Set X)) (hy : IsClosed ({y} : Set X)) (hne : x ≠ y) :
    SeparatedNhds ({x} : Set X) {y} :=
  hs x {y} hx hy subsingleton_singleton.isDiscrete (countable_singleton _) hne

/-- Each choice of closed specialisations along a continuous map out of a sequential
space is continuous, assuming enough closed points in the image closure. -/
theorem Separates.continuous {A : Type*} [TopologicalSpace A] [SequentialSpace A]
    (hs : Separates X) {f r : A → X} (hf : Continuous f)
    (pts : ∀ x ∈ closure (range f), ∃ y : X, IsClosed ({y} : Set X) ∧ x ⤳ y)
    (hr : ∀ t, IsClosed ({r t} : Set X) ∧ f t ⤳ r t) : Continuous r := by
  refine SeqContinuous.continuous ?_
  intro u t ht
  have hft := (hf.tendsto _).comp ht
  have hlim := (hr t).2
  refine tendsto_nhds.mpr fun V hv hm ↦ ?_
  let D := range (r ∘ u) \ V
  have hsub : D ⊆ closure (range f) := by
    rintro _ ⟨⟨n, rfl⟩, -⟩
    exact (hr (u n)).2.mem_closed isClosed_closure (subset_closure (mem_range_self _))
  have hcd : IsClosed D ∧ IsDiscrete D := by
    apply isClosed_and_isDiscrete_iff_forall_not_accPt.mpr
    intro x hx
    obtain ⟨y, hy, hxy⟩ := pts x (closure_minimal hsub isClosed_closure hx.clusterPt.mem_closure)
    by_cases he : y = r t
    · subst y
      obtain ⟨z, ⟨hz, hzd⟩, -⟩ := accPt_iff_nhds.mp hx _ (hv.mem_nhds (hxy.mem_open hv hm))
      exact hzd.2 hz
    obtain ⟨U, W, ho, hw, hyu, htw, hd⟩ := hs.pair hy (hr t).1 he
    obtain ⟨k, hk⟩ := eventually_atTop.1 (hft (hw.mem_nhds (hlim.mem_open hw (htw rfl))))
    let B := ⋃ n ∈ Finset.range k, ({r (u n)} : Set X) \ {x}
    have hb : IsClosed B := by
      refine isClosed_biUnion_finset fun n _ ↦ ?_
      by_cases e : r (u n) = x
      · simp [e]
      rw [sdiff_eq_left.mpr (disjoint_singleton.mpr e)]
      exact (hr _).1
    have hxb : x ∉ B := by simp [B]
    obtain ⟨z, ⟨⟨hzu, hzb⟩, ⟨n, rfl⟩, -⟩, hne⟩ := accPt_iff_nhds.mp hx _
      ((ho.sdiff hb).mem_nhds ⟨hxy.mem_open ho (hyu rfl), hxb⟩)
    rcases lt_or_ge n k with hnk | hnk
    · exact hzb (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hnk, rfl, hne⟩)
    exact disjoint_left.mp hd ((hr (u n)).2.mem_open ho hzu) (hk n hnk)
  obtain ⟨U, W, ho, hw, hu, hd, hdis⟩ := hs (r t) D (hr t).1 hcd.1 hcd.2
    ((countable_range _).mono sdiff_subset) (fun h ↦ h.2 hm)
  refine mem_of_superset (hft (ho.mem_nhds (hlim.mem_open ho (hu rfl)))) fun n hn ↦ ?_
  by_contra h
  exact disjoint_left.mp hdis hn
    ((hr (u n)).2.mem_open hw (hd ⟨mem_range_self n, h⟩))

/-- Any compact set of closed points inherits the finite covering dimension bound,
even if it is not closed. It suffices to have closed specialisations on its closure. -/
theorem dim_of_closed_points
    (hs : ∀ x y : X, IsClosed ({x} : Set X) → IsClosed ({y} : Set X) →
      x ≠ y → SeparatedNhds ({x} : Set X) {y})
    {K : Set X} (hk : IsCompact K)
    (hc : ∀ x ∈ K, IsClosed ({x} : Set X))
    (pts : ∀ x ∈ closure K, ∃ y : X, IsClosed ({y} : Set X) ∧ x ⤳ y)
    {n : ℕ} (hd : CoveringDimLe X n) : CoveringDimLe K n := by
  have hsp (x : X) (hx : x ∈ closure K) : ∃ y ∈ K, x ⤳ y := by
    obtain ⟨y, hy, hxy⟩ := pts x hx
    refine ⟨y, ?_, hxy⟩
    by_contra hn
    have hsep : SeparatedNhds {y} K := by
      rw [separatedNhds_iff_disjoint, hk.disjoint_nhdsSet_right]
      intro z hz
      have hne : y ≠ z := fun e ↦ hn (e ▸ hz)
      simpa only [nhdsSet_singleton] using (hs y z hy (hc z hz) hne).disjoint_nhdsSet
    obtain ⟨U, V, hu, _, hyu, hv, huv⟩ := hsep
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hx U hu (hxy.mem_open hu (hyu rfl))
    exact disjoint_left.mp huv hz (hv hz')
  have hd' := PolishSpaces.coveringDimLe_of_isClosedEmbedding
    (isClosed_closure (s := K)).isClosedEmbedding_subtypeVal hd
  intro m U hu hcov
  choose O ho he using fun i ↦ isOpen_induced_iff.mp (hu i)
  let W (i : Fin m) := (Subtype.val : closure K → X) ⁻¹' O i
  have hw : (⋃ i, W i) = univ := by
    refine iUnion_eq_univ_iff.mpr fun x ↦ ?_
    obtain ⟨y, hy, hxy⟩ := hsp _ x.property
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov ⟨y, hy⟩
    rw [← he] at hi
    exact ⟨i, hxy.mem_open (ho i) hi⟩
  obtain ⟨V, hv, hsub, hcv, hord⟩ :=
    hd' m W (fun i ↦ (ho i).preimage continuous_subtypeVal) hw
  let j : K → closure K := inclusion subset_closure
  refine ⟨fun i ↦ j ⁻¹' V i, fun i ↦ (hv i).preimage (continuous_inclusion subset_closure),
    fun i x hx ↦ ?_, iUnion_eq_univ_iff.mpr fun x ↦ iUnion_eq_univ_iff.mp hcv (j x),
    fun x ↦ hord (j x)⟩
  rw [← he]
  exact hsub i hx

/-- The closed specialisations of each test image form a compact Hausdorff
intermediate space, with the same dimension bound in both applications. -/
theorem Separates.factors (hs : Separates X)
    (pts : ∀ x : X, ∃ y : X, IsClosed ({y} : Set X) ∧ x ⤳ y)
    (hd : DimAtMostOneSpace X ∨ HasCountableDispersionSet X) : Factors Curve X := by
  intro A _ _ _ _ _ f
  choose r hr using fun a ↦ pts (f a)
  have h := hs.continuous f.continuous (fun x _ ↦ pts x) hr
  let K := range r
  have hk : IsCompact K := isCompact_range h
  have hc : ∀ x ∈ K, IsClosed ({x} : Set X) := by
    rintro _ ⟨a, rfl⟩
    exact (hr a).1
  have : T2Space K := by
    refine ⟨fun x y hxy ↦ ?_⟩
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
      hs.pair (hc x x.property) (hc y y.property) (fun he ↦ hxy (Subtype.ext he))
    exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hu.preimage continuous_subtypeVal,
      hv.preimage continuous_subtypeVal, hx rfl, hy rfl, hd.preimage Subtype.val⟩
  have : DimAtMostOneSpace K := by
    rcases hd with hd | hd
    · exact ⟨dim_of_closed_points (fun _ _ ↦ hs.pair) hk hc (fun x _ ↦ pts x) hd.out⟩
    have : CompactSpace K := isCompact_iff_compactSpace.mp hk
    have : HasCountableDispersionSet K :=
      Theorems.DispersionSetOnlyMainClosures.hasCountableDispersionSet_of_continuous_injective
        continuous_subtypeVal Subtype.val_injective hd
    exact PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne
  exact ⟨K, inferInstance, ⟨inferInstance, inferInstance⟩, ⟨_, h.rangeFactorization⟩,
    ContinuousMap.subtypeVal K, SpecializationContractions.homotopic_of_specializes
      (fun a ↦ (hr a).2)⟩

/-- All four conclusions under countable separation at closed points. -/
theorem Separates.conclusion (hs : Separates X)
    (pts : ∀ x : X, ∃ y : X, IsClosed ({y} : Set X) ∧ x ⤳ y)
    (hd : DimAtMostOneSpace X ∨ HasCountableDispersionSet X) :
    AsphericalSpace X ∧ TorsionFreeFundamentalGroupSpace X ∧ CurveHomology.Conclusion X :=
  CurveTests.conclusion (hs.factors pts hd)

end TopologyByExample.CurveTests
