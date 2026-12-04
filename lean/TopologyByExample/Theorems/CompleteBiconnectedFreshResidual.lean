/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerStageCurves
public import TopologyByExample.Theorems.MillerGlobalSeparator
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# Fresh separator points outside meager saturated sets

The occupied set in the Miller fresh-point argument may be any meager,
sigma-compact union of composants. This permits compact Cantor pieces,
rather than only countably many points, in the transfinite construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter

namespace TopologyByExample.MillerPlane

/-- A carrier subset contains the entire composant of each of its points. -/
def ComposantSaturated (A : Set carrier) : Prop :=
  ∀ ⦃p q : carrier⦄, p ∈ A → q ∈ composant p → q ∈ A

/-- A saturated set contains a whole vertical fiber whenever it contains one point. -/
theorem ComposantSaturated.vertical {A : Set carrier} (hA : ComposantSaturated A)
    {x : cantorSet} {y : VerticalHeight} (hy : verticalPoint x y ∈ A)
    (z : VerticalHeight) : verticalPoint x z ∈ A :=
  hA hy (verticalPoint_mem_composant x y z)

/-- Compact subsets of a meager saturated set have nowhere-dense strip projections. -/
theorem isNowhereDense_stripProjection_of_subset_saturated {A C : Set carrier}
    (hA : ComposantSaturated A) (hAm : IsMeagre A) (hC : IsCompact C) (hCA : C ⊆ A) :
    IsNowhereDense (stripProjection C) := by
  rw [IsNowhereDense, (isCompact_stripProjection hC).isClosed.closure_eq]
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  let O : Set carrier := (fun q : cantorSet × VerticalHeight ↦ verticalPoint q.1 q.2) ''
    (interior (stripProjection C) ×ˢ {y : VerticalHeight | (y : ℝ) ∈ Ioo (-1 : ℝ) 1})
  have hOo : IsOpen O := isOpen_verticalStrip isOpen_interior
  have hOne : O.Nonempty := by
    refine ⟨verticalPoint x ⟨0, by norm_num⟩, ?_⟩
    exact ⟨(x, ⟨0, by norm_num⟩), ⟨hx, by norm_num⟩, rfl⟩
  have hOA : O ⊆ A := by
    rintro z ⟨⟨u, v⟩, ⟨hu, _⟩, rfl⟩
    obtain ⟨⟨s, t⟩, hst, hsu⟩ := interior_subset hu
    change s = u at hsu
    subst s
    exact hA.vertical (hCA hst) v
  exact not_isMeagre_of_isOpen hOo hOne (hAm.mono hOA)

/-- A meager sigma-compact saturated set has meager horizontal projection. -/
theorem isMeagre_stripProjection_of_saturated {A : Set carrier}
    (hA : ComposantSaturated A) (hAm : IsMeagre A) (hAc : IsSigmaCompact A) :
    IsMeagre (stripProjection A) := by
  obtain ⟨C, hC, hCA⟩ := hAc
  rw [← hCA, stripProjection_iUnion]
  apply isMeagre_iUnion
  intro n
  exact (isNowhereDense_stripProjection_of_subset_saturated hA hAm (hC n)
    (hCA ▸ subset_iUnion C n)).isMeagre

/-- A separator meets a composant outside any meager saturated set. -/
theorem exists_separator_point_avoiding_saturated {A : Set carrier}
    (hA : ComposantSaturated A) (hAm : IsMeagre A) {B : Set (ℝ × ℝ)}
    (hB : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B)) :
    ∃ p : carrier, p.val ∈ B ∧ p ∉ A := by
  obtain ⟨q, hq⟩ := (dense_of_mem_residual hAm).nonempty
  obtain ⟨p, hpB, hpq⟩ := hB.inter_nonempty (MillerTheory.isPreconnected_composant q)
    (dense_composant q)
  exact ⟨p, hpB, fun hp ↦ hq (hA hp (mem_composant_symm hpq))⟩

/-- A horizontal window supplies a fresh point outside a meager projected set. -/
theorem exists_fresh_point_over_window_saturated {ι : Type*} [Countable ι]
    {B : Set (ℝ × ℝ)} {J : ι → Set (ℝ × ℝ)}
    (hJ : ∀ n, IsMeagre {x : cantorSet | ∃ y : ℝ, ((x : ℝ), y) ∈ J n ∩ B})
    {A : Set carrier} (hA : IsMeagre (stripProjection A))
    {R : Set (ℝ × ℝ)} (hRB : R ⊆ B)
    (hRy : ∀ p ∈ R, p.2 ∈ Icc (-1 : ℝ) 1)
    {U : Set cantorSet} (hU : IsOpen U) (hUne : U.Nonempty)
    (hUR : ∀ x ∈ U, (x : ℝ) ∈ Prod.fst '' R) :
    ∃ p : carrier, p.val ∈ B ∧ (∀ n, p.val ∉ J n) ∧ p ∉ A := by
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  have hm := (isMeagre_iUnion hJ).union hA
  obtain ⟨x, hx, hxU⟩ := (dense_of_mem_residual hm).exists_mem_open hU hUne
  obtain ⟨p, hpR, hpx⟩ := hUR x hxU
  have hpK : p ∈ carrier := by
    have h := mem_carrier_vertical x ⟨p.2, hRy p hpR⟩
    simpa [← hpx] using h
  refine ⟨⟨p, hpK⟩, hRB hpR, ?_, ?_⟩
  · intro n hpn
    exact hx (Or.inl (mem_iUnion.mpr ⟨n, p.2, by simpa [← hpx] using hpn, by
      simpa [← hpx] using hRB hpR⟩))
  · intro hpA
    apply hx
    right
    refine ⟨(x, ⟨p.2, hRy p hpR⟩), ?_, rfl⟩
    have he : verticalPoint x ⟨p.2, hRy p hpR⟩ = ⟨p, hpK⟩ := by
      apply Subtype.ext
      simp [verticalPoint, ← hpx]
    change verticalPoint x ⟨p.2, hRy p hpR⟩ ∈ A
    exact he.symm ▸ hpA

/-- A nontrivial vertical piece in a fresh composant avoids countably many thin curves. -/
theorem exists_fresh_point_vertical_saturated {ι : Type*} [Countable ι]
    {A : Set carrier} (hA : ComposantSaturated A)
    {x : cantorSet} {y : VerticalHeight} (hyA : verticalPoint x y ∉ A)
    {R : Set (ℝ × ℝ)} (hRc : IsPreconnected R) (hRn : ¬R.Subsingleton)
    (hRx : ∀ p ∈ R, p.1 = (x : ℝ)) (hRy : ∀ p ∈ R, p.2 ∈ Icc (-1 : ℝ) 1)
    {J : ι → Set (ℝ × ℝ)} (hJ : ∀ n, {t : ℝ | ((x : ℝ), t) ∈ J n}.Countable) :
    ∃ p : carrier, p.val ∈ R ∧ (∀ n, p.val ∉ J n) ∧ p ∉ A := by
  obtain ⟨p, hpR, hpJ, _⟩ := exists_fresh_point_vertical (D := ∅)
    (x := x) (y := y) (by simp) hRc hRn hRx hRy hJ
  refine ⟨p, hpR, hpJ, ?_⟩
  intro hpA
  have he : p = verticalPoint x ⟨p.val.2, hRy p.val hpR⟩ := by
    apply Subtype.ext
    exact Prod.ext (hRx p.val hpR) rfl
  exact hyA (hA.vertical (he ▸ hpA) y)

/-- The Miller fresh-point argument with a meager sigma-compact saturated occupied set. -/
theorem exists_fresh_point_avoiding_saturated {ι : Type*} [Countable ι]
    {A : Set carrier} (hA : ComposantSaturated A) (hAm : IsMeagre A)
    (hAc : IsSigmaCompact A)
    (hAE : ∀ x ∈ exceptionalCoordinates, verticalPoint x ⟨0, by norm_num⟩ ∈ A)
    {B : Set (ℝ × ℝ)} (hBc : IsClosed B) (hBp : IsPreconnected B)
    (hBs : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B))
    {J : ι → Set (ℝ × ℝ)}
    (hJy : ∀ n p, p ∈ J n → p.2 ∈ Ioo (-1 : ℝ) 1)
    (hJf : ∀ n (x : cantorSet), {y : ℝ | ((x : ℝ), y) ∈ J n}.Countable)
    (hJb : ∀ n, IsMeagre {x : cantorSet | ∃ y : ℝ, ((x : ℝ), y) ∈ J n ∩ B}) :
    ∃ p : carrier, p.val ∈ B ∧ (∀ n, p.val ∉ J n) ∧ p ∉ A := by
  obtain ⟨p, hpB, hpA⟩ := exists_separator_point_avoiding_saturated hA hAm hBs
  by_cases hpy : p.val.2 ∈ Ioo (-1 : ℝ) 1
  swap
  · exact ⟨p, hpB, fun n hn ↦ hpy (hJy n p.val hn), hpA⟩
  let x : cantorSet := ⟨p.val.1, fst_mem_cantorSet p.property ⟨hpy.1.le, hpy.2.le⟩⟩
  let y : VerticalHeight := ⟨p.val.2, hpy.1.le, hpy.2.le⟩
  have hpxy : p = verticalPoint x y := Subtype.ext (Prod.eta p.val).symm
  have hx : x ∉ exceptionalCoordinates := by
    intro hxE
    exact hpA (hpxy.symm ▸ hA.vertical (hAE x hxE) y)
  obtain ⟨R, hpR, hRB, _, hRc, hRn⟩ := MillerTheory.exists_local_subcontinuum hBc hBp
    (not_subsingleton_of_separating_carrier hBs) hpB
    ((isOpen_Ioo.preimage continuous_snd).mem_nhds hpy)
  have hRy : ∀ z ∈ R, z.2 ∈ Icc (-1 : ℝ) 1 :=
    fun z hz ↦ ⟨(hRB hz).2.1.le, (hRB hz).2.2.le⟩
  by_cases hRx : ∀ z ∈ R, z.1 = (x : ℝ)
  · obtain ⟨q, hqR, hqJ, hqA⟩ := exists_fresh_point_vertical_saturated hA
      (x := x) (y := y) (hpxy ▸ hpA) hRc hRn hRx hRy (fun n ↦ hJf n x)
    exact ⟨q, (hRB hqR).1, hqJ, hqA⟩
  push Not at hRx
  obtain ⟨q, hqR, hqx⟩ := hRx
  have hi := (hRc.image Prod.fst continuous_fst.continuousOn).ordConnected
  have hxR : (x : ℝ) ∈ Prod.fst '' R := mem_image_of_mem _ hpR
  have hAp := isMeagre_stripProjection_of_saturated hA hAm hAc
  rcases lt_or_gt_of_ne hqx with hqx | hxq
  · obtain ⟨z, hz⟩ := exists_cantor_between_left hx hqx
    apply exists_fresh_point_over_window_saturated hJb hAp
      (fun z hz ↦ (hRB hz).1) hRy
      (isOpen_Ioo.preimage continuous_subtypeVal) ⟨z, hz⟩
    intro z hz
    exact hi.out (mem_image_of_mem _ hqR) hxR ⟨hz.1.le, hz.2.le⟩
  · obtain ⟨z, hz⟩ := exists_cantor_between_right hx hxq
    apply exists_fresh_point_over_window_saturated hJb hAp
      (fun z hz ↦ (hRB hz).1) hRy
      (isOpen_Ioo.preimage continuous_subtypeVal) ⟨z, hz⟩
    intro z hz
    exact hi.out hxR (mem_image_of_mem _ hqR) ⟨hz.1.le, hz.2.le⟩

/-- Exterior-endpoint Cantor windows have no isolated points. -/
theorem perfectSpace_cantorWindow {a b : ℝ} (ha : a ∉ cantorSet) (hb : b ∉ cantorSet) :
    PerfectSpace (cantorWindow a b) := by
  rw [perfectSpace_iff_forall_not_isolated]
  intro x
  refine ⟨fun hx ↦ ?_⟩
  have ho := (isOpen_singleton_iff_punctured_nhds x).mpr hx
  let j : cantorWindow a b → cantorSet := fun y ↦ ⟨y, y.property.1⟩
  have hjo : IsOpen (j '' {x}) := (isOpenEmbedding_cantorWindow ha hb).isOpenMap _ ho
  have hc := cardinal_open_cantor hjo (singleton_nonempty x |>.image j)
  simp only [image_singleton, Cardinal.mk_singleton] at hc
  exact (ne_of_lt (lt_of_lt_of_le Cardinal.one_lt_aleph0 Cardinal.aleph0_le_continuum)) hc

/-- Dense trace on a local graph survives removal of finitely many plane points. -/
theorem LocalCurve.dense_trace_sdiff_finite {Δ : Set (ℝ × ℝ)} (J : LocalCurve Δ)
    (g : C(ℝ, ℝ)) (hg : Dense {x : cantorWindow J.left J.right | ((x : ℝ), g x) ∈ Δ})
    {P : Set (ℝ × ℝ)} (hP : P.Finite) :
    Dense {x : cantorWindow J.left J.right | ((x : ℝ), g x) ∈ Δ \ P} := by
  let : PerfectSpace (cantorWindow J.left J.right) :=
    perfectSpace_cantorWindow J.leftOutside J.rightOutside
  have hi : Function.Injective
      (fun x : cantorWindow J.left J.right ↦ ((x : ℝ), g x)) := by
    intro x y h
    exact Subtype.ext (congrArg Prod.fst h)
  exact hg.sdiff_finite (hP.preimage hi.injOn)

/-- Reinterpret the same local curve using the trace left after finitely many deletions. -/
def LocalCurve.sdiffFinite {Δ : Set (ℝ × ℝ)} (J : LocalCurve Δ)
    {P : Set (ℝ × ℝ)} (hP : P.Finite) : LocalCurve (Δ \ P) where
  left := J.left
  right := J.right
  lower := J.lower
  upper := J.upper
  separated := J.separated
  leftOutside := J.leftOutside
  rightOutside := J.rightOutside
  windowNonempty := J.windowNonempty
  height := J.height
  lowerTrace := J.dense_trace_sdiff_finite J.lower J.lowerTrace hP
  upperTrace := J.dense_trace_sdiff_finite J.upper J.upperTrace hP

/-- Removing finitely many trace points does not change the curve itself. -/
@[simp] theorem LocalCurve.curve_sdiffFinite {Δ : Set (ℝ × ℝ)} (J : LocalCurve Δ)
    {P : Set (ℝ × ℝ)} (hP : P.Finite) : (J.sdiffFinite hP).curve = J.curve := rfl

/-- Connected residual carrier after deleting finitely many points of its dense core. -/
theorem isPreconnected_residual_of_saturated {ι : Type*} [Countable ι]
    {D A : Set carrier} (hA : ComposantSaturated A) (hAm : IsMeagre A)
    (hAc : IsSigmaCompact A)
    (hAE : ∀ x ∈ exceptionalCoordinates, verticalPoint x ⟨0, by norm_num⟩ ∈ A)
    (J : ι → LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' D))
    {P : Set carrier} (hP : P.Finite) :
    IsPreconnected ((D \ P) ∪
      {p : carrier | p ∉ A ∧ ∀ n, p.val ∉ (J n).curve}) := by
  apply isPreconnected_of_inter_closed_connected_separators isCompact_carrier
  intro B hBc hBp hBs
  by_cases hdis : Disjoint B ((Subtype.val : carrier → ℝ × ℝ) '' (D \ P))
  · have hfin : ((Subtype.val : carrier → ℝ × ℝ) '' P).Finite := hP.image _
    have he : ((Subtype.val : carrier → ℝ × ℝ) '' D) \
        ((Subtype.val : carrier → ℝ × ℝ) '' P) =
        (Subtype.val : carrier → ℝ × ℝ) '' (D \ P) :=
      (image_sdiff Subtype.val_injective D P).symm
    have hproj (n : ι) :
        IsMeagre {x : cantorSet | ∃ y : ℝ, ((x : ℝ), y) ∈ (J n).curve ∩ B} := by
      have h := ((J n).sdiffFinite hfin).nowhereDense_projection hBc
        (by simpa only [he] using hdis)
      exact h.isMeagre
    obtain ⟨p, hpB, hpJ, hpA⟩ := exists_fresh_point_avoiding_saturated hA hAm hAc hAE
      hBc hBp hBs (fun n ↦ (J n).height) (fun n ↦ (J n).countable_fibre) hproj
    exact ⟨p, Or.inr ⟨hpA, hpJ⟩, hpB⟩
  · obtain ⟨p, hpB, q, hq, rfl⟩ := Set.not_disjoint_iff.mp hdis
    exact ⟨q, Or.inl hq, hpB⟩

end TopologyByExample.MillerPlane
