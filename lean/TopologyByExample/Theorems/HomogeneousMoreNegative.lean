/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.WheelWithoutHub
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.NestedRectangles

/-!
# Local invariants obstructing homogeneity

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem not_homogeneous_dense {p : X} (hp : ∀ U ∈ 𝓝 p, Dense U)
    (hn : ¬ PreirreducibleSpace X) : ¬ HomogeneousSpace X := by
  intro h
  apply hn
  constructor
  rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
  obtain ⟨e, he⟩ := h.out p y
  have hd := hp _ ((hv.preimage e.continuous).mem_nhds (show p ∈ e ⁻¹' V by simpa [he] using hy))
  obtain ⟨z, hz, hz'⟩ := hd.inter_open_nonempty _ (hu.preimage e.continuous)
    ⟨e.symm x, by simpa using hx⟩
  exact ⟨e z, trivial, hz, hz'⟩

/-- The added point has only dense neighbourhoods. -/
theorem RealsCocountablePoint.not_homogeneous : ¬HomogeneousSpace RealsCocountablePoint :=
  not_homogeneous_dense (p := infty) (fun _ ↦ dense_of_mem_nhds_infty) not_preirreducibleSpace

open _root_.OnePoint in
/-- The pair of added points has only dense neighbourhoods. -/
theorem OpcRationals.not_homogeneous_square : ¬ HomogeneousSpace (OnePoint ℚ × OnePoint ℚ) := by
  apply not_homogeneous_dense (p := (∞, ∞))
  · intro U hu
    obtain ⟨V, hv, W, hw, hs⟩ := mem_nhds_prod_iff.mp hu
    exact ((dense_of_mem_nhds_infty hv).prod (dense_of_mem_nhds_infty hw)).mono hs
  intro h
  obtain ⟨U, V, hu, hv, hm, hn, hd⟩ := t2_separation (zero_ne_one : (0 : ℚ) ≠ 1)
  have he := OnePoint.isOpenEmbedding_coe (X := ℚ)
  obtain ⟨z, _, ⟨u, hu', heu⟩, v, hv', hev⟩ := h.isPreirreducible_univ
    _ _ ((he.isOpenMap _ hu).preimage (continuous_fst (Y := OnePoint ℚ)))
    ((he.isOpenMap _ hv).preimage continuous_fst) ⟨(↑(0 : ℚ), ∞), trivial, 0, hm, rfl⟩
    ⟨(↑(1 : ℚ), ∞), trivial, 1, hn, rfl⟩
  exact Set.disjoint_left.mp hd hu' (he.injective (hev.trans heu.symm) ▸ hv')

/-- Moving the open rational subspace around would cover the space by countable open sets. -/
theorem IndiscreteRationalExtension.not_homogeneous :
    ¬HomogeneousSpace IndiscreteRationalExtension := by
  intro h
  let Q : Set IndiscreteRationalExtension := IndiscreteExtension.toReal ⁻¹' range ((↑) : ℚ → ℝ)
  have hq : IsOpen Q := IndiscreteExtension.isOpen_preimage
  have hc : Q.Countable := (countable_range _).preimage IndiscreteExtension.toReal.injective
  let p : IndiscreteRationalExtension := IndiscreteExtension.toReal.symm 0
  have hp : p ∈ Q := ⟨0, Rat.cast_zero⟩
  choose e he using h.out p
  obtain ⟨s, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover
    (fun x ↦ e x '' Q) (fun x ↦ (e x).isOpenMap _ hq)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, p, hp, he x⟩)
  have : (univ : Set IndiscreteRationalExtension).Countable :=
    (hs.biUnion fun x _ ↦ hc.image (e x)).mono hcov
  exact not_countable_univ (α := ℝ) this

/-- A terminal word and a word with a proper extension have different specialisation behaviour. -/
theorem Gao.not_homogeneous : ¬HomogeneousSpace Space := by
  intro h
  let z := zero 0 le_rfl
  let y := zero (-1) (by decide)
  have hzy : z ⤳ y := specializes_iff_prefix.mpr ⟨by decide, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨e, he⟩ := h.out y z
  have hp := specializes_iff_prefix.mp (hzy.map e.continuous)
  rw [he] at hp
  have hs : ones (e z) = ∅ := by
    rcases (e z).property.2 with he | ⟨i, hi, hn, -⟩
    · exact he.1
    · exact (Finset.notMem_empty i ((hp.2 i hn.le).mpr hi)).elim
  have hl : length (e z) ≤ 0 := by
    rcases (e z).property.2 with he | ⟨i, hi, -⟩
    · exact he.2
    · exact (Finset.notMem_empty i (hs ▸ (show i ∈ ones (e z) from hi))).elim
  have hyz := e.injective (he.trans (ext (le_antisymm hl hp.1) hs).symm)
  have hh : (-1 : ℤ) = 0 := congrArg length hyz
  contradiction

/-- Some points specialise only to indistinguishable points, others do not. -/
theorem InterlockingInterval.not_homogeneous : ¬ HomogeneousSpace InterlockingInterval := by
  intro h
  let a := mk (3 / 2) 1 (by norm_num) (by norm_num)
  let b := small 1
  have hmem {m : ℕ} (hm : 0 < m) : a ∈ S m ↔ m = 1 :=
    mem_S_iff_eq one_pos hm (by norm_num [a]) (by norm_num [a])
  have hba : b ⤳ a := by
    apply specializes_of_forall_mem
    intro m hm ha
    rw [(hmem hm).mp ha]
    exact .inl (by norm_num [b])
  obtain ⟨e, he⟩ := h.out b a
  have hes := hba.map e.continuous
  rw [he] at hes
  obtain ⟨m, hm, hy⟩ := exists_mem_S (e a)
  have he' := (hmem hm).mp (specializes_iff_forall_open.mp hes _ (isOpen_S hm) hy)
  have hs : e a ⤳ a := specializes_of_forall_mem fun n hn h ↦ by
    rw [(hmem hn).mp h, ← he']; exact hy
  have h' : e a ⤳ e b := by rw [he]; exact hs
  have hab : a ⤳ b := by simpa using h'.map e.symm.continuous
  have hb : b ∈ S 2 := .inl (by norm_num [b])
  exact (show (2 : ℕ) ≠ 1 by decide)
    ((hmem (by decide)).mp (specializes_iff_forall_open.mp hab _ (isOpen_S (by decide)) hb))

private theorem first_of_one [h : HomogeneousSpace X] {p : X}
    (hp : (𝓝 p).IsCountablyGenerated) : FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨e, rfl⟩ := h.out p x
  rw [← e.map_nhds_eq]
  infer_instance

/-- Off the diagonal a point has a countable neighbourhood base. -/
theorem AlexandroffSquare.not_homogeneous : ¬ HomogeneousSpace AlexandroffSquare := by
  intro h
  apply not_firstCountableTopology
  apply first_of_one (p := mk 0 1)
  have hn : range (mk 0) ∈ 𝓝 (mk 0 1) := by
    refine mem_of_superset ((isOpen_vertical 0).mem_nhds ⟨rfl, one_ne_zero⟩) ?_
    exact fun p hp ↦ ⟨snd p, ext_iff'.mpr ⟨hp.1.symm, rfl⟩⟩
  rw [← nhdsWithin_eq_nhds.mpr hn, ← (isClosedEmbedding_vertical 0).isEmbedding.map_nhds_eq]
  infer_instance

/-- The positive real axis is open and carries its Euclidean topology. -/
theorem RadialInterval.not_homogeneous : ¬ HomogeneousSpace RadialInterval := by
  intro h
  apply not_firstCountableTopology
  let g : RadialInterval → ℝ := fun x ↦ (toRI.symm x).re
  have hg : Continuous g := by
    apply continuous_of_lineMap
    intro u _
    change Continuous fun t : ℝ ↦ ((t : ℂ) * u).re
    fun_prop
  have hi : IsEmbedding (lineMap 1) := by
    apply IsEmbedding.of_comp (continuous_lineMap one_ne_zero) hg
    rw [show g ∘ lineMap 1 = id by ext t; change ((t : ℂ) * 1).re = t; simp]
    exact IsEmbedding.id
  apply first_of_one (p := lineMap 1 1)
  let U := {z : RadialInterval | (toRI.symm z).im = 0 ∧ 0 < (toRI.symm z).re}
  have hu : IsOpen U := by
    apply isOpen_iff.mpr
    intro u _
    change IsOpen {t : ℝ | ((t : ℂ) * u).im = 0 ∧ 0 < ((t : ℂ) * u).re}
    by_cases h : u.im = 0
    · simpa [Complex.mul_im, Complex.mul_re, h] using
        (isOpen_lt continuous_const (continuous_id.mul (continuous_const (y := u.re))) :
          IsOpen {t : ℝ | 0 < t * u.re})
    convert isOpen_empty (X := ℝ) using 1
    ext t
    simp [Complex.mul_im, Complex.mul_re, h]
    aesop
  have hn : range (lineMap 1) ∈ 𝓝 (lineMap 1 1) := by
    have hm : lineMap 1 1 ∈ U := by
      change (((1 : ℝ) : ℂ) * 1).im = 0 ∧ 0 < (((1 : ℝ) : ℂ) * 1).re
      simp
    refine mem_of_superset (hu.mem_nhds hm) fun z hz ↦ ⟨g z, toRI.symm.injective ?_⟩
    change ((g z : ℂ) * 1) = toRI.symm z
    apply Complex.ext <;> simp [g, hz.1]
  rw [← nhdsWithin_eq_nhds.mpr hn, ← hi.map_nhds_eq]
  infer_instance

/-- The middle of the first vertical side has a connected neighbourhood base. -/
theorem NestedRectangles.not_homogeneous : ¬ HomogeneousSpace NestedRectangles := by
  intro h
  apply not_locallyConnectedSpace
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  let p : NestedRectangles := ⟨_, side_mem 0⟩
  have hp : ∀ U ∈ 𝓝 p, ∃ V ∈ 𝓝 p, IsPreconnected V ∧ V ⊆ U := by
    intro U hu
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hu
    let r := min ε (1 / 8)
    have hr : 0 < r := lt_min hε (by norm_num)
    have hr' : r ≤ 1 / 8 := min_le_right _ _
    let g (t : Ioo (-r) r) : NestedRectangles :=
      ⟨(halfWidth 0, t.val), .inr (mem_iUnion.mpr ⟨0, .inl
        ⟨abs_of_pos (halfWidth_pos _), by
          change |t.val| ≤ (0 : ℕ) + (1 : ℝ)
          norm_num
          linarith [abs_lt.mpr t.property]⟩⟩)⟩
    have hg : Continuous g := by unfold g; fun_prop
    have : PreconnectedSpace (Ioo (-r) r) := isPreconnected_iff_preconnectedSpace.mp
      isPreconnected_Ioo
    refine ⟨range g, Metric.mem_nhds_iff.mpr ⟨r, hr, ?_⟩, isPreconnected_range hg, ?_⟩
    · intro x hx
      rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq, max_lt_iff, Real.dist_eq,
        Real.dist_eq] at hx
      change |x.val.1 - halfWidth 0| < r ∧ |x.val.2 - 0| < r at hx
      rw [halfWidth_zero, sub_zero, abs_lt] at hx
      have he : x.val.1 = halfWidth 0 := by
        have hpos : 0 < x.val.1 := by linarith [hx.1.1]
        rcases x.property with h | h
        · change |x.val.1| = 1 at h
          rw [abs_of_pos hpos] at h
          linarith [hx.1.2]
        obtain ⟨n, hn⟩ := mem_iUnion.mp h
        rcases hn with ⟨h, _⟩ | ⟨h, _⟩
        · rw [abs_of_pos hpos] at h
          by_cases hn : n = 0
          · rwa [hn] at h
          linarith [two_thirds_le_halfWidth hn, hx.1.2]
        linarith [hx.2, Nat.cast_nonneg (α := ℝ) n]
      exact ⟨⟨_, abs_lt.mp hx.2⟩, Subtype.ext (Prod.ext he.symm rfl)⟩
    rintro _ ⟨t, rfl⟩
    apply hsub
    rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
    change max (dist (halfWidth 0) (halfWidth 0)) (dist t.val 0) < ε
    rw [dist_self, Real.dist_eq, sub_zero]
    exact max_lt hε ((abs_lt.mpr t.property).trans_le (min_le_left _ _))
  intro x U hu
  obtain ⟨e, rfl⟩ := h.out p x
  obtain ⟨V, hv, hc, hs⟩ := hp _ (e.continuous.continuousAt hu)
  exact ⟨e '' V, e.isOpenMap.image_mem_nhds hv, hc.image _ e.continuous.continuousOn,
    image_subset_iff.mpr hs⟩

private theorem compact_neighborhood {K : Set X} (hc : IsCompact K) {x : X} (h : K ∈ 𝓝 x) :
    ¬ NowhereLocallyCompactSpace X := by
  intro hn
  have hi := mem_interior_iff_mem_nhds.mpr h
  rw [hn.out _ hc] at hi
  exact hi

/-- A small segment in the interior of a spoke is a compact neighbourhood. -/
theorem WheelWithoutHub.not_nowhere : ¬ NowhereLocallyCompactSpace WheelWithoutHub := by
  let x : Ioo (0 : ℝ) 1 := ⟨1 / 2, by norm_num⟩
  have : LocallyCompactSpace (Ioo (0 : ℝ) 1) :=
    isOpen_Ioo.isOpenEmbedding_subtypeVal.locallyCompactSpace
  obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds x
  exact compact_neighborhood (hc.image (continuous_radiusOpen 1))
    ((isOpenMap_radiusOpen 1).image_mem_nhds hk)

/-- A compact rectangle above the boundary contains a neighbourhood. -/
theorem Niemytzki.not_nowhere : ¬ NowhereLocallyCompactSpace Niemytzki := by
  let K : Set (ℝ × ℝ) := Icc (-1, 1) (1, 3)
  have h : ∀ q ∈ K, 0 < q.2 := fun _ h ↦ zero_lt_one.trans_le h.1.2
  apply compact_neighborhood (x := ofPlane (0, 2))
    (isCompact_Icc.image_of_continuousOn (continuousOn_ofPlane h))
  have hm : K ∈ 𝓝 (toPlane (ofPlane (0, 2))) := by
    rw [toPlane_ofPlane (by norm_num)]
    have hh : Icc (-1 : ℝ) 1 ×ˢ Icc (1 : ℝ) 3 ∈ 𝓝 ((0 : ℝ), (2 : ℝ)) :=
      prod_mem_nhds (Icc_mem_nhds (by norm_num) (by norm_num))
        (Icc_mem_nhds (by norm_num) (by norm_num))
    exact mem_of_superset hh fun _ h ↦ ⟨⟨h.1.1, h.2.1⟩, h.1.2, h.2.2⟩
  exact mem_of_superset (continuous_toPlane.continuousAt hm)
    fun x hx ↦ ⟨_, hx, ofPlane_toPlane _⟩

/-- A closed segment of the real axis is a compact neighbourhood of its midpoint. -/
theorem RadialMetric.not_nowhere : ¬ NowhereLocallyCompactSpace RadialMetric := by
  have hi : Isometry (fun t : ℝ ↦ toRad t) := by
    apply Isometry.of_dist_eq
    intro x y
    simp [dist_eq, rdist_of_coll (show Coll x y by simp [Coll]), ← Complex.ofReal_sub,
      Real.dist_eq]
  apply compact_neighborhood (x := toRad 1)
    ((isCompact_Icc (a := (0 : ℝ)) (b := 2)).image hi.continuous)
  refine mem_of_superset (Metric.ball_mem_nhds _ zero_lt_one) ?_
  intro z hz
  obtain ⟨w, rfl⟩ := toRad.surjective z
  rw [Metric.mem_ball, dist_eq] at hz
  have hc : Coll w 1 := by
    by_contra hn
    rw [rdist_of_not_coll hn, norm_one] at hz
    linarith [norm_nonneg w]
  have hw : (w.re : ℂ) = w := by
    simp only [Coll, Complex.one_im, mul_zero, Complex.one_re, mul_one] at hc
    exact Complex.ext rfl hc
  rw [rdist_of_coll hc, ← hw, ← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real,
    Real.norm_eq_abs, abs_lt] at hz
  exact ⟨w.re, ⟨by linarith, by linarith⟩, congrArg toRad hw⟩

end TopologyByExample
