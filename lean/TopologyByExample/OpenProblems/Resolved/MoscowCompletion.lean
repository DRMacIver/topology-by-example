/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.OpenProblems.Resolved.LeastUniverse
import TopologyByExample.OpenProblems.Resolved.MeasurableIndependence
import TopologyByExample.Theorems.Consolidated.GeneralLayer014
import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.LeafBundle024
import TopologyByExample.OpenProblems.Resolved.IsometryGroup

/-!
# Moscow groups are completion friendly if there are no measurable cardinals

Let `G` be a Moscow Hausdorff topological group with Raĭkov completion `R`, and let `Y` be the
`G_δ`-closure of `G` in `R`. If no set carries a nonprincipal countably complete ultrafilter, then
`Y` is the Dieudonné completion of `G`. For groups of Ulam non-measurable cellularity this is a
theorem of A. Arhangel'skii and M. Tkachenko, *Topological Groups and Related Structures*,
Section 6.5; the question there, Open Problem 6.5.1, is whether the restriction can be removed.
It is consistent with ZFC that there is no Grothendieck universe, and then there are no measurable
cardinals.

`Y` is a subgroup that is again a Moscow space, which makes every continuous real function on `G`
extend to `Y`; so maps into realcompact spaces extend too. The complement of `Y` in `R` is a union
of zero-sets, so `Y` is realcompact. Without measurable cardinals Dieudonné complete spaces are
realcompact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.MoscowCompletion

open Forcing LeastUniverse MeasurableIndependence

variable {G R : Type} [Group G] [Group R] [TopologicalSpace G] [TopologicalSpace R]

/-- The `G_δ`-closure of the image of a homomorphism. -/
@[expose] def Cl (e : G →* R) : Set R :=
  {x : R | ∀ S : Set R, IsGδ S → x ∈ S → (S ∩ range e).Nonempty}

variable {e : G →* R}

omit [TopologicalSpace G] in
theorem mem_Cl (g : G) : e g ∈ Cl e := fun _ _ hS ↦ ⟨e g, hS, g, rfl⟩

/-- A `G_δ`-set around a point of a product contains a product of `G_δ`-sets. -/
theorem exists_isGδ_prod {A B : Type*} [TopologicalSpace A] [TopologicalSpace B] {S : Set (A × B)}
    (hS : IsGδ S) {a : A} {b : B} (h : (a, b) ∈ S) :
    ∃ S₁ S₂, IsGδ S₁ ∧ IsGδ S₂ ∧ a ∈ S₁ ∧ b ∈ S₂ ∧ ∀ x ∈ S₁, ∀ y ∈ S₂, (x, y) ∈ S := by
  obtain ⟨O, hO, rfl⟩ := hS.eq_iInter_nat
  have h1 (n) : ∃ U V, IsOpen U ∧ IsOpen V ∧ a ∈ U ∧ b ∈ V ∧ U ×ˢ V ⊆ O n :=
    isOpen_prod_iff.1 (hO n) a b (mem_iInter.1 h n)
  choose U V hU hV haU hbV hUV using h1
  exact ⟨⋂ n, U n, ⋂ n, V n, .iInter_of_isOpen hU, .iInter_of_isOpen hV, mem_iInter.2 haU,
    mem_iInter.2 hbV, fun x hx y hy ↦ mem_iInter.2 fun n ↦
      hUV n ⟨mem_iInter.1 hx n, mem_iInter.1 hy n⟩⟩

omit [TopologicalSpace G] in
theorem inv_mul_mem [IsTopologicalGroup R] {x y : R} (hx : x ∈ Cl e) (hy : y ∈ Cl e) :
    x⁻¹ * y ∈ Cl e := by
  intro S hS hxy
  have hc : Continuous fun p : R × R ↦ p.1⁻¹ * p.2 := by fun_prop
  obtain ⟨S₁, S₂, h1, h2, hxS, hyS, hsub⟩ := exists_isGδ_prod (hS.preimage hc) hxy
  obtain ⟨_, ha, a, rfl⟩ := hx S₁ h1 hxS
  obtain ⟨_, hb, b, rfl⟩ := hy S₂ h2 hyS
  exact ⟨e (a⁻¹ * b), by rw [map_mul, map_inv]; exact hsub _ ha _ hb, _, rfl⟩

omit [Group R] in
theorem closure_inter {D U : Set R} (hd : Dense D) (hU : IsOpen U) :
    closure (U ∩ D) = closure U :=
  (closure_mono inter_subset_left).antisymm
    (closure_minimal (hd.open_subset_closure_inter hU) isClosed_closure)

/-- The `G_δ`-closure of a Moscow group is a Moscow space. -/
theorem exists_isGδ [IsTopologicalGroup R] (hM : IsMoscowSpace G) (he : IsEmbedding e)
    (hd : Dense (range e)) {U : Set R} (hU : IsOpen U) {y : R} (hy : y ∈ Cl e)
    (hyU : y ∈ closure U) : ∃ H, IsGδ H ∧ y ∈ H ∧ H ∩ Cl e ⊆ closure U := by
  let L : R ≃ₜ R := Homeomorph.mulLeft y
  have hV : IsOpen (L ⁻¹' U) := hU.preimage L.continuous
  have h1 : (1 : R) ∈ closure (L ⁻¹' U) := by
    rw [← L.preimage_closure]
    change y * 1 ∈ closure U
    rwa [mul_one]
  have h2 : closure (L ⁻¹' U) = closure (L ⁻¹' U ∩ range e) :=
    (closure_inter hd hV).symm
  have h3 : (1 : G) ∈ closure (e ⁻¹' (L ⁻¹' U)) := by
    rw [he.closure_eq_preimage_closure_image, mem_preimage, map_one, image_preimage_eq_inter_range,
      ← h2]
    exact h1
  obtain ⟨H, hH, h1H, hHs⟩ := hM _ (hV.preimage he.continuous) 1 h3
  obtain ⟨O, hO, rfl⟩ := hH.eq_iInter_nat
  choose O' hO' hOO using fun n ↦ he.isInducing.isOpen_iff.1 (hO n)
  refine ⟨⋂ n, L.symm ⁻¹' O' n, .iInter_of_isOpen fun n ↦ (hO' n).preimage L.symm.continuous,
    mem_iInter.2 fun n ↦ ?_, ?_⟩
  · have h4 : (1 : G) ∈ e ⁻¹' O' n := (hOO n).symm ▸ mem_iInter.1 h1H n
    have h5 : L.symm y = e 1 := by
      change y⁻¹ * y = e 1
      rw [inv_mul_cancel, map_one]
    rw [mem_preimage, h5]
    exact h4
  · rintro w ⟨hw, hwY⟩
    have hz : L.symm w ∈ Cl e := inv_mul_mem hy hwY
    have hz' : L.symm w ∈ closure (L ⁻¹' U) := by
      refine mem_closure_iff.2 fun T hT hzT ↦ ?_
      obtain ⟨_, ⟨h6, h7⟩, g, rfl⟩ := hz (T ∩ ⋂ n, O' n)
        (hT.isGδ.inter (.iInter_of_isOpen hO')) ⟨hzT, mem_iInter.2 fun n ↦ mem_iInter.1 hw n⟩
      have h8 : g ∈ closure (e ⁻¹' (L ⁻¹' U)) :=
        hHs (mem_iInter.2 fun n ↦ (hOO n) ▸ (mem_iInter.1 h7 n : g ∈ e ⁻¹' O' n))
      have h9 : e g ∈ closure (L ⁻¹' U) := by
        rw [he.closure_eq_preimage_closure_image, mem_preimage] at h8
        exact closure_mono (image_preimage_subset _ _) h8
      exact mem_closure_iff.1 h9 T hT h6
    rw [← L.preimage_closure] at hz'
    have h10 : L (L.symm w) ∈ closure U := hz'
    rwa [L.apply_symm_apply] at h10

/-- The inclusion of the group in its `G_δ`-closure. -/
@[expose] def inc (e : G →* R) (g : G) : Cl e := ⟨e g, mem_Cl g⟩

theorem isEmbedding_inc (he : IsEmbedding e) : IsEmbedding (inc e) :=
  he.codRestrict _ mem_Cl

omit [TopologicalSpace G] in
theorem dense_inc (hd : Dense (range e)) : DenseRange (inc e) := by
  refine dense_iff_inter_open.2 fun O hO ⟨y, hy⟩ ↦ ?_
  obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hO
  obtain ⟨_, h1, g, rfl⟩ := hd.inter_open_nonempty O' hO' ⟨y.val, hy⟩
  exact ⟨inc e g, h1, g, rfl⟩

/-- Continuous real functions on a Moscow group extend to its `G_δ`-closure. -/
theorem exists_real_extension [IsTopologicalGroup R] (hM : IsMoscowSpace G) (he : IsEmbedding e)
    (hd : Dense (range e)) {f : G → ℝ} (hf : Continuous f) :
    ∃ F : Cl e → ℝ, Continuous F ∧ ∀ g, F (inc e g) = f g := by
  have hdi : IsDenseInducing (inc e) := ⟨(isEmbedding_inc he).isInducing, dense_inc hd⟩
  have hfreq {y : Cl e} {P : G → Prop} (h : ∃ᶠ g in comap (inc e) (𝓝 y), P g) :
      y.val ∈ closure (e '' {g | P g}) := by
    refine mem_closure_iff_nhds.2 fun T hT ↦ ?_
    have h1 : inc e ⁻¹' (Subtype.val ⁻¹' T) ∈ comap (inc e) (𝓝 y) :=
      preimage_mem_comap (continuous_subtypeVal.continuousAt hT)
    obtain ⟨g, hg, hgT⟩ := (h.and_eventually h1).exists
    exact ⟨e g, hgT, g, hg, rfl⟩
  have key (y : Cl e) {U V : Set G} (hU : IsOpen U) (hV : IsOpen V)
      (h1 : y.val ∈ closure (e '' U)) (h2 : y.val ∈ closure (e '' V)) :
      (closure U ∩ closure V).Nonempty := by
    obtain ⟨U', hU', rfl⟩ := he.isInducing.isOpen_iff.1 hU
    obtain ⟨V', hV', rfl⟩ := he.isInducing.isOpen_iff.1 hV
    obtain ⟨H, hH, hyH, hs⟩ := exists_isGδ hM he hd hU' y.property
      (closure_mono (image_preimage_subset _ _) h1)
    obtain ⟨H', hH', hyH', hs'⟩ := exists_isGδ hM he hd hV' y.property
      (closure_mono (image_preimage_subset _ _) h2)
    obtain ⟨_, ⟨h3, h4⟩, g, rfl⟩ := y.property _ (hH.inter hH') ⟨hyH, hyH'⟩
    have h5 {W : Set R} (hW : IsOpen W) (h : e g ∈ closure W) : g ∈ closure (e ⁻¹' W) := by
      rw [he.closure_eq_preimage_closure_image, mem_preimage, image_preimage_eq_inter_range,
        closure_inter hd hW]
      exact h
    exact ⟨g, h5 hU' (hs ⟨h3, mem_Cl g⟩), h5 hV' (hs' ⟨h4, mem_Cl g⟩)⟩
  have hsep (y : Cl e) {a b : ℝ} (hab : a < b) (h1 : ∃ᶠ g in comap (inc e) (𝓝 y), f g < a)
      (h2 : ∃ᶠ g in comap (inc e) (𝓝 y), b < f g) : False := by
    obtain ⟨g, hg, hg'⟩ := key y (isOpen_lt hf continuous_const) (isOpen_lt continuous_const hf)
      (hfreq h1) (hfreq h2)
    have h3 : f g ≤ a := closure_lt_subset_le hf continuous_const hg
    have h4 : b ≤ f g := closure_lt_subset_le continuous_const hf hg'
    exact absurd (h4.trans h3) hab.not_ge
  have hlim (y : Cl e) : ∃ c, Tendsto f (comap (inc e) (𝓝 y)) (𝓝 c) := by
    have hne : (comap (inc e) (𝓝 y)).NeBot := hdi.comap_nhds_neBot y
    obtain ⟨N, hN⟩ : ∃ N : ℕ, y.val ∈ closure (e '' {g | |f g| ≤ N}) := by
      by_contra! h
      obtain ⟨_, h1, g, rfl⟩ := y.property (⋂ N : ℕ, (closure (e '' {g | |f g| ≤ N}))ᶜ)
        (.iInter_of_isOpen fun N ↦ isClosed_closure.isOpen_compl) (mem_iInter.2 h)
      obtain ⟨N, hN⟩ := exists_nat_ge |f g|
      exact mem_iInter.1 h1 N (subset_closure ⟨g, hN, rfl⟩)
    have hN' : ∃ᶠ g in comap (inc e) (𝓝 y), |f g| ≤ N := by
      refine frequently_iff.2 fun {T} hT ↦ ?_
      obtain ⟨T', hT', hs⟩ := mem_comap.1 hT
      obtain ⟨T'', hT'', hs'⟩ := mem_nhds_subtype _ _ _ |>.1 hT'
      obtain ⟨_, h1, g, hg, rfl⟩ := mem_closure_iff_nhds.1 hN _ hT''
      exact ⟨g, hs (hs' h1), hg⟩
    have h1 : ∀ᶠ g in comap (inc e) (𝓝 y), f g ≤ N + 2 := by
      by_contra h
      refine hsep y (a := N + 1) (b := N + 2) (by linarith) (hN'.mono fun g hg ↦ ?_)
        ((not_eventually.1 h).mono fun g hg ↦ not_le.1 hg)
      linarith [(abs_le.1 hg).2]
    have h2 : ∀ᶠ g in comap (inc e) (𝓝 y), -((N : ℝ) + 2) ≤ f g := by
      by_contra h
      refine hsep y (a := -((N : ℝ) + 2)) (b := -((N : ℝ) + 1)) (by linarith)
        ((not_eventually.1 h).mono fun g hg ↦ not_le.1 hg) (hN'.mono fun g hg ↦ ?_)
      linarith [(abs_le.1 hg).1]
    have hle : map f (comap (inc e) (𝓝 y)) ≤ 𝓟 (Icc (-((N : ℝ) + 2)) (N + 2)) := by
      rw [le_principal_iff]
      exact h2.and h1
    obtain ⟨c, -, hc⟩ := isCompact_Icc.exists_clusterPt (f := map f (comap (inc e) (𝓝 y))) hle
    refine ⟨c, isCompact_Icc.le_nhds_of_unique_clusterPt (le_principal_iff.1 hle) fun d _ hd' ↦ ?_⟩
    have hcl {c d : ℝ} (hc : ClusterPt c (map f (comap (inc e) (𝓝 y))))
        (hd : ClusterPt d (map f (comap (inc e) (𝓝 y)))) : ¬ c < d := fun hlt ↦ by
      obtain ⟨a, hca, had⟩ := exists_between hlt
      obtain ⟨b, hab, hbd⟩ := exists_between had
      exact hsep y hab (mapClusterPt_iff_frequently.1 hc _ (Iio_mem_nhds hca))
        (mapClusterPt_iff_frequently.1 hd _ (Ioi_mem_nhds hbd))
    exact le_antisymm (not_lt.1 (hcl hc hd')) (not_lt.1 (hcl hd' hc))
  exact ⟨hdi.extend f, hdi.continuous_extend hlim, hdi.extend_eq hf⟩

/-- Continuous maps from a Moscow group into realcompact spaces extend to its `G_δ`-closure. -/
theorem exists_extension [IsTopologicalGroup R] (hM : IsMoscowSpace G) (he : IsEmbedding e)
    (hd : Dense (range e)) {Z : Type} [TopologicalSpace Z] [RealcompactSpace Z] {f : G → Z}
    (hf : Continuous f) : ∃ F : Cl e → Z, Continuous F ∧ ∀ g, F (inc e g) = f g := by
  choose Φ hΦ hΦe using fun φ : C(Z, ℝ) ↦ exists_real_extension hM he hd (φ.continuous.comp hf)
  have hZ : IsClosedEmbedding (realEvaluation (X := Z)) :=
    RealcompactSpace.isClosedEmbedding_realEvaluation
  let F : Cl e → C(Z, ℝ) → ℝ := fun y φ ↦ Φ φ y
  have hF : Continuous F := continuous_pi hΦ
  have hFe (g : G) : F (inc e g) = realEvaluation (f g) := funext fun φ ↦ hΦe φ g
  have hr (y : Cl e) : F y ∈ range (realEvaluation (X := Z)) :=
    (dense_inc hd).induction_on (p := fun y ↦ F y ∈ range (realEvaluation (X := Z))) y
      (hZ.isClosed_range.preimage hF) fun g ↦ ⟨f g, (hFe g).symm⟩
  choose F' hF' using hr
  refine ⟨F', hZ.isInducing.continuous_iff.2 ?_, fun g ↦ hZ.injective ?_⟩
  · exact hF.congr fun y ↦ (hF' y).symm
  · rw [hF', hFe]

omit [TopologicalSpace G] in
/-- The `G_δ`-closure in a realcompact space is realcompact. -/
theorem realcompact_Cl [RealcompactSpace R] : RealcompactSpace (Cl e) := by
  have h1 : ∀ r : {r : R // r ∉ Cl e}, ∃ f : R → ℝ, Continuous f ∧ f r.val = 0 ∧
      ∀ y ∈ Cl e, f y ≠ 0 := by
    rintro ⟨r, hr⟩
    obtain ⟨S, hS, hrS, hSe⟩ : ∃ S : Set R, IsGδ S ∧ r ∈ S ∧ ¬ (S ∩ range e).Nonempty := by
      by_contra! h
      exact hr h
    obtain ⟨O, hO, rfl⟩ := hS.eq_iInter_nat
    have h2 (n) := CompletelyRegularSpace.completely_regular_isOpen r (O n) (hO n)
      (mem_iInter.1 hrS n)
    choose φ hφ hφr hφO using h2
    let f : R → ℝ := fun x ↦ ∑' n, (1 / 2 : ℝ) ^ n * φ n x
    have hsum (x : R) : Summable fun n ↦ (1 / 2 : ℝ) ^ n * φ n x :=
      Summable.of_nonneg_of_le (fun n ↦ mul_nonneg (by positivity) (φ n x).property.1)
        (fun n ↦ mul_le_of_le_one_right (by positivity) (φ n x).property.2)
        summable_geometric_two
    have hfc : Continuous f := continuous_tsum
      (fun n ↦ continuous_const.mul (continuous_subtypeVal.comp (hφ n))) summable_geometric_two
      fun n x ↦ by
        rw [Real.norm_of_nonneg (mul_nonneg (by positivity) (φ n x).property.1)]
        exact mul_le_of_le_one_right (by positivity) (φ n x).property.2
    refine ⟨f, hfc, by simp [f, hφr], fun y hy h0 ↦ ?_⟩
    obtain ⟨_, h3, g, rfl⟩ := hy _ ((isClosed_singleton (x := (0 : ℝ))).isGδ.preimage hfc) h0
    refine hSe ⟨e g, mem_iInter.2 fun n ↦ ?_, g, rfl⟩
    by_contra hn
    have h4 : f (e g) = 0 := h3
    have h4' : HasSum (fun n ↦ (1 / 2 : ℝ) ^ n * φ n (e g)) 0 := by
      have h7 := (hsum (e g)).hasSum
      rwa [show ∑' n, (1 / 2 : ℝ) ^ n * φ n (e g) = 0 from h4] at h7
    have h5 := (hasSum_zero_iff_of_nonneg fun n ↦
      mul_nonneg (by positivity : (0 : ℝ) ≤ (1 / 2) ^ n) (φ n (e g)).property.1).1 h4'
    have h6 := congrFun h5 n
    simp [hφO n hn] at h6
  choose f hf hfr hfy using h1
  have e1 : Cl e = {x : R | ∀ r, f r x ≠ 0} := by
    ext y
    refine ⟨fun hy r ↦ hfy r y hy, fun h ↦ ?_⟩
    by_contra hy
    exact h ⟨y, hy⟩ (hfr ⟨y, hy⟩)
  rw [e1]
  exact Solutions.SakaiOrdinal.realcompact_iInter_cozero f hf

/-- A continuous pseudometric is the distance between values of a continuous map into a complete
metric space. -/
theorem exists_metric {G : Type} [TopologicalSpace G] {d : G → G → ℝ}
    (hd : Continuous fun p : G × G ↦ d p.1 p.2) (h0 : ∀ x, d x x = 0)
    (hs : ∀ x y, d x y = d y x) (ht : ∀ x y z, d x z ≤ d x y + d y z) :
    ∃ (M : Type) (_ : MetricSpace M) (_ : CompleteSpace M) (f : G → M), Continuous f ∧
      ∀ x y, dist (f x) (f y) = d x y := by
  let I : PseudoMetricSpace G :=
    { dist := d
      dist_self := h0
      dist_comm := hs
      dist_triangle := ht }
  have h1 (x y : G) : dist (@UniformSpace.Completion.coe' G I.toUniformSpace x)
      (@UniformSpace.Completion.coe' G I.toUniformSpace y) = d x y :=
    @UniformSpace.Completion.dist_eq G I x y
  refine ⟨@UniformSpace.Completion G I.toUniformSpace, inferInstance, inferInstance,
    @UniformSpace.Completion.coe' G I.toUniformSpace, ?_, h1⟩
  refine continuous_iff_continuousAt.2 fun x ↦ tendsto_iff_dist_tendsto_zero.2 ?_
  simp_rw [h1]
  have h2 : Continuous fun y ↦ d y x := hd.comp (.prodMk continuous_id continuous_const)
  simpa only [h0] using h2.tendsto x

/-- Without Grothendieck universes Dieudonné complete Hausdorff spaces are realcompact. -/
theorem realcompact_of_noUniverse (h : ¬∃ U : ZFSet.{0}, IsUniverseIn univ U) (X : Type)
    [TopologicalSpace X] [T0Space X] [DieudonneCompleteSpace X] : RealcompactSpace X :=
  have := belowMeasurable_of_noUniverse h X
  PiReal4.real_of_complete

variable (h : ¬∃ U : ZFSet.{0}, IsUniverseIn univ U)
include h

omit [TopologicalSpace G] in
/-- The `G_δ`-closure in a Raĭkov complete group is Dieudonné complete. -/
theorem complete_Cl (hR : IsRaikovCompleteGroup R) :
    T35Space (Cl e) ∧ ∃ u : UniformSpace (Cl e),
      u.toTopologicalSpace = instTopologicalSpaceSubtype ∧ @CompleteSpace _ u := by
  have := hR.1
  have := hR.2.1
  have := IsometryGroup.dieudonneComplete_of_raikov hR
  have := realcompact_of_noUniverse h R
  have := realcompact_Cl (e := e)
  have := dieudonneComplete_of_realcompact (X := Cl e)
  let _ : UniformSpace R := IsTopologicalGroup.leftUniformSpace R
  exact ⟨inferInstance, DieudonneCompleteSpace.out⟩

/-- Moscow groups are completion friendly if there are no Grothendieck universes. -/
theorem op0867_of_noUniverse : ArhangelskiiTkachenkoGroups2.MoscowGroupCompletionFriendly := by
  intro G _ _ hG hG2 hM
  refine ⟨hG, hG2, fun R _ _ e hR he hd ↦ ?_⟩
  have := hR.1
  obtain ⟨h1, h2⟩ := complete_Cl (e := e) h hR
  refine ⟨h1, h2, isEmbedding_inc he, dense_inc hd, fun d hc h0 hs ht ↦ ?_⟩
  obtain ⟨M, _, _, f, hf, hfd⟩ := exists_metric hc h0 hs ht
  have : DieudonneCompleteSpace M := ⟨_, rfl, inferInstance⟩
  have := realcompact_of_noUniverse h M
  obtain ⟨F, hF, hFe⟩ := exists_extension hM he hd hf
  refine ⟨fun x y ↦ dist (F x) (F y), by fun_prop, fun _ ↦ dist_self _, fun _ _ ↦ dist_comm _ _,
    fun _ _ _ ↦ dist_triangle _ _ _, fun x y ↦ ?_⟩
  rw [← hfd, ← hFe, ← hFe]
  rfl

/-- The Dieudonné completion of a Moscow group is its `G_δ`-closure in its Raĭkov completion, if
there are no Grothendieck universes. -/
theorem op3287_of_noUniverse :
    RecentProgress2.ArhangelskiiMoscowGroupDieudonneEqGDeltaClosureRaikov := by
  intro G R _ _ _ _ e hG hG2 hM ⟨hR, he, hd⟩
  have := hR.1
  refine ⟨complete_Cl (e := e) h hR, isEmbedding_inc he, dense_inc hd, fun Z _ f hZ hf ↦ ?_⟩
  have := hZ.1
  have : DieudonneCompleteSpace Z := ⟨hZ.2⟩
  have := realcompact_of_noUniverse h Z
  exact exists_extension hM he hd hf

end TopologyByExample.OpenProblems.Resolved.MoscowCompletion
