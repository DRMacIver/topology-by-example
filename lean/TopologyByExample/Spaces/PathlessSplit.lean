/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PathlessStage
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.TietzeExtension
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Splitting one point to obstruct a lift

A clamped affine equation replaces one point by an interval. The unclamped
argument supplies a local coordinate even at the endpoints of that interval.
Interpolation on a convergent sequence forces any lift to alternate between
its two endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.Pathless

private theorem extend {X : Type} [TopologicalSpace X] [NormalSpace X]
    {Y : Type} [TopologicalSpace Y] {e : Y → X} (he : IsClosedEmbedding e)
    (f : C(Y, ℝ)) : ∃ g : C(X, ℝ), g ∘ e = f := by
  obtain ⟨g, -, h⟩ := f.exists_extension_forall_mem_of_isClosedEmbedding
    (fun _ ↦ mem_univ _) univ_nonempty he
  exact ⟨g, h⟩

private theorem interpolate (X : Stage) {x : X} {v : ℕ → X}
    (hv : Tendsto v atTop (𝓝 x)) (hi : Function.Injective v) (hn : ∀ n, v n ≠ x)
    {w : ℕ → ℝ} (hw : Tendsto w atTop (𝓝 0)) :
    ∃ h : C(X, ℝ), h x = 0 ∧ ∀ n, h (v n) = w n := by
  let e (i : OnePoint ℕ) := i.elim x v
  have he : Continuous e := by
    rw [OnePoint.continuous_iff, coclosedCompact_eq_cocompact, cocompact_eq_atTop]
    exact ⟨hv, continuous_of_discreteTopology⟩
  have hei : Function.Injective e := by
    intro i j
    induction i using OnePoint.rec <;> induction j using OnePoint.rec
    · exact fun _ ↦ rfl
    · exact fun h ↦ (hn _ h.symm).elim
    · exact fun h ↦ (hn _ h).elim
    · exact fun h ↦ congrArg _ (hi h)
  let f : C(OnePoint ℕ, ℝ) := ⟨fun i ↦ i.elim 0 w, by
    rw [OnePoint.continuous_iff, coclosedCompact_eq_cocompact, cocompact_eq_atTop]
    exact ⟨hw, continuous_of_discreteTopology⟩⟩
  obtain ⟨g, hg⟩ := extend (he.isClosedEmbedding hei) f
  exact ⟨g, congrFun hg (OnePoint.infty), fun n ↦ congrFun hg (n : OnePoint ℕ)⟩

/-- A real coordinate extended to the circle, with a penalty away from the chart. -/
private structure Angle (c : Circle) where
  a : C(Circle, ℝ)
  b : C(ℝ, Circle)
  d : C(Circle, ℝ)
  a0 : a c = 0
  b0 : b 0 = c
  nonneg : ∀ w, 0 ≤ d w
  unique : ∀ w, d w = 0 → a w = 0 → w = c
  left : ∀ᶠ w in 𝓝 c, b (a w) = w ∧ d w = 0
  right : ∀ᶠ s in 𝓝 (0 : ℝ), a (b s) = s ∧ d (b s) = 0

private theorem angle (c : Circle) : Nonempty (Angle c) := by
  let u (w : Circle) : ℂ := ↑(w / c)
  have hu : Continuous u := continuous_subtypeVal.comp (continuous_id.div_const c)
  have hc : u c = 1 := by simp [u]
  have h : u ⁻¹' Complex.slitPlane ∈ 𝓝 c :=
    (Complex.isOpen_slitPlane.preimage hu).mem_nhds (by simp [hc])
  obtain ⟨ε, hε, hK⟩ := Metric.nhds_basis_closedBall.mem_iff.mp h
  let K := Metric.closedBall c ε
  let f : C(K, ℝ) := ⟨fun w ↦ Complex.arg (u w), continuous_iff_continuousAt.mpr fun w ↦
    ((Complex.continuousAt_arg (hK w.property)).comp hu.continuousAt).comp
      continuous_subtypeVal.continuousAt⟩
  obtain ⟨a, ha⟩ := extend Metric.isClosed_closedBall.isClosedEmbedding_subtypeVal f
  have he (w : Circle) (hw : w ∈ K) : a w = Complex.arg (u w) := congrFun ha ⟨w, hw⟩
  let b : C(ℝ, Circle) := ⟨fun t ↦ Circle.exp t * c, Circle.exp.continuous.mul_const _⟩
  let d : C(Circle, ℝ) := ⟨fun w ↦ max 0 (dist w c - ε / 2), by fun_prop⟩
  have hb : b 0 = c := by simp [b]
  have hl (w : Circle) (hw : w ∈ K) : b (a w) = w := by
    rw [he _ hw]
    change Circle.exp (Complex.arg (↑(w / c) : ℂ)) * c = w
    rw [Circle.exp_arg, div_mul_cancel]
  have hd : ∀ᶠ w in 𝓝 c, d w = 0 ∧ w ∈ K := by
    filter_upwards [Metric.ball_mem_nhds c (half_pos hε)] with w hw
    have hw' := Metric.mem_ball.mp hw
    exact ⟨max_eq_left (by linarith), Metric.mem_closedBall.mpr (by linarith)⟩
  refine ⟨⟨a, b, d, ?_, hb, fun w ↦ le_max_left _ _, ?_, ?_, ?_⟩⟩
  · rw [he _ (Metric.mem_closedBall_self hε.le), hc, Complex.arg_one]
  · intro w hw h0
    have hle := (le_max_right 0 (dist w c - ε / 2)).trans_eq hw
    exact (hl w (Metric.mem_closedBall.mpr (by linarith))).symm.trans (by rw [h0, hb])
  · exact hd.mono fun w hw ↦ ⟨hl w hw.2, hw.1⟩
  · have ht : Tendsto b (𝓝 0) (𝓝 c) := hb ▸ b.continuous.tendsto 0
    filter_upwards [ht.eventually hd,
      Ioo_mem_nhds (neg_lt_zero.mpr Real.pi_pos) Real.pi_pos] with t ht' hπ
    refine ⟨?_, ht'.1⟩
    rw [he _ ht'.2]
    change Complex.arg (↑(Circle.exp t * c / c) : ℂ) = t
    rw [mul_div_cancel_right, Circle.arg_exp hπ.1 hπ.2.le]

private def cut (z : ℝ) := max (-1) (min 1 z)

@[fun_prop] private theorem cont_cut : Continuous cut := by unfold cut; fun_prop

private theorem cut_mem (z : ℝ) : cut z ∈ Icc (-1 : ℝ) 1 :=
  ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩

private theorem cut_id {z : ℝ} (hz : z ∈ Icc (-1 : ℝ) 1) : cut z = z := by
  rw [cut, min_eq_right hz.2, max_eq_right hz.1]

private theorem cut_diff {v w : ℝ} (h : cut w < cut v) : cut v - cut w ≤ v - w := by
  unfold cut at *
  simp only [max_def, min_def] at *
  split_ifs at * <;> linarith

private theorem fixed_unique {r a z w : ℝ} (hr : 0 < r)
    (hz : z = cut (z + a - r * z)) (hw : w = cut (w + a - r * w)) : z = w := by
  wlog h : w ≤ z generalizing w z
  · exact (this hw hz (le_of_not_ge h)).symm
  by_contra hn
  have hlt := h.lt_of_ne (Ne.symm hn)
  have hl := cut_diff (show cut (w + a - r * w) < cut (z + a - r * z) by rwa [← hw, ← hz])
  rw [← hz, ← hw] at hl
  linarith [mul_lt_mul_of_pos_left hlt hr]

private theorem fixed {r a : ℝ} (hr : 0 ≤ r) (hne : r = 0 → a ≠ 0) :
    ∃ z ∈ Icc (-1 : ℝ) 1, ∀ w, w = cut (w + a - r * w) ↔ w = z := by
  rcases hr.eq_or_lt with h | h
  · have hn := hne h.symm
    subst r
    rcases lt_or_gt_of_ne hn with ha | ha
    · refine ⟨-1, by constructor <;> norm_num, fun w ↦ ?_⟩
      simp only [cut, max_def, min_def]
      split_ifs <;> constructor <;> intro <;> linarith
    · refine ⟨1, by constructor <;> norm_num, fun w ↦ ?_⟩
      simp only [cut, max_def, min_def]
      split_ifs <;> constructor <;> intro <;> linarith
  · obtain ⟨z, hz⟩ : ∃ z, z = cut (z + a - r * z) := by
      by_cases hl : a ≤ -r
      · exact ⟨-1, (max_eq_left ((min_le_right _ _).trans (by linarith))).symm⟩
      by_cases hu : r ≤ a
      · refine ⟨1, ?_⟩
        rw [cut, min_eq_left (by linarith), max_eq_right (by norm_num)]
      refine ⟨a / r, ?_⟩
      rw [mul_div_cancel₀ _ h.ne', add_sub_cancel_right, cut_id]
      exact ⟨(le_div_iff₀ h).mpr (by linarith), (div_le_iff₀ h).mpr (by linarith)⟩
    refine ⟨z, hz.symm ▸ cut_mem _, fun w ↦ ⟨fun hw ↦ fixed_unique h hw hz, ?_⟩⟩
    rintro rfl
    exact hz

/-- Local connectedness at a singleton fiber of a compact monotone graph. -/
private theorem off {Y : Type} [TopologicalSpace Y] [T2Space Y] [CompactSpace Y]
    [LocallyConnectedSpace Y] (a : Y) (R : Set (Y × ℝ)) (hc : IsClosed R)
    (full : ∀ z, (a, z) ∈ R ↔ z ∈ Icc (-1 : ℝ) 1)
    (single : ∀ y, y ≠ a → ∃ z ∈ Icc (-1 : ℝ) 1, ∀ u, (y, u) ∈ R ↔ u = z)
    (p : R) (hp : p.val.1 ≠ a) (U : Set R) (hu : U ∈ 𝓝 p) :
    ∃ V ∈ 𝓝 p, IsPreconnected V ∧ V ⊆ U := by
  let F : C(R, Y) := ⟨fun s ↦ s.val.1, continuous_subtypeVal.fst⟩
  have : CompactSpace R := by
    apply isCompact_iff_compactSpace.mp
    refine (isCompact_univ.prod (isCompact_Icc (a := (-1 : ℝ)) (b := 1))).of_isClosed_subset
      hc ?_
    rintro ⟨y, z⟩ hz
    refine ⟨trivial, ?_⟩
    by_cases h : y = a
    · subst y
      exact (full z).mp hz
    obtain ⟨v, hv, he⟩ := single y h
    exact ((he _).mp hz).symm ▸ hv
  have unique (y : Y) (hy : y ≠ a) : (F ⁻¹' {y}).Subsingleton := by
    obtain ⟨z, -, he⟩ := single y hy
    rintro ⟨⟨w, s⟩, hs⟩ (rfl : w = y) ⟨⟨v, t⟩, ht⟩ (rfl : v = w)
    exact Subtype.ext (Prod.ext rfl (((he _).mp hs).trans ((he _).mp ht).symm))
  have conn : HasConnectedFibers F := by
    intro y
    by_cases hy : y = a
    · subst y
      apply IsInducing.subtypeVal.isPreconnected_image.mp
      have e : Subtype.val '' (F ⁻¹' {a}) = {a} ×ˢ Icc (-1 : ℝ) 1 := by
        ext point
        constructor
        · rintro ⟨⟨⟨w, z⟩, hz⟩, hw, rfl⟩
          change w = a at hw
          subst w
          exact ⟨rfl, (full _).mp hz⟩
        · obtain ⟨w, z⟩ := point
          rintro ⟨(rfl : w = a), hz⟩
          exact ⟨⟨_, (full z).mpr hz⟩, rfl, rfl⟩
      rw [e]
      exact isPreconnected_singleton.prod isPreconnected_Icc
    exact (unique y hy).isPreconnected
  have surj : Function.Surjective F := by
    intro y
    by_cases hy : y = a
    · subst y
      exact ⟨⟨_, (full 0).mpr (by constructor <;> norm_num)⟩, rfl⟩
    obtain ⟨z, -, he⟩ := single y hy
    exact ⟨⟨_, (he z).mpr rfl⟩, rfl⟩
  have hn := F.continuous.isClosedMap.eventually_nhds_fiber (p := fun x ↦ x ∈ U) (F p)
    (fun q hq ↦ by rw [unique _ hp hq (show p ∈ F ⁻¹' {F p} from rfl)]; exact hu)
  obtain ⟨V, hv, hvp, hs⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (inferInstance : LocallyConnectedSpace Y) (F p) _ hn
  exact ⟨F ⁻¹' V, F.continuous.continuousAt.preimage_mem_nhds hv,
    isPreconnected_preimage_of_connectedFibers F.continuous.isClosedMap conn hvp
      (fun y _ ↦ surj y), fun q hq ↦ hs hq q rfl⟩

private theorem nearChart {Y W : Type} [TopologicalSpace Y] [TopologicalSpace W]
    [LocallyConnectedSpace W] {R : Set Y} (p : R) (e : C(W, Y)) (g : C(Y, W))
    (hin : ∀ᶠ x in 𝓝 (g p.val), e x ∈ R)
    (hleft : ∀ᶠ q in 𝓝 p, e (g q.val) = q.val) (U : Set R) (hu : U ∈ 𝓝 p) :
    ∃ V ∈ 𝓝 p, IsPreconnected V ∧ V ⊆ U := by
  rw [nhds_subtype, mem_comap] at hu
  obtain ⟨A, ha, hs⟩ := hu
  have hn : e ⁻¹' A ∈ 𝓝 (g p.val) :=
    e.continuous.continuousAt.preimage_mem_nhds (hleft.self_of_nhds.symm ▸ ha)
  obtain ⟨V, hv, hc, hsub⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (inferInstance : LocallyConnectedSpace W) _ _ (inter_mem hn hin)
  have hi : e '' V ⊆ R := by
    rintro _ ⟨w, hw, rfl⟩
    exact (hsub hw).2
  refine ⟨Subtype.val ⁻¹' (e '' V), ?_, ?_, ?_⟩
  · have hg := (g.continuous.comp continuous_subtypeVal).continuousAt.preimage_mem_nhds hv
    filter_upwards [hg, hleft] with q hq he
    exact ⟨_, hq, he⟩
  · apply IsInducing.subtypeVal.isPreconnected_image.mp
    rw [image_preimage_eq_inter_range, Subtype.range_val, inter_eq_self_of_subset_left hi]
    exact hc.image e e.continuous.continuousOn
  · rintro q ⟨w, hw, he⟩
    apply hs
    change q.val ∈ A
    rw [← he]
    exact (hsub hw).1

/-- The data controlling the size and position of an interval insertion. -/
private structure Setup (X : Stage) (a : X × Circle) where
  A : Angle a.2
  r : C(X, ℝ)
  h : C(X, ℝ)
  r0 : r a.1 = 0
  rpos : ∀ x, x ≠ a.1 → 0 < r x
  h0 : h a.1 = 0

namespace Setup

variable {X : Stage} {a : X × Circle}

private def radius (D : Setup X a) : C(X × Circle, ℝ) := ⟨fun y ↦ D.r y.1 + D.A.d y.2, by fun_prop⟩

private def scale (D : Setup X a) : C((X × Circle) × ℝ, ℝ) :=
  ⟨fun p ↦ p.2 + (D.A.a p.1.2 - D.h p.1.1) - D.radius p.1 * p.2, by fun_prop⟩

private def graph (D : Setup X a) := {p : (X × Circle) × ℝ | p.2 = cut (D.scale p)}

private theorem closed (D : Setup X a) : IsClosed D.graph :=
  isClosed_eq continuous_snd (cont_cut.comp D.scale.continuous)

private theorem at_center (D : Setup X a) (z : ℝ) : D.scale (a, z) = z := by
  have hd := D.A.left.self_of_nhds.2
  simp [scale, radius, D.r0, D.h0, D.A.a0, hd]

private theorem full (D : Setup X a) (z : ℝ) : (a, z) ∈ D.graph ↔ z ∈ Icc (-1 : ℝ) 1 := by
  change z = cut (D.scale (a, z)) ↔ _
  rw [D.at_center]
  exact ⟨fun hz ↦ hz.symm ▸ cut_mem _, fun h ↦ (cut_id h).symm⟩

private theorem single (D : Setup X a) (y : X × Circle) (hy : y ≠ a) :
    ∃ z ∈ Icc (-1 : ℝ) 1, ∀ u, (y, u) ∈ D.graph ↔ u = z := by
  have hd := D.A.nonneg y.2
  by_cases hx : y.1 = a.1
  · apply fixed (r := D.radius y) (a := D.A.a y.2 - D.h y.1)
    · simpa [radius, hx, D.r0] using hd
    · simp only [radius, ContinuousMap.coe_mk, hx, D.r0, D.h0, zero_add, sub_zero]
      exact fun h e ↦ hy (Prod.ext hx (D.A.unique _ h e))
  · have hp : 0 < D.radius y := add_pos_of_pos_of_nonneg (D.rpos y.1 hx) hd
    exact fixed hp.le (a := D.A.a y.2 - D.h y.1) (fun h ↦ (hp.ne' h).elim)

private def adjust (D : Setup X a) : C(X × ℝ, ℝ) :=
  ⟨fun p ↦ D.h p.1 + D.r p.1 * cut p.2 + p.2 - cut p.2, by fun_prop⟩

private def chart (D : Setup X a) : C(X × ℝ, (X × Circle) × ℝ) :=
  ⟨fun p ↦ ((p.1, D.A.b (D.adjust p)), cut p.2), by fun_prop⟩

private def read (D : Setup X a) : C((X × Circle) × ℝ, X × ℝ) :=
  ⟨fun p ↦ (p.1.1, D.scale p), by fun_prop⟩

private theorem adjust_zero (D : Setup X a) {z : ℝ} (hz : z ∈ Icc (-1 : ℝ) 1) :
    D.adjust (a.1, z) = 0 := by
  simp [adjust, D.h0, D.r0, cut_id hz]

private theorem chart_center (D : Setup X a) {z : ℝ} (hz : z ∈ Icc (-1 : ℝ) 1) :
    D.chart (a.1, z) = (a, z) := by
  simp [chart, D.adjust_zero hz, D.A.b0, cut_id hz]

private theorem chart_in (D : Setup X a) {z : ℝ} (hz : z ∈ Icc (-1 : ℝ) 1) :
    ∀ᶠ p in 𝓝 (a.1, z), D.chart p ∈ D.graph := by
  have ht := D.adjust.continuous.tendsto (a.1, z)
  rw [D.adjust_zero hz] at ht
  filter_upwards [ht.eventually D.A.right] with p hp
  have he : D.scale (D.chart p) = p.2 := by
    change cut p.2 + (D.A.a (D.A.b (D.adjust p)) - D.h p.1) -
      (D.r p.1 + D.A.d (D.A.b (D.adjust p))) * cut p.2 = p.2
    rw [hp.1, hp.2]
    simp only [adjust, ContinuousMap.coe_mk]
    ring
  change cut p.2 = cut (D.scale (D.chart p))
  rw [he]

private theorem chart_left (D : Setup X a) {p : D.graph} (hp : p.val.1 = a) :
    ∀ᶠ q in 𝓝 p, D.chart (D.read q.val) = q.val := by
  have ht0 : Continuous (fun q : D.graph ↦ q.val.1.2) := by fun_prop
  have ht := ht0.tendsto p
  change Tendsto (fun q : D.graph ↦ q.val.1.2) (𝓝 p) (𝓝 p.val.1.2) at ht
  rw [hp] at ht
  filter_upwards [ht.eventually D.A.left] with q hq
  have hcut : cut (D.scale q.val) = q.val.2 := q.property.symm
  have he : D.adjust (D.read q.val) = D.A.a q.val.1.2 := by
    change D.h q.val.1.1 + D.r q.val.1.1 * cut (D.scale q.val) + D.scale q.val -
      cut (D.scale q.val) = _
    rw [hcut]
    simp only [scale, radius, ContinuousMap.coe_mk, hq.2]
    ring
  exact Prod.ext (Prod.ext rfl (by
    change D.A.b (D.adjust (D.read q.val)) = _
    rw [he, hq.1])) hcut

private theorem loc (D : Setup X a) : LocallyConnectedSpace D.graph := by
  have : LocallyConnectedSpace Circle :=
    (Circle.isCoveringMap_exp.isQuotientMap (fun z ↦ ⟨_, Circle.exp_arg z⟩)).locallyConnectedSpace
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro p U hu
  by_cases hp : p.val.1 = a
  · apply nearChart p D.chart D.read _ (D.chart_left hp) U hu
    obtain ⟨⟨w, z⟩, hz⟩ := p
    change w = a at hp
    subst w
    change ∀ᶠ q in 𝓝 (a.1, D.scale (a, z)), D.chart q ∈ D.graph
    rw [D.at_center]
    exact D.chart_in ((D.full _).mp hz)
  · exact off a D.graph D.closed D.full D.single p hp U hu

private def split (D : Setup X a) : Split a :=
  ⟨D.graph, D.closed, D.full, D.single, D.loc⟩

private theorem dense (D : Setup X a) {v : ℕ → X}
    (hv : Tendsto v atTop (𝓝 a.1)) (hne : ∀ n, v n ≠ a.1) :
    D.graph ⊆ closure {p | p ∈ D.graph ∧ p.1 ≠ a} := by
  rintro ⟨y, z⟩ hz
  by_cases hy : y = a
  · subst y
    have h := (D.full _).mp hz
    have ht : Tendsto (fun n ↦ (v n, z)) atTop (𝓝 (a.1, z)) := hv.prodMk_nhds tendsto_const_nhds
    have hc := (D.chart.continuous.tendsto _).comp ht
    rw [D.chart_center h] at hc
    refine mem_closure_of_tendsto hc ?_
    filter_upwards [ht.eventually (D.chart_in h)] with n hn
    exact ⟨hn, fun e ↦ hne n (congrArg Prod.fst e)⟩
  exact subset_closure ⟨hz, hy⟩

private theorem test (D : Setup X a) {y : X × Circle} {z w : ℝ}
    (hy : y.1 ≠ a.1) (hz : z ∈ Icc (-1 : ℝ) 1)
    (he : D.h y.1 = D.A.a y.2 - D.radius y * z) (hw : (y, w) ∈ D.graph) :
    w = z := by
  have hr : 0 < D.radius y := add_pos_of_pos_of_nonneg (D.rpos y.1 hy) (D.A.nonneg y.2)
  refine fixed_unique hr (a := D.A.a y.2 - D.h y.1) hw ?_
  rw [he, sub_sub_cancel, add_sub_cancel_right, cut_id hz]

end Setup

private theorem zeroRadius (X : Stage) (x : X) :
    ∃ r : C(X, ℝ), r x = 0 ∧ ∀ y, y ≠ x → 0 < r y := by
  obtain ⟨g, hg, -, -, hb⟩ := exists_continuous_one_zero_of_isCompact_of_isGδ
    (isCompact_singleton (x := x)) (IsGδ.singleton x) isClosed_empty (disjoint_empty _)
  have he (y : X) : y = x ↔ g y = 1 := Set.ext_iff.mp hg y
  refine ⟨⟨fun y ↦ 1 - g y, continuous_const.sub g.continuous⟩, ?_, fun y hy ↦ ?_⟩
  · exact sub_eq_zero.mpr ((he x).mp rfl).symm
  · exact sub_pos.mpr ((hb y).2.lt_of_ne (fun h ↦ hy ((he y).mpr h)))

private def sign (n : ℕ) : ℝ := if n % 2 = 0 then 1 else -1

private theorem sign_mem (n : ℕ) : sign n ∈ Icc (-1 : ℝ) 1 := by
  unfold sign
  split <;> constructor <;> norm_num

private theorem no_limit (z : ℝ) (h : Tendsto sign atTop (𝓝 z)) : False := by
  have h0 : Tendsto (fun n : ℕ ↦ 2 * n) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ by change n ≤ 2 * n; omega) tendsto_id
  have h1 : Tendsto (fun n : ℕ ↦ 2 * n + 1) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ by change n ≤ 2 * n + 1; omega) tendsto_id
  have hz0 : z = 1 := tendsto_nhds_unique (h.comp h0) (by
    simp [Function.comp_def, sign])
  have hz1 : z = -1 := tendsto_nhds_unique (h.comp h1) (by
    simp [Function.comp_def, sign, Nat.add_mod])
  linarith

private theorem mul_sign {f : ℕ → ℝ} (hf : Tendsto f atTop (𝓝 0)) :
    Tendsto (fun n ↦ f n * sign n) atTop (𝓝 0) := by
  have hn : Tendsto (fun n ↦ -f n) atTop (𝓝 0) := by simpa using hf.neg
  intro S hs
  change ∀ᶠ n in atTop, f n * sign n ∈ S
  filter_upwards [hf.eventually hs, hn.eventually hs] with n h h'
  unfold sign
  split
  · simpa using h
  · simpa using h'

/-- Inserting one interval suffices to block a lift of a path tested by a sequence
with distinct first coordinates. The inserted interval lies in the closure of the
remaining graph. -/
theorem obstruct (X : Stage) (γ : C(I, X × Circle)) (t : I) (u : ℕ → I)
    (hu : Tendsto u atTop (𝓝 t)) (hinj : Function.Injective (fun n ↦ (γ (u n)).1))
    (hne : ∀ n, (γ (u n)).1 ≠ (γ t).1) :
    ∃ S : Split (γ t), (S.R ⊆ closure {p | p ∈ S.R ∧ p.1 ≠ γ t}) ∧
      ¬∃ f : C(I, ℝ), ∀ s, (γ s, f s) ∈ S.R := by
  obtain ⟨A⟩ := angle (γ t).2
  obtain ⟨r, hr, hp⟩ := zeroRadius X (γ t).1
  let v n := γ (u n)
  have hv : Tendsto v atTop (𝓝 (γ t)) := (γ.continuous.tendsto t).comp hu
  have hx := (continuous_fst.tendsto (γ t)).comp hv
  have hc := (continuous_snd.tendsto (γ t)).comp hv
  have ha : Tendsto (fun n ↦ A.a (v n).2) atTop (𝓝 0) := by
    simpa only [A.a0, Function.comp_def] using (A.a.continuous.tendsto _).comp hc
  let R n := r (v n).1 + A.d (v n).2
  have hR : Tendsto R atTop (𝓝 0) := by
    simpa only [R, Function.comp_def, hr, A.left.self_of_nhds.2, add_zero] using
      ((r.continuous.tendsto _).comp hx).add ((A.d.continuous.tendsto _).comp hc)
  have ht : Tendsto (fun n ↦ A.a (v n).2 - R n * sign n) atTop (𝓝 0) := by
    simpa only [sub_zero] using ha.sub (mul_sign hR)
  obtain ⟨h, h0, he⟩ := interpolate X hx hinj hne ht
  let D : Setup X (γ t) := ⟨A, r, h, hr, hp, h0⟩
  refine ⟨D.split, D.dense hx hne, ?_⟩
  rintro ⟨f, hf⟩
  apply no_limit (f t)
  exact ((f.continuous.tendsto t).comp hu).congr (fun n ↦
    D.test (y := v n) (hne n) (sign_mem n) (he n) (hf (u n)))

end TopologyByExample.Pathless
