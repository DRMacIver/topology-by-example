/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.ClosureComplementClosure
public import TopologyByExample.Spaces.Earring
public import TopologyByExample.Spaces.FilippovDisk
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntervalTwoPoints
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.UniversalDendrite
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest

/-!
# Batch 2 harvest of Compact Hausdorff study properties

This file settles remaining missing Compact Hausdorff study properties on existing canonical and
conditional compact Hausdorff spaces:

* General non-orderability lemmas (`not_linearlyOrderable_of_circle_embedding`,
  `not_linearlyOrderable_of_not_atMostTwoPunctureComponents`) and applications to the torus,
  two-sphere, Hilbert cube, Hawaiian earring, real projective plane, Ważewski universal dendrite,
  and the Suslin Cantor cone.
* `suslinCantorCone_not_corsonCompact` and `suslinCantorCone_not_linearlyOrderable` on the
  conditional Suslin Cantor cone.
* `filippovDisk_hereditarilySeparable`, `filippovDisk_separable`,
  `filippovDisk_not_linearlyOrderable`, and `filippovDisk_not_corsonCompact` on Filippov's blown-up
  disk under CH.
* General orderability of compact subspaces of linearly ordered spaces
  (`compact_subspace_linearlyOrderable`, `linearlyOrderable_of_compact_continuous_injective`) and
  applications to the closure of the fourteen-set example, the closed interval with two isolated
  points, and the disjoint sums of two and three closed intervals.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function OnePoint

namespace TopologyByExample.CompactHausdorff

universe u v

/-! ### 1. General circle and branch-point non-orderability lemmas -/

/-- Removing any single point from `Circle` leaves a preconnected subspace. -/
private theorem isPreconnected_circle_sdiff_singleton (p : Circle) :
    IsPreconnected ((Set.univ : Set Circle) \ {p}) := by
  obtain ⟨e⟩ := TopologyByExample.Circle.nonempty_onePoint_real_homeomorph
  let g : ℝ → Circle := fun x ↦ p * (e ∞)⁻¹ * e (OnePoint.some x)
  have hg_cont : Continuous g :=
    continuous_const.mul (e.continuous.comp OnePoint.continuous_coe)
  have hrange : range g = (Set.univ : Set Circle) \ {p} := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩
      refine ⟨trivial, fun h ↦ ?_⟩
      have h1 : p * ((e ∞)⁻¹ * e (OnePoint.some x)) = p * 1 := by
        rw [mul_one, ← mul_assoc]
        exact h
      have h2 : (e ∞)⁻¹ * e (OnePoint.some x) = 1 := mul_left_cancel h1
      have h3 : e (OnePoint.some x) = e ∞ := (eq_of_inv_mul_eq_one h2).symm
      exact OnePoint.coe_ne_infty x (e.injective h3)
    · rintro ⟨_, hz⟩
      have hne : z ≠ p := hz
      cases hw : e.symm (e ∞ * p⁻¹ * z) with
      | infty =>
        have h1 : e ∞ * p⁻¹ * z = e ∞ := by
          have := congrArg e hw
          simpa using this
        have h2 : e ∞ * (p⁻¹ * z) = e ∞ * 1 := by
          rw [mul_one, ← mul_assoc]
          exact h1
        have h3 : p⁻¹ * z = 1 := mul_left_cancel h2
        exact False.elim (hne (eq_of_inv_mul_eq_one h3).symm)
      | coe x =>
        refine ⟨x, ?_⟩
        have hx : e (OnePoint.some x) = e ∞ * p⁻¹ * z := by
          have := congrArg e hw
          simpa using this.symm
        dsimp only [g]
        rw [hx]
        group
  rw [← hrange]
  exact isPreconnected_range hg_cont

/-- Any topological space into which `Circle` embeds is not linearly orderable. -/
theorem not_linearlyOrderable_of_circle_embedding {X : Type u} [TopologicalSpace X]
    (f : Circle → X) (hf : Topology.IsEmbedding f) :
    ¬∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  let c₁ : Circle := 1
  let c₂ : Circle := -1
  let c₃ : Circle := ⟨Complex.I, by simp [Submonoid.unitSphere]⟩
  have h12 : c₁ ≠ c₂ := TopologyByExample.Circle.one_ne_neg_one
  have h23 : c₂ ≠ c₃ := fun h ↦ by
    have hv := congrArg (fun z : Circle ↦ (z : ℂ).im) h
    norm_num [c₂, c₃, Circle.coe_neg] at hv
  have h13 : c₁ ≠ c₃ := fun h ↦ by
    have hv := congrArg (fun z : Circle ↦ (z : ℂ).im) h
    norm_num [c₁, c₃] at hv
  refine not_linearlyOrderable_of_connected_no_cutPoint (C := range f)
    (a := f c₁) (b := f c₂) (c := f c₃)
    (mem_range_self c₁) (mem_range_self c₂) (mem_range_self c₃)
    (hf.injective.ne h12) (hf.injective.ne h23) (hf.injective.ne h13) ?_
  rintro _ ⟨p, rfl⟩
  have heq : range f \ {f p} = f '' ((Set.univ : Set Circle) \ {p}) := by
    ext x
    constructor
    · rintro ⟨⟨q, rfl⟩, hne⟩
      exact ⟨q, ⟨trivial, fun h ↦ hne (congrArg f h)⟩, rfl⟩
    · rintro ⟨q, ⟨_, hne⟩, rfl⟩
      exact ⟨⟨q, rfl⟩, fun h ↦ hne (hf.injective h)⟩
  rw [heq]
  exact (isPreconnected_circle_sdiff_singleton p).image f hf.continuous.continuousOn

/-- Helper: in a preconnected linearly ordered space, every closed interval `[a, b]` is
preconnected. -/
private theorem isPreconnected_Icc_of_preconnectedSpace {X : Type u} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] [PreconnectedSpace X] {a b : X} (hab : a ≤ b) :
    IsPreconnected (Icc a b) := by
  have aux : ∀ U V : Set X, IsOpen U → IsOpen V → Icc a b ⊆ U ∪ V →
      a ∈ U → (Icc a b ∩ V).Nonempty → (Icc a b ∩ (U ∩ V)).Nonempty := by
    intro U V hUo hVo hcov haU ⟨y, hyIcc, hyV⟩
    by_contra hdisj
    have hdisj' : ∀ z ∈ Icc a b, ¬(z ∈ U ∧ z ∈ V) := fun z hz hUV ↦ hdisj ⟨z, hz, hUV⟩
    by_cases hbU : b ∈ U
    · let U' : Set X := U ∪ Iio a ∪ Ioi b
      let V' : Set X := V ∩ Ioo a b
      have hU'o : IsOpen U' := (hUo.union isOpen_Iio).union isOpen_Ioi
      have hV'o : IsOpen V' := hVo.inter isOpen_Ioo
      have hcov' : (Set.univ : Set X) ⊆ U' ∪ V' := by
        intro z _
        rcases lt_trichotomy z a with hza | rfl | haz
        · exact Or.inl (Or.inl (Or.inr hza))
        · exact Or.inl (Or.inl (Or.inl haU))
        · rcases lt_trichotomy z b with hzb | rfl | hbz
          · rcases hcov ⟨haz.le, hzb.le⟩ with hzU | hzV
            · exact Or.inl (Or.inl (Or.inl hzU))
            · exact Or.inr ⟨hzV, haz, hzb⟩
          · exact Or.inl (Or.inl (Or.inl hbU))
          · exact Or.inl (Or.inr hbz)
      have hya : y ≠ a := fun h ↦ hdisj' a ⟨le_rfl, hab⟩ ⟨haU, h ▸ hyV⟩
      have hyb : y ≠ b := fun h ↦ hdisj' b ⟨hab, le_rfl⟩ ⟨hbU, h ▸ hyV⟩
      have hyV' : y ∈ V' := ⟨hyV, lt_of_le_of_ne hyIcc.1 hya.symm, lt_of_le_of_ne hyIcc.2 hyb⟩
      obtain ⟨z, _, hzU', hzV'⟩ := isPreconnected_univ U' V' hU'o hV'o hcov'
        ⟨a, trivial, Or.inl (Or.inl haU)⟩ ⟨y, trivial, hyV'⟩
      rcases hzU' with (hzU | hza) | hzb
      · exact hdisj' z ⟨hzV'.2.1.le, hzV'.2.2.le⟩ ⟨hzU, hzV'.1⟩
      · exact lt_asymm hza hzV'.2.1
      · exact lt_asymm hzb hzV'.2.2
    · have hbV : b ∈ V := (hcov ⟨hab, le_rfl⟩).resolve_left hbU
      have hab_lt : a < b := lt_of_le_of_ne hab (fun h ↦ hbU (h ▸ haU))
      let U' : Set X := (U ∩ Iio b) ∪ Iio a
      let V' : Set X := (V ∩ Ioi a) ∪ Ioi b
      have hU'o : IsOpen U' := (hUo.inter isOpen_Iio).union isOpen_Iio
      have hV'o : IsOpen V' := (hVo.inter isOpen_Ioi).union isOpen_Ioi
      have hcov' : (Set.univ : Set X) ⊆ U' ∪ V' := by
        intro z _
        rcases lt_trichotomy z a with hza | rfl | haz
        · exact Or.inl (Or.inr hza)
        · exact Or.inl (Or.inl ⟨haU, hab_lt⟩)
        · rcases lt_trichotomy z b with hzb | rfl | hbz
          · rcases hcov ⟨haz.le, hzb.le⟩ with hzU | hzV
            · exact Or.inl (Or.inl ⟨hzU, hzb⟩)
            · exact Or.inr (Or.inl ⟨hzV, haz⟩)
          · exact Or.inr (Or.inl ⟨hbV, hab_lt⟩)
          · exact Or.inr (Or.inr hbz)
      obtain ⟨z, _, hzU', hzV'⟩ := isPreconnected_univ U' V' hU'o hV'o hcov'
        ⟨a, trivial, Or.inl ⟨haU, hab_lt⟩⟩ ⟨b, trivial, Or.inl ⟨hbV, hab_lt⟩⟩
      rcases hzU' with ⟨hzU, hzb⟩ | hza
      · rcases hzV' with ⟨hzV, haz⟩ | hbz
        · exact hdisj' z ⟨haz.le, hzb.le⟩ ⟨hzU, hzV⟩
        · exact lt_asymm hzb hbz
      · rcases hzV' with ⟨_, haz⟩ | hbz
        · exact lt_asymm hza haz
        · exact lt_asymm (hza.trans hab_lt) hbz
  intro U V hUo hVo hcov hneU hneV
  rcases hcov ⟨le_rfl, hab⟩ with haU | haV
  · exact aux U V hUo hVo hcov haU hneV
  · obtain ⟨z, hz, hzV, hzU⟩ := aux V U hVo hUo (by rwa [union_comm]) haV hneU
    exact ⟨z, hz, hzU, hzV⟩

/-- In a preconnected linearly ordered space, every lower open ray `Iio c` is preconnected. -/
private theorem isPreconnected_Iio_of_preconnectedSpace {X : Type u} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] [PreconnectedSpace X] (c : X) :
    IsPreconnected (Iio c) := by
  intro U V hUo hVo hcov ⟨x, hxc, hxU⟩ ⟨y, hyc, hyV⟩
  rcases le_total x y with hxy | hyx
  · have hsub : Icc x y ⊆ Iio c := fun z hz ↦ lt_of_le_of_lt hz.2 hyc
    obtain ⟨z, hz, hzUV⟩ := isPreconnected_Icc_of_preconnectedSpace hxy U V hUo hVo
      (hsub.trans hcov) ⟨x, ⟨le_rfl, hxy⟩, hxU⟩ ⟨y, ⟨hxy, le_rfl⟩, hyV⟩
    exact ⟨z, hsub hz, hzUV⟩
  · have hsub : Icc y x ⊆ Iio c := fun z hz ↦ lt_of_le_of_lt hz.2 hxc
    obtain ⟨z, hz, hzUV⟩ := isPreconnected_Icc_of_preconnectedSpace hyx U V hUo hVo
      (hsub.trans hcov) ⟨x, ⟨hyx, le_rfl⟩, hxU⟩ ⟨y, ⟨le_rfl, hyx⟩, hyV⟩
    exact ⟨z, hsub hz, hzUV⟩

/-- In a preconnected linearly ordered space, every upper open ray `Ioi c` is preconnected. -/
private theorem isPreconnected_Ioi_of_preconnectedSpace {X : Type u} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] [PreconnectedSpace X] (c : X) :
    IsPreconnected (Ioi c) := by
  intro U V hUo hVo hcov ⟨x, hcx, hxU⟩ ⟨y, hcy, hyV⟩
  rcases le_total x y with hxy | hyx
  · have hsub : Icc x y ⊆ Ioi c := fun z hz ↦ lt_of_lt_of_le hcx hz.1
    obtain ⟨z, hz, hzUV⟩ := isPreconnected_Icc_of_preconnectedSpace hxy U V hUo hVo
      (hsub.trans hcov) ⟨x, ⟨le_rfl, hxy⟩, hxU⟩ ⟨y, ⟨hxy, le_rfl⟩, hyV⟩
    exact ⟨z, hsub hz, hzUV⟩
  · have hsub : Icc y x ⊆ Ioi c := fun z hz ↦ lt_of_lt_of_le hcy hz.1
    obtain ⟨z, hz, hzUV⟩ := isPreconnected_Icc_of_preconnectedSpace hyx U V hUo hVo
      (hsub.trans hcov) ⟨x, ⟨hyx, le_rfl⟩, hxU⟩ ⟨y, ⟨le_rfl, hyx⟩, hyV⟩
    exact ⟨z, hsub hz, hzUV⟩

/-- A preconnected space having a point whose complement has more than two connected components is
not linearly orderable. -/
theorem not_linearlyOrderable_of_not_atMostTwoPunctureComponents {X : Type u}
    [TopologicalSpace X] [PreconnectedSpace X] {c : X}
    (hc : ¬DendriteTheory.AtMostTwoPunctureComponents c) :
    ¬∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  rintro ⟨o, hOrd⟩
  let _ : LinearOrder X := o
  have : OrderTopology X := hOrd
  have hcov : DendriteTheory.TwoPreconnectedCover ({c}ᶜ : Set X) := by
    refine ⟨Iio c, Ioi c, isPreconnected_Iio_of_preconnectedSpace c,
      isPreconnected_Ioi_of_preconnectedSpace c, ?_⟩
    ext x
    simp only [mem_union, mem_Iio, mem_Ioi, mem_compl_iff, mem_singleton_iff]
    exact ⟨fun h ↦ h.elim ne_of_lt ne_of_gt, lt_or_gt_of_ne⟩
  exact hc hcov.atMostTwo

/-! ### 2. Applications to canonical spaces -/

/-- The torus `Circle × Circle` is not linearly orderable: it contains an embedded circle. -/
theorem torus_not_linearlyOrderable :
    ¬∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder := by
  let f : Circle → Circle × Circle := fun z ↦ (z, 1)
  have hf_cont : Continuous f := continuous_id.prodMk continuous_const
  have hf_inj : Injective f := fun _ _ h ↦ (Prod.mk.inj h).1
  exact not_linearlyOrderable_of_circle_embedding f (hf_cont.isClosedEmbedding hf_inj).isEmbedding

/-- The two-sphere `S²` is not linearly orderable: its equator is an embedded circle. -/
theorem sphere_not_linearlyOrderable :
    ¬∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1),
      @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder := by
  let v : Circle → EuclideanSpace ℝ (Fin 3) := fun z ↦
    (EuclideanSpace.equiv (Fin 3) ℝ).symm ![((z : ℂ).re), ((z : ℂ).im), 0]
  have hv_mem : ∀ z : Circle, v z ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 := fun z ↦ by
    rw [mem_sphere_zero_iff_norm, EuclideanSpace.norm_eq]
    have hns : (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1 := by
      have h := Circle.normSq_coe z
      rw [Complex.normSq_apply] at h
      nlinarith
    simp [v, Fin.sum_univ_three, hns]
  let f : Circle → Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 := fun z ↦ ⟨v z, hv_mem z⟩
  have hf_cont : Continuous f := by
    refine Continuous.subtype_mk ?_ hv_mem
    refine (EuclideanSpace.equiv (Fin 3) ℝ).symm.continuous.comp ?_
    refine continuous_pi fun i ↦ ?_
    fin_cases i
    · exact Complex.continuous_re.comp continuous_subtypeVal
    · exact Complex.continuous_im.comp continuous_subtypeVal
    · exact continuous_const
  have hf_inj : Injective f := fun z₁ z₂ h ↦ by
    have hval := congrArg Subtype.val h
    have h0 := congrArg (fun x : EuclideanSpace ℝ (Fin 3) ↦ x 0) hval
    have h1 := congrArg (fun x : EuclideanSpace ℝ (Fin 3) ↦ x 1) hval
    exact Subtype.ext (Complex.ext (by simpa [f, v] using h0) (by simpa [f, v] using h1))
  exact not_linearlyOrderable_of_circle_embedding f (hf_cont.isClosedEmbedding hf_inj).isEmbedding

/-- The Hilbert cube `ℕ → unitInterval` is not linearly orderable: every separable metrizable space
(in particular `Circle`) embeds in it. -/
theorem hilbertCube_not_linearlyOrderable :
    ¬∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder := by
  obtain ⟨f, hf⟩ := HilbertCube.exists_isEmbedding Circle
  exact not_linearlyOrderable_of_circle_embedding f hf

/-- The Hawaiian earring is not linearly orderable: its outermost circle embeds `Circle`. -/
theorem hawaiianEarring_not_linearlyOrderable :
    ¬∃ o : LinearOrder HawaiianEarring, @OrderTopology HawaiianEarring _ o.toPreorder := by
  have hmem : ∀ z : Circle, ((z : ℂ).re + 1, (z : ℂ).im) ∈ Earring.earring := fun z ↦ by
    refine mem_iUnion.2 ⟨0, ?_⟩
    have hns : (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1 := by
      have h := Circle.normSq_coe z
      rw [Complex.normSq_apply] at h
      nlinarith
    simp only [Earring.circle, Earring.radius, Nat.cast_zero, zero_add, div_one, mem_ofPred_eq]
    nlinarith
  let f : Circle → HawaiianEarring := fun z ↦ ⟨((z : ℂ).re + 1, (z : ℂ).im), hmem z⟩
  have hf_cont : Continuous f := by
    refine Continuous.subtype_mk ?_ hmem
    exact ((Complex.continuous_re.comp continuous_subtypeVal).add continuous_const).prodMk
      (Complex.continuous_im.comp continuous_subtypeVal)
  have hf_inj : Injective f := fun z₁ z₂ h ↦ by
    have hval := congrArg Subtype.val h
    have hre : (z₁ : ℂ).re = (z₂ : ℂ).re :=
      add_right_cancel (congrArg Prod.fst hval)
    have him : (z₁ : ℂ).im = (z₂ : ℂ).im := congrArg Prod.snd hval
    exact Subtype.ext (Complex.ext hre him)
  exact not_linearlyOrderable_of_circle_embedding f (hf_cont.isClosedEmbedding hf_inj).isEmbedding

/-- The real projective plane `ℝP²` is not linearly orderable: the lines through
`(Re z, Im z, 1)` form an embedded circle. -/
theorem realProjectivePlane_not_linearlyOrderable :
    ¬∃ o : LinearOrder RealProjectivePlane,
      @OrderTopology RealProjectivePlane _ o.toPreorder := by
  let v : Circle → EuclideanSpace ℝ (Fin 3) := fun z ↦
    (EuclideanSpace.equiv (Fin 3) ℝ).symm ![((z : ℂ).re), ((z : ℂ).im), 1]
  have hv_ne : ∀ z : Circle, v z ≠ 0 := fun z h ↦ by
    have h2 := congrArg (fun x : EuclideanSpace ℝ (Fin 3) ↦ x 2) h
    norm_num [v] at h2
  have hv_cont : Continuous v := by
    refine (EuclideanSpace.equiv (Fin 3) ℝ).symm.continuous.comp ?_
    refine continuous_pi fun i ↦ ?_
    fin_cases i
    · exact Complex.continuous_re.comp continuous_subtypeVal
    · exact Complex.continuous_im.comp continuous_subtypeVal
    · exact continuous_const
  let f : Circle → RealProjectivePlane := fun z ↦ Projectivization.mk ℝ (v z) (hv_ne z)
  have hf_cont : Continuous f := Projectivization.continuous_mk hv_cont hv_ne
  have hf_inj : Injective f := fun z₁ z₂ h ↦ by
    obtain ⟨a, ha⟩ := (Projectivization.mk_eq_mk_iff' ℝ (v z₁) (v z₂) (hv_ne z₁) (hv_ne z₂)).1 h
    have h2 : a = 1 := by
      have := congrArg (fun x : EuclideanSpace ℝ (Fin 3) ↦ x 2) ha
      simpa [v] using this
    subst h2
    have h0 := congrArg (fun x : EuclideanSpace ℝ (Fin 3) ↦ x 0) ha
    have h1 := congrArg (fun x : EuclideanSpace ℝ (Fin 3) ↦ x 1) ha
    exact Subtype.ext (Complex.ext (by simpa [v] using h0.symm) (by simpa [v] using h1.symm))
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  exact not_linearlyOrderable_of_circle_embedding f (hf_cont.isClosedEmbedding hf_inj).isEmbedding

/-- Ważewski's universal dendrite is not linearly orderable: it is connected and has a branch point
whose complement has infinitely many connected components. -/
theorem wazewskiUniversalDendrite_not_linearlyOrderable :
    ¬∃ o : LinearOrder UniversalDendriteConstruction.Space,
      @OrderTopology UniversalDendriteConstruction.Space _ o.toPreorder := by
  let c : UniversalDendriteConstruction.Space :=
    UniversalDendriteConstruction.retained 0 ((UniversalDendriteConstruction.stage 0).port 0)
  have hinf : Infinite (ConnectedComponents ({c}ᶜ : Set UniversalDendriteConstruction.Space)) :=
    UniversalDendriteConstruction.infinite_components_at_port 0 0
  have hnot2 : ¬DendriteTheory.AtMostTwoPunctureComponents c := fun h2 ↦
    hinf.not_finite h2.finite
  exact not_linearlyOrderable_of_not_atMostTwoPunctureComponents hnot2

/-! ### 3. Conditional Suslin Cantor cone -/

/-- The Suslin Cantor cone is not Corson compact: every radial fibre embeds the non-Corson compact
Suslin interval. -/
theorem suslinCantorCone_not_corsonCompact (h : SuslinLine.ExistsBinarySouslinTree) :
    ¬CorsonCompactSpace (SuslinCantorCone.ConditionalSpace h) := fun _ ↦ by
  let c₀ : ℕ → Bool := fun _ ↦ false
  let f : SuslinProductCone.Interval h → SuslinCantorCone.ConditionalSpace h := fun s ↦
    SuslinCantorCone.collapse (ℕ → Bool) (SuslinProductCone.Interval h) (c₀, s)
  have hf_cont : Continuous f := SuslinCantorCone.continuous_radial c₀
  have hf_inj : Injective f := fun s₁ s₂ heq ↦ by
    have hht := congrArg SuslinCantorCone.height heq
    simpa [f] using hht
  exact compactSuslinInterval_not_corsonCompact h <|
    corsonCompactSpace_of_isEmbedding (hf_cont.isClosedEmbedding hf_inj).isEmbedding

/-- The Suslin Cantor cone is not linearly orderable: it is connected, yet removing its apex leaves
infinitely many (in fact continuum many) connected components. -/
theorem suslinCantorCone_not_linearlyOrderable (h : SuslinLine.ExistsBinarySouslinTree) :
    ¬∃ o : LinearOrder (SuslinCantorCone.ConditionalSpace h),
      @OrderTopology (SuslinCantorCone.ConditionalSpace h) _ o.toPreorder := by
  let C := ℕ → Bool
  let H := SuslinProductCone.Interval h
  let X := SuslinCantorCone.ConditionalSpace h
  have ht_ne : (⊤ : H) ≠ ⊥ := by
    intro heq
    have := SuslinCantorCone.default_lt_upper (SuslinLine.chosenLine h)
    exact this.ne (congrArg Subtype.val heq).symm
  let c₁ : C := fun _ ↦ false
  let c₂ : C := fun n ↦ decide (n = 0)
  let c₃ : C := fun n ↦ decide (n = 1)
  let p (c : C) : ({(∞ : X)}ᶜ : Set X) :=
    ⟨OnePoint.some ⟨(c, (⊤ : H)), ht_ne⟩, OnePoint.coe_ne_infty _⟩
  let e : ({(∞ : X)}ᶜ : Set X) → ↥(SuslinCantorCone.bottomFiber C H)ᶜ := fun z ↦
    match z with
    | ⟨OnePoint.infty, hz⟩ => False.elim (hz rfl)
    | ⟨OnePoint.some y, _⟩ => y
  have he_eq : ((↑) : ↥(SuslinCantorCone.bottomFiber C H)ᶜ → X) ∘ e = Subtype.val := by
    funext z
    rcases z with ⟨_ | y, hz⟩
    · exact False.elim (hz rfl)
    · rfl
  have he_cont : Continuous e := by
    rw [(OnePoint.isOpenEmbedding_coe
      (X := ↥(SuslinCantorCone.bottomFiber C H)ᶜ)).isInducing.continuous_iff, he_eq]
    exact continuous_subtypeVal
  let q : ({(∞ : X)}ᶜ : Set X) → C := fun z ↦ (e z).val.1
  have hq_cont : Continuous q := (continuous_fst.comp continuous_subtypeVal).comp he_cont
  have hnot2 : ¬DendriteTheory.AtMostTwoPunctureComponents (∞ : X) := by
    intro h2
    have hsep : ∀ {x y : ({(∞ : X)}ᶜ : Set X)},
        ConnectedComponents.mk x = ConnectedComponents.mk y → q x = q y := fun {x y} hxy ↦ by
      have hconn : x ∈ connectedComponent y := ConnectedComponents.coe_eq_coe'.1 hxy
      have him : IsPreconnected (q '' connectedComponent y) :=
        isPreconnected_connectedComponent.image q hq_cont.continuousOn
      exact TotallyDisconnectedSpace.isTotallyDisconnected_univ (q '' connectedComponent y)
        (subset_univ _) him ⟨x, hconn, rfl⟩ ⟨y, mem_connectedComponent, rfl⟩
    rcases h2 (ConnectedComponents.mk (p c₁)) (ConnectedComponents.mk (p c₂))
        (ConnectedComponents.mk (p c₃)) with h12 | h13 | h23
    · have := congrFun (hsep h12) 0
      simp [q, e, p, c₁, c₂] at this
    · have := congrFun (hsep h13) 1
      simp [q, e, p, c₁, c₃] at this
    · have := congrFun (hsep h23) 0
      simp [q, e, p, c₂, c₃] at this
  exact not_linearlyOrderable_of_not_atMostTwoPunctureComponents hnot2

/-! ### 4. Conditional Filippov blown-up disk under CH -/

/-- Lifting a circle fibre at a Luzin point `p ∈ L` is continuous. -/
private theorem continuous_liftOn {L : Set ℂ} (hL : L ⊆ Metric.ball (0 : ℂ) 1) (p : L) :
    Continuous (FilippovDiskConstructions.liftOn hL p) := by
  classical
  refine Continuous.subtype_mk (continuous_const.prodMk (continuous_pi fun p' ↦ ?_)) _
  by_cases h : p' = p
  · subst h
    simp only [↓reduceDIte]
    exact continuous_id
  · have heq : (fun u : FilippovDiskConstructions.S1 ↦
        if h' : p' = p then u
        else FilippovDiskConstructions.unitDir p'.val p.val
          (fun heq ↦ h' (Subtype.ext heq.symm))) =
        fun _ ↦ FilippovDiskConstructions.unitDir p'.val p.val
          (fun heq ↦ h (Subtype.ext heq.symm)) := by
      funext u
      exact dite_eq_right h
    simpa [FilippovDiskConstructions.liftOn, heq] using continuous_const

/-- For any subset `P ⊆ ℂ`, nonempty open `A ⊆ S¹`, and `r > 0`, the set of points `q ∈ P` whose
open sector `planeSector q A r` misses `P` is nowhere dense in `ℂ`. -/
private theorem isNowhereDense_badSector (P : Set ℂ) {A : Set FilippovDiskConstructions.S1}
    (hAo : IsOpen A) (hAne : A.Nonempty) {r : ℝ} (hr : 0 < r) :
    IsNowhereDense { q ∈ P | Disjoint (FilippovDiskConstructions.planeSector q A r) P } := by
  let Bad : Set ℂ := { q ∈ P | Disjoint (FilippovDiskConstructions.planeSector q A r) P }
  rw [IsNowhereDense]
  ext c
  simp only [mem_empty_iff_false, iff_false]
  intro hc
  obtain ⟨δ, hδ, hδsub⟩ := Metric.isOpen_iff.mp isOpen_interior c hc
  have hball_cl : Metric.ball c δ ⊆ closure Bad := hδsub.trans interior_subset
  obtain ⟨q, hqBad, hqB⟩ :=
    (mem_closure_iff_nhds_basis Metric.nhds_basis_ball).mp
      (hball_cl (Metric.mem_ball_self hδ)) δ hδ
  obtain ⟨w, hwS, hwB⟩ := FilippovDiskConstructions.planeSector_inter_ball_nonempty hAne hr hqB
  have hWo : IsOpen (FilippovDiskConstructions.planeSector q A r ∩ Metric.ball c δ) :=
    (FilippovDiskConstructions.isOpen_planeSector q hAo r).inter Metric.isOpen_ball
  obtain ⟨e, heW, heBad⟩ :=
    (mem_closure_iff_nhds.mp (hball_cl hwB)) _ (hWo.mem_nhds ⟨hwS, hwB⟩)
  exact disjoint_left.mp hqBad.2 heW.1 heBad.1

/-- Filippov's blown-up disk is hereditarily separable under CH: for every subset `S`, the points
of `L` that are isolated from `π(S)` in some rational sector form a countable set by the Luzin
property, and combining a countable dense subset of `π(S)` with countable dense subsets on those
countably many fibres gives a countable dense subset of `S`. -/
theorem filippovDisk_hereditarilySeparable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    HereditarilySeparableSpace (FilippovDisk hCH) := by
  classical
  refine ⟨fun S ↦ ?_⟩
  set L := FilippovDiskConstructions.luzinSet hCH
  have hLball : L ⊆ Metric.ball (0 : ℂ) 1 := FilippovDiskConstructions.luzinSet_subset_ball hCH
  let P : Set ℂ := (fun z : FilippovDisk hCH ↦ z.val.1.val) '' S
  obtain ⟨ℬ_S1, hℬS1_cnt, -, hℬS1⟩ := exists_countable_basis FilippovDiskConstructions.S1
  let 𝒜 : Set (Set FilippovDiskConstructions.S1) := { A ∈ ℬ_S1 | A.Nonempty }
  have h𝒜_cnt : 𝒜.Countable := hℬS1_cnt.mono fun _ h ↦ h.1
  have : Countable 𝒜 := h𝒜_cnt.to_subtype
  let rad : ℕ → ℝ := fun k ↦ 1 / ((k : ℝ) + 1)
  have hrad_pos : ∀ k, 0 < rad k := fun k ↦ by dsimp only [rad]; positivity
  let Bad : 𝒜 → ℕ → Set ℂ := fun A k ↦
    { q ∈ P | Disjoint (FilippovDiskConstructions.planeSector q A.val (rad k)) P }
  have hBad_cnt : ∀ (A : 𝒜) (k : ℕ), (L ∩ Bad A k).Countable := fun A k ↦
    FilippovDiskConstructions.luzinSet_countable_inter_isNowhereDense hCH
      (isNowhereDense_badSector P (hℬS1.isOpen A.property.1) A.property.2 (hrad_pos k))
  let B_bad : Set ℂ := ⋃ (A : 𝒜) (k : ℕ), L ∩ Bad A k
  have hB_bad_cnt : B_bad.Countable :=
    countable_iUnion fun A ↦ countable_iUnion fun k ↦ hBad_cnt A k
  have hB_bad_subL : B_bad ⊆ L := by
    intro q hq
    obtain ⟨A, hq⟩ := mem_iUnion.1 hq
    obtain ⟨k, hq⟩ := mem_iUnion.1 hq
    exact hq.1
  -- Countable dense subset `E` of `P ⊆ ℂ`, lifted to `D₀ ⊆ S`.
  obtain ⟨E₀, hE₀_cnt, hE₀_dense⟩ := exists_countable_dense P
  let E : Set ℂ := Subtype.val '' E₀
  have hE_sub : E ⊆ P := by rintro _ ⟨q, _, rfl⟩; exact q.property
  have hE_cnt : E.Countable := hE₀_cnt.image _
  have hP_cl_E : P ⊆ closure E := by
    rintro q hqP
    rw [mem_closure_iff]
    intro U hUo hqU
    obtain ⟨w, hwU, hwE₀⟩ := hE₀_dense.inter_open_nonempty (Subtype.val ⁻¹' U)
      (hUo.preimage continuous_subtypeVal) ⟨⟨q, hqP⟩, hqU⟩
    exact ⟨w.val, hwU, ⟨w, hwE₀, rfl⟩⟩
  have hE_lift : ∀ q : E, ∃ z ∈ S, z.val.1.val = q.val := fun q ↦ hE_sub q.property
  choose lift hlift_S hlift_proj using hE_lift
  let D₀ : Set (FilippovDisk hCH) := range lift
  have hD₀_sub : D₀ ⊆ S := by rintro _ ⟨q, rfl⟩; exact hlift_S q
  have hD₀_cnt : D₀.Countable := by
    have : Countable E := hE_cnt.to_subtype
    exact countable_range lift
  -- Countable dense subsets on the countably many fibres over `B_bad`.
  have hfib_dense : ∀ q : B_bad, ∃ C : Set FilippovDiskConstructions.S1,
      C.Countable ∧
      (∀ u ∈ C, FilippovDiskConstructions.liftOn hLball ⟨q.val, hB_bad_subL q.property⟩ u ∈ S) ∧
      ∀ u : FilippovDiskConstructions.S1,
        FilippovDiskConstructions.liftOn hLball ⟨q.val, hB_bad_subL q.property⟩ u ∈ S →
        u ∈ closure C := by
    intro q
    let p : L := ⟨q.val, hB_bad_subL q.property⟩
    let Uq : Set FilippovDiskConstructions.S1 :=
      { u | FilippovDiskConstructions.liftOn hLball p u ∈ S }
    obtain ⟨C₀, hC₀_cnt, hC₀_dense⟩ := exists_countable_dense Uq
    refine ⟨Subtype.val '' C₀, hC₀_cnt.image _, ?_, ?_⟩
    · rintro _ ⟨u, _, rfl⟩
      exact u.property
    · intro u huUq
      rw [mem_closure_iff]
      intro V hVo huV
      obtain ⟨w, hwV, hwC₀⟩ := hC₀_dense.inter_open_nonempty (Subtype.val ⁻¹' V)
        (hVo.preimage continuous_subtypeVal) ⟨⟨u, huUq⟩, huV⟩
      exact ⟨w.val, hwV, ⟨w, hwC₀, rfl⟩⟩
  choose C_fib hC_fib_cnt hC_fib_S hC_fib_cl using hfib_dense
  let D₁ : Set (FilippovDisk hCH) :=
    ⋃ q : B_bad,
      FilippovDiskConstructions.liftOn hLball ⟨q.val, hB_bad_subL q.property⟩ '' C_fib q
  have hD₁_sub : D₁ ⊆ S := by
    rintro _ h
    obtain ⟨q, u, huC, rfl⟩ := mem_iUnion.1 h
    exact hC_fib_S q u huC
  have hD₁_cnt : D₁.Countable := by
    have : Countable B_bad := hB_bad_cnt.to_subtype
    exact countable_iUnion fun q ↦ (hC_fib_cnt q).image _
  let D : Set (FilippovDisk hCH) := D₀ ∪ D₁
  have hD_sub : D ⊆ S := union_subset hD₀_sub hD₁_sub
  have hD_cnt : D.Countable := hD₀_cnt.union hD₁_cnt
  -- Show `S ⊆ closure D` in `FilippovDisk hCH`.
  have hS_cl : S ⊆ closure D := by
    intro z hzS
    rw [mem_closure_iff]
    intro W hWo hzW
    have hbasic := FilippovDiskConstructions.exists_basic_nbhd_subset hWo hzW
    by_cases hzL : z.val.1.val ∈ L
    · let p : L := ⟨z.val.1.val, hzL⟩
      by_cases hbad : z.val.1.val ∈ B_bad
      · let qb : B_bad := ⟨z.val.1.val, hbad⟩
        have hzeq : z = FilippovDiskConstructions.liftOn hLball p (z.val.2 p) :=
          FilippovDiskConstructions.eq_liftOn hLball rfl
        have huS : FilippovDiskConstructions.liftOn hLball p (z.val.2 p) ∈ S := hzeq ▸ hzS
        have hucl : z.val.2 p ∈ closure (C_fib qb) := hC_fib_cl qb (z.val.2 p) huS
        have hcont := continuous_liftOn hLball p
        have hzcl : z ∈ closure (FilippovDiskConstructions.liftOn hLball p '' C_fib qb) := by
          rw [hzeq]
          exact image_closure_subset_closure_image hcont (mem_image_of_mem _ hucl)
        obtain ⟨d, hdW, hdC⟩ := mem_closure_iff.1 hzcl W hWo hzW
        exact ⟨d, hdW, Or.inr (mem_iUnion.2 ⟨qb, hdC⟩)⟩
      · obtain ⟨A₀, r₀, hA₀o, hzA₀, hr₀, hsec_sub⟩ := hbasic.2 p rfl
        obtain ⟨A, hAB, hzA, hAsub⟩ := hℬS1.isOpen_iff.1 hA₀o (z.val.2 p) hzA₀
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt hr₀
        let A' : 𝒜 := ⟨A, hAB, ⟨z.val.2 p, hzA⟩⟩
        have hnotbad : p.val ∉ Bad A' k := fun hmem ↦
          hbad (mem_iUnion.2 ⟨A', mem_iUnion.2 ⟨k, ⟨hzL, hmem⟩⟩⟩)
        have hpP : p.val ∈ P := ⟨z, hzS, rfl⟩
        have hnotdisj : ¬Disjoint (FilippovDiskConstructions.planeSector p.val A (rad k)) P :=
          fun hd ↦ hnotbad ⟨hpP, hd⟩
        rw [Set.not_disjoint_iff] at hnotdisj
        obtain ⟨w, hwsec, hwP⟩ := hnotdisj
        have hseco : IsOpen (FilippovDiskConstructions.planeSector p.val A (rad k)) :=
          FilippovDiskConstructions.isOpen_planeSector p.val (hℬS1.isOpen hAB) (rad k)
        obtain ⟨q, hqsec, hqE⟩ := mem_closure_iff.1 (hP_cl_E hwP) _ hseco hwsec
        let qe : E := ⟨q, hqE⟩
        have hlift_sec : lift qe ∈ FilippovDiskConstructions.sectorNbhd p A (rad k) :=
          FilippovDiskConstructions.mem_sectorNbhd_of_mem_planeSector (by rwa [hlift_proj qe])
        have hlift_W : lift qe ∈ W := hsec_sub
          ⟨Metric.ball_subset_ball hk.le hlift_sec.1, hAsub hlift_sec.2⟩
        exact ⟨lift qe, hlift_W, Or.inl (mem_range_self qe)⟩
    · obtain ⟨r, hr, hrsub⟩ := hbasic.1 hzL
      have hzP : z.val.1.val ∈ P := ⟨z, hzS, rfl⟩
      obtain ⟨q, hqB, hqE⟩ := mem_closure_iff.1 (hP_cl_E hzP) (Metric.ball z.val.1.val r)
        Metric.isOpen_ball (Metric.mem_ball_self hr)
      let qe : E := ⟨q, hqE⟩
      have hlift_W : lift qe ∈ W := hrsub (by
        change (lift qe).val.1.val ∈ Metric.ball z.val.1.val r
        rwa [hlift_proj qe])
      exact ⟨lift qe, hlift_W, Or.inl (mem_range_self qe)⟩
  -- Pull `D` back to a countable dense subset of `S`.
  let D' : Set S := Subtype.val ⁻¹' D
  refine ⟨⟨D', hD_cnt.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.1 hUo
  obtain ⟨d, hdW, hdD⟩ := mem_closure_iff.1 (hS_cl x.property) W hWo hxU
  exact ⟨⟨d, hD_sub hdD⟩, hdW, hdD⟩

/-- Filippov's blown-up disk is separable under CH. -/
theorem filippovDisk_separable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    SeparableSpace (FilippovDisk hCH) := by
  have hHS := filippovDisk_hereditarilySeparable hCH
  have : SeparableSpace (Set.univ : Set (FilippovDisk hCH)) := hHS.out Set.univ
  exact (Homeomorph.Set.univ (FilippovDisk hCH)).surjective.denseRange.separableSpace
    (Homeomorph.Set.univ (FilippovDisk hCH)).continuous

/-- Filippov's blown-up disk is not linearly orderable under CH: each blown-up fibre over a Luzin
point embeds `Circle`. -/
theorem filippovDisk_not_linearlyOrderable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬∃ o : LinearOrder (FilippovDisk hCH),
      @OrderTopology (FilippovDisk hCH) _ o.toPreorder := by
  set L := FilippovDiskConstructions.luzinSet hCH
  have hLne : L.Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty] at hemp
    have hcnt : L.Countable := hemp ▸ countable_empty
    exact FilippovDiskConstructions.luzinSet_not_countable hCH hcnt
  obtain ⟨p₀, hp₀L⟩ := hLne
  let p : L := ⟨p₀, hp₀L⟩
  have hLball : L ⊆ Metric.ball (0 : ℂ) 1 := FilippovDiskConstructions.luzinSet_subset_ball hCH
  let circleToS1 : Circle → FilippovDiskConstructions.S1 := fun z ↦
    ⟨(z : ℂ), mem_sphere_zero_iff_norm.2 (Circle.norm_coe z)⟩
  have hcs_cont : Continuous circleToS1 := continuous_subtypeVal.subtype_mk _
  let f : Circle → FilippovDisk hCH := fun z ↦
    FilippovDiskConstructions.liftOn hLball p (circleToS1 z)
  have hf_cont : Continuous f := (continuous_liftOn hLball p).comp hcs_cont
  have hf_inj : Injective f := fun z₁ z₂ heq ↦ by
    have h2 : (f z₁).val.2 p = (f z₂).val.2 p :=
      congrArg (fun w : FilippovDisk hCH ↦ w.val.2 p) heq
    have h3 : circleToS1 z₁ = circleToS1 z₂ := by
      simpa [f, FilippovDiskConstructions.liftOn] using h2
    exact Subtype.ext (congrArg Subtype.val h3)
  have : T2Space (FilippovDisk hCH) := FilippovDisk.t2Space hCH
  exact not_linearlyOrderable_of_circle_embedding f (hf_cont.isClosedEmbedding hf_inj).isEmbedding

/-- Filippov's blown-up disk is not Corson compact under CH (it is separable and non-metrizable). -/
theorem filippovDisk_not_corsonCompact (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬CorsonCompactSpace (FilippovDisk hCH) := fun _ ↦ by
  have : SeparableSpace (FilippovDisk hCH) := filippovDisk_separable hCH
  exact FilippovDisk.not_metrizableSpace hCH corsonCompact_separable_metrizable

/-! ### 5. Orderability of compact subspaces of linearly ordered spaces -/

/-- Type synonym carrying the order topology of a linear order. -/
private structure OrdCopy (α : Type u) where
  /-- The underlying value. -/
  val : α

private instance {α : Type u} [LinearOrder α] : LinearOrder (OrdCopy α) :=
  LinearOrder.lift' OrdCopy.val fun a b h ↦ by cases a; cases b; congr

private instance {α : Type u} [LinearOrder α] : TopologicalSpace (OrdCopy α) :=
  Preorder.topology (OrdCopy α)

private instance {α : Type u} [LinearOrder α] : OrderTopology (OrdCopy α) := ⟨rfl⟩

/-- Every compact subspace of a linearly ordered topological space carries the order topology of
its inherited linear order. -/
theorem compact_subspace_linearlyOrderable {X : Type u} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] {K : Set X} (hK : IsCompact K) :
    ∃ o : LinearOrder K, @OrderTopology K _ o.toPreorder := by
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  let f : K ≃ OrdCopy K := ⟨OrdCopy.mk, OrdCopy.val, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have hf_cont : Continuous f := by
    rw [continuous_generateFrom_iff]
    rintro _ ⟨a, rfl | rfl⟩
    · exact isOpen_Ioi.preimage continuous_subtypeVal
    · exact isOpen_Iio.preimage continuous_subtypeVal
  let e : K ≃ₜ OrdCopy K := hf_cont.homeoOfEquivCompactToT2 (f := f)
  exact (Homeomorph.linearlyOrderable_iff e).2 ⟨inferInstance, inferInstance⟩

/-- Any compact space admitting a continuous injection into a linearly ordered topological space is
linearly orderable. -/
theorem linearlyOrderable_of_compact_continuous_injective {Y : Type v} {X : Type u}
    [TopologicalSpace Y] [CompactSpace Y] [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] {f : Y → X} (hf_cont : Continuous f) (hf_inj : Injective f) :
    ∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder := by
  let e : Y ≃ₜ range f :=
    (hf_cont.subtype_mk mem_range_self).homeoOfEquivCompactToT2 (f := Equiv.ofInjective f hf_inj)
  exact (Homeomorph.linearlyOrderable_iff e).2
    (compact_subspace_linearlyOrderable (isCompact_range hf_cont))

/-- The closure of the fourteen-set example is linearly orderable (it is a compact subspace of
`ℝ`). -/
theorem closureFourteenSetExample_linearlyOrderable :
    ∃ o : LinearOrder ClosureComplementSubsets.ClosureSpace,
      @OrderTopology ClosureComplementSubsets.ClosureSpace _ o.toPreorder :=
  compact_subspace_linearlyOrderable
    (isCompact_iff_compactSpace.2 ClosureComplementSubsets.compact_closure)

/-- The closed interval with two isolated points is linearly orderable (it embeds continuously into
`ℝ`). -/
theorem closedIntervalTwoPoints_linearlyOrderable :
    ∃ o : LinearOrder IntervalTwoPoints.Space,
      @OrderTopology IntervalTwoPoints.Space _ o.toPreorder :=
  linearlyOrderable_of_compact_continuous_injective
    IntervalTwoPoints.continuous_firstMap IntervalTwoPoints.firstMap_injective

/-- The disjoint sum of two closed intervals is linearly orderable. -/
theorem twoClosedIntervals_linearlyOrderable :
    ∃ o : LinearOrder (unitInterval ⊕ unitInterval),
      @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := by
  let f : unitInterval ⊕ unitInterval → ℝ :=
    Sum.elim (fun x ↦ (x : ℝ)) (fun x ↦ (x : ℝ) + 2)
  have hf_cont : Continuous f :=
    continuous_sum_dom.2 ⟨continuous_subtypeVal, continuous_subtypeVal.add_const 2⟩
  have hf_inj : Injective f := by
    rintro (x | x) (y | y) h
    · exact congrArg Sum.inl (Subtype.ext h)
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.2, y.property.1]
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.1, y.property.2]
    · exact congrArg Sum.inr (Subtype.ext (by
        dsimp only [f, Sum.elim_inr] at h; linarith))
  exact linearlyOrderable_of_compact_continuous_injective hf_cont hf_inj

/-- The disjoint sum of three closed intervals is linearly orderable. -/
theorem threeClosedIntervals_linearlyOrderable :
    ∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval),
      @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder := by
  let f : (unitInterval ⊕ unitInterval) ⊕ unitInterval → ℝ :=
    Sum.elim (Sum.elim (fun x ↦ (x : ℝ)) (fun x ↦ (x : ℝ) + 2)) (fun x ↦ (x : ℝ) + 4)
  have hf_cont : Continuous f :=
    continuous_sum_dom.2
      ⟨continuous_sum_dom.2 ⟨continuous_subtypeVal, continuous_subtypeVal.add_const 2⟩,
        continuous_subtypeVal.add_const 4⟩
  have hf_inj : Injective f := by
    rintro ((x | x) | x) ((y | y) | y) h
    · exact congrArg (Sum.inl ∘ Sum.inl) (Subtype.ext h)
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.2, y.property.1]
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.2, y.property.1]
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.1, y.property.2]
    · exact congrArg (Sum.inl ∘ Sum.inr) (Subtype.ext (by
        dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h; linarith))
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.2, y.property.1]
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.1, y.property.2]
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.1, y.property.2]
    · exact congrArg Sum.inr (Subtype.ext (by
        dsimp only [f, Sum.elim_inr] at h; linarith))
  exact linearlyOrderable_of_compact_continuous_injective hf_cont hf_inj

end TopologyByExample.CompactHausdorff
