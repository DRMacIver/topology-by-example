/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.ExponentialBounds
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.DoubleOriginPlane
public import TopologyByExample.Spaces.FilippovDisk
public import TopologyByExample.Spaces.FiniteSupportSequences
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Spaces.SparseTwin024
public import TopologyByExample.Spaces.SparseTwin052
public import TopologyByExample.Spaces.UncountablePetalBouquet
public import TopologyByExample.Spaces.WheelWithoutHub
import Mathlib.Tactic.TypeStar

/-!
# Countable dispersion set closures for standalone base spaces

This file settles `HasCountableDispersionSet` (or its negation) on standalone base spaces whose
only remaining unknown main property is `has-countable-dispersion-set`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Cardinal
open scoped unitInterval

namespace TopologyByExample.Theorems.DispersionSetOnlyMainClosures

/-! ### Reusable general criteria -/

/-- A helper for countable preimages under a map injective on a set `s`. -/
private theorem countable_inter_preimage {X Y : Type*} {f : X → Y} {s : Set X} {t : Set Y}
    (ht : t.Countable) (hinj : InjOn f s) : (s ∩ f ⁻¹' t).Countable := by
  have : Countable t := ht.to_subtype
  let g : ↥(s ∩ f ⁻¹' t) → t := fun x ↦ ⟨f x.val, x.property.2⟩
  have hg : Injective g := fun a b hab ↦
    Subtype.ext (hinj a.property.1 b.property.1 (congrArg Subtype.val hab))
  exact countable_coe_iff.mp hg.countable

/-- The irrationals are totally disconnected in `ℝ`. -/
theorem isTotallyDisconnected_compl_rat :
    IsTotallyDisconnected (range ((↑) : ℚ → ℝ))ᶜ := by
  intro s hs hconn x hx y hy
  by_contra hxy
  rcases lt_or_gt_of_ne hxy with hlt | hlt
  · obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hlt
    exact hs (hconn.Icc_subset hx hy ⟨hxq.le, hqy.le⟩) ⟨q, rfl⟩
  · obtain ⟨q, hyq, hqx⟩ := exists_rat_btwn hlt
    exact hs (hconn.Icc_subset hy hx ⟨hyq.le, hqx.le⟩) ⟨q, rfl⟩

/-- The real line has a countable dispersion set (the rationals). -/
theorem hasCountableDispersionSet_real : HasCountableDispersionSet ℝ :=
  ⟨range ((↑) : ℚ → ℝ), countable_range _, isTotallyDisconnected_compl_rat⟩

/-- A continuous injection into a space with a countable dispersion set has a countable dispersion
set. -/
theorem hasCountableDispersionSet_of_continuous_injective {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : Continuous f) (hinj : Injective f) (hY : HasCountableDispersionSet Y) :
    HasCountableDispersionSet X := by
  obtain ⟨D, hDc, hDt⟩ := hY.exists_set
  refine ⟨f ⁻¹' D, hDc.preimage hinj, ?_⟩
  intro s hs hconn x hx y hy
  have hsub : f '' s ⊆ Dᶜ := by
    rintro _ ⟨z, hz, rfl⟩
    exact hs hz
  exact hinj (hDt (f '' s) hsub (hconn.image f hf.continuousOn)
    (mem_image_of_mem f hx) (mem_image_of_mem f hy))

/-- A continuous map to a space with a countable dispersion set whose preimage of the dispersion
set is countable and whose fibers outside it are totally disconnected yields a countable dispersion
set. -/
theorem hasCountableDispersionSet_of_continuous_fibers {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : Continuous f)
    {D₀ : Set Y} (hD₀t : IsTotallyDisconnected D₀ᶜ)
    (hpre : (f ⁻¹' D₀).Countable)
    (hfib : ∀ y ∈ D₀ᶜ, IsTotallyDisconnected (f ⁻¹' {y})) :
    HasCountableDispersionSet X := by
  refine ⟨f ⁻¹' D₀, hpre, ?_⟩
  intro s hs hconn x hx y hy
  have hsub : f '' s ⊆ D₀ᶜ := by
    rintro _ ⟨z, hz, rfl⟩
    exact hs hz
  have hfx : f x ∈ D₀ᶜ := hs hx
  have hs_fib : s ⊆ f ⁻¹' {f x} := fun z hz ↦
    hD₀t (f '' s) hsub (hconn.image f hf.continuousOn)
      (mem_image_of_mem f hz) (mem_image_of_mem f hx)
  exact hfib (f x) hfx s hs_fib hconn hx hy

/-- If removing a countable set leaves a subspace admitting a continuous injection into a totally
disconnected space, the space has a countable dispersion set. -/
theorem hasCountableDispersionSet_of_compl_continuous_injective {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [TotallyDisconnectedSpace Y]
    {D : Set X} (hDc : D.Countable) {f : ↥Dᶜ → Y}
    (hf : Continuous f) (hinj : Injective f) :
    HasCountableDispersionSet X := by
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn x hx y hy
  let s' : Set ↥Dᶜ := ((↑) : ↥Dᶜ → X) ⁻¹' s
  have hconn' : IsPreconnected s' := by
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
    have himg : ((↑) : ↥Dᶜ → X) '' s' = s := by
      ext z
      exact ⟨by rintro ⟨w, hw, rfl⟩; exact hw, fun hz ↦ ⟨⟨z, hs hz⟩, hz, rfl⟩⟩
    rwa [himg]
  have hsub := TotallyDisconnectedSpace.isTotallyDisconnected_univ (α := Y)
    (f '' s') (subset_univ _) (hconn'.image f hf.continuousOn)
  have heq : f ⟨x, hs hx⟩ = f ⟨y, hs hy⟩ :=
    hsub (mem_image_of_mem f hx) (mem_image_of_mem f hy)
  exact congrArg Subtype.val (hinj heq)

/-- Every countable subset of `ℝ` is totally disconnected. -/
theorem isTotallyDisconnected_of_countable_real {S : Set ℝ} (hS : S.Countable) :
    IsTotallyDisconnected S := by
  intro s hs hconn x hx y hy
  by_contra hxy
  rcases lt_or_gt_of_ne hxy with hlt | hlt
  · have hsub : Icc x y ⊆ S := (hconn.Icc_subset hx hy).trans hs
    have hunc : ¬ (Icc x y).Countable := by
      intro hc
      have hle : #(Icc x y) ≤ aleph0 := Cardinal.mk_le_aleph0_iff.mpr hc.to_subtype
      rw [Cardinal.mk_Icc_real hlt] at hle
      exact (not_le_of_gt Cardinal.aleph0_lt_continuum) hle
    exact hunc (hS.mono hsub)
  · have hsub : Icc y x ⊆ S := (hconn.Icc_subset hy hx).trans hs
    have hunc : ¬ (Icc y x).Countable := by
      intro hc
      have hle : #(Icc y x) ≤ aleph0 := Cardinal.mk_le_aleph0_iff.mpr hc.to_subtype
      rw [Cardinal.mk_Icc_real hlt] at hle
      exact (not_le_of_gt Cardinal.aleph0_lt_continuum) hle
    exact hunc (hS.mono hsub)

/-- A space containing uncountably many pairwise disjoint nondegenerate preconnected subsets has no
countable dispersion set. -/
theorem not_hasCountableDispersionSet_of_disjoint_family {X ι : Type*}
    [TopologicalSpace X] [Uncountable ι] {S : ι → Set X}
    (hdisj : Pairwise (Disjoint on S))
    (hconn : ∀ i, IsPreconnected (S i))
    (hnt : ∀ i, (S i).Nontrivial) :
    ¬ HasCountableDispersionSet X := by
  rintro ⟨D, hDc, hDt⟩
  let hit : Set ι := {i | (S i ∩ D).Nonempty}
  have hhit : hit.Countable := by
    have : Countable D := hDc.to_subtype
    let pick : hit → D := fun i ↦ ⟨i.property.choose, i.property.choose_spec.2⟩
    have hpinj : Injective pick := by
      intro i j hij
      apply Subtype.ext
      by_contra hne
      have hi : (pick i : X) ∈ S i.val := i.property.choose_spec.1
      have hj : (pick j : X) ∈ S j.val := j.property.choose_spec.1
      rw [hij] at hi
      exact Set.disjoint_left.mp (hdisj hne) hi hj
    exact countable_coe_iff.mp hpinj.countable
  have hnotuniv : hit ≠ Set.univ := fun h ↦
    not_countable (α := ι) (by rwa [← countable_univ_iff, ← h])
  obtain ⟨i, hi⟩ := (ne_univ_iff_exists_notMem _).mp hnotuniv
  have hsub : S i ⊆ Dᶜ := fun x hx hxD ↦ hi ⟨x, hx, hxD⟩
  exact (hnt i).not_subsingleton (hDt (S i) hsub (hconn i))

/-- A family of continuous maps from a nontrivial preconnected space, indexed by an uncountable
type and jointly injective, rules out a countable dispersion set. -/
theorem not_hasCountableDispersionSet_of_family_maps {X ι T : Type*}
    [TopologicalSpace X] [Uncountable ι] [TopologicalSpace T] [PreconnectedSpace T] [Nontrivial T]
    (f : ι → T → X) (hf : ∀ i, Continuous (f i))
    (hinj : Injective (fun p : ι × T ↦ f p.1 p.2)) :
    ¬ HasCountableDispersionSet X := by
  refine not_hasCountableDispersionSet_of_disjoint_family (S := fun i ↦ range (f i)) ?_ ?_ ?_
  · intro i j hij
    refine Set.disjoint_left.mpr ?_
    rintro _ ⟨t₁, rfl⟩ ⟨t₂, ht⟩
    have hpair : ((i, t₁) : ι × T) = (j, t₂) := hinj ht.symm
    exact hij (congrArg Prod.fst hpair)
  · intro i
    exact isPreconnected_range (hf i)
  · intro i
    obtain ⟨t₁, t₂, hne⟩ := exists_pair_ne T
    refine ⟨f i t₁, mem_range_self _, f i t₂, mem_range_self _, fun heq ↦ ?_⟩
    have hpair : ((i, t₁) : ι × T) = (i, t₂) := hinj heq
    exact hne (congrArg Prod.snd hpair)

/-- In a preconnected linear order with the order topology, every open interval is preconnected. -/
private theorem isPreconnected_Ioo_of_preconnectedSpace {X : Type*}
    [LinearOrder X] [TopologicalSpace X] [OrderTopology X] [PreconnectedSpace X] (a b : X) :
    IsPreconnected (Ioo a b) := by
  intro U V hU hV hcov hU_ne hV_ne
  by_contra hdisj
  obtain ⟨x, hxI, hxU⟩ := hU_ne
  obtain ⟨y, hyI, hyV⟩ := hV_ne
  have hxy : x ≠ y := fun h ↦ hdisj ⟨x, hxI, hxU, h ▸ hyV⟩
  have hcase : ∀ {U' V' : Set X} {x' y' : X}, IsOpen U' → IsOpen V' → Ioo a b ⊆ U' ∪ V' →
      ¬ (Ioo a b ∩ (U' ∩ V')).Nonempty → x' ∈ Ioo a b → y' ∈ Ioo a b →
      x' ∈ U' → y' ∈ V' → x' < y' → False := by
    intro U' V' x' y' hU' hV' hcov' hdisj' hxI' hyI' hxU' hyV' hlt
    let A : Set X := Iio x' ∪ (Ioo a y' ∩ U')
    let B : Set X := Ioi y' ∪ (Ioo x' b ∩ V')
    have hA : IsOpen A := isOpen_Iio.union (isOpen_Ioo.inter hU')
    have hB : IsOpen B := isOpen_Ioi.union (isOpen_Ioo.inter hV')
    have hAB_cov : Set.univ ⊆ A ∪ B := by
      intro z _
      rcases lt_or_ge z x' with hzx | hxz
      · exact Or.inl (Or.inl hzx)
      · rcases lt_or_ge y' z with hyz | hzy
        · exact Or.inr (Or.inl hyz)
        · have hzI : z ∈ Ioo a b := ⟨hxI'.1.trans_le hxz, hzy.trans_lt hyI'.2⟩
          rcases lt_or_eq_of_le hxz with hxz' | rfl
          · rcases lt_or_eq_of_le hzy with hzy' | rfl
            · rcases hcov' hzI with hzU | hzV
              · exact Or.inl (Or.inr ⟨⟨hzI.1, hzy'⟩, hzU⟩)
              · exact Or.inr (Or.inr ⟨⟨hxz', hzI.2⟩, hzV⟩)
            · exact Or.inr (Or.inr ⟨⟨hlt, hyI'.2⟩, hyV'⟩)
          · exact Or.inl (Or.inr ⟨⟨hxI'.1, hlt⟩, hxU'⟩)
    obtain ⟨w, _, hwA, hwB⟩ := isPreconnected_univ A B hA hB hAB_cov
      ⟨x', trivial, Or.inr ⟨⟨hxI'.1, hlt⟩, hxU'⟩⟩
      ⟨y', trivial, Or.inr ⟨⟨hlt, hyI'.2⟩, hyV'⟩⟩
    rcases hwA with hwx | ⟨⟨haw, hwy⟩, hwU⟩
    · rcases hwB with hwy | ⟨⟨hxw, _⟩, _⟩
      · exact (hwx.trans hlt).not_gt hwy
      · exact hwx.not_gt hxw
    · rcases hwB with hyw | ⟨⟨_, hwb⟩, hwV⟩
      · exact hwy.not_gt hyw
      · exact hdisj' ⟨w, ⟨haw, hwb⟩, hwU, hwV⟩
  rcases lt_or_gt_of_ne hxy with hlt | hlt
  · exact hcase hU hV hcov hdisj hxI hyI hxU hyV hlt
  · exact hcase hV hU (by simpa only [union_comm] using hcov)
      (by simpa only [inter_comm] using hdisj) hyI hxI hyV hxU hlt

/-- Any non-separable connected densely ordered linear order with the order topology has no
countable dispersion set. -/
theorem not_hasCountableDispersionSet_of_linearOrder_not_separable {X : Type*}
    [LinearOrder X] [TopologicalSpace X] [OrderTopology X] [DenselyOrdered X]
    [PreconnectedSpace X] (hns : ¬ SeparableSpace X) :
    ¬ HasCountableDispersionSet X := by
  rintro ⟨D, hDc, hDt⟩
  have hnd : ¬ Dense D := fun hd ↦ hns ⟨⟨D, hDc, hd⟩⟩
  have hne : (closure D)ᶜ.Nonempty := by
    rw [ne_empty_iff_nonempty.symm]
    intro he
    apply hnd
    rw [dense_iff_closure_eq]
    exact compl_empty_iff.mp he
  obtain ⟨x, hx⟩ := hne
  have hopen : IsOpen (closure D)ᶜ := isClosed_closure.isOpen_compl
  have hnhds : (closure D)ᶜ ∈ 𝓝 x := hopen.mem_nhds hx
  have hntX : Nontrivial X := by
    by_contra h
    rw [not_nontrivial_iff_subsingleton] at h
    exact hns inferInstance
  -- Find a point `y ∈ (closure D)ᶜ` that is neither top nor bottom of `X`
  have hex_mid : ∃ y ∈ (closure D)ᶜ, (∃ u : X, u < y) ∧ (∃ v : X, y < v) := by
    by_cases h1 : (∃ u : X, u < x) ∧ (∃ v : X, x < v)
    · exact ⟨x, hx, h1.1, h1.2⟩
    · have hnot_sub : ¬ ((closure D)ᶜ ⊆ {x}) := by
        intro hsub
        have hopen_x : IsOpen ({x} : Set X) := by
          have heq : (closure D)ᶜ = {x} := Subset.antisymm hsub (singleton_subset_iff.mpr hx)
          exact heq ▸ hopen
        have hcl_x : IsClosed ({x} : Set X) := isClosed_singleton
        obtain ⟨z, hzx⟩ := exists_ne x
        have hconn := isPreconnected_univ ({x} : Set X) ({x}ᶜ : Set X) hopen_x hcl_x.isOpen_compl
          (by intro w _; exact em (w = x)) ⟨x, trivial, rfl⟩ ⟨z, trivial, hzx⟩
        obtain ⟨w, _, hw1, hw2⟩ := hconn
        exact hw2 hw1
      obtain ⟨x', hx', hx'ne⟩ := not_subset.mp hnot_sub
      by_cases h2 : (∃ u : X, u < x') ∧ (∃ v : X, x' < v)
      · exact ⟨x', hx', h2.1, h2.2⟩
      · have hnot_pair : ¬ ((closure D)ᶜ ⊆ {x, x'}) := by
          intro hsub
          have hpair_open : IsOpen ((closure D)ᶜ) := hopen
          have hpair_closed : IsClosed ((closure D)ᶜ) :=
            ((Set.toFinite ({x, x'} : Set X)).subset hsub).isClosed
          have hne_pair : ({x, x'} : Set X) ≠ Set.univ := by
            intro huniv
            have hlt_xx' : x < x' ∨ x' < x := lt_or_gt_of_ne (Ne.symm hx'ne)
            rcases hlt_xx' with hlt | hlt
            · obtain ⟨m, hm1, hm2⟩ := exists_between hlt
              have hm : m ∈ ({x, x'} : Set X) := huniv.symm ▸ trivial
              rcases hm with rfl | rfl <;> exact lt_irrefl _ (by assumption)
            · obtain ⟨m, hm1, hm2⟩ := exists_between hlt
              have hm : m ∈ ({x, x'} : Set X) := huniv.symm ▸ trivial
              rcases hm with rfl | rfl <;> exact lt_irrefl _ (by assumption)
          obtain ⟨z, hz⟩ := (ne_univ_iff_exists_notMem _).mp hne_pair
          have hz_cl : z ∈ closure D := by
            by_contra hz'
            exact hz (hsub hz')
          have hconn := isPreconnected_univ (closure D)ᶜ (closure D) hpair_open
            (compl_compl (closure D) ▸ hpair_closed.isOpen_compl)
            (fun w _ ↦ (em (w ∈ closure D)).symm)
            ⟨x, trivial, hx⟩ ⟨z, trivial, hz_cl⟩
          obtain ⟨w, _, hw1, hw2⟩ := hconn
          exact hw1 hw2
        obtain ⟨y, hy, hypair⟩ := not_subset.mp hnot_pair
        have hyx : y ≠ x := fun h ↦ hypair (Or.inl h)
        have hyx' : y ≠ x' := fun h ↦ hypair (Or.inr h)
        refine ⟨y, hy, ?_, ?_⟩
        · by_contra hbot
          push Not at hbot
          have hxy : y < x := lt_of_le_of_ne (hbot x) hyx
          have hx'y : y < x' := lt_of_le_of_ne (hbot x') hyx'
          rcases lt_or_gt_of_ne (Ne.symm hx'ne) with hxx' | hx'x
          · exact h1 ⟨⟨y, hxy⟩, ⟨x', hxx'⟩⟩
          · exact h2 ⟨⟨y, hx'y⟩, ⟨x, hx'x⟩⟩
        · by_contra htop
          push Not at htop
          have hxy : x < y := lt_of_le_of_ne (htop x) (Ne.symm hyx)
          have hx'y : x' < y := lt_of_le_of_ne (htop x') (Ne.symm hyx')
          rcases lt_or_gt_of_ne (Ne.symm hx'ne) with hxx' | hx'x
          · exact h2 ⟨⟨x, hxx'⟩, ⟨y, hx'y⟩⟩
          · exact h1 ⟨⟨x', hx'x⟩, ⟨y, hxy⟩⟩
  obtain ⟨y, hy, ⟨u, hu⟩, ⟨v, hv⟩⟩ := hex_mid
  obtain ⟨a, b, ⟨hay, hyb⟩, hsub⟩ :=
    (mem_nhds_iff_exists_Ioo_subset' ⟨u, hu⟩ ⟨v, hv⟩).mp (hopen.mem_nhds hy)
  have hab : a < b := hay.trans hyb
  have hIoo_sub : Ioo a b ⊆ Dᶜ := hsub.trans (compl_subset_compl.mpr subset_closure)
  obtain ⟨c, hac, hcb⟩ := exists_between hab
  obtain ⟨d, hcd, hdb⟩ := exists_between hcb
  exact hcd.ne (hDt (Ioo a b) hIoo_sub (isPreconnected_Ioo_of_preconnectedSpace a b)
    ⟨hac, hcb⟩ ⟨hac.trans hcd, hdb⟩)

/-! ### Group 1: Finer than `ℝ` (`HasCountableDispersionSet` = true) -/

/-- The K-topology has a countable dispersion set (the rationals). -/
theorem kTopology_hasCountableDispersionSet : HasCountableDispersionSet KTopology :=
  hasCountableDispersionSet_of_continuous_injective
    KTopology.continuous_toReal KTopology.toReal.injective hasCountableDispersionSet_real

/-- The deleted sequence of intervals topology has a countable dispersion set. -/
theorem deletedSequenceOfIntervals_hasCountableDispersionSet :
    HasCountableDispersionSet DeletedSequenceOfIntervals :=
  hasCountableDispersionSet_of_continuous_injective
    DeletedSequenceOfIntervals.continuous_toReal
    DeletedSequenceOfIntervals.toReal.injective
    hasCountableDispersionSet_real

/-- The indiscrete rational extension of `ℝ` has a countable dispersion set. -/
theorem indiscreteRationalExtension_hasCountableDispersionSet :
    HasCountableDispersionSet IndiscreteRationalExtension :=
  hasCountableDispersionSet_of_continuous_injective
    IndiscreteExtension.continuous_toReal
    IndiscreteExtension.toReal.injective
    hasCountableDispersionSet_real

/-- The indiscrete irrational extension of `ℝ` has a countable dispersion set. -/
theorem indiscreteIrrationalExtension_hasCountableDispersionSet :
    HasCountableDispersionSet IndiscreteIrrationalExtension :=
  hasCountableDispersionSet_of_continuous_injective
    IndiscreteExtension.continuous_toReal
    IndiscreteExtension.toReal.injective
    hasCountableDispersionSet_real

/-- The pointed rational extension of `ℝ` has a countable dispersion set. -/
theorem pointedRationalExtension_hasCountableDispersionSet :
    HasCountableDispersionSet PointedRationalExtension :=
  hasCountableDispersionSet_of_continuous_injective
    PointedExtension.continuous_toReal
    PointedExtension.toReal.injective
    hasCountableDispersionSet_real

/-- The pointed irrational extension of `ℝ` has a countable dispersion set. -/
theorem pointedIrrationalExtension_hasCountableDispersionSet :
    HasCountableDispersionSet PointedIrrationalExtension :=
  hasCountableDispersionSet_of_continuous_injective
    PointedExtension.continuous_toReal
    PointedExtension.toReal.injective
    hasCountableDispersionSet_real

/-- Tangora's connected space has a countable dispersion set. -/
theorem tangora_hasCountableDispersionSet : HasCountableDispersionSet Tangora :=
  hasCountableDispersionSet_of_continuous_injective
    Tangora.continuous_toReal Tangora.toReal.injective hasCountableDispersionSet_real

/-! ### Group 2: Non-separable connected densely ordered linear orders (`false`) -/

/-- The long ray has no countable dispersion set. -/
theorem longRay_not_hasCountableDispersionSet : ¬ HasCountableDispersionSet LongRay :=
  not_hasCountableDispersionSet_of_linearOrder_not_separable fun _ ↦
    LongRay.not_countableChainCondition countableChainCondition_of_separableSpace

/-- The open long ray has no countable dispersion set. -/
theorem openLongRay_not_hasCountableDispersionSet : ¬ HasCountableDispersionSet OpenLongRay :=
  not_hasCountableDispersionSet_of_linearOrder_not_separable fun _ ↦
    OpenLongRay.not_countableChainCondition countableChainCondition_of_separableSpace

/-- The long line has no countable dispersion set. -/
theorem longLine_not_hasCountableDispersionSet : ¬ HasCountableDispersionSet LongLine :=
  not_hasCountableDispersionSet_of_linearOrder_not_separable fun _ ↦
    LongLine.not_countableChainCondition countableChainCondition_of_separableSpace

/-- The lexicographic square has no countable dispersion set. -/
theorem lexicographicSquare_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet LexicographicSquare :=
  not_hasCountableDispersionSet_of_linearOrder_not_separable LexicographicSquare.not_separableSpace

/-- The lexicographic Hilbert cube has no countable dispersion set. -/
theorem lexicographicHilbertCube_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet LexicographicHilbertCube :=
  not_hasCountableDispersionSet_of_linearOrder_not_separable fun _ ↦
    LexicographicHilbertCube.not_countableChainCondition countableChainCondition_of_separableSpace

/-- A Suslin line has no countable dispersion set. -/
theorem suslinLine_not_hasCountableDispersionSet (h : SuslinLine.ExistsBinarySouslinTree) :
    ¬ HasCountableDispersionSet (SuslinLine.Space h) :=
  not_hasCountableDispersionSet_of_linearOrder_not_separable (SuslinLine.not_separableSpace h)

/-- A compact Suslin interval has no countable dispersion set. -/
theorem compactSuslinInterval_not_hasCountableDispersionSet
    (h : SuslinLine.ExistsBinarySouslinTree) :
    ¬ HasCountableDispersionSet (SuslinProductCone.Interval h) :=
  not_hasCountableDispersionSet_of_linearOrder_not_separable
    (SuslinProductCone.interval_not_separable h)

/-! ### Group 3: Uncountable pairwise disjoint families of arcs/circles (`false`) -/

/-- The Alexandroff square has no countable dispersion set. -/
theorem alexandroffSquare_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet AlexandroffSquare := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := I) (T := I)
    (fun x t ↦ AlexandroffSquare.mk x t)
    (fun x ↦ AlexandroffSquare.continuous_vertical x) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have h' := AlexandroffSquare.mk_inj.mp h
  exact Prod.ext h'.1 h'.2

/-- The butterfly space has no countable dispersion set. -/
theorem butterfly_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet Butterfly := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := I)
    (fun x t ↦ Butterfly.ofUpper ⟨(x, (t : ℝ) + 1), by linarith [t.property.1]⟩)
    (fun x ↦ Butterfly.continuous_ofUpper.comp
      ((continuous_const.prodMk (continuous_subtypeVal.add continuous_const)).subtype_mk
        fun t ↦ by dsimp only [Pi.add_apply]; linarith [t.property.1])) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have hv := congrArg Butterfly.toPlane h
  simp only [Butterfly.ofUpper, Butterfly.ofPlane, Butterfly.toPlane] at hv
  have h1 : x₁ = x₂ := congrArg Prod.fst hv
  have h2 : max ((t₁ : ℝ) + 1) 0 = max ((t₂ : ℝ) + 1) 0 := congrArg Prod.snd hv
  rw [max_eq_left (by linarith [t₁.property.1]), max_eq_left (by linarith [t₂.property.1])] at h2
  exact Prod.ext h1 (Subtype.ext (by linarith))

/-- The compact uncountable star has no countable dispersion set. -/
theorem compactUncountableStar_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet CompactUncountableStar := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := I)
    (fun r t ↦ (OnePoint.some ((WithTopology.toTopology (t := ⊥) r : WithTopology ℝ ⊥),
      ⟨(t : ℝ) / 2, by linarith [t.property.1], by linarith [t.property.2]⟩) :
      CompactUncountableStar))
    (fun r ↦ OnePoint.continuous_coe.comp
      (continuous_const.prodMk
        ((continuous_subtypeVal.div_const 2).subtype_mk
          fun t ↦ ⟨by linarith [t.property.1], by linarith [t.property.2]⟩))) ?_
  rintro ⟨r₁, t₁⟩ ⟨r₂, t₂⟩ h
  have h' := OnePoint.coe_eq_coe.mp h
  have h1 : r₁ = r₂ := congrArg (fun p ↦ WithTopology.ofTopology p.1) h'
  have h2 : (t₁ : ℝ) / 2 = (t₂ : ℝ) / 2 := congrArg (fun p ↦ (p.2 : ℝ)) h'
  exact Prod.ext h1 (Subtype.ext (by linarith))

/-- The cone over the lexicographic square has no countable dispersion set. -/
theorem coneLexicographicSquare_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet ConeLexicographicSquare := by
  have : Uncountable LexicographicSquare := by
    rw [← not_countable_iff]
    intro h
    exact LexicographicSquare.not_separableSpace inferInstance
  let half : I → OnePoint (Iio (1 : I)) := fun t ↦
    OnePoint.some ⟨⟨(t : ℝ) / 2, by linarith [t.property.1], by linarith [t.property.2]⟩,
      show ((t : ℝ) / 2 : ℝ) < 1 by linarith [t.property.2]⟩
  have hhalf : Continuous half :=
    OnePoint.continuous_coe.comp
      (((continuous_subtypeVal.div_const 2).subtype_mk
        fun t ↦ ⟨by linarith [t.property.1], by linarith [t.property.2]⟩).subtype_mk
        fun t ↦ show ((t : ℝ) / 2 : ℝ) < 1 by linarith [t.property.2])
  refine not_hasCountableDispersionSet_of_family_maps (ι := LexicographicSquare) (T := I)
    (fun x t ↦ ConeLexicographicSquare.ray x (half t))
    (fun x ↦ (ConeLexicographicSquare.continuous_ray x).comp hhalf) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have h' : (x₁, (⟨⟨(t₁ : ℝ) / 2, by linarith [t₁.property.1], by linarith [t₁.property.2]⟩,
      show ((t₁ : ℝ) / 2 : ℝ) < 1 by linarith [t₁.property.2]⟩ : Iio (1 : I))) =
    (x₂, ⟨⟨(t₂ : ℝ) / 2, by linarith [t₂.property.1], by linarith [t₂.property.2]⟩,
      show ((t₂ : ℝ) / 2 : ℝ) < 1 by linarith [t₂.property.2]⟩) :=
    OnePoint.coe_eq_coe.mp h
  have h1 : x₁ = x₂ := congrArg Prod.fst h'
  have h2 : (t₁ : ℝ) / 2 = (t₂ : ℝ) / 2 := congrArg (fun p ↦ ((p.2 : I) : ℝ)) h'
  exact Prod.ext h1 (Subtype.ext (by linarith))

/-- The continuum cube `[0, 1]^[0, 1]` has no countable dispersion set. -/
theorem continuumCube_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet ContinuumCube := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := I) (T := I)
    (fun a t x ↦ if x = 0 then a else t)
    (fun a ↦ continuous_pi fun x ↦ by split_ifs; exacts [continuous_const, continuous_id]) ?_
  rintro ⟨a₁, t₁⟩ ⟨a₂, t₂⟩ h
  have h0 : a₁ = a₂ := by simpa only [↓reduceIte] using congrFun h 0
  have h1 : t₁ = t₂ := by simpa only [one_ne_zero, ↓reduceIte] using congrFun h 1
  exact Prod.ext h0 h1

/-- The deleted diameter topology has no countable dispersion set. -/
theorem deletedDiameter_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet DeletedDiameter := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := ℝ)
    (fun x t ↦ DeletedDiameter.ofPlane ((x, 0) + t • (0, 1)))
    (fun x ↦ DeletedDiameter.continuous_line (x, 0) (by norm_num : (0, (1 : ℝ)).2 ≠ 0)) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have hv := congrArg DeletedDiameter.toPlane h
  simp only [DeletedDiameter.toPlane, DeletedDiameter.ofPlane, DeletedDiscPlane.toPlane_ofPlane,
    Prod.smul_mk, smul_eq_mul, mul_zero, mul_one, Prod.mk_add_mk, add_zero, zero_add] at hv
  exact hv

/-- The deleted radius topology has no countable dispersion set. -/
theorem deletedRadius_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet DeletedRadius := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := ℝ)
    (fun x t ↦ DeletedRadius.ofPlane ((x, 0) + t • (0, 1)))
    (fun x ↦ DeletedRadius.continuous_line (x, 0) (by norm_num : (0, (1 : ℝ)).2 ≠ 0)) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have hv := congrArg DeletedRadius.toPlane h
  simp only [DeletedRadius.toPlane, DeletedRadius.ofPlane, DeletedDiscPlane.toPlane_ofPlane,
    Prod.smul_mk, smul_eq_mul, mul_zero, mul_one, Prod.mk_add_mk, add_zero, zero_add] at hv
  exact hv

/-- The double origin plane has no countable dispersion set. -/
theorem doubleOriginPlane_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet DoubleOriginPlane := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := I)
    (fun x t ↦ DoubleOriginPlane.away ⟨(x, (t : ℝ) + 1), by
      intro h; have := congrArg Prod.snd h; simp at this; linarith [t.property.1]⟩)
    (fun x ↦ DoubleOriginPlane.isOpenEmbedding_away.continuous.comp
      ((continuous_const.prodMk (continuous_subtypeVal.add continuous_const)).subtype_mk
        fun t ↦ by intro h; have := congrArg Prod.snd h; simp at this; linarith [t.property.1])) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have h' := DoubleOriginPlane.isOpenEmbedding_away.injective h
  have hv := congrArg Subtype.val h'
  have h1 : x₁ = x₂ := congrArg Prod.fst hv
  have h2 : (t₁ : ℝ) + 1 = (t₂ : ℝ) + 1 := congrArg Prod.snd hv
  exact Prod.ext h1 (Subtype.ext (by linarith))

/-- Filippov's blown-up disk has no countable dispersion set (it contains uncountably many
pairwise disjoint circles, one over each point of the Luzin set). -/
theorem filippovDisk_not_hasCountableDispersionSet (hCH : continuum.{0} = aleph 1) :
    ¬ HasCountableDispersionSet (FilippovDisk hCH) := by
  have : Uncountable (FilippovDiskConstructions.luzinSet hCH) := by
    rw [← not_countable_iff]
    exact FilippovDiskConstructions.luzinSet_not_countable hCH
  have : PreconnectedSpace FilippovDiskConstructions.S1 := by
    have hsurj : Surjective (fun θ : ℝ ↦ (⟨Complex.exp (θ * Complex.I), by
        simp only [mem_sphere_iff_norm, sub_zero, Complex.norm_exp_ofReal_mul_I]⟩ :
        FilippovDiskConstructions.S1)) := by
      rintro ⟨z, hz⟩
      rw [Metric.mem_sphere, dist_zero_right] at hz
      refine ⟨Complex.arg z, Subtype.ext ?_⟩
      simpa only [hz, Complex.ofReal_one, one_mul] using Complex.norm_mul_exp_arg_mul_I z
    have hcont : Continuous (fun θ : ℝ ↦ (⟨Complex.exp (θ * Complex.I), by
        simp only [mem_sphere_iff_norm, sub_zero, Complex.norm_exp_ofReal_mul_I]⟩ :
        FilippovDiskConstructions.S1)) :=
      Continuous.subtype_mk (Complex.continuous_exp.comp
        (Complex.continuous_ofReal.mul continuous_const)) _
    exact ⟨hsurj.range_eq ▸ isPreconnected_range hcont⟩
  have : Nontrivial FilippovDiskConstructions.S1 :=
    ⟨⟨⟨1, by simp⟩, ⟨-1, by simp⟩, by intro h; have := congrArg Subtype.val h; norm_num at this⟩⟩
  refine not_hasCountableDispersionSet_of_family_maps
    (ι := FilippovDiskConstructions.luzinSet hCH) (T := FilippovDiskConstructions.S1)
    (fun p u ↦ FilippovDiskConstructions.liftOn
      (FilippovDiskConstructions.luzinSet_subset_ball hCH) p u)
    (fun p ↦ FilippovDiskConstructions.continuous_liftOn
      (FilippovDiskConstructions.luzinSet_subset_ball hCH) p) ?_
  rintro ⟨p₁, u₁⟩ ⟨p₂, u₂⟩ h
  have hp : (p₁ : ℂ) = p₂ := by
    have := congrArg (fun z ↦ (FilippovDiskConstructions.proj z : ℂ)) h
    simpa only [FilippovDiskConstructions.proj, FilippovDiskConstructions.liftOn] using this
  have hp' : p₁ = p₂ := Subtype.ext hp
  subst hp'
  have hu : u₁ = u₂ := by
    have := congrArg (fun z ↦ z.val.2 p₁) h
    simpa only [FilippovDiskConstructions.liftOn, ↓reduceDIte] using this
  exact Prod.ext rfl hu

/-- Eventually-zero real sequences have no countable dispersion set. -/
theorem finiteSupportSequences_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet FiniteSupportSequences := by
  let f : ℝ → ℝ → FiniteSupportSequences := fun a t ↦
    ⟨fun n ↦ if n = 0 then a else if n = 1 then t else 0,
      ⟨2, fun n hn ↦ by
        have h0 : n ≠ 0 := by omega
        have h1 : n ≠ 1 := by omega
        simp only [h0, ↓reduceIte, h1]⟩⟩
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := ℝ) f
    (fun a ↦ Continuous.subtype_mk (continuous_pi fun n ↦ by
      split_ifs
      · exact continuous_const
      · exact continuous_id
      · exact continuous_const) _) ?_
  rintro ⟨a₁, t₁⟩ ⟨a₂, t₂⟩ h
  have hv := congrArg Subtype.val h
  have h0 : a₁ = a₂ := by simpa [f] using congrFun hv 0
  have h1 : t₁ = t₂ := by simpa [f] using congrFun hv 1
  exact Prod.ext h0 h1

/-- The half-disc topology has no countable dispersion set. -/
theorem halfDisc_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet HalfDisc := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := I)
    (fun x t ↦ HalfDisc.ofPlane (x, (t : ℝ) + 1))
    (fun x ↦ (HalfDisc.continuous_ofPlane_vertical x).comp
      (continuous_subtypeVal.add continuous_const)) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have hv := congrArg HalfDisc.toPlane h
  simp only [HalfDisc.ofPlane, HalfDisc.toPlane] at hv
  have h1 : x₁ = x₂ := congrArg Prod.fst hv
  have h2 : max ((t₁ : ℝ) + 1) 0 = max ((t₂ : ℝ) + 1) 0 := congrArg Prod.snd hv
  rw [max_eq_left (by linarith [t₁.property.1]), max_eq_left (by linarith [t₂.property.1])] at h2
  exact Prod.ext h1 (Subtype.ext (by linarith))

/-- Helly space has no countable dispersion set. -/
theorem helly_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet Helly.Space := by
  let ι := Ioo (0 : ℝ) (1 / 2)
  have : Uncountable ι := by
    rw [← not_countable_iff, ← Cardinal.mk_le_aleph0_iff,
      Cardinal.mk_Ioo_real (by norm_num : (0 : ℝ) < 1 / 2)]
    exact not_le_of_gt Cardinal.aleph0_lt_continuum
  let g (a : ι) (t : I) (x : I) : I :=
    if (x : ℝ) < 1 / 3 then 0
    else if (x : ℝ) < 2 / 3 then ⟨a.val, a.property.1.le, by linarith [a.property.2]⟩
    else ⟨1 / 2 + (t : ℝ) / 2, by linarith [t.property.1], by linarith [t.property.2]⟩
  have hmono : ∀ (a : ι) (t : I), Monotone (g a t) := by
    intro a t x y hxy
    have hxy' : (x : ℝ) ≤ y := hxy
    change (g a t x : ℝ) ≤ g a t y
    simp only [g]
    split_ifs <;> simp only [Set.Icc.coe_zero] <;>
      linarith [a.property.1, a.property.2, t.property.1, t.property.2]
  refine not_hasCountableDispersionSet_of_family_maps (ι := ι) (T := I)
    (fun a t ↦ ⟨g a t, hmono a t⟩)
    (fun a ↦ Continuous.subtype_mk (continuous_pi fun x ↦ by
      simp only [g]
      split_ifs
      · exact continuous_const
      · exact continuous_const
      · exact Continuous.subtype_mk
          (continuous_const.add (continuous_subtypeVal.div_const 2)) _) _) ?_
  rintro ⟨a₁, t₁⟩ ⟨a₂, t₂⟩ h
  have hv := congrArg Subtype.val h
  have hmid : (g a₁ t₁ ⟨1 / 2, by norm_num, by norm_num⟩ : ℝ) =
      g a₂ t₂ ⟨1 / 2, by norm_num, by norm_num⟩ :=
    congrArg Subtype.val (congrFun hv ⟨1 / 2, by norm_num, by norm_num⟩)
  have htop : (g a₁ t₁ 1 : ℝ) = g a₂ t₂ 1 :=
    congrArg Subtype.val (congrFun hv 1)
  have ha : a₁ = a₂ := by
    apply Subtype.ext
    simp only [g] at hmid
    norm_num at hmid
    exact hmid
  have ht : t₁ = t₂ := by
    apply Subtype.ext
    simp only [g, Set.Icc.coe_one] at htop
    norm_num at htop
    linarith
  exact Prod.ext ha ht

/-- The Niemytzki plane has no countable dispersion set. -/
theorem niemytzki_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet Niemytzki := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := I)
    (fun x t ↦ Niemytzki.ofPlane (x, (t : ℝ) + 1))
    (fun x ↦ (Niemytzki.continuous_ofPlane_vertical x).comp
      (continuous_subtypeVal.add continuous_const)) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have hv := congrArg Niemytzki.toPlane h
  simp only [Niemytzki.ofPlane, Niemytzki.toPlane] at hv
  have h1 : x₁ = x₂ := congrArg Prod.fst hv
  have h2 : max ((t₁ : ℝ) + 1) 0 = max ((t₂ : ℝ) + 1) 0 := congrArg Prod.snd hv
  rw [max_eq_left (by linarith [t₁.property.1]), max_eq_left (by linarith [t₂.property.1])] at h2
  exact Prod.ext h1 (Subtype.ext (by linarith))

/-- The radial metric space has no countable dispersion set. -/
theorem radialMetric_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet RadialMetric := by
  let ι := Ioo (0 : ℝ) 1
  have : Uncountable ι := by
    rw [← not_countable_iff, ← Cardinal.mk_le_aleph0_iff,
      Cardinal.mk_Ioo_real (by norm_num : (0 : ℝ) < 1)]
    exact not_le_of_gt Cardinal.aleph0_lt_continuum
  let dir (θ : ι) : ℂ := Complex.exp (θ.val * Complex.I)
  have hcoll : ∀ θ : ι, RadialMetric.Coll (dir θ) ((2 : ℝ) * dir θ) := by
    intro θ
    simp only [RadialMetric.Coll, Complex.ofReal_ofNat, Complex.mul_im, Complex.re_ofNat,
        Complex.im_ofNat, zero_mul, add_zero, Complex.mul_re, sub_zero]
    ring
  refine not_hasCountableDispersionSet_of_family_maps (ι := ι) (T := I)
    (fun θ t ↦ RadialMetric.toRad (RadialMetric.seg (dir θ) ((2 : ℝ) * dir θ) (t : ℝ)))
    (fun θ ↦ (RadialMetric.continuous_seg (hcoll θ)).comp continuous_subtypeVal) ?_
  rintro ⟨θ₁, t₁⟩ ⟨θ₂, t₂⟩ h
  have hv : RadialMetric.seg (dir θ₁) ((2 : ℝ) * dir θ₁) (t₁ : ℝ) =
      RadialMetric.seg (dir θ₂) ((2 : ℝ) * dir θ₂) (t₂ : ℝ) :=
    RadialMetric.toRad.injective h
  have hseg : ∀ (θ : ι) (t : I),
      RadialMetric.seg (dir θ) ((2 : ℝ) * dir θ) (t : ℝ) = ((1 + (t : ℝ) : ℝ) : ℂ) * dir θ := by
    intro θ t
    simp only [RadialMetric.seg]
    push_cast
    ring
  rw [hseg, hseg] at hv
  have hnorm : ‖((1 + (t₁ : ℝ) : ℝ) : ℂ) * dir θ₁‖ = ‖((1 + (t₂ : ℝ) : ℝ) : ℂ) * dir θ₂‖ :=
    congrArg norm hv
  have hdir_norm : ∀ θ : ι, ‖dir θ‖ = 1 := fun θ ↦ by
    simp only [Complex.norm_exp_ofReal_mul_I, dir]
  rw [norm_mul, norm_mul, hdir_norm, hdir_norm, mul_one, mul_one,
    Complex.norm_real, Complex.norm_real, Real.norm_eq_abs, Real.norm_eq_abs,
    abs_of_pos (by linarith [t₁.property.1]), abs_of_pos (by linarith [t₂.property.1])] at hnorm
  have ht : t₁ = t₂ := Subtype.ext (by linarith)
  subst ht
  have hpos : (((1 + (t₁ : ℝ) : ℝ) : ℂ)) ≠ 0 := by
    exact_mod_cast (show (1 + (t₁ : ℝ)) ≠ 0 by linarith [t₁.property.1])
  have hexp : Complex.exp (θ₁.val * Complex.I) = Complex.exp (θ₂.val * Complex.I) :=
    mul_left_cancel₀ hpos hv
  have hcos : Real.cos θ₁.val = Real.cos θ₂.val := by
    have := congrArg Complex.re hexp
    simpa only [Complex.exp_ofReal_mul_I_re] using this
  have hθ : θ₁ = θ₂ := by
    apply Subtype.ext
    exact Real.injOn_cos
      ⟨θ₁.property.1.le, θ₁.property.2.le.trans (by linarith [Real.two_le_pi])⟩
      ⟨θ₂.property.1.le, θ₂.property.2.le.trans (by linarith [Real.two_le_pi])⟩ hcos
  exact Prod.ext hθ rfl

/-- The rigid compact comb attachment space has no countable dispersion set. -/
theorem rigidCompactCombAttachment_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet Spaces.RigidCompactCombAttachment.Space := by
  let f : I → I → Spaces.RigidCompactCombAttachment.Space := fun x t ↦
    RigidAttachment.baseIncl (d := Spaces.RigidCompactCombAttachment.combProdDenseSeq)
      (⟨((x : ℝ), 0), Or.inl ⟨x.property, rfl⟩⟩, t)
  refine not_hasCountableDispersionSet_of_family_maps (ι := I) (T := I) f
    (fun x ↦ Continuous.subtype_mk
      ((continuous_const.prodMk continuous_id).prodMk continuous_const) _) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have h' := congrArg RigidAttachment.baseRetract h
  simp only [f, RigidAttachment.baseRetract_baseIncl] at h'
  have h1 : x₁ = x₂ := Subtype.ext (congrArg (fun p ↦ p.1.val.1) h')
  have h2 : t₁ = t₂ := congrArg Prod.snd h'
  exact Prod.ext h1 h2

/-- The simplified Arens square has no countable dispersion set. -/
theorem simplifiedArensSquare_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet SimplifiedArensSquare := by
  let ι := Ioo (0 : ℝ) 1
  have : Uncountable ι := by
    rw [← not_countable_iff, ← Cardinal.mk_le_aleph0_iff,
      Cardinal.mk_Ioo_real (by norm_num : (0 : ℝ) < 1)]
    exact not_le_of_gt Cardinal.aleph0_lt_continuum
  let g (x : ι) (t : I) : ℝ × ℝ := (x.val, ((t : ℝ) + 1) / 4)
  have hg_mem : ∀ x t, g x t ∈ simplifiedArensSet := fun x t ↦ by
    have ht0 : (0 : ℝ) ≤ t := unitInterval.nonneg t
    have ht1 : (t : ℝ) ≤ 1 := unitInterval.le_one t
    exact Or.inr (Or.inr ⟨x.property.1, x.property.2,
      by dsimp only [g]; linarith, by dsimp only [g]; linarith⟩)
  refine not_hasCountableDispersionSet_of_family_maps (ι := ι) (T := I)
    (fun x t ↦ SimplifiedArensSquare.ofPlane (g x t))
    (fun x ↦ SimplifiedArensSquare.continuousOn_ofPlane.comp_continuous
      (continuous_const.prodMk ((continuous_subtypeVal.add continuous_const).div_const 4))
      (fun t ↦ hg_mem x t)) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have hv := congrArg SimplifiedArensSquare.toPlane h
  have hto : ∀ x t, (SimplifiedArensSquare.ofPlane (g x t)).toPlane = g x t := fun x t ↦ by
    simp only [SimplifiedArensSquare.toPlane, SimplifiedArensSquare.ofPlane, hg_mem x t,
        ↓reduceDIte]
  rw [hto, hto] at hv
  have h1 : x₁ = x₂ := Subtype.ext (congrArg Prod.fst hv)
  have h2 : ((t₁ : ℝ) + 1) / 4 = ((t₂ : ℝ) + 1) / 4 := congrArg Prod.snd hv
  exact Prod.ext h1 (Subtype.ext (by linarith))

/-- The Cantor cone over a compact Suslin interval has no countable dispersion set. -/
theorem suslinCantorCone_not_hasCountableDispersionSet
    (h : SuslinLine.ExistsBinarySouslinTree) :
    ¬ HasCountableDispersionSet (SuslinCantorCone.ConditionalSpace h) := by
  let L := SuslinLine.chosenLine h
  let H := SuslinCantorCone.Height L
  let T := Ioi (⊥ : H)
  have h0_lt : (⊥ : H) < (⊤ : H) := SuslinCantorCone.default_lt_upper L
  obtain ⟨m, hm1, hm2⟩ := exists_between h0_lt
  have : PreconnectedSpace T :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioi
  have : Nontrivial T := ⟨⟨⟨m, hm1⟩, ⟨⊤, h0_lt⟩, fun heq ↦ hm2.ne (congrArg Subtype.val heq)⟩⟩
  have : Uncountable (ℕ → Bool) := by
    rw [← not_countable_iff, ← Cardinal.mk_le_aleph0_iff]
    simp only [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_ofNat,
      Cardinal.lift_aleph0, Cardinal.two_power_aleph0]
    exact not_le_of_gt Cardinal.aleph0_lt_continuum
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℕ → Bool) (T := T)
    (fun c t ↦ SuslinCantorCone.collapse (ℕ → Bool) H (c, t.val))
    (fun c ↦ SuslinCantorCone.continuous_collapse.comp
      (continuous_const.prodMk continuous_subtypeVal)) ?_
  rintro ⟨c₁, t₁⟩ ⟨c₂, t₂⟩ heq
  have hne1 : (c₁, t₁.val) ∉ SuslinCantorCone.bottomFiber (ℕ → Bool) H := ne_of_gt t₁.property
  have hne2 : (c₂, t₂.val) ∉ SuslinCantorCone.bottomFiber (ℕ → Bool) H := ne_of_gt t₂.property
  have h1 : SuslinCantorCone.collapse (ℕ → Bool) H (c₁, t₁.val) =
      OnePoint.some ⟨(c₁, t₁.val), hne1⟩ := by
    simp only [SuslinCantorCone.collapse, ClosedSetCollapse.collapse, dite_eq_right hne1]
  have h2 : SuslinCantorCone.collapse (ℕ → Bool) H (c₂, t₂.val) =
      OnePoint.some ⟨(c₂, t₂.val), hne2⟩ := by
    simp only [SuslinCantorCone.collapse, ClosedSetCollapse.collapse, dite_eq_right hne2]
  dsimp only at heq
  rw [h1, h2] at heq
  have hp : (c₁, t₁.val) = (c₂, t₂.val) := congrArg Subtype.val (OnePoint.coe_eq_coe.mp heq)
  rcases Prod.mk.inj hp with ⟨hc, ht⟩
  exact Prod.ext hc (Subtype.ext ht)

/-- The uncountable petal bouquet has no countable dispersion set. -/
theorem uncountablePetalBouquet_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet UncountablePetalBouquet := by
  have : Uncountable OmegaOne := OmegaOne.instUncountable
  have : PreconnectedSpace (Ioc (0 : ℝ) 1) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioc
  have : Nontrivial (Ioc (0 : ℝ) 1) :=
    ⟨⟨⟨1 / 2, by norm_num, by norm_num⟩, ⟨1, by norm_num, le_rfl⟩,
      by intro h; have := congrArg Subtype.val h; norm_num at this⟩⟩
  refine not_hasCountableDispersionSet_of_family_maps (ι := OmegaOne) (T := Ioc (0 : ℝ) 1)
    (fun α t ↦ OnePoint.some ⟨α, t⟩)
    (fun α ↦ OnePoint.continuous_coe.comp continuous_sigmaMk) ?_
  rintro ⟨α₁, t₁⟩ ⟨α₂, t₂⟩ h
  have h' := OnePoint.coe_eq_coe.mp h
  cases h'
  rfl

/-- The wheel without its hub has no countable dispersion set. -/
theorem wheelWithoutHub_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet WheelWithoutHub := by
  let ι := Ioo (0 : ℝ) 1
  have : Uncountable ι := by
    rw [← not_countable_iff, ← Cardinal.mk_le_aleph0_iff,
      Cardinal.mk_Ioo_real (by norm_num : (0 : ℝ) < 1)]
    exact not_le_of_gt Cardinal.aleph0_lt_continuum
  let u (θ : ι) : ℂ := Complex.exp (θ.val * Complex.I)
  have hu_norm : ∀ θ : ι, ‖u θ‖ = 1 := fun θ ↦ by
    simp only [Complex.norm_exp_ofReal_mul_I, u]
  let f (θ : ι) (t : I) : WheelWithoutHub :=
    ⟨(((t : ℝ) + 1) / 3 : ℝ) • u θ, by
      rw [norm_smul, hu_norm, mul_one, Real.norm_eq_abs, abs_of_pos (by linarith [t.property.1])]
      exact ⟨by linarith [t.property.1], by linarith [t.property.2]⟩⟩
  have hf_cont : ∀ θ : ι, Continuous (f θ) := by
    intro θ
    rw [continuous_generateFrom_iff]
    rintro U (⟨V, hV, rfl⟩ | ⟨v, a, b, hv, ha0, _, rfl⟩)
    · exact hV.preimage (((continuous_subtypeVal.add continuous_const).div_const 3).smul
        continuous_const)
    · by_cases huv : u θ = v
      · subst huv
        have heq : f θ ⁻¹' WheelWithoutHub.radialInterval (u θ) a b =
            {t : I | a < ((t : ℝ) + 1) / 3 ∧ ((t : ℝ) + 1) / 3 < b} := by
          ext t
          simp only [WheelWithoutHub.radialInterval, mem_ofPred_eq, f,
            WheelWithoutHub.val]
          constructor
          · rintro ⟨r, ha, hb, hr⟩
            have hne : u θ ≠ 0 := by
              intro h0; have := hu_norm θ; rw [h0, norm_zero] at this; norm_num at this
            have hreq : ((t : ℝ) + 1) / 3 = r := smul_left_injective ℝ hne hr
            rw [hreq]
            exact ⟨ha, hb⟩
          · rintro ⟨ha, hb⟩
            exact ⟨((t : ℝ) + 1) / 3, ha, hb, rfl⟩
        rw [heq]
        exact (isOpen_lt continuous_const
          ((continuous_subtypeVal.add continuous_const).div_const 3)).inter
          (isOpen_lt ((continuous_subtypeVal.add continuous_const).div_const 3) continuous_const)
      · have hempty : f θ ⁻¹' WheelWithoutHub.radialInterval v a b = ∅ := by
          ext t
          simp only [WheelWithoutHub.radialInterval, f,
            WheelWithoutHub.val, mem_empty_iff_false, iff_false]
          rintro ⟨r, ha, _, hr⟩
          have hpos : 0 < ((t : ℝ) + 1) / 3 := by linarith [t.property.1]
          have hrpos : 0 < r := ha0.trans_lt ha
          have hnorm := congrArg norm hr
          rw [norm_smul, norm_smul, hu_norm, hv, mul_one, mul_one,
            Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos hpos, abs_of_pos hrpos] at hnorm
          rw [← hnorm] at hr
          exact huv (smul_right_injective ℂ hpos.ne' hr)
        rw [hempty]
        exact isOpen_empty
  refine not_hasCountableDispersionSet_of_family_maps (ι := ι) (T := I) f hf_cont ?_
  rintro ⟨θ₁, t₁⟩ ⟨θ₂, t₂⟩ h
  have hv : (((t₁ : ℝ) + 1) / 3 : ℝ) • u θ₁ = (((t₂ : ℝ) + 1) / 3 : ℝ) • u θ₂ :=
    congrArg WheelWithoutHub.val h
  have hnorm := congrArg norm hv
  rw [norm_smul, norm_smul, hu_norm, hu_norm, mul_one, mul_one,
    Real.norm_eq_abs, Real.norm_eq_abs,
    abs_of_pos (by linarith [t₁.property.1]), abs_of_pos (by linarith [t₂.property.1])] at hnorm
  have ht : t₁ = t₂ := Subtype.ext (by linarith)
  subst ht
  have hpos : (((t₁ : ℝ) + 1) / 3 : ℝ) ≠ 0 := by linarith [t₁.property.1]
  have hu : u θ₁ = u θ₂ := smul_right_injective ℂ hpos hv
  have hcos : Real.cos θ₁.val = Real.cos θ₂.val := by
    have := congrArg Complex.re hu
    simpa [u, Complex.exp_ofReal_mul_I_re] using this
  have hθ : θ₁ = θ₂ := by
    apply Subtype.ext
    exact Real.injOn_cos
      ⟨θ₁.property.1.le, θ₁.property.2.le.trans (by linarith [Real.two_le_pi])⟩
      ⟨θ₂.property.1.le, θ₂.property.2.le.trans (by linarith [Real.two_le_pi])⟩ hcos
  exact Prod.ext hθ rfl

/-! ### Group 4: Bernstein's connected set (`false`) -/

/-- Every nondegenerate compact connected subset of `ℝ × ℝ` contains uncountably many distinct
nondegenerate closed connected subsets (via boundary bumping on closed balls of varying radii),
hence meets `BernsteinPlane.carrier` in uncountably many points. -/
private theorem bernstein_meets_diff_countable {D : Set (ℝ × ℝ)} (hDc : D.Countable)
    {K : Set (ℝ × ℝ)} (hK : IsCompact K) (hc : IsPreconnected K) (hnt : K.Nontrivial) :
    (K ∩ (BernsteinPlane.carrier \ D)).Nonempty := by
  obtain ⟨x, hxK, y, hyK, hxy⟩ := hnt
  have hd_pos : 0 < dist x y := dist_pos.mpr hxy
  let R := Ioo (0 : ℝ) (dist x y)
  have : Uncountable R := by
    rw [← not_countable_iff, ← Cardinal.mk_le_aleph0_iff, Cardinal.mk_Ioo_real hd_pos]
    exact not_le_of_gt Cardinal.aleph0_lt_continuum
  let comp (r : R) : Set (ℝ × ℝ) := connectedComponentIn (K ∩ Metric.closedBall x r.val) x
  have hcomp_closed : ∀ r : R, IsClosed (comp r) := by
    intro r
    have hxF : x ∈ K ∩ Metric.closedBall x r.val :=
      ⟨hxK, Metric.mem_closedBall_self r.property.1.le⟩
    have hcomp_eq : comp r = ((↑) : ↥(K ∩ Metric.closedBall x r.val) → ℝ × ℝ) ''
        connectedComponent (⟨x, hxF⟩ : ↥(K ∩ Metric.closedBall x r.val)) :=
      connectedComponentIn_eq_image hxF
    rw [hcomp_eq]
    have : CompactSpace ↥(K ∩ Metric.closedBall x r.val) :=
      isCompact_iff_compactSpace.mp (hK.inter_right Metric.isClosed_closedBall)
    exact (isClosed_connectedComponent.isCompact.image continuous_subtypeVal).isClosed
  have hcomp_conn : ∀ r : R, IsPreconnected (comp r) := fun r ↦
    isPreconnected_connectedComponentIn
  have hcomp_sub : ∀ r : R, comp r ⊆ K ∩ Metric.closedBall x r.val := fun r ↦
    connectedComponentIn_subset _ _
  have hcomp_sphere : ∀ r : R, ∃ z ∈ comp r, dist z x = r.val := by
    intro r
    have hU : IsOpen (Metric.closedBall x r.val)ᶜ := Metric.isClosed_closedBall.isOpen_compl
    have hKU : (K ∩ (Metric.closedBall x r.val)ᶜ).Nonempty := by
      refine ⟨y, hyK, ?_⟩
      simp only [mem_compl_iff, Metric.mem_closedBall, not_le]
      rw [dist_comm]
      exact r.property.2
    have hx_in : x ∈ K \ (Metric.closedBall x r.val)ᶜ := by
      rw [sdiff_compl]
      exact ⟨hxK, Metric.mem_closedBall_self r.property.1.le⟩
    obtain ⟨z, hzC, hzcl⟩ := _root_.connectedComponentIn_diff_inter_closure_nonempty
      hc hK hU hKU hx_in
    rw [sdiff_compl] at hzC
    refine ⟨z, hzC, le_antisymm ?_ ?_⟩
    · exact Metric.mem_closedBall.mp (hcomp_sub r hzC).2
    · by_contra hlt
      push Not at hlt
      have hball : Metric.ball x r.val ⊆ Metric.closedBall x r.val := Metric.ball_subset_closedBall
      have hdisj : Disjoint (Metric.ball x r.val) (Metric.closedBall x r.val)ᶜ :=
        Disjoint.mono_left hball disjoint_compl_right
      exact (mem_closure_iff.mp hzcl (Metric.ball x r.val) Metric.isOpen_ball hlt).elim fun w hw ↦
        Set.disjoint_left.mp hdisj hw.1 hw.2
  have hcomp_nt : ∀ r : R, (comp r).Nontrivial := by
    intro r
    obtain ⟨z, hz, hdz⟩ := hcomp_sphere r
    refine ⟨x, mem_connectedComponentIn ⟨hxK, Metric.mem_closedBall_self r.property.1.le⟩,
      z, hz, ?_⟩
    intro hxz
    rw [← hxz, dist_self] at hdz
    linarith [r.property.1]
  let mkCC (r : R) : BernsteinPlane.ClosedConnected :=
    ⟨comp r, hcomp_closed r, hcomp_conn r, hcomp_nt r⟩
  have hmkCC_inj : Injective mkCC := by
    intro r₁ r₂ heq
    have hset : comp r₁ = comp r₂ := congrArg Subtype.val heq
    apply Subtype.ext
    apply le_antisymm
    · obtain ⟨z, hz, hdz⟩ := hcomp_sphere r₁
      rw [hset] at hz
      have hle : dist z x ≤ r₂.val := Metric.mem_closedBall.mp (hcomp_sub r₂ hz).2
      linarith
    · obtain ⟨z, hz, hdz⟩ := hcomp_sphere r₂
      rw [← hset] at hz
      have hle : dist z x ≤ r₁.val := Metric.mem_closedBall.mp (hcomp_sub r₁ hz).2
      linarith
  let g : R → ℝ × ℝ := fun r ↦ (BernsteinPlane.pairs (BernsteinPlane.enumeration.symm (mkCC r))).1
  have hg_inj : Injective g :=
    (BernsteinRecursion.first_injective _ _).comp
      (BernsteinPlane.enumeration.symm.injective.comp hmkCC_inj)
  have hg_mem : ∀ r : R, g r ∈ K ∩ BernsteinPlane.carrier := by
    intro r
    have ha := BernsteinPlane.pairs_source_spec (BernsteinPlane.enumeration.symm (mkCC r))
    rw [Equiv.apply_symm_apply] at ha
    exact ⟨(hcomp_sub r ha.1).1, mem_range_self _⟩
  by_contra hempty
  have hsubD : range g ⊆ D := by
    rintro _ ⟨r, rfl⟩
    by_contra hrD
    exact hempty ⟨g r, (hg_mem r).1, (hg_mem r).2, hrD⟩
  have hrc : (range g).Countable := hDc.mono hsubD
  have hR_count : Countable R := by
    have : Countable (range g) := hrc.to_subtype
    have hrf_inj : Injective (rangeFactorization g) :=
      Injective.of_comp (f := Subtype.val) (by simpa [Function.comp_def] using hg_inj)
    exact hrf_inj.countable
  exact not_countable (α := R) hR_count

/-- Bernstein's connected set has no countable dispersion set (removing any countable set still
leaves a connected uncountable subspace). -/
theorem bernsteinConnectedSet_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet BernsteinPlane.carrier := by
  rintro ⟨D, hDc, hDt⟩
  let D' : Set (ℝ × ℝ) := ((↑) : BernsteinPlane.carrier → ℝ × ℝ) '' D
  have hD'c : D'.Countable := hDc.image _
  let S : Set (ℝ × ℝ) := BernsteinPlane.carrier \ D'
  have hS_dense : Dense S := by
    refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hU x hx
    have hh : 0 < r / 2 := half_pos hr
    obtain ⟨y, hy⟩ := (NormedSpace.sphere_nonempty (x := x) (r := r / 2)).mpr hh.le
    have hxy : x ≠ y := by
      intro he; subst y; have : (0 : ℝ) = r / 2 := by simpa only [mem_sphere_iff_norm, sub_self,
          norm_zero] using hy
      linarith
    have hnt : (Metric.closedBall x (r / 2)).Nontrivial :=
      ⟨x, Metric.mem_closedBall_self hh.le, y, Metric.sphere_subset_closedBall hy, hxy⟩
    obtain ⟨z, hz, hzS⟩ := bernstein_meets_diff_countable hD'c
      (isCompact_closedBall x (r / 2)) Metric.isPreconnected_closedBall hnt
    exact ⟨z, hsub (Metric.closedBall_subset_ball (half_lt_self hr) hz), hzS⟩
  have hS_conn : IsPreconnected S := by
    intro U V hU hV hcover hSU hSV
    by_contra hempty
    have hd : Disjoint U V := by
      refine Set.disjoint_left.mpr fun x hxU hxV ↦ ?_
      obtain ⟨z, hz, hzS⟩ := hS_dense.inter_open_nonempty (U ∩ V) (hU.inter hV) ⟨x, hxU, hxV⟩
      exact hempty ⟨z, hzS, hz⟩
    obtain ⟨a, _, ha⟩ := hSU
    obtain ⟨b, _, hb⟩ := hSV
    obtain ⟨K, hK, hc, hnt, hsub⟩ := PlaneRectangle.exists_compact_connected_outside
      hU hV ⟨a, ha⟩ ⟨b, hb⟩ hd
    obtain ⟨x, hxK, hxS⟩ := bernstein_meets_diff_countable hD'c hK hc hnt
    exact hsub hxK (hcover hxS)
  have hDc_conn : IsPreconnected Dᶜ := by
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
    have himg : ((↑) : BernsteinPlane.carrier → ℝ × ℝ) '' Dᶜ = S := by
      ext z
      constructor
      · rintro ⟨w, hw, rfl⟩
        exact ⟨w.property, fun ⟨u, hu, huw⟩ ↦ hw (Subtype.ext huw ▸ hu)⟩
      · rintro ⟨hz, hzD'⟩
        exact ⟨⟨z, hz⟩, fun h ↦ hzD' ⟨⟨z, hz⟩, h, rfl⟩, rfl⟩
    rwa [himg]
  have hnt : Dᶜ.Nontrivial := by
    by_contra h
    rw [Set.not_nontrivial_iff] at h
    have hcar : (Set.univ : Set BernsteinPlane.carrier).Countable := by
      rw [← union_compl_self D]
      exact hDc.union h.countable
    rw [countable_univ_iff, ← Cardinal.mk_le_aleph0_iff, BernsteinPlane.cardinal_carrier] at hcar
    exact not_le_of_gt Cardinal.aleph0_lt_continuum hcar
  exact hnt.not_subsingleton (hDt Dᶜ Subset.rfl hDc_conn)

/-! ### Group 5: Spaces with countable dispersion sets (`true`) -/

/-- The circle has a countable dispersion set. -/
private theorem hasCountableDispersionSet_circle : HasCountableDispersionSet Circle :=
  PolishSpaces.circle_hasCountableDispersionSet

/-- The unit interval has a countable dispersion set. -/
private theorem hasCountableDispersionSet_unitInterval : HasCountableDispersionSet I :=
  hasCountableDispersionSet_of_continuous_injective
    continuous_subtypeVal Subtype.val_injective hasCountableDispersionSet_real

/-- `WithOrigins X x₀ I` has a countable dispersion set whenever `X` does and `I` is countable. -/
theorem withOrigins_hasCountableDispersionSet {X I₀ : Type*} [TopologicalSpace X]
    {x₀ : X} [Countable I₀] (hX : HasCountableDispersionSet X) :
    HasCountableDispersionSet (WithOrigins X x₀ I₀) := by
  obtain ⟨D₀, hD₀c, hD₀t⟩ := hX.exists_set
  let D : Set (WithOrigins X x₀ I₀) := WithOrigins.proj ⁻¹' insert x₀ D₀
  have hDc : D.Countable := by
    have : Countable (insert x₀ D₀ : Set X) := (hD₀c.insert x₀).to_subtype
    let g : I₀ × (insert x₀ D₀ : Set X) → WithOrigins X x₀ I₀ :=
      fun p ↦ WithOrigins.mk p.2.val p.1
    have hsub : D ⊆ range g := by
      intro z hz
      induction z using Quot.ind with
      | _ p =>
        exact ⟨(p.1, ⟨p.2, hz⟩), rfl⟩
    exact (countable_range g).mono hsub
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn a ha b hb
  have hsub : WithOrigins.proj '' s ⊆ D₀ᶜ := by
    rintro _ ⟨z, hz, rfl⟩ hmem
    exact hs hz (Or.inr hmem)
  have hproj : WithOrigins.proj a = WithOrigins.proj b :=
    hD₀t _ hsub (hconn.image _ WithOrigins.continuous_proj.continuousOn)
      (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
  induction a using Quot.ind with
  | _ pa =>
    induction b using Quot.ind with
    | _ pb =>
      have hne : pa.2 ≠ x₀ := fun h ↦ hs ha (Or.inl h)
      have heq : pa.2 = pb.2 := hproj
      change WithOrigins.mk pa.2 pa.1 = WithOrigins.mk pb.2 pb.1
      rw [← heq]
      exact WithOrigins.mk_eq_mk_of_ne hne pa.1 pb.1

/-- The telophase space has a countable dispersion set. -/
theorem telophase_hasCountableDispersionSet : HasCountableDispersionSet Telophase :=
  withOrigins_hasCountableDispersionSet hasCountableDispersionSet_unitInterval

/-- The circle with two origins has a countable dispersion set. -/
theorem circleTwoOrigins_hasCountableDispersionSet : HasCountableDispersionSet CircleTwoOrigins :=
  withOrigins_hasCountableDispersionSet hasCountableDispersionSet_circle

/-- The everywhere doubled line has a countable dispersion set. -/
theorem everywhereDoubledLine_hasCountableDispersionSet :
    HasCountableDispersionSet EverywhereDoubledLine := by
  refine hasCountableDispersionSet_of_continuous_fibers
    EverywhereDoubledLine.continuous_coord isTotallyDisconnected_compl_rat ?_ ?_
  · have hsub : EverywhereDoubledLine.coord ⁻¹' range ((↑) : ℚ → ℝ) ⊆
        (fun p : ℚ × Bool ↦ EverywhereDoubledLine.pt p.1 p.2) '' Set.univ := by
      rintro z ⟨q, hq⟩
      refine ⟨(q, (EverywhereDoubledLine.toProd z).2), trivial, ?_⟩
      apply EverywhereDoubledLine.toProd.injective
      ext
      · exact hq
      · rfl
    exact (countable_univ.image _).mono hsub
  · intro x _
    have hfin : (EverywhereDoubledLine.coord ⁻¹' {x}).Finite := by
      have hsub : EverywhereDoubledLine.coord ⁻¹' {x} ⊆
          {EverywhereDoubledLine.pt x false, EverywhereDoubledLine.pt x true} := by
        intro z hz
        cases h : (EverywhereDoubledLine.toProd z).2
        · left
          apply EverywhereDoubledLine.toProd.injective
          exact Prod.ext hz h
        · right
          apply EverywhereDoubledLine.toProd.injective
          exact Prod.ext hz h
      exact (Set.toFinite _).subset hsub
    have : Finite (EverywhereDoubledLine.coord ⁻¹' {x} : Set EverywhereDoubledLine) :=
      hfin.to_subtype
    have : T1Space EverywhereDoubledLine := EverywhereDoubledLine.t1Space
    have : DiscreteTopology (EverywhereDoubledLine.coord ⁻¹' {x} : Set EverywhereDoubledLine) :=
      Finite.instDiscreteTopology
    exact totallyDisconnectedSpace_subtype_iff.mp inferInstance

/-- Any countable bouquet of circles has a countable dispersion set. -/
theorem bouquet_hasCountableDispersionSet {ι : Type*} [Countable ι] :
    HasCountableDispersionSet (Bouquet ι) := by
  obtain ⟨D₀, hD₀c, hD₀t⟩ := hasCountableDispersionSet_circle.exists_set
  let toCircle : Bouquet ι → Circle := fun z ↦ match z with
    | .center => 1
    | .pt _ r => Circle.exp (2 * Real.pi * r.val)
  have htoCircle : Continuous toCircle := by
    rw [Bouquet.continuous_iff]
    intro i
    have hcomp : toCircle ∘ Bouquet.petal i =
        fun t : I ↦ Circle.exp (2 * Real.pi * t.val) := by
      ext t
      simp only [Function.comp_apply, Bouquet.petal]
      split_ifs with h01
      · rfl
      · have h0_or_1 : t.val = 0 ∨ t.val = 1 := by
          have h0 : 0 ≤ t.val := unitInterval.nonneg t
          have h1 : t.val ≤ 1 := unitInterval.le_one t
          by_contra hne
          push Not at hne
          exact h01 ⟨lt_of_le_of_ne h0 (Ne.symm hne.1), lt_of_le_of_ne h1 hne.2⟩
        rcases h0_or_1 with h0 | h1
        · simp only [Circle.coe_one, h0, mul_zero, Circle.exp_zero, toCircle]
        · simp only [Circle.coe_one, h1, mul_one, Circle.exp_two_pi, toCircle]
    rw [hcomp]
    exact Circle.exp.continuous.comp (continuous_const.mul continuous_subtypeVal)
  have htoCircle_inj : ∀ i, InjOn toCircle (Bouquet.openPetal i) := by
    rintro i _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩ heq
    simp only [toCircle] at heq
    have hsub : ∃ k : ℤ, 2 * Real.pi * (r₁ : ℝ) - 2 * Real.pi * (r₂ : ℝ) = k * (2 * Real.pi) := by
      have h1 : Complex.exp ((2 * Real.pi * (r₁ : ℝ) : ℝ) * Complex.I) =
          Complex.exp ((2 * Real.pi * (r₂ : ℝ) : ℝ) * Complex.I) := congrArg Subtype.val heq
      rw [Complex.exp_eq_exp_iff_exists_int] at h1
      obtain ⟨k, hk⟩ := h1
      refine ⟨k, ?_⟩
      have him := congrArg Complex.im hk
      simp only [Complex.ofReal_mul, Complex.ofReal_ofNat, Complex.mul_im, Complex.mul_re,
          Complex.re_ofNat, Complex.ofReal_re, Complex.im_ofNat, Complex.ofReal_im, mul_zero,
          sub_zero, zero_mul, add_zero, Complex.I_im, mul_one, Complex.I_re, Complex.add_im,
          Complex.intCast_re, Complex.intCast_im, sub_self] at him
      linarith
    obtain ⟨k, hk⟩ := hsub
    have hpi : (2 : ℝ) * Real.pi ≠ 0 := by positivity [Real.pi_pos]
    have hdiff : (r₁ : ℝ) - (r₂ : ℝ) = k := by
      apply mul_left_cancel₀ hpi
      linarith
    have hk0 : k = 0 := by
      have hr10 : (0 : ℝ) < (r₁ : ℝ) := r₁.property.1
      have hr11 : (r₁ : ℝ) < 1 := r₁.property.2
      have hr20 : (0 : ℝ) < (r₂ : ℝ) := r₂.property.1
      have hr21 : (r₂ : ℝ) < 1 := r₂.property.2
      have h1 : (-1 : ℝ) < (k : ℝ) := by linarith
      have h2 : (k : ℝ) < 1 := by linarith
      have h1' : (-1 : ℤ) < k := by exact_mod_cast h1
      have h2' : k < (1 : ℤ) := by exact_mod_cast h2
      omega
    rw [hk0, Int.cast_zero] at hdiff
    exact congrArg (Bouquet.pt i) (Subtype.ext (by linarith))
  let D : Set (Bouquet ι) :=
    {Bouquet.center} ∪ ⋃ i : ι, (Bouquet.openPetal i ∩ toCircle ⁻¹' D₀)
  have hDc : D.Countable := by
    refine (countable_singleton _).union (countable_iUnion fun i ↦ ?_)
    exact countable_inter_preimage hD₀c (htoCircle_inj i)
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn x hx y hy
  cases x with
  | center => exact absurd (Or.inl rfl) (hs hx)
  | pt i r =>
    let U : Set (Bouquet ι) := Bouquet.openPetal i
    let V : Set (Bouquet ι) := ⋃ (j : ι) (_ : j ≠ i), Bouquet.openPetal j
    have hU : IsOpen U := Bouquet.isOpen_openPetal i
    have hV : IsOpen V := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦
      Bouquet.isOpen_openPetal j
    have hs_sub : s ⊆ U := by
      intro z hz
      have hcov : s ⊆ U ∪ V := by
        intro w hw
        cases w with
        | center => exact absurd (Or.inl rfl) (hs hw)
        | pt j t =>
          by_cases hji : j = i
          · exact Or.inl ⟨t, by rw [hji]⟩
          · exact Or.inr (mem_iUnion₂.mpr ⟨j, hji, ⟨t, rfl⟩⟩)
      by_contra hzU
      have hzV : z ∈ V := (hcov hz).resolve_left hzU
      obtain ⟨w, _, hwU, hwV⟩ := hconn U V hU hV hcov ⟨_, hx, ⟨r, rfl⟩⟩ ⟨z, hz, hzV⟩
      rcases hwU with ⟨_, rfl⟩
      obtain ⟨j, hji, t, h⟩ := mem_iUnion₂.mp hwV
      cases h
      exact hji rfl
    have himg : toCircle '' s ⊆ D₀ᶜ := by
      rintro _ ⟨z, hz, rfl⟩ hmem
      exact hs hz (Or.inr (mem_iUnion.mpr ⟨i, hs_sub hz, hmem⟩))
    have heq := hD₀t _ himg (hconn.image toCircle htoCircle.continuousOn)
      (mem_image_of_mem toCircle hx) (mem_image_of_mem toCircle hy)
    exact htoCircle_inj i (hs_sub hx) (hs_sub hy) heq

/-- The figure eight has a countable dispersion set. -/
theorem figureEight_hasCountableDispersionSet : HasCountableDispersionSet FigureEight :=
  bouquet_hasCountableDispersionSet

/-- The countable bouquet of circles has a countable dispersion set. -/
theorem countableBouquet_hasCountableDispersionSet :
    HasCountableDispersionSet CountableBouquet :=
  (Homeomorph.hasCountableDispersionSet_iff countableBouquetHomeomorph).mpr
    bouquet_hasCountableDispersionSet

/-- The countable CW-star has a countable dispersion set. -/
theorem countableStar_hasCountableDispersionSet :
    HasCountableDispersionSet CountableStar := by
  let D : Set CountableStar :=
    {CWStar.center} ∪
      (fun p : ℕ × {q : ℚ // (0 : ℝ) < q ∧ (q : ℝ) ≤ 1} ↦
        CWStar.pt p.1 ⟨p.2.val, p.2.property.1, p.2.property.2⟩) '' univ
  have hDc : D.Countable := (countable_singleton _).union (countable_univ.image _)
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn x hx y hy
  cases x with
  | center => exact absurd (Or.inl rfl) (hs hx)
  | pt i r =>
    let U : Set CountableStar := {z | ∃ t, z = CWStar.pt i t}
    let V : Set CountableStar := {z | ∃ j t, j ≠ i ∧ z = CWStar.pt j t}
    have hU : IsOpen U := by
      rw [CWStar.isOpen_iff]
      intro j
      by_cases hij : j = i
      · subst hij
        have heq : CWStar.spoke j ⁻¹' U = {t : I | (0 : ℝ) < t.val} := by
          ext t
          simp only [mem_preimage, U, mem_ofPred_eq, CWStar.spoke]
          split_ifs with h0
          · simp only [exists_const, h0, lt_self_iff_false]
          · constructor
            · rintro ⟨_, _⟩; exact lt_of_le_of_ne t.property.1 (Ne.symm h0)
            · intro _; exact ⟨_, rfl⟩
        rw [heq]
        exact isOpen_lt continuous_const continuous_subtypeVal
      · have heq : CWStar.spoke j ⁻¹' U = ∅ := by
          ext t
          simp only [mem_preimage, U, mem_ofPred_eq, CWStar.spoke, mem_empty_iff_false, iff_false]
          split_ifs
          · rintro ⟨_, h⟩; cases h
          · rintro ⟨_, h⟩; cases h; exact hij rfl
        rw [heq]
        exact isOpen_empty
    have hV : IsOpen V := by
      rw [CWStar.isOpen_iff]
      intro j
      by_cases hij : j = i
      · subst hij
        have heq : CWStar.spoke j ⁻¹' V = ∅ := by
          ext t
          simp only [mem_preimage, V, mem_ofPred_eq, CWStar.spoke, mem_empty_iff_false, iff_false]
          split_ifs
          · rintro ⟨_, _, _, h⟩; cases h
          · rintro ⟨_, _, hne, h⟩; cases h; exact hne rfl
        rw [heq]
        exact isOpen_empty
      · have heq : CWStar.spoke j ⁻¹' V = {t : I | (0 : ℝ) < t.val} := by
          ext t
          simp only [mem_preimage, V, mem_ofPred_eq, CWStar.spoke]
          split_ifs with h0
          · simp only [ne_eq, and_false, exists_const, h0, lt_self_iff_false]
          · constructor
            · intro _; exact lt_of_le_of_ne t.property.1 (Ne.symm h0)
            · intro _; exact ⟨j, _, hij, rfl⟩
        rw [heq]
        exact isOpen_lt continuous_const continuous_subtypeVal
    have hs_sub : s ⊆ U := by
      intro z hz
      have hcov : s ⊆ U ∪ V := by
        intro w hw
        cases w with
        | center => exact absurd (Or.inl rfl) (hs hw)
        | pt j t =>
          by_cases hji : j = i
          · exact Or.inl ⟨t, by rw [hji]⟩
          · exact Or.inr ⟨j, t, hji, rfl⟩
      by_contra hzU
      have hzV : z ∈ V := (hcov hz).resolve_left hzU
      obtain ⟨w, _, hwU, hwV⟩ := hconn U V hU hV hcov ⟨_, hx, ⟨r, rfl⟩⟩ ⟨z, hz, hzV⟩
      rcases hwU with ⟨_, rfl⟩
      rcases hwV with ⟨_, _, hne, h⟩
      cases h
      exact hne rfl
    let proj : CountableStar → ℝ := fun z ↦ match z with
      | CWStar.center => 0
      | CWStar.pt _ t => t.val
    have hproj : Continuous proj := by
      rw [continuous_def]
      intro W hW
      rw [CWStar.isOpen_iff]
      intro j
      have hcomp : CWStar.spoke j ⁻¹' (proj ⁻¹' W) = Subtype.val ⁻¹' W := by
        ext t
        simp only [mem_preimage, CWStar.spoke, proj]
        split_ifs with h0
        · simp only [h0]
        · rfl
      rw [hcomp]
      exact hW.preimage continuous_subtypeVal
    have himg : proj '' s ⊆ (range ((↑) : ℚ → ℝ))ᶜ := by
      rintro _ ⟨z, hz, rfl⟩ ⟨q, hq⟩
      obtain ⟨t, rfl⟩ := hs_sub hz
      change (q : ℝ) = t.val at hq
      exact hs hz (Or.inr ⟨(i, ⟨q, by rw [hq]; exact t.property.1, by rw [hq]; exact t.property.2⟩),
        trivial, congrArg (CWStar.pt i) (Subtype.ext hq)⟩)
    have hpeq : proj (CWStar.pt i r) = proj y :=
      isTotallyDisconnected_compl_rat _ himg (hconn.image proj hproj.continuousOn)
        (mem_image_of_mem proj hx) (mem_image_of_mem proj hy)
    obtain ⟨t, rfl⟩ := hs_sub hy
    exact congrArg (CWStar.pt i) (Subtype.ext hpeq)

/-- The countable metric hedgehog has a countable dispersion set. -/
theorem countableMetricHedgehog_hasCountableDispersionSet :
    HasCountableDispersionSet Spaces.CountableMetricHedgehog.Hedgehog := by
  let D : Set Spaces.CountableMetricHedgehog.Hedgehog :=
    {x | ∃ q : ℚ, ‖x.val‖ = q}
  have hDc : D.Countable := by
    let g : ℕ × {q : ℚ // (0 : ℝ) < q ∧ (q : ℝ) ≤ 1} → Spaces.CountableMetricHedgehog.Hedgehog :=
      fun p ↦ ⟨lp.single 1 p.1 (p.2.val : ℝ), by
        refine ⟨fun i ↦ ?_, fun i j hij ↦ ?_⟩
        · by_cases hi : i = p.1
          · subst hi; simp only [lp.single_apply, Pi.single_eq_same, mem_Icc, p.2.property.1.le,
              p.2.property.2, and_self]
          · simp only [lp.single_apply, ne_eq, hi, not_false_eq_true, Pi.single_eq_of_ne, mem_Icc,
              Std.le_refl, zero_le_one, and_self]
        · by_cases hi : i = p.1
          · subst hi; right; simp only [lp.single_apply, ne_eq, hij.symm, not_false_eq_true,
              Pi.single_eq_of_ne]
          · left; simp only [lp.single_apply, ne_eq, hi, not_false_eq_true, Pi.single_eq_of_ne]⟩
    have hsub : D ⊆ {⟨0, ⟨fun _ ↦ ⟨le_rfl, zero_le_one⟩, fun _ _ _ ↦ Or.inl rfl⟩⟩} ∪ range g := by
      intro x ⟨q, hq⟩
      by_cases hx0 : x.val = 0
      · left; exact Subtype.ext hx0
      · right
        have hpos : 0 < ‖x.val‖ := norm_pos_iff.mpr hx0
        have hex : ∃ i, x.val i ≠ 0 := by
          by_contra hall; push Not at hall
          exact hx0 (lp.ext (funext hall))
        obtain ⟨i, hi⟩ := hex
        have hother : ∀ j, j ≠ i → x.val j = 0 := fun j hji ↦
          (x.property.2 i j hji.symm).resolve_left hi
        have hx_eq : x.val = lp.single 1 i (x.val i) := by
          ext j
          by_cases hj : j = i
          · subst hj; rw [lp.single_apply, Pi.single_eq_same]
          · rw [lp.single_apply, Pi.single_eq_of_ne hj, hother j hj]
        have hnorm_eq : ‖x.val‖ = x.val i := by
          nth_rw 1 [hx_eq]
          rw [lp.norm_single (by norm_num), Real.norm_eq_abs, abs_of_nonneg (x.property.1 i).1]
        have hqpos : (0 : ℝ) < q := by linarith
        have hqle : (q : ℝ) ≤ 1 := by linarith [(x.property.1 i).2]
        refine ⟨(i, ⟨q, hqpos, hqle⟩), Subtype.ext ?_⟩
        dsimp only [mem_ofPred_eq, ne_eq, g]
        rw [hx_eq, ← hnorm_eq, hq]
    exact ((countable_singleton _).union (countable_range g)).mono hsub
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn x hx y hy
  have hnorm_sub : (fun z : Spaces.CountableMetricHedgehog.Hedgehog ↦ ‖z.val‖) '' s ⊆
      (range ((↑) : ℚ → ℝ))ᶜ := by
    rintro _ ⟨z, hz, rfl⟩ ⟨q, hq⟩
    exact hs hz ⟨q, hq.symm⟩
  have hnorm_eq : ‖x.val‖ = ‖y.val‖ :=
    isTotallyDisconnected_compl_rat _ hnorm_sub
      (hconn.image _ continuous_subtypeVal.norm.continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  have hx0 : x.val ≠ 0 := by
    intro h0; exact hs hx ⟨0, by simp only [mem_ofPred_eq, ne_eq, h0, norm_zero, Rat.cast_zero]⟩
  obtain ⟨i, hi⟩ : ∃ i, x.val i ≠ 0 := by
    by_contra hall; push Not at hall; exact hx0 (lp.ext (funext hall))
  have hproj_cont : Continuous (fun z : Spaces.CountableMetricHedgehog.Hedgehog ↦ z.val i) := by
    refine Metric.continuous_iff.mpr fun a ε hε ↦ ⟨ε, hε, fun b hab ↦ ?_⟩
    rw [Real.dist_eq]
    have hle : ‖b.val i - a.val i‖ ≤ ‖b.val - a.val‖ := by
      simpa using lp.norm_apply_le_norm (by norm_num : (1 : ENNReal) ≠ 0) (b.val - a.val) i
    exact (Real.norm_eq_abs _ ▸ hle).trans_lt (by simpa [Subtype.dist_eq, dist_eq_norm] using hab)
  have hproj_img : (fun z : Spaces.CountableMetricHedgehog.Hedgehog ↦ z.val i) '' s ⊆
      {0, ‖x.val‖} := by
    rintro _ ⟨z, hz, rfl⟩
    have hz_norm : ‖z.val‖ = ‖x.val‖ :=
      isTotallyDisconnected_compl_rat _ hnorm_sub
        (hconn.image _ continuous_subtypeVal.norm.continuousOn)
        (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
    by_cases hzi : z.val i = 0
    · exact Or.inl hzi
    · right
      have hother : ∀ j, j ≠ i → z.val j = 0 := fun j hji ↦
        (z.property.2 i j hji.symm).resolve_left hzi
      have hz_eq : z.val = lp.single 1 i (z.val i) := by
        ext j
        by_cases hj : j = i
        · subst hj; rw [lp.single_apply, Pi.single_eq_same]
        · rw [lp.single_apply, Pi.single_eq_of_ne hj, hother j hj]
      rw [← hz_norm]; nth_rw 1 [hz_eq]; rw [lp.norm_single (by norm_num), Real.norm_eq_abs,
        abs_of_nonneg (z.property.1 i).1]
      rfl
  have hxi_eq_yi : x.val i = y.val i :=
    (isTotallyDisconnected_of_countable_real (Set.toFinite _).countable) _ hproj_img
      (hconn.image _ hproj_cont.continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  apply Subtype.ext
  apply lp.ext
  funext j
  by_cases hj : j = i
  · subst hj; exact hxi_eq_yi
  · have hxj : x.val j = 0 := (x.property.2 i j (Ne.symm hj)).resolve_left hi
    have hyj : y.val j = 0 :=
      (y.property.2 i j (Ne.symm hj)).resolve_left (by rw [← hxi_eq_yi]; exact hi)
    rw [hxj, hyj]

/-- The tadpole has a countable dispersion set. -/
theorem tadpole_hasCountableDispersionSet : HasCountableDispersionSet Tadpole := by
  obtain ⟨D₀, hD₀c, hD₀t⟩ := hasCountableDispersionSet_circle.exists_set
  let toCircle : Tadpole → Circle := fun z ↦ match z with
    | .branch => 1
    | .loopPt r => Circle.exp (2 * Real.pi * r.val)
    | .stemPt _ => 1
  have htoCircle : Continuous toCircle := by
    rw [Tadpole.continuous_iff]
    refine ⟨?_, ?_⟩
    · have hcomp : toCircle ∘ Tadpole.loop =
          fun t : I ↦ Circle.exp (2 * Real.pi * t.val) := by
        ext t
        simp only [Function.comp_apply, Tadpole.loop]
        split_ifs with h01
        · rfl
        · have h0_or_1 : t.val = 0 ∨ t.val = 1 := by
            have h0 : 0 ≤ t.val := unitInterval.nonneg t
            have h1 : t.val ≤ 1 := unitInterval.le_one t
            by_contra hne
            push Not at hne
            exact h01 ⟨lt_of_le_of_ne h0 (Ne.symm hne.1), lt_of_le_of_ne h1 hne.2⟩
          rcases h0_or_1 with h0 | h1
          · simp only [Circle.coe_one, h0, mul_zero, Circle.exp_zero, toCircle]
          · simp only [Circle.coe_one, h1, mul_one, Circle.exp_two_pi, toCircle]
      rw [hcomp]
      exact Circle.exp.continuous.comp (continuous_const.mul continuous_subtypeVal)
    · have hcomp : toCircle ∘ Tadpole.stem = fun _ : I ↦ (1 : Circle) := by
        ext t
        simp only [Function.comp_apply, Tadpole.stem]
        split_ifs <;> rfl
      rw [hcomp]
      exact continuous_const
  have htoCircle_inj : InjOn toCircle Tadpole.openLoop := by
    rintro _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩ heq
    simp only [toCircle] at heq
    have h1 : Complex.exp ((2 * Real.pi * (r₁ : ℝ) : ℝ) * Complex.I) =
        Complex.exp ((2 * Real.pi * (r₂ : ℝ) : ℝ) * Complex.I) := congrArg Subtype.val heq
    rw [Complex.exp_eq_exp_iff_exists_int] at h1
    obtain ⟨k, hk⟩ := h1
    have him : 2 * Real.pi * (r₁ : ℝ) = 2 * Real.pi * (r₂ : ℝ) + k * (2 * Real.pi) := by
      have h := congrArg Complex.im hk
      simp only [Complex.mul_im, Complex.ofReal_re, Complex.I_im, mul_one, Complex.ofReal_im,
        Complex.I_re, mul_zero, add_zero, Complex.add_im, Complex.intCast_re, Complex.intCast_im,
        Complex.re_ofNat, Complex.im_ofNat, Complex.mul_re, sub_zero, zero_mul] at h
      linarith
    have hpi : (2 : ℝ) * Real.pi ≠ 0 := by positivity [Real.pi_pos]
    have hdiff : (r₁ : ℝ) - (r₂ : ℝ) = k := by apply mul_left_cancel₀ hpi; linarith
    have hk0 : k = 0 := by
      have hr10 : (0 : ℝ) < (r₁ : ℝ) := r₁.property.1
      have hr11 : (r₁ : ℝ) < 1 := r₁.property.2
      have hr20 : (0 : ℝ) < (r₂ : ℝ) := r₂.property.1
      have hr21 : (r₂ : ℝ) < 1 := r₂.property.2
      have h1' : (-1 : ℤ) < k := by exact_mod_cast (show (-1 : ℝ) < k by linarith)
      have h2' : k < (1 : ℤ) := by exact_mod_cast (show (k : ℝ) < 1 by linarith)
      omega
    rw [hk0, Int.cast_zero] at hdiff
    exact congrArg Tadpole.loopPt (Subtype.ext (by linarith))
  let stemCoord : Tadpole → ℝ := fun z ↦ match z with
    | .branch => 0
    | .loopPt _ => 0
    | .stemPt r => r.val
  have hstemCoord : Continuous stemCoord := by
    rw [Tadpole.continuous_iff]
    refine ⟨?_, ?_⟩
    · have hcomp : stemCoord ∘ Tadpole.loop = fun _ : I ↦ (0 : ℝ) := by
        ext t; simp only [Function.comp_apply, Tadpole.loop]; split_ifs <;> rfl
      rw [hcomp]; exact continuous_const
    · have hcomp : stemCoord ∘ Tadpole.stem = fun t : I ↦ (t : ℝ) := by
        ext t
        simp only [Function.comp_apply, Tadpole.stem]
        split_ifs with h0
        · rfl
        · have ht0 : t.val = 0 := le_antisymm (not_lt.mp h0) t.property.1
          simp only [ht0, stemCoord]
      rw [hcomp]; exact continuous_subtypeVal
  let D : Set Tadpole :=
    {Tadpole.branch} ∪
      (Tadpole.openLoop ∩ toCircle ⁻¹' D₀) ∪
      (fun q : {q : ℚ // (0 : ℝ) < q ∧ (q : ℝ) ≤ 1} ↦
        Tadpole.stemPt ⟨q.val, q.property.1, q.property.2⟩) '' Set.univ
  have hDc : D.Countable :=
    ((countable_singleton _).union (countable_inter_preimage hD₀c htoCircle_inj)).union
      (countable_univ.image _)
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn x hx y hy
  have hopenL : IsOpen Tadpole.openLoop := Tadpole.isOpen_openLoop
  have hopenS : IsOpen Tadpole.openStem := Tadpole.isOpen_openStem
  have hcov : s ⊆ Tadpole.openLoop ∪ Tadpole.openStem := by
    intro w hw
    cases w with
    | branch => exact absurd (Or.inl (Or.inl rfl)) (hs hw)
    | loopPt r => exact Or.inl ⟨r, rfl⟩
    | stemPt r => exact Or.inr ⟨r, rfl⟩
  cases x with
  | branch => exact absurd (Or.inl (Or.inl rfl)) (hs hx)
  | loopPt r =>
    have hs_sub : s ⊆ Tadpole.openLoop := by
      intro z hz
      by_contra hzL
      have hzS : z ∈ Tadpole.openStem := (hcov hz).resolve_left hzL
      obtain ⟨w, _, hwL, hwS⟩ := hconn _ _ hopenL hopenS hcov ⟨_, hx, ⟨r, rfl⟩⟩ ⟨z, hz, hzS⟩
      rcases hwL with ⟨_, rfl⟩
      rcases hwS with ⟨_, h⟩
      cases h
    have himg : toCircle '' s ⊆ D₀ᶜ := by
      rintro _ ⟨z, hz, rfl⟩ hmem
      exact hs hz (Or.inl (Or.inr ⟨hs_sub hz, hmem⟩))
    exact htoCircle_inj (hs_sub hx) (hs_sub hy)
      (hD₀t _ himg (hconn.image toCircle htoCircle.continuousOn)
        (mem_image_of_mem toCircle hx) (mem_image_of_mem toCircle hy))
  | stemPt r =>
    have hs_sub : s ⊆ Tadpole.openStem := by
      intro z hz
      by_contra hzS
      have hzL : z ∈ Tadpole.openLoop := (hcov hz).resolve_right hzS
      obtain ⟨w, _, hwL, hwS⟩ := hconn _ _ hopenL hopenS hcov ⟨z, hz, hzL⟩ ⟨_, hx, ⟨r, rfl⟩⟩
      rcases hwL with ⟨_, rfl⟩
      rcases hwS with ⟨_, h⟩
      cases h
    have himg : stemCoord '' s ⊆ (range ((↑) : ℚ → ℝ))ᶜ := by
      rintro _ ⟨z, hz, rfl⟩ ⟨q, hq⟩
      obtain ⟨t, rfl⟩ := hs_sub hz
      change (q : ℝ) = t.val at hq
      exact hs hz (Or.inr ⟨⟨q, by rw [hq]; exact t.property.1, by rw [hq]; exact t.property.2⟩,
        trivial, congrArg Tadpole.stemPt (Subtype.ext hq)⟩)
    have heq := isTotallyDisconnected_compl_rat _ himg
      (hconn.image stemCoord hstemCoord.continuousOn)
      (mem_image_of_mem stemCoord hx) (mem_image_of_mem stemCoord hy)
    obtain ⟨t, rfl⟩ := hs_sub hy
    exact congrArg Tadpole.stemPt (Subtype.ext heq)

/-- The infinite cage has a countable dispersion set. -/
theorem infiniteCage_hasCountableDispersionSet :
    HasCountableDispersionSet InfiniteCage := by
  let D : Set InfiniteCage :=
    {p | p.val.1 ∈ range ((↑) : ℚ → ℝ) ∧ p.val.2.1 ∈ range ((↑) : ℚ → ℝ)}
  have hDc : D.Countable := by
    let g₁ : ℚ × ℚ → ℝ × ℝ × ℝ := fun p ↦ (p.1, p.2, 0)
    let g₂ : ℕ × ℚ → ℝ × ℝ × ℝ := fun p ↦
      (p.2, 2 * ((p.1 : ℝ) + 1), (p.2 : ℝ) * (1 / ((p.1 : ℝ) + 1) - p.2))
    have hsub : ((↑) : InfiniteCage → ℝ × ℝ × ℝ) '' D ⊆ range g₁ ∪ range g₂ := by
      rintro _ ⟨p, ⟨⟨qx, hqx⟩, ⟨qy, hqy⟩⟩, rfl⟩
      obtain ⟨m, hm⟩ := mem_iUnion.mp p.property
      rcases hm with (hA | hB) | hC
      · left
        refine ⟨(qx, qy), ?_⟩
        exact Prod.ext hqx (Prod.ext hqy (InfiniteCage.mem_segA.mp hA).2.2.2.symm)
      · left
        refine ⟨(qx, qy), ?_⟩
        exact Prod.ext hqx (Prod.ext hqy (InfiniteCage.mem_segB.mp hB).2.2.2.symm)
      · right
        have hC' := InfiniteCage.mem_arcC.mp hC
        refine ⟨(m, qx), ?_⟩
        exact Prod.ext hqx (Prod.ext hC'.2.2.1.symm (by dsimp only [g₂]; rw [hqx, hC'.2.2.2]))
    have himgc : (((↑) : InfiniteCage → ℝ × ℝ × ℝ) '' D).Countable :=
      ((countable_range g₁).union (countable_range g₂)).mono hsub
    exact (himgc.preimage Subtype.val_injective).mono (subset_preimage_image _ _)
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn p hp q hq
  have hy_const : ((fun z : InfiniteCage ↦ z.val.2.1) '' s).Subsingleton := by
    by_contra hnt
    rw [not_subsingleton_iff] at hnt
    obtain ⟨y₁, hy₁, y₂, hy₂, hne⟩ := hnt
    have hconn_y := hconn.image (fun z : InfiniteCage ↦ z.val.2.1)
      (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)).continuousOn
    have hIcc : Icc (min y₁ y₂) (max y₁ y₂) ⊆ (fun z : InfiniteCage ↦ z.val.2.1) '' s := by
      rcases lt_or_gt_of_ne hne with hlt | hlt
      · simpa only [min_eq_left hlt.le, max_eq_right hlt.le] using hconn_y.Icc_subset hy₁ hy₂
      · simpa only [min_eq_right hlt.le, max_eq_left hlt.le] using hconn_y.Icc_subset hy₂ hy₁
    have hlt : min y₁ y₂ < max y₁ y₂ := lt_of_le_of_ne min_le_max (by
      intro heq
      rcases lt_or_gt_of_ne hne with h | h <;>
        simp only [min_eq_left, max_eq_right, min_eq_right, max_eq_left, h.le] at heq <;>
        exact h.ne heq)
    obtain ⟨r₁, hr₁a, hr₁b⟩ := exists_rat_btwn hlt
    have hex_q : ∃ r : ℚ, min y₁ y₂ < r ∧ (r : ℝ) < max y₁ y₂ ∧ ∀ k : ℤ, (r : ℝ) ≠ k := by
      by_cases h1 : ∀ k : ℤ, (r₁ : ℝ) ≠ k
      · exact ⟨r₁, hr₁a, hr₁b, h1⟩
      · push Not at h1
        obtain ⟨k₁, hk₁⟩ := h1
        obtain ⟨r₂, hr₂a, hr₂b⟩ := exists_rat_btwn
          (show (r₁ : ℝ) < min ((r₁ : ℝ) + 1) (max y₁ y₂) from lt_min (by linarith) hr₁b)
        refine ⟨r₂, hr₁a.trans hr₂a, hr₂b.trans_le (min_le_right _ _), fun k hk ↦ ?_⟩
        have hlt1 : (k₁ : ℝ) < k := by linarith
        have hlt2 : (k : ℝ) < (k₁ : ℝ) + 1 := by
          linarith [min_le_left ((r₁ : ℝ) + 1) (max y₁ y₂)]
        have hk_gt : k₁ < k := by exact_mod_cast hlt1
        have : (k₁ : ℝ) + 1 ≤ k := by exact_mod_cast hk_gt
        linarith
    obtain ⟨r, hra, hrb, hr_ne⟩ := hex_q
    obtain ⟨z, hz, hzy⟩ := hIcc ⟨hra.le, hrb.le⟩
    have hx_rat : z.val.1 ∈ range ((↑) : ℚ → ℝ) := by
      obtain ⟨m, hm⟩ := mem_iUnion.mp z.property
      rcases hm with (hA | hB) | hC
      · exact ⟨1 / ((m : ℚ) + 1), by push_cast; exact (InfiniteCage.mem_segA.mp hA).1.symm⟩
      · exact ⟨0, by simp only [Rat.cast_zero, (InfiniteCage.mem_segB.mp hB).1]⟩
      · exfalso
        have hC' := InfiniteCage.mem_arcC.mp hC
        exact hr_ne (2 * (m + 1 : ℤ)) (by push_cast; linarith [hC'.2.2.1, hzy])
    exact hs hz ⟨hx_rat, ⟨r, hzy.symm⟩⟩
  have hx_const : ((fun z : InfiniteCage ↦ z.val.1) '' s).Subsingleton := by
    by_contra hnt
    rw [not_subsingleton_iff] at hnt
    obtain ⟨x₁, hx₁, x₂, hx₂, hne⟩ := hnt
    have hconn_x := hconn.image (fun z : InfiniteCage ↦ z.val.1)
      (continuous_fst.comp continuous_subtypeVal).continuousOn
    have hIcc : Icc (min x₁ x₂) (max x₁ x₂) ⊆ (fun z : InfiniteCage ↦ z.val.1) '' s := by
      rcases lt_or_gt_of_ne hne with hlt | hlt
      · simpa only [min_eq_left hlt.le, max_eq_right hlt.le] using hconn_x.Icc_subset hx₁ hx₂
      · simpa only [min_eq_right hlt.le, max_eq_left hlt.le] using hconn_x.Icc_subset hx₂ hx₁
    have hlt : min x₁ x₂ < max x₁ x₂ := lt_of_le_of_ne min_le_max (by
      intro heq
      rcases lt_or_gt_of_ne hne with h | h <;>
        simp only [min_eq_left, max_eq_right, min_eq_right, max_eq_left, h.le] at heq <;>
        exact h.ne heq)
    obtain ⟨ir, hir, hir_mem⟩ := dense_irrational.exists_between hlt
    obtain ⟨z₁, hz₁, hz₁x⟩ := hIcc ⟨hir_mem.1.le, hir_mem.2.le⟩
    have hy_rat : z₁.val.2.1 ∈ range ((↑) : ℚ → ℝ) := by
      obtain ⟨m, hm⟩ := mem_iUnion.mp z₁.property
      rcases hm with (hA | hB) | hC
      · exact absurd ⟨1 / ((m : ℚ) + 1), by
          push_cast; exact (hz₁x.symm.trans (InfiniteCage.mem_segA.mp hA).1).symm⟩ hir
      · exact absurd ⟨0, by simp [hz₁x.symm.trans (InfiniteCage.mem_segB.mp hB).1]⟩ hir
      · exact ⟨2 * ((m : ℚ) + 1), by push_cast; exact (InfiniteCage.mem_arcC.mp hC).2.2.1.symm⟩
    obtain ⟨r, hra, hrb⟩ := exists_rat_btwn hlt
    obtain ⟨z₂, hz₂, hz₂x⟩ := hIcc ⟨hra.le, hrb.le⟩
    have hy_eq : z₂.val.2.1 = z₁.val.2.1 :=
      hy_const (mem_image_of_mem _ hz₂) (mem_image_of_mem _ hz₁)
    exact hs hz₂ ⟨⟨r, hz₂x.symm⟩, hy_eq.symm ▸ hy_rat⟩
  have h1 : p.val.1 = q.val.1 := hx_const (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
  have h2 : p.val.2.1 = q.val.2.1 := hy_const (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
  have hz_img : ((fun z : InfiniteCage ↦ z.val.2.2) '' s).Countable := by
    let vals : Set ℝ := {0} ∪ range (fun m : ℕ ↦ p.val.1 * (1 / ((m : ℝ) + 1) - p.val.1))
    have hvals : vals.Countable := (countable_singleton 0).union (countable_range _)
    refine hvals.mono ?_
    rintro _ ⟨z, hz, rfl⟩
    have hzx : z.val.1 = p.val.1 := hx_const (mem_image_of_mem _ hz) (mem_image_of_mem _ hp)
    obtain ⟨m, hm⟩ := mem_iUnion.mp z.property
    rcases hm with (hA | hB) | hC
    · exact Or.inl (InfiniteCage.mem_segA.mp hA).2.2.2
    · exact Or.inl (InfiniteCage.mem_segB.mp hB).2.2.2
    · exact Or.inr ⟨m, by dsimp only; rw [← hzx, (InfiniteCage.mem_arcC.mp hC).2.2.2]⟩
  have h3 : p.val.2.2 = q.val.2.2 :=
    isTotallyDisconnected_of_countable_real hz_img _ Subset.rfl
      (hconn.image _ (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)).continuousOn)
      (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
  exact Subtype.ext (Prod.ext h1 (Prod.ext h2 h3))

/-- Nested angles has a countable dispersion set. -/
theorem nestedAngles_hasCountableDispersionSet :
    HasCountableDispersionSet NestedAngles := by
  have hfib_countable : ∀ x : ℝ,
      ((fun p : NestedAngles ↦ p.val.1) ⁻¹' {x}).Countable := by
    intro x
    let vals : Set ℝ := {0} ∪
      range (fun m : ℕ ↦ 1 - x / ((m : ℝ) + 2)) ∪
      range (fun m : ℕ ↦ 1 / ((m : ℝ) + 2))
    have hvals : vals.Countable :=
      ((countable_singleton 0).union (countable_range _)).union (countable_range _)
    have hsub : (fun p : NestedAngles ↦ p.val.1) ⁻¹' {x} ⊆
        (fun p : NestedAngles ↦ p.val.2) ⁻¹' vals := by
      intro p hp
      have hpx : p.val.1 = x := hp
      rcases p.property with h | h
      · obtain ⟨m, hm⟩ := mem_iUnion.mp h
        rcases hm with hseg | hhl
        · exact Or.inl (Or.inr ⟨m, by rw [← hpx]; exact hseg.2.2.symm⟩)
        · exact Or.inr ⟨m, hhl.2.symm⟩
      · exact Or.inl (Or.inl h)
    have hinj : InjOn (fun p : NestedAngles ↦ p.val.2)
        ((fun p : NestedAngles ↦ p.val.1) ⁻¹' {x}) := by
      intro a ha b hb hab
      exact Subtype.ext (Prod.ext (ha.trans hb.symm) hab)
    have hfin_sub : (fun p : NestedAngles ↦ p.val.1) ⁻¹' {x} ⊆
        ((fun p : NestedAngles ↦ p.val.1) ⁻¹' {x}) ∩ (fun p : NestedAngles ↦ p.val.2) ⁻¹' vals :=
      fun p hp ↦ ⟨hp, hsub hp⟩
    exact (countable_inter_preimage hvals hinj).mono hfin_sub
  refine hasCountableDispersionSet_of_continuous_fibers
    (f := fun p : NestedAngles ↦ p.val.1)
    (continuous_fst.comp continuous_subtypeVal)
    isTotallyDisconnected_compl_rat ?_ ?_
  · have heq : (fun p : NestedAngles ↦ p.val.1) ⁻¹' range ((↑) : ℚ → ℝ) =
        ⋃ q : ℚ, (fun p : NestedAngles ↦ p.val.1) ⁻¹' {(q : ℝ)} := by
      ext p; simp only [mem_preimage, mem_range, eq_comm, mem_iUnion, mem_singleton_iff]
    rw [heq]
    exact countable_iUnion fun q ↦ hfib_countable q
  · intro x _ s hs hconn a ha b hb
    have himg_c : ((fun p : NestedAngles ↦ p.val.2) '' s).Countable :=
      ((hfib_countable x).mono hs).image _
    have h2 : a.val.2 = b.val.2 :=
      isTotallyDisconnected_of_countable_real himg_c _ Subset.rfl
        (hconn.image _ (continuous_snd.comp continuous_subtypeVal).continuousOn)
        (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
    exact Subtype.ext (Prod.ext ((hs ha).trans (hs hb).symm) h2)

/-- Nested rectangles has a countable dispersion set. -/
theorem nestedRectangles_hasCountableDispersionSet :
    HasCountableDispersionSet NestedRectangles := by
  let D : Set NestedRectangles :=
    {p | p.val.1 ∈ range ((↑) : ℚ → ℝ) ∧ p.val.2 ∈ range ((↑) : ℚ → ℝ)}
  have hDc : D.Countable :=
    ((countable_range _).prod (countable_range _)).preimage Subtype.val_injective
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn p hp q hq
  -- Same 2-step argument: `y` is constant on `s`, then `x` is constant on `s`.
  have hy_const : ((fun z : NestedRectangles ↦ z.val.2) '' s).Subsingleton := by
    by_contra hnt
    rw [not_subsingleton_iff] at hnt
    obtain ⟨y₁, hy₁, y₂, hy₂, hne⟩ := hnt
    have hconn_y := hconn.image (fun z : NestedRectangles ↦ z.val.2)
      (continuous_snd.comp continuous_subtypeVal).continuousOn
    have hIcc : Icc (min y₁ y₂) (max y₁ y₂) ⊆ (fun z : NestedRectangles ↦ z.val.2) '' s := by
      rcases lt_or_gt_of_ne hne with hlt | hlt
      · simpa only [min_eq_left hlt.le, max_eq_right hlt.le] using hconn_y.Icc_subset hy₁ hy₂
      · simpa only [min_eq_right hlt.le, max_eq_left hlt.le] using hconn_y.Icc_subset hy₂ hy₁
    have hlt : min y₁ y₂ < max y₁ y₂ := lt_of_le_of_ne min_le_max (by
      intro heq
      rcases lt_or_gt_of_ne hne with h | h <;>
        simp only [min_eq_left, max_eq_right, min_eq_right, max_eq_left, h.le] at heq <;>
        exact h.ne heq)
    -- Pick a non-integer rational `r ∈ (min y₁ y₂, max y₁ y₂)`
    obtain ⟨r₁, hr₁a, hr₁b⟩ := exists_rat_btwn hlt
    have hex_q : ∃ r : ℚ, min y₁ y₂ < r ∧ (r : ℝ) < max y₁ y₂ ∧ ∀ k : ℤ, (r : ℝ) ≠ k := by
      by_cases h1 : ∀ k : ℤ, (r₁ : ℝ) ≠ k
      · exact ⟨r₁, hr₁a, hr₁b, h1⟩
      · push Not at h1
        obtain ⟨k₁, hk₁⟩ := h1
        obtain ⟨r₂, hr₂a, hr₂b⟩ := exists_rat_btwn
          (show (r₁ : ℝ) < min ((r₁ : ℝ) + 1) (max y₁ y₂) from
          lt_min (by linarith) hr₁b)
        refine ⟨r₂, hr₁a.trans hr₂a, hr₂b.trans_le (min_le_right _ _), fun k hk ↦ ?_⟩
        have hlt1 : (k₁ : ℝ) < k := by linarith
        have hlt2 : (k : ℝ) < (k₁ : ℝ) + 1 := by
          linarith [min_le_left ((r₁ : ℝ) + 1) (max y₁ y₂)]
        have hk_gt : k₁ < k := by exact_mod_cast hlt1
        have : (k₁ : ℝ) + 1 ≤ k := by exact_mod_cast hk_gt
        linarith
    obtain ⟨r, hra, hrb, hr_ne⟩ := hex_q
    obtain ⟨z, hz, hzy⟩ := hIcc ⟨hra.le, hrb.le⟩
    have hx_rat : z.val.1 ∈ range ((↑) : ℚ → ℝ) := by
      rcases z.property with hline | hrect
      · rcases abs_eq (by norm_num : (0 : ℝ) ≤ 1) |>.mp hline with h1 | h1
        · exact ⟨1, by simp only [Rat.cast_one, h1]⟩
        · exact ⟨-1, by simp only [Rat.cast_neg, Rat.cast_one, h1]⟩
      · obtain ⟨n, hn⟩ := mem_iUnion.mp hrect
        rcases hn with ⟨habs, _⟩ | ⟨habs, _⟩
        · rcases abs_eq (NestedRectangles.halfWidth_pos n).le |>.mp habs with h1 | h1
          · exact ⟨((n : ℚ) + 1) / ((n : ℚ) + 2), by push_cast; exact h1.symm⟩
          · exact ⟨-(((n : ℚ) + 1) / ((n : ℚ) + 2)), by push_cast; exact h1.symm⟩
        · rcases abs_eq (by positivity : (0 : ℝ) ≤ (n : ℝ) + 1) |>.mp habs with h1 | h1
          · exact absurd (hzy.symm.trans h1) (by simpa using hr_ne (n + 1 : ℤ))
          · exact absurd (hzy.symm.trans h1) (by simpa using hr_ne (-(n + 1 : ℤ)))
    exact hs hz ⟨hx_rat, ⟨r, hzy.symm⟩⟩
  have hx_const : ((fun z : NestedRectangles ↦ z.val.1) '' s).Subsingleton := by
    by_contra hnt
    rw [not_subsingleton_iff] at hnt
    obtain ⟨x₁, hx₁, x₂, hx₂, hne⟩ := hnt
    have hconn_x := hconn.image (fun z : NestedRectangles ↦ z.val.1)
      (continuous_fst.comp continuous_subtypeVal).continuousOn
    have hIcc : Icc (min x₁ x₂) (max x₁ x₂) ⊆ (fun z : NestedRectangles ↦ z.val.1) '' s := by
      rcases lt_or_gt_of_ne hne with hlt | hlt
      · simpa only [min_eq_left hlt.le, max_eq_right hlt.le] using hconn_x.Icc_subset hx₁ hx₂
      · simpa only [min_eq_right hlt.le, max_eq_left hlt.le] using hconn_x.Icc_subset hx₂ hx₁
    have hlt : min x₁ x₂ < max x₁ x₂ := lt_of_le_of_ne min_le_max (by
      intro heq
      rcases lt_or_gt_of_ne hne with h | h <;>
        simp only [min_eq_left, max_eq_right, min_eq_right, max_eq_left, h.le] at heq <;>
        exact h.ne heq)
    obtain ⟨ir, hir, hir_mem⟩ := dense_irrational.exists_between hlt
    obtain ⟨z₁, hz₁, hz₁x⟩ := hIcc ⟨hir_mem.1.le, hir_mem.2.le⟩
    have hy_rat : z₁.val.2 ∈ range ((↑) : ℚ → ℝ) := by
      rcases z₁.property with hline | hrect
      · exfalso
        rcases abs_eq (by norm_num : (0 : ℝ) ≤ 1) |>.mp hline with h1 | h1
        · exact hir ⟨1, by simp only [Rat.cast_one, hz₁x.symm.trans h1]⟩
        · exact hir ⟨-1, by simp only [Rat.cast_neg, Rat.cast_one, hz₁x.symm.trans h1]⟩
      · obtain ⟨n, hn⟩ := mem_iUnion.mp hrect
        rcases hn with ⟨habs, _⟩ | ⟨habs, _⟩
        · exfalso
          rcases abs_eq (NestedRectangles.halfWidth_pos n).le |>.mp habs with h1 | h1
          · exact hir ⟨((n : ℚ) + 1) / ((n : ℚ) + 2), by push_cast; exact (hz₁x.symm.trans h1).symm⟩
          · exact hir ⟨-(((n : ℚ) + 1) / ((n : ℚ) + 2)),
              by push_cast; exact (hz₁x.symm.trans h1).symm⟩
        · rcases abs_eq (by positivity : (0 : ℝ) ≤ (n : ℝ) + 1) |>.mp habs with h1 | h1
          · exact ⟨(n : ℚ) + 1, by push_cast; exact h1.symm⟩
          · exact ⟨-((n : ℚ) + 1), by push_cast; exact h1.symm⟩
    obtain ⟨r, hra, hrb⟩ := exists_rat_btwn hlt
    obtain ⟨z₂, hz₂, hz₂x⟩ := hIcc ⟨hra.le, hrb.le⟩
    have hy_eq : z₂.val.2 = z₁.val.2 :=
      hy_const (mem_image_of_mem _ hz₂) (mem_image_of_mem _ hz₁)
    exact hs hz₂ ⟨⟨r, hz₂x.symm⟩, hy_eq.symm ▸ hy_rat⟩
  exact Subtype.ext (Prod.ext
    (hx_const (mem_image_of_mem _ hp) (mem_image_of_mem _ hq))
    (hy_const (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)))

/-- The wheel with detached spokes has a countable dispersion set. -/
theorem wheelDetachedSpokes_hasCountableDispersionSet :
    HasCountableDispersionSet WheelDetachedSpokes := by
  let D : Set WheelDetachedSpokes :=
    {p | p.val = 0 ∨ ∃ n : ℕ, ∃ q : ℚ, p.val = WheelDetachedSpokes.pt n q}
  have hDc : D.Countable := by
    let g : ℕ × ℚ → ℝ × ℝ := fun p ↦ WheelDetachedSpokes.pt p.1 p.2
    have hsub : ((↑) : WheelDetachedSpokes → ℝ × ℝ) '' D ⊆ {0} ∪ range g := by
      rintro _ ⟨p, hp, rfl⟩
      rcases hp with h0 | ⟨n, q, hq⟩
      · exact Or.inl h0
      · exact Or.inr ⟨(n, q), hq.symm⟩
    have himgc : (((↑) : WheelDetachedSpokes → ℝ × ℝ) '' D).Countable :=
      ((countable_singleton 0).union (countable_range g)).mono hsub
    exact (himgc.preimage Subtype.val_injective).mono (subset_preimage_image _ _)
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn x hx y hy
  have hpos : ∀ p ∈ ((↑) : WheelDetachedSpokes → ℝ × ℝ) '' s,
      0 < WheelDetachedSpokes.sqNorm p := by
    rintro _ ⟨z, hz, rfl⟩
    have hne : z.val ≠ 0 := fun h0 ↦ hs hz (Or.inl h0)
    have hsq : WheelDetachedSpokes.sqNorm z.val = z.val.1 ^ 2 + z.val.2 ^ 2 := rfl
    rw [hsq]
    by_contra hle
    push Not at hle
    have h1 : z.val.1 = 0 := by nlinarith [sq_nonneg z.val.1, sq_nonneg z.val.2]
    have h2 : z.val.2 = 0 := by nlinarith [sq_nonneg z.val.1, sq_nonneg z.val.2]
    exact hne (Prod.ext h1 h2)
  obtain ⟨n, hxn⟩ := WheelDetachedSpokes.exists_mem_spoke x.property
    (hpos x.val (mem_image_of_mem _ hx))
  have hs_spoke : ((↑) : WheelDetachedSpokes → ℝ × ℝ) '' s ⊆ WheelDetachedSpokes.spoke n :=
    WheelDetachedSpokes.subset_spoke_of_isPreconnected
      (hconn.image _ continuous_subtypeVal.continuousOn)
      (by rintro _ ⟨z, _, rfl⟩; exact z.property)
      hpos (mem_image_of_mem _ hx) hxn
  let rad : WheelDetachedSpokes → ℝ := fun z ↦ Real.sqrt (WheelDetachedSpokes.sqNorm z.val)
  have hrad : Continuous rad :=
    Real.continuous_sqrt.comp (WheelDetachedSpokes.continuous_sqNorm.comp continuous_subtypeVal)
  have himg : rad '' s ⊆ (range ((↑) : ℚ → ℝ))ᶜ := by
    rintro _ ⟨z, hz, rfl⟩ ⟨q, hq⟩
    obtain ⟨t, ht, hzt⟩ := hs_spoke (mem_image_of_mem _ hz)
    have htpos : 0 < t := (WheelDetachedSpokes.half_pow_pos n).trans_le ht.1
    have hrad_t : rad z = t := by
      simp only [rad, ← hzt, WheelDetachedSpokes.sqNorm_pt, Real.sqrt_sq htpos.le]
    have hqt : (q : ℝ) = t := hq.trans hrad_t
    exact hs hz (Or.inr ⟨n, q, by rw [← hzt, hqt]⟩)
  have hrad_eq : rad x = rad y :=
    isTotallyDisconnected_compl_rat _ himg (hconn.image rad hrad.continuousOn)
      (mem_image_of_mem rad hx) (mem_image_of_mem rad hy)
  obtain ⟨tx, htx, hxt⟩ := hs_spoke (mem_image_of_mem _ hx)
  obtain ⟨ty, hty, hyt⟩ := hs_spoke (mem_image_of_mem _ hy)
  have htx_pos : 0 < tx := (WheelDetachedSpokes.half_pow_pos n).trans_le htx.1
  have hty_pos : 0 < ty := (WheelDetachedSpokes.half_pow_pos n).trans_le hty.1
  have htx_eq : rad x = tx := by
    simp only [rad, ← hxt, WheelDetachedSpokes.sqNorm_pt, Real.sqrt_sq htx_pos.le]
  have hty_eq : rad y = ty := by
    simp only [rad, ← hyt, WheelDetachedSpokes.sqNorm_pt, Real.sqrt_sq hty_pos.le]
  apply Subtype.ext
  rw [← hxt, ← hyt, ← htx_eq, ← hty_eq, hrad_eq]

end TopologyByExample.Theorems.DispersionSetOnlyMainClosures
