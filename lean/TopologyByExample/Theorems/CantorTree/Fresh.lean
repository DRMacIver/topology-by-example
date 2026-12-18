/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.Interface
public import TopologyByExample.Theorems.CantorTree.FreshSelection
import Mathlib.Analysis.Real.Cardinality
import Mathlib.MeasureTheory.Constructions.BorelSpace.Order

/-!
# Fresh separator points for coded Miller curves

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section
open Set Cardinal Topology Filter Function TopologicalSpace

namespace TopologyByExample.MetricZFC
open MillerPlane Conj5Carrier

/-- Select the least height on each occupied fibre, using height one as a fallback. -/
theorem height_selector {B : Set (ℝ × ℝ)} (hB : IsClosed B) :
    ∃ y : cantorSet → VerticalHeight, Measurable y ∧ ∀ x : cantorSet,
      (∃ t : VerticalHeight, ((x : ℝ), (t : ℝ)) ∈ B) → ((x : ℝ), (y x : ℝ)) ∈ B := by
  let t : VerticalHeight := ⟨1, by norm_num⟩
  let A := {p : cantorSet × VerticalHeight | ((p.1 : ℝ), (p.2 : ℝ)) ∈ B ∨ p.2 = t}
  have hc : IsClosed A := (hB.preimage
    ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd))).union
        (isClosed_eq continuous_snd continuous_const)
  have hp (x : cantorSet) : ∃ y, IsLeast {z | (x, z) ∈ A} y := by
    have hk := (hc.preimage (continuous_const (y := x) |>.prodMk continuous_id)).isCompact
    exact hk.exists_isLeast ⟨t, Or.inr rfl⟩
  choose y hy using hp
  refine ⟨y, measurable_of_Iic fun z ↦ ?_, ?_⟩
  · have he : y ⁻¹' Iic z = Prod.fst '' (A ∩ Prod.snd ⁻¹' Iic z) := by
      ext x
      exact ⟨fun hx ↦ ⟨(x, y x), ⟨(hy x).1, hx⟩, rfl⟩, by
        rintro ⟨⟨w, u⟩, ⟨hu, huz⟩, rfl⟩
        exact le_trans ((hy w).2 hu) huz⟩
    rw [he]
    exact (isClosedMap_fst_of_compactSpace _
      (hc.inter (isClosed_Iic.preimage continuous_snd))).measurableSet
  · rintro x ⟨u, hu⟩
    rcases (hy x).1 with h | h
    · exact h
    · have he : y x = u := le_antisymm ((hy x).2 (Or.inl hu))
        (by change y x = t at h; rw [h]; exact u.property.2)
      rw [he]
      exact hu

/-- Select points on different composants and with distinct codes on the hit set. -/
theorem select_codes {U G K : Set cantorSet} (ho : IsOpen U) (hu : U.Nonempty)
    (T : ℕ → Set cantorSet) (hg : G ∈ residual cantorSet)
    (hG : ∀ x ∈ G, ∀ n, ∀ᶠ y in 𝓝 x, y ∈ G → (y ∈ T n ↔ x ∈ T n))
    (hK : K ⊆ G)
    (h : ∀ x ∈ K, ¬∀ᶠ y in 𝓝 x, y ∈ G → {n | y ∈ T n} = {n | x ∈ T n})
    {ι : Type} (hi : #ι < 𝔠) (r : ι → carrier) (a b : ι → Set ℕ) :
    ∃ x ∈ U ∩ G, ∀ i, basePoint x ∉ composant (r i) ∧
      (x ∈ K → {n | x ∈ T n} ≠ a i ∧ {n | x ∈ T n} ≠ b i) := by
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let : PerfectSpace cantorSet := Conj5CantorCenters.cantor_perfectSpace
  obtain ⟨f, hf, hf'⟩ := select_pairs ho hu hg
    (meagre_longitudes.union (thin_codes T hG hK h).isMeagre)
  let E := fun (c : Set ℕ) ↦ {z | f z ∈ K ∧ {n | f z ∈ T n} = c}
  have hc (c : Set ℕ) : (E c).Countable := by
    apply Set.Subsingleton.countable
    rintro x ⟨hx, hx'⟩ y ⟨_, hy'⟩
    exact by_contra fun hxy ↦ hf' x y hxy (Or.inr ⟨hx, (hf y).2, hx'.trans hy'.symm⟩)
  let F := fun i ↦ {z | basePoint (f z) ∈ composant (r i)}
  have hd (i) : (F i).Countable := by
    apply Set.Subsingleton.countable
    intro x hx y hy
    exact by_contra fun hxy ↦ hf' x y hxy (Or.inl
      (indecomposable_carrier.mem_composant_trans (mem_composant_symm hy) hx))
  obtain ⟨z, -, hz⟩ := chooseOutside hi (univ : Set (ℕ → Bool)) (by simp)
    (fun i ↦ F i ∪ (E (a i) ∪ E (b i))) (fun i ↦ (hd i).union ((hc _).union (hc _)))
  exact ⟨f z, hf z, fun i ↦ ⟨fun h' ↦ hz i (.inl h'), fun hk ↦
    ⟨fun ha ↦ hz i (.inr (.inl ⟨hk, ha⟩)), fun hb ↦ hz i (.inr (.inr ⟨hk, hb⟩))⟩⟩⟩


variable (S : Scheme) {ι : Type}

/-- An open interval in the horizontal projection of a separator supplies a fresh point. -/
theorem window (hi : #ι < 𝔠) (r : ι → carrier)
    {A : Set carrier} (hAD : S.D.points ⊆ A)
    (hm : IsMeagre (stripProjection A))
    {B : Set (ℝ × ℝ)} (hBc : IsClosed B)
    (J : ι → LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' S.D.points))
    (hJ : ∀ i, S.good (J i))
    (hproj : ∀ i, IsMeagre {x : cantorSet | ∃ y : ℝ, ((x : ℝ), y) ∈ (J i).curve ∩ B})
    {U : Set cantorSet} (ho : IsOpen U) (hu : U.Nonempty)
    (hU : ∀ x ∈ U, ∃ t : VerticalHeight, ((x : ℝ), (t : ℝ)) ∈ B) :
    ∃ p : carrier, p.val ∈ B ∧ p ∉ A ∧ ∀ i, p ∉ composant (r i) ∧ p.val ∉ (J i).curve := by
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  obtain ⟨y, hy, hyB⟩ := height_selector hBc
  let p := fun x ↦ verticalPoint x (y x)
  let T := fun n ↦ p ⁻¹' S.test n
  have hmT : ∀ n, BaireMeasurableSet (T n) := by
    let := borel carrier
    have : BorelSpace carrier := ⟨rfl⟩
    have hp : Measurable p := continuous_verticalPoint.measurable.comp
      (measurable_id.prodMk hy)
    exact fun n ↦ ((S.closed_test n).measurableSet.preimage hp).baireMeasurableSet
  obtain ⟨G₀, hg₀, hG₀⟩ := tests_residual T hmT
  let G := G₀ ∩ (stripProjection A)ᶜ
  have hg : G ∈ residual cantorSet := inter_mem hg₀ hm
  have hD (x) (hx : x ∈ G) : p x ∉ A := fun h ↦ hx.2 ⟨(x, y x), h, rfl⟩
  let K := {x | x ∈ G ∧ x ∈ U ∧ ∃ i, (p x).val ∈ (J i).curve}
  choose a b hc using fun i ↦ S.codes (J i) (hJ i)
  have hK : ∀ x ∈ K, ¬∀ᶠ z in 𝓝 x, z ∈ G → {n | z ∈ T n} = {n | x ∈ T n} := by
    rintro x ⟨hx, hxU, i, hxi⟩ he
    obtain ⟨hxI, hxcode⟩ := (hc i (p x) (mt (@hAD _) (hD x hx))).mp hxi
    have hxI' : (x : ℝ) ∈ Ioo (J i).left (J i).right := hxI
    have hh := dense_of_mem_residual (inter_mem hg (hproj i))
    obtain ⟨z, ⟨hez, hzU, hzI⟩, hzg, hz⟩ := mem_closure_iff_nhds.mp (hh x) _
      (he.and ((ho.eventually_mem hxU).and
        (continuous_subtypeVal.continuousAt.eventually (isOpen_Ioo.eventually_mem hxI'))))
    have hzJ : (p z).val ∈ (J i).curve := by
      apply (hc i (p z) (mt (@hAD _) (hD z hzg))).mpr
      refine ⟨hzI, ?_⟩
      change {n | z ∈ T n} = a i ∨ {n | z ∈ T n} = b i
      rw [hez hzg]
      exact hxcode
    exact hz ⟨y z, hzJ, hyB z (hU z hzU)⟩
  obtain ⟨x, ⟨hxU, hx⟩, hx'⟩ := select_codes ho hu T hg
    (fun z hz n ↦ (hG₀ z hz.1 n).mono fun _ h h' ↦ h h'.1)
    (K := K) (fun _ h ↦ h.1) hK hi r a b
  refine ⟨p x, hyB x (hU x hxU), hD x hx, fun i ↦ ⟨?_, ?_⟩⟩
  · exact fun h ↦ (hx' i).1 (vertical_fibre_saturated h _)
  · intro h
    have he := (hx' i).2 ⟨hx, hxU, i, h⟩
    exact ((hc i (p x) (mt (@hAD _) (hD x hx))).mp h).2.elim he.1 he.2

/-- A fresh composant meets every separator. -/
theorem fresh_composant (hi : #ι < 𝔠) (r : ι → carrier)
    {A : Set carrier} (hA : ComposantSaturated A) (hm : IsMeagre (stripProjection A))
    {B : Set (ℝ × ℝ)}
    (hBs : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B)) :
    ∃ p : carrier, p.val ∈ B ∧ p ∉ A ∧ ∀ i, p ∉ composant (r i) := by
  let : Nonempty cantorSet := ⟨⟨0, zero_mem_cantorSet⟩⟩
  obtain ⟨x, ⟨-, hx⟩, hx'⟩ := select_codes isOpen_univ univ_nonempty (fun _ ↦ ∅)
    (G := (stripProjection A)ᶜ) hm (fun _ _ _ ↦ Eventually.of_forall fun _ _ ↦ Iff.rfl)
    (empty_subset _) (fun _ hh ↦ False.elim hh) hi r (fun _ ↦ ∅) (fun _ ↦ ∅)
  obtain ⟨p, hpB, hpq⟩ := hBs.inter_nonempty (MillerTheory.isPreconnected_composant (basePoint x))
    (dense_composant _)
  exact ⟨p, hpB, fun hp ↦ hx ⟨(x, ⟨0, by norm_num⟩), hA hp (mem_composant_symm hpq), rfl⟩,
    fun i hp ↦ (hx' i).1
      (indecomposable_carrier.mem_composant_trans hp (mem_composant_symm hpq))⟩


/-- Every planar separator meets the residual carrier. -/
theorem fresh (hi : #ι < 𝔠) (r : ι → carrier)
    {A : Set carrier} (hA : ComposantSaturated A) (hAm : IsMeagre A)
    (hAc : IsSigmaCompact A) (hAE : exceptionalSeed ⊆ A) (hAD : S.D.points ⊆ A)
    {B : Set (ℝ × ℝ)} (hBc : IsClosed B) (hBp : IsPreconnected B)
    (hBs : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B))
    (J : ι → LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' S.D.points))
    (hJ : ∀ i, S.good (J i))
    (hproj : ∀ i, IsMeagre {x : cantorSet | ∃ y : ℝ, ((x : ℝ), y) ∈ (J i).curve ∩ B}) :
    ∃ p : carrier, p.val ∈ B ∧ p ∉ A ∧ ∀ i, p ∉ composant (r i) ∧ p.val ∉ (J i).curve := by
  have hm := isMeagre_stripProjection_of_saturated hA hAm hAc
  obtain ⟨p, hpB, hpA, hpr⟩ := fresh_composant hi r hA hm hBs
  by_cases hpy : p.val.2 ∈ Ioo (-1 : ℝ) 1
  swap
  · exact ⟨p, hpB, hpA, fun i ↦ ⟨hpr i, fun h ↦ hpy ((J i).height _ h)⟩⟩
  let x : cantorSet := ⟨p.val.1, fst_mem_cantorSet p.property ⟨hpy.1.le, hpy.2.le⟩⟩
  let y : VerticalHeight := ⟨p.val.2, hpy.1.le, hpy.2.le⟩
  have hpxy : p = verticalPoint x y := Subtype.ext (Prod.eta p.val).symm
  have hx : x ∉ exceptionalCoordinates := by
    intro he
    apply hpA
    rw [hpxy]
    exact hA.vertical (x := x) (y := ⟨0, by norm_num⟩) (hAE ⟨x, he, rfl⟩) y
  obtain ⟨R, hpR, hRB, _, hRc, hRn⟩ := MillerTheory.exists_local_subcontinuum hBc hBp
    (not_subsingleton_of_separating_carrier hBs) hpB
    ((isOpen_Ioo.preimage continuous_snd).mem_nhds hpy)
  have hRy : ∀ z ∈ R, z.2 ∈ Icc (-1 : ℝ) 1 :=
    fun z hz ↦ ⟨(hRB hz).2.1.le, (hRB hz).2.2.le⟩
  by_cases hRx : ∀ z ∈ R, z.1 = (x : ℝ)
  · have hn : (Prod.snd '' R).Nontrivial := by
      apply not_subsingleton_iff.mp
      intro hs
      exact hRn (fun u hu v hv ↦ Prod.ext ((hRx u hu).trans (hRx v hv).symm)
        (hs (mem_image_of_mem _ hu) (mem_image_of_mem _ hv)))
    obtain ⟨a, ha, b, hb, hab⟩ := hn.exists_lt
    obtain ⟨t, ht, ht'⟩ := chooseOutside hi (Icc a b) (mk_Icc_real hab).ge
      (fun i ↦ {u : ℝ | ((x : ℝ), u) ∈ (J i).curve}) (fun i ↦ (J i).countable_fibre x)
    obtain ⟨q, hq, he⟩ := (hRc.image Prod.snd continuous_snd.continuousOn).ordConnected.out
      ha hb ht
    let z : VerticalHeight := ⟨q.2, hRy q hq⟩
    have hv : (verticalPoint x z).val = q := Prod.ext (hRx q hq).symm rfl
    refine ⟨verticalPoint x z, hv.symm ▸ (hRB hq).1, ?_, fun i ↦ ⟨?_, ?_⟩⟩
    · intro h
      exact hpA (hpxy.symm ▸ hA.vertical h y)
    · intro h
      apply hpr i
      rw [hpxy]
      exact vertical_fibre_saturated h y
    · intro h
      apply ht' i
      rw [← he]
      exact h
  push Not at hRx
  obtain ⟨q, hqR, hqx⟩ := hRx
  have hi' := (hRc.image Prod.fst continuous_fst.continuousOn).ordConnected
  have hxR : (x : ℝ) ∈ Prod.fst '' R := mem_image_of_mem _ hpR
  have aux (z : cantorSet) (hz : (z : ℝ) ∈ Prod.fst '' R) :
      ∃ t : VerticalHeight, ((z : ℝ), (t : ℝ)) ∈ B := by
    obtain ⟨w, hw, he⟩ := hz
    refine ⟨⟨w.2, hRy w hw⟩, ?_⟩
    simpa [← he] using (hRB hw).1
  rcases lt_or_gt_of_ne hqx with hqx | hxq
  · obtain ⟨z, hz⟩ := exists_cantor_between_left hx hqx
    apply window S hi r hAD hm hBc J hJ hproj
      (isOpen_Ioo.preimage continuous_subtypeVal) ⟨z, hz⟩
    exact fun w hw ↦ aux w (hi'.out (mem_image_of_mem _ hqR) hxR ⟨hw.1.le, hw.2.le⟩)
  · obtain ⟨z, hz⟩ := exists_cantor_between_right hx hxq
    apply window S hi r hAD hm hBc J hJ hproj
      (isOpen_Ioo.preimage continuous_subtypeVal) ⟨z, hz⟩
    exact fun w hw ↦ aux w (hi'.out hxR (mem_image_of_mem _ hqR) ⟨hw.1.le, hw.2.le⟩)

/-- The residual carrier stays connected after fewer than continuum many choices. -/
theorem residual (hi : #ι < continuum) {A : Set carrier} (hA : ComposantSaturated A)
    (hAm : IsMeagre A) (hAc : IsSigmaCompact A) (hAE : exceptionalSeed ⊆ A)
    (hAD : S.D.points ⊆ A) (r : ι → carrier)
    (J : ι → LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' S.D.points))
    (hJ : ∀ i, S.good (J i)) {P : Set carrier} (hP : P.Finite) :
    IsPreconnected ((S.D.points \ P) ∪
      {p : carrier | p ∉ A ∧ ∀ i, p ∉ composant (r i) ∧ p.val ∉ (J i).curve}) := by
  apply isPreconnected_of_inter_closed_connected_separators isCompact_carrier
  intro B hBc hBp hBs
  by_cases hdis : Disjoint B ((Subtype.val : carrier → ℝ × ℝ) '' (S.D.points \ P))
  · have hfin := hP.image (Subtype.val : carrier → ℝ × ℝ)
    have hproj (i : ι) :
        IsMeagre {x : cantorSet | ∃ y : ℝ, ((x : ℝ), y) ∈ (J i).curve ∩ B} := by
      have he := image_sdiff Subtype.val_injective S.D.points P
      exact ((J i).sdiffFinite hfin).nowhereDense_projection hBc (he ▸ hdis) |>.isMeagre
    obtain ⟨p, hpB, hp⟩ := fresh S hi r hA hAm hAc hAE hAD hBc hBp hBs J hJ hproj
    exact ⟨p, Or.inr hp, hpB⟩
  · obtain ⟨p, hpB, q, hq, rfl⟩ := Set.not_disjoint_iff.mp hdis
    exact ⟨q, Or.inl hq, hpB⟩

end TopologyByExample.MetricZFC
