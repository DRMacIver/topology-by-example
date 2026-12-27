/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions
public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
import Mathlib.Tactic
import TopologyByExample.OpenProblems.Resolved.GrpSqueeze

/-!
# Homeomorphism groups of the plane without rational pairs and of the half-disc space

The homeomorphism groups of the following two spaces are topological groups in the compact-open
topology.

* The set of all points of the plane with at least one irrational coordinate. It is locally
  connected, and the boundary of a rectangle with irrational sides is a compact subset of it.
* The closed upper half-plane with the half-disc topology. Homeomorphisms preserve the axis, since
  its points are the points without compact neighbourhoods. The half-circles centred at a point of
  the axis are compact and separate the space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Squeeze

/-! ### The plane without rational pairs -/

theorem exists_rectangle (x : IrrationalCoordinatePlane) {U : Set IrrationalCoordinatePlane}
    (hU : U ∈ 𝓝 x) : ∃ G, IsOpen G ∧ x ∈ G ∧ G ⊆ U ∧ IsPreconnected G ∧
      IsCompact (frontier G) := by
  obtain ⟨V, hV, hVU⟩ := mem_nhds_subtype _ x U |>.1 hU
  obtain ⟨ε, hε, hεV⟩ := Metric.mem_nhds_iff.1 hV
  obtain ⟨a, ha, ha1, ha2⟩ := exists_irrational_btwn (show x.val.1 - ε < x.val.1 by linarith)
  obtain ⟨b, hb, hb1, hb2⟩ := exists_irrational_btwn (show x.val.1 < x.val.1 + ε by linarith)
  obtain ⟨c, hc, hc1, hc2⟩ := exists_irrational_btwn (show x.val.2 - ε < x.val.2 by linarith)
  obtain ⟨d, hd, hd1, hd2⟩ := exists_irrational_btwn (show x.val.2 < x.val.2 + ε by linarith)
  let R : Set (ℝ × ℝ) := Ioo a b ×ˢ Ioo c d
  let G : Set IrrationalCoordinatePlane := Subtype.val ⁻¹' R
  have hR : IsOpen R := isOpen_Ioo.prod isOpen_Ioo
  have hG : IsOpen G := hR.preimage continuous_subtypeVal
  refine ⟨G, hG, ⟨⟨ha2, hb1⟩, hc2, hd1⟩, fun y hy ↦ hVU (hεV ?_), ?_, ?_⟩
  · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    obtain ⟨⟨h1, h2⟩, h3, h4⟩ := hy
    exact max_lt (abs_lt.2 ⟨by linarith, by linarith⟩) (abs_lt.2 ⟨by linarith, by linarith⟩)
  · obtain ⟨p, hp, hp1, hp2⟩ := exists_irrational_btwn (ha2.trans hb1)
    obtain ⟨q, hq, hq1, hq2⟩ := exists_irrational_btwn (hc2.trans hd1)
    have h1 := IrrationalCoordinatePlane.injectivelyPathConnectedSpace_frame (convex_Ioo a b)
      (convex_Ioo c d) ⟨hp1, hp2⟩ ⟨hq1, hq2⟩ hp hq
    have h2 : PreconnectedSpace (IrrationalCoordinatePlane.frame (Ioo a b) (Ioo c d)) := by
      have : PathPreconnectedSpace (IrrationalCoordinatePlane.frame (Ioo a b) (Ioo c d)) := by
        refine ⟨fun x y ↦ ?_⟩
        rcases eq_or_ne x y with rfl | hxy
        · exact .refl x
        · obtain ⟨γ, -⟩ := h1.exists_injective_path x y hxy
          exact ⟨γ⟩
      infer_instance
    refine IsInducing.subtypeVal.isPreconnected_image.1 ?_
    have h3 : Subtype.val '' G = IrrationalCoordinatePlane.frame (Ioo a b) (Ioo c d) := by
      ext z
      constructor
      · rintro ⟨y, ⟨h4, h5⟩, rfl⟩
        exact ⟨h4, h5, y.property⟩
      · exact fun ⟨h4, h5, h6⟩ ↦ ⟨⟨z, h6⟩, ⟨h4, h5⟩, rfl⟩
    rw [h3]
    exact isPreconnected_iff_preconnectedSpace.2 h2
  · let K : Set (ℝ × ℝ) := (Icc a b ×ˢ Icc c d) \ R
    have hK : IsCompact K := (isCompact_Icc.prod isCompact_Icc).diff hR
    have hKS : K ⊆ range (Subtype.val : IrrationalCoordinatePlane → ℝ × ℝ) := by
      rintro z ⟨⟨h1, h2⟩, h3⟩
      rw [Subtype.range_coe]
      by_contra h4
      simp only [irrationalCoordinateSet, mem_ofPred_eq, not_or] at h4
      refine h3 ⟨⟨lt_of_le_of_ne h1.1 ?_, lt_of_le_of_ne h1.2 ?_⟩, lt_of_le_of_ne h2.1 ?_,
        lt_of_le_of_ne h2.2 ?_⟩
      · exact fun h ↦ h4.1 (h ▸ ha)
      · exact fun h ↦ h4.1 (h.symm ▸ hb)
      · exact fun h ↦ h4.2 (h ▸ hc)
      · exact fun h ↦ h4.2 (h.symm ▸ hd)
    refine (IsInducing.subtypeVal.isCompact_preimage' hK hKS).of_isClosed_subset
      isClosed_frontier fun y hy ↦ ⟨?_, fun h ↦ hy.2 (hG.interior_eq.symm ▸ h)⟩
    have h1 : closure G ⊆ Subtype.val ⁻¹' (Icc a b ×ˢ Icc c d) := closure_minimal
      (preimage_mono (prod_mono Ioo_subset_Icc_self Ioo_subset_Icc_self))
      ((isClosed_Icc.prod isClosed_Icc).preimage continuous_subtypeVal)
    exact h1 hy.1

/-- **TBE-OP-5986.** The homeomorphism group of the set of all points of the plane with an
irrational coordinate is a topological group in the compact-open topology. -/
public theorem op5986 : CompactOpenQuestions.CompactOpenGroupIrrationalCoordinatePlane := by
  have : LocallyConnectedSpace IrrationalCoordinatePlane :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun x U hU ↦ by
      obtain ⟨G, h1, h2, h3, h4, -⟩ := exists_rectangle x hU
      exact ⟨G, h3, h1, h2, ⟨x, h2⟩, h4⟩
  refine compactOpenHomeoGroup_of_rimCompact fun x U hU ↦ ?_
  obtain ⟨G, h1, h2, h3, -, h4⟩ := exists_rectangle x hU
  exact ⟨G, h1, h2, h3, h4⟩

/-! ### The half-disc space -/

open HalfDisc

/-- The square of the distance to a point of the axis. -/
def sq (x : ℝ) (p : HalfDisc) : ℝ := (p.toPlane.1 - x) ^ 2 + p.toPlane.2 ^ 2

theorem continuous_sq (x : ℝ) : Continuous (sq x) :=
  (((continuous_fst.comp continuous_toPlane).sub continuous_const).pow 2).add
    ((continuous_snd.comp continuous_toPlane).pow 2)

theorem sq_axisPt (x : ℝ) : sq x (axisPt x) = 0 := by
  simp [sq]

theorem not_compact_nhds (x : ℝ) {K : Set HalfDisc} (hK : IsCompact K) : K ∉ 𝓝 (axisPt x) := by
  intro h
  obtain ⟨r, hr, hrK⟩ := (hasBasis_nhds_axisPt x).mem_iff.1 h
  have h1 : axisPt '' Ioo (x - r) (x + r) ⊆ K ∩ axis := by
    rintro _ ⟨a, ha, rfl⟩
    obtain ⟨s, -, h2⟩ := insert_disc_subset_closure (x := x) (r := r) (a := a)
      (abs_lt.2 ⟨by linarith [ha.1], by linarith [ha.2]⟩)
    exact ⟨closure_minimal hrK hK.isClosed (h2 (mem_insert _ _)), by simp [axis]⟩
  have h2 : (K ∩ axis).Finite := by
    refine (hK.inter_right isClosed_axis).finite ?_
    have := discreteTopology_axis
    exact IsDiscrete.mono ⟨this⟩ inter_subset_right
  have h3 : InjOn axisPt (Ioo (x - r) (x + r)) := fun a _ b _ hab ↦ by
    simpa using congrArg (fun p ↦ (toPlane p).1) hab
  exact ((Ioo_infinite (by linarith)).image h3) (h2.subset h1)

/-- Points off the axis have arbitrarily small compact neighbourhoods. -/
theorem exists_compact_nhds {p : HalfDisc} (hp : p ∉ axis) {U : Set HalfDisc} (hU : U ∈ 𝓝 p) :
    ∃ K ∈ 𝓝 p, IsCompact K ∧ K ⊆ U := by
  rw [← mem_compl_iff, ← range_ofUpper] at hp
  obtain ⟨q, rfl⟩ := hp
  have : LocallyCompactSpace {q : ℝ × ℝ // 0 < q.2} :=
    (isOpen_lt continuous_const continuous_snd).isOpenEmbedding_subtypeVal.locallyCompactSpace
  obtain ⟨L, hL, hLU, hLc⟩ := local_compact_nhds
    (isOpenEmbedding_ofUpper.continuous.continuousAt.preimage_mem_nhds hU)
  exact ⟨ofUpper '' L, isOpenEmbedding_ofUpper.image_mem_nhds.2 hL,
    hLc.image isOpenEmbedding_ofUpper.continuous, image_subset_iff.2 hLU⟩

theorem mem_axis_iff (h : HalfDisc ≃ₜ HalfDisc) (p : HalfDisc) : h p ∈ axis ↔ p ∈ axis := by
  have key (h : HalfDisc ≃ₜ HalfDisc) (p : HalfDisc) (hp : p ∈ axis) : h p ∈ axis := by
    by_contra h1
    obtain ⟨K, hK, hKc, -⟩ := exists_compact_nhds h1 univ_mem
    rw [eq_axisPt hp] at hK
    exact not_compact_nhds _ (h.isCompact_preimage.2 hKc)
      (h.continuous.continuousAt.preimage_mem_nhds hK)
  refine ⟨fun h1 ↦ ?_, key h p⟩
  have h2 := key h.symm _ h1
  rwa [h.symm_apply_apply] at h2

theorem mem_disc_iff {x r : ℝ} {p : HalfDisc} : p ∈ disc x r ↔ sq x p < r ^ 2 ∧ p ∉ axis := by
  refine and_congr_right fun _ ↦ ⟨ne_of_gt, fun h ↦ lt_of_le_of_ne p.snd_nonneg (Ne.symm h)⟩

/-- The half-circles centred at a point of the axis are compact. -/
theorem isCompact_circle (x : ℝ) {r : ℝ} (hr : 0 < r) : IsCompact {p | sq x p = r ^ 2} := by
  let f (s : Icc (-r) r) : ℝ × ℝ := (x + s, √(r ^ 2 - (s : ℝ) ^ 2))
  have hf : Continuous f := by fun_prop
  have hf0 (s : Icc (-r) r) : 0 ≤ r ^ 2 - (s : ℝ) ^ 2 := by
    nlinarith [s.property.1, s.property.2]
  have hc : Continuous fun s ↦ ofPlane (f s) := by
    refine continuous_iff_continuousAt.2 fun s ↦ ?_
    rcases (Real.sqrt_nonneg (r ^ 2 - (s : ℝ) ^ 2)).eq_or_lt with h1 | h1
    · have h2 : ofPlane (f s) = axisPt (x + s) := by
        simp only [f, ← h1, axisPt]
      have hs : r ^ 2 - (s : ℝ) ^ 2 = 0 := (Real.sqrt_eq_zero (hf0 s)).1 h1.symm
      rw [ContinuousAt, h2]
      refine (hasBasis_nhds_axisPt _).tendsto_right_iff.2 fun δ hδ ↦ ?_
      have h3 : ∀ᶠ u : Icc (-r) r in 𝓝 s, ((u : ℝ) - s) ^ 2 + (r ^ 2 - (u : ℝ) ^ 2) < δ ^ 2 := by
        have h4 : Continuous fun u : Icc (-r) r ↦
          ((u : ℝ) - s) ^ 2 + (r ^ 2 - (u : ℝ) ^ 2) := by fun_prop
        refine (h4.tendsto s).eventually_lt_const ?_
        rw [sub_self, hs]
        nlinarith
      have h5 : ∀ᶠ u : Icc (-r) r in 𝓝 s, 0 < (u : ℝ) * s := by
        have h4 : Continuous fun u : Icc (-r) r ↦ (u : ℝ) * s := by fun_prop
        refine (h4.tendsto s).eventually_const_lt ?_
        nlinarith
      filter_upwards [h3, h5] with u h6 h7
      rcases (Real.sqrt_nonneg (r ^ 2 - (u : ℝ) ^ 2)).eq_or_lt with h8 | h8
      · have h9 : r ^ 2 - (u : ℝ) ^ 2 = 0 := (Real.sqrt_eq_zero (hf0 u)).1 h8.symm
        have h10 : (u : ℝ) = s := by
          rcases sq_eq_sq_iff_eq_or_eq_neg.1 (show (u : ℝ) ^ 2 = (s : ℝ) ^ 2 by linarith) with
            h | h
          · exact h
          · rw [h] at h7
            nlinarith [sq_nonneg (s : ℝ)]
        left
        simp only [f, h10, ← h1, axisPt]
      · refine .inr ((ofPlane_mem_disc_iff (Real.sqrt_nonneg _)).2 ⟨?_, h8⟩)
        change (x + u - (x + s)) ^ 2 + √(r ^ 2 - (u : ℝ) ^ 2) ^ 2 < δ ^ 2
        rw [Real.sq_sqrt (hf0 u), add_sub_add_left_eq_sub]
        exact h6
    · exact (continuousAt_ofPlane (q := f s) h1).comp hf.continuousAt
  refine (isCompact_range hc).of_isClosed_subset
    (isClosed_eq (continuous_sq x) continuous_const) fun p (hp : _ + _ = _) ↦ ?_
  have h1 : (p.toPlane.1 - x) ^ 2 ≤ r ^ 2 := by nlinarith [sq_nonneg p.toPlane.2]
  refine ⟨⟨p.toPlane.1 - x, abs_le.1 (abs_le_of_sq_le_sq h1 hr.le)⟩, ?_⟩
  have h2 : f ⟨p.toPlane.1 - x, abs_le.1 (abs_le_of_sq_le_sq h1 hr.le)⟩ = p.toPlane := by
    refine Prod.ext (add_sub_cancel x _) ?_
    change √(r ^ 2 - (p.toPlane.1 - x) ^ 2) = _
    rw [← hp, add_sub_cancel_left, Real.sqrt_sq p.snd_nonneg]
  change ofPlane (f _) = p
  rw [h2, ofPlane_toPlane]

/-- The complement of a half-disc with its diameter is connected. -/
theorem isPreconnected_outside (x r : ℝ) : IsPreconnected {p | r ^ 2 ≤ sq x p} := by
  let g (u : ℝ × Ioi (0 : ℝ)) : ℝ × ℝ := (u.1, √(r ^ 2 - (u.1 - x) ^ 2) + u.2)
  have hg : Continuous g := by fun_prop
  have hpos (u : ℝ × Ioi (0 : ℝ)) : 0 < (g u).2 := add_pos_of_nonneg_of_pos (Real.sqrt_nonneg _)
    u.2.property
  have hc : Continuous fun u ↦ ofPlane (g u) := continuous_iff_continuousAt.2 fun u ↦
    (continuousAt_ofPlane (hpos u)).comp hg.continuousAt
  have hconn : PreconnectedSpace (Ioi (0 : ℝ)) :=
    isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioi
  have h1 : IsPreconnected (range fun u ↦ ofPlane (g u)) := isPreconnected_range hc
  refine h1.subset_closure ?_ fun p (hp : r ^ 2 ≤ sq x p) ↦ ?_
  · rintro _ ⟨u, rfl⟩
    change r ^ 2 ≤ sq x (ofPlane (g u))
    rw [sq, toPlane_ofPlane (hpos u).le]
    change r ^ 2 ≤ (u.1 - x) ^ 2 + (√(r ^ 2 - (u.1 - x) ^ 2) + u.2) ^ 2
    have h2 := Real.sqrt_nonneg (r ^ 2 - (u.1 - x) ^ 2)
    have h3 : 0 < (u.2 : ℝ) := u.2.property
    rcases le_total 0 (r ^ 2 - (u.1 - x) ^ 2) with h4 | h4
    · nlinarith [Real.sq_sqrt h4, mul_nonneg h2 h3.le]
    · nlinarith [sq_nonneg (√(r ^ 2 - (u.1 - x) ^ 2) + u.2)]
  · have h2 : Tendsto (fun t : ℝ ↦ ofPlane (p.toPlane.1, p.toPlane.2 + t)) (𝓝[>] 0) (𝓝 p) := by
      have h3 := ((continuous_ofPlane_vertical p.toPlane.1).comp
        (continuous_const.add continuous_id : Continuous fun t : ℝ ↦ p.toPlane.2 + t)).tendsto 0
      change Tendsto _ _ (𝓝 (ofPlane (p.toPlane.1, p.toPlane.2 + 0))) at h3
      rw [add_zero, Prod.mk.eta, ofPlane_toPlane] at h3
      exact h3.mono_left nhdsWithin_le_nhds
    refine mem_closure_of_tendsto h2 ?_
    filter_upwards [self_mem_nhdsWithin] with t (ht : 0 < t)
    have h3 : √(r ^ 2 - (p.toPlane.1 - x) ^ 2) ≤ p.toPlane.2 := by
      refine Real.sqrt_le_iff.2 ⟨p.snd_nonneg, ?_⟩
      have h4 : r ^ 2 ≤ (p.toPlane.1 - x) ^ 2 + p.toPlane.2 ^ 2 := hp
      linarith
    refine ⟨(p.toPlane.1, ⟨p.toPlane.2 + t - √(r ^ 2 - (p.toPlane.1 - x) ^ 2), ?_⟩), ?_⟩
    · change 0 < _
      linarith
    · change ofPlane (_, _ + (_ - _)) = _
      rw [add_sub_cancel]

theorem trichotomy_sq (x r : ℝ) (y : HalfDisc) :
    y ∈ {p | sq x p < r ^ 2} ∨ y ∈ {p | r ^ 2 < sq x p} ∨ y ∈ {p | sq x p = r ^ 2} := by
  rcases lt_trichotomy (sq x y) (r ^ 2) with h | h | h
  · exact .inl h
  · exact .inr (.inr h)
  · exact .inr (.inl h)

theorem isOpen_inside (x r : ℝ) : IsOpen {p | sq x p < r ^ 2} :=
  isOpen_lt (continuous_sq x) continuous_const

theorem isOpen_outside (x r : ℝ) : IsOpen {p | r ^ 2 < sq x p} :=
  isOpen_lt continuous_const (continuous_sq x)

theorem disjoint_sides (x r : ℝ) : Disjoint {p | sq x p < r ^ 2} {p | r ^ 2 < sq x p} :=
  disjoint_left.2 fun _ (h : _ < _) (h' : _ < _) ↦ lt_asymm h h'

/-- Homeomorphisms close to the identity fix a given point of the axis. -/
theorem eventually_fix (x : ℝ) :
    ∀ᶠ h : HalfDisc ≃ₜ HalfDisc in idNhds HalfDisc, h (axisPt x) = axisPt x := by
  filter_upwards [eventually_mapsTo (isCompact_singleton (x := axisPt x))
    (isOpen_insert_disc x one_pos) (singleton_subset_iff.2 (mem_insert _ _))] with h h1
  have h2 : h (axisPt x) ∈ axis := (mem_axis_iff h _).2 (by simp [axis])
  exact (h1 rfl).resolve_right (notMem_disc_of_mem_axis h2)

theorem eventually_axis (x : ℝ) {U : Set HalfDisc} (hU : U ∈ 𝓝 (axisPt x)) :
    ∃ W ∈ 𝓝 (axisPt x), ∀ᶠ h : HalfDisc ≃ₜ HalfDisc in idNhds HalfDisc, MapsTo h W U := by
  obtain ⟨r, hr, hrU⟩ := (hasBasis_nhds_axisPt x).mem_iff.1 hU
  let y : HalfDisc := ofPlane (x, 2 * r)
  have hy : sq x y = (2 * r) ^ 2 := by
    rw [sq, toPlane_ofPlane (by positivity : (0 : ℝ) ≤ (x, 2 * r).2), sub_self]
    ring
  have hN : {p | r ^ 2 ≤ sq x p} ∈ 𝓝 y := mem_of_superset
    ((isOpen_outside x r).mem_nhds (show r ^ 2 < sq x y by rw [hy]; nlinarith))
    fun p (hp : _ < _) ↦ le_of_lt hp
  have hcl : IsClosed {p | r ^ 2 ≤ sq x p} := isClosed_le continuous_const (continuous_sq x)
  refine ⟨insert (axisPt x) (disc x (r / 2)), (isOpen_insert_disc x (half_pos hr)).mem_nhds
    (mem_insert _ _), ?_⟩
  filter_upwards [eventually_fix x, eventually_symm_mapsTo (isOpen_outside x (r / 2))
    (isOpen_inside x (r / 2)) (disjoint_sides x (r / 2)).symm (isCompact_circle x (half_pos hr))
    (fun p ↦ by
      rcases trichotomy_sq x (r / 2) p with h | h | h
      · exact .inr (.inl h)
      · exact .inl h
      · exact .inr (.inr h)) (show (r / 2) ^ 2 < sq x y by rw [hy]; nlinarith) hN
    (isPreconnected_outside x r) (by
      rw [hcl.closure_eq]
      refine disjoint_left.2 fun p (h1 : _ ≤ _) (h2 : _ = _) ↦ ?_
      nlinarith)] with h h1 h2 p hp
  rcases hp with rfl | hp
  · rw [h1]
    exact hrU (mem_insert _ _)
  · obtain ⟨h3, h4⟩ := mem_disc_iff.1 hp
    refine hrU (.inr (mem_disc_iff.2 ⟨not_le.1 fun h5 ↦ ?_, fun h5 ↦ h4 ((mem_axis_iff h p).1 h5)⟩))
    have h6 : (r / 2) ^ 2 < sq x (h.symm (h p)) := h2 h5
    rw [h.symm_apply_apply] at h6
    exact lt_asymm h3 h6

theorem eventually_symm_axis (x : ℝ) {U : Set HalfDisc} (hU : U ∈ 𝓝 (axisPt x)) :
    ∃ W ∈ 𝓝 (axisPt x), ∀ᶠ h : HalfDisc ≃ₜ HalfDisc in idNhds HalfDisc, MapsTo h.symm W U := by
  obtain ⟨r, hr, hrU⟩ := (hasBasis_nhds_axisPt x).mem_iff.1 hU
  have hN := (isOpen_insert_disc x (half_pos hr)).mem_nhds (mem_insert (axisPt x) _)
  refine ⟨_, hN, ?_⟩
  have hcl : closure (insert (axisPt x) (disc x (r / 2))) ⊆ {p | sq x p ≤ (r / 2) ^ 2} := by
    refine closure_minimal ?_ (isClosed_le (continuous_sq x) continuous_const)
    rintro p (rfl | hp)
    · change sq x (axisPt x) ≤ _
      rw [sq_axisPt]
      positivity
    · exact hp.1.le
  filter_upwards [eventually_fix x, eventually_symm_mapsTo (isOpen_inside x r)
    (isOpen_outside x r) (disjoint_sides x r) (isCompact_circle x hr) (trichotomy_sq x r)
    (show sq x (axisPt x) < r ^ 2 by rw [sq_axisPt]; positivity) hN
    (isPathConnected_insert_disc x (half_pos hr)).isConnected.isPreconnected
    (disjoint_left.2 fun p h1 (h2 : _ = _) ↦ by
      have h3 : _ ≤ _ := hcl h1
      nlinarith)] with h h1 h2 p hp
  rcases hp with rfl | hp
  · rw [show h.symm (axisPt x) = axisPt x by rw [Homeomorph.symm_apply_eq, h1]]
    exact hrU (mem_insert _ _)
  · refine hrU (.inr (mem_disc_iff.2 ⟨h2 (.inr hp), fun h5 ↦ ?_⟩))
    exact (mem_disc_iff.1 hp).2 ((mem_axis_iff h.symm p).1 h5)

/-- **TBE-OP-5615.** The homeomorphism group of the half-disc space is a topological group in the
compact-open topology. -/
public theorem op5615 : FrontierMined.PartialMatchHalfDiscHasCompactOpenHomeoGroup := by
  have := HalfDisc.locallyPathConnectedSpace
  refine compactOpenHomeoGroup_of_control (fun p U hU hp ↦ ?_) fun p U hU hp ↦ ?_
  · by_cases hpa : p ∈ axis
    · rw [eq_axisPt hpa] at hp ⊢
      exact eventually_axis _ (hU.mem_nhds hp)
    · obtain ⟨K, hK, hKc, hKU⟩ := exists_compact_nhds hpa (hU.mem_nhds hp)
      exact ⟨K, hK, eventually_mapsTo hKc hU hKU⟩
  · by_cases hpa : p ∈ axis
    · rw [eq_axisPt hpa] at hp ⊢
      exact eventually_symm_axis _ (hU.mem_nhds hp)
    · obtain ⟨K, hK, hKc, hKU⟩ := exists_compact_nhds hpa (hU.mem_nhds hp)
      obtain ⟨W, hW, h1⟩ := exists_symm_of_isCompact hKc hK
      exact ⟨W, hW, h1.mono fun h h2 ↦ h2.mono_right hKU⟩

end TopologyByExample.OpenProblems.Resolved.Squeeze
