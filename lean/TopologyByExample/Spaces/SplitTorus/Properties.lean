/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SplitTorus.Interchange
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.RingTheory.Localization.Integral
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Compactness.Lindelof

/-!
# The split torus for a transcendental slope

We collect the properties of the torus in which every point is split into two sides along a linear
foliation of transcendental slope.

The space is homogeneous, compact, Hausdorff and connected, but not metrizable, and some points
cannot be interchanged. The translation along the leaves by one has infinite order and no fixed
points. A motion along the leaves with a speed that vanishes at the origin is a homeomorphism that
fixes some points and moves others, so the space is not uniquely homogeneous. The images of the two
sides of a point under a homeomorphism are opposite sides of one leaf. Hence a countable dense set
of upper sides is not equivalent to a countable dense set that contains both sides of its points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.SplitTorus

variable {α : ℝ}

/-- Every basic neighbourhood contains both sides of all points of a ball. -/
theorem exists_ball (hα : |α| ≤ 1) (z : T) (i : Bool) {ε : ℝ} (hε : 0 < ε) :
    ∃ (y : T) (δ : ℝ), 0 < δ ∧ ∀ w, ‖w - y‖ < δ → ∀ j, pt α w j ∈ box α z i ε := by
  refine ⟨z + up (sg i * (ε / 2)), ε / 8, by linarith, fun w hw j ↦ ?_⟩
  obtain ⟨s, t, hs, ht, h⟩ := exists_combination hα (w - (z + up (sg i * (ε / 2))))
  have h1 : |sg i * t| ≤ ε / 4 := by
    rw [abs_mul, abs_sg, one_mul]
    linarith
  have h2 := abs_le.1 h1
  refine ⟨s, ε / 2 + sg i * t, by linarith, by linarith, by linarith, ?_, fun h3 ↦ by linarith⟩
  have h3 : sg i * (ε / 2 + sg i * t) = sg i * (ε / 2) + t := by
    linear_combination t * sg_mul_self i
  change w = _
  rw [h3, map_add, sub_eq_iff_eq_add.1 h]
  abel

/-- Every leaf comes arbitrarily close to every point of the torus. -/
theorem exists_vec_near (hα : Irrational α) (w : T) {δ : ℝ} (hδ : 0 < δ) :
    ∃ s, ‖vec α s - w‖ < δ := by
  obtain ⟨a, ha⟩ := QuotientAddGroup.mk_surjective w.1
  obtain ⟨b, hb⟩ := QuotientAddGroup.mk_surjective w.2
  have hw : w = vec α a + up (b - α * a) := by
    refine Prod.ext ?_ ?_
    · change w.1 = (a : UnitAddCircle) + 0
      rw [add_zero]
      exact ha.symm
    · change w.2 = ((α * a : ℝ) : UnitAddCircle) + ((b - α * a : ℝ) : UnitAddCircle)
      rw [← AddCircle.coe_add, add_sub_cancel]
      exact hb.symm
  have hc : Continuous fun x : ℝ ↦ ‖up x - up (b - α * a)‖ :=
    (continuous_up.sub continuous_const).norm
  obtain ⟨x, hxh, hx⟩ := (dense_heights hα).exists_mem_open
    (hc.isOpen_preimage _ (isOpen_Iio (a := δ))) ⟨b - α * a, by simpa using hδ⟩
  obtain ⟨s, hs⟩ := up_of_mem hxh
  refine ⟨a + s, ?_⟩
  rw [map_add, ← hs, hw, add_sub_add_left_eq_sub]
  exact hx

/-- The space is connected, because every leaf is dense. -/
theorem preconnectedSpace (hα : Irrational α) (hα' : |α| ≤ 1) : PreconnectedSpace (Pt α) := by
  have h1 : IsPreconnected (range fun s : ℝ ↦ pt α (0 + vec α s) true) :=
    isPreconnected_range (continuous_leaf 0 true)
  have h2 : Dense (range fun s : ℝ ↦ pt α (0 + vec α s) true) := by
    refine dense_iff_inter_open.2 fun U hU ⟨p, hp⟩ ↦ ?_
    obtain ⟨ε, hε, hεU⟩ := isOpen_iff.1 hU p.1 p.2 hp
    obtain ⟨y, δ, hδ, h⟩ := exists_ball hα' p.1 p.2 hε
    obtain ⟨s, hs⟩ := exists_vec_near hα y hδ
    exact ⟨_, hεU (h (0 + vec α s) (by rwa [zero_add]) true), s, rfl⟩
  exact ⟨h2.closure_eq ▸ h1.closure⟩

/-- The space is not metrizable: uncountably many points of one vertical circle would need different
members of a countable base. -/
theorem not_metrizableSpace (hα : |α| ≤ 1) : ¬MetrizableSpace (Pt α) := by
  intro h
  have := compactSpace hα
  let := metrizableSpaceMetric (Pt α)
  have : SecondCountableTopology (Pt α) := inferInstance
  let I := Ioo (0 : ℝ) (1 / 2)
  choose B hB hpB hBb using fun t : I ↦ (isBasis_countableBasis (Pt α)).exists_subset_of_mem_open
    (mem_box (α := α) (up t) true (by norm_num : (0 : ℝ) < 1 / 4)) (isOpen_box _ _ _)
  have key {t t' : I} (h : pt α (up t) true ∈ box α (up t') true (1 / 4)) :
      (t' : ℝ) ≤ t := by
    obtain ⟨s, r, h1, h2, h3, h4, -⟩ := h
    change up (t : ℝ) = _ at h4
    have h5 : vec α s + up (r - (t - t')) = 0 := by
      have h6 : up ((t : ℝ) - t') = vec α s + up r := by
        rw [map_sub, h4, sg, one_mul]
        abel
      rw [map_sub, h6]
      abel
    have h7 : |r - (t - t')| < 3 / 4 := by
      rw [abs_lt]
      constructor <;> linarith [t.property.1, t.property.2, t'.property.1, t'.property.2]
    linarith [(small (by linarith) h5).2]
  have hi : Function.Injective fun t : I ↦ (⟨B t, hB t⟩ : countableBasis (Pt α)) := by
    intro t t' h
    have h1 : B t = B t' := congrArg Subtype.val h
    exact Subtype.ext (le_antisymm (key (hBb t (h1 ▸ hpB t'))) (key (hBb t' (h1 ▸ hpB t))))
  have := (countable_countableBasis (Pt α)).to_subtype
  have h1 : (I : Set ℝ).Countable := hi.countable
  have h2 := Cardinal.mk_le_aleph0_iff.mpr h1.to_subtype
  rw [Cardinal.mk_Ioo_real (by norm_num)] at h2
  exact h2.not_gt Cardinal.aleph0_lt_continuum

/-- The translation by one along the leaves. -/
@[expose] def step (α : ℝ) : Pt α ≃ₜ Pt α := translate α (vec α 1)

theorem step_iterate (n : ℕ) (p : Pt α) : (step α)^[n] p = pt α (p.1 + vec α n) p.2 := by
  induction n with
  | zero => exact Prod.ext (by simp [pt]) rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih]
    refine Prod.ext ?_ rfl
    change p.1 + vec α n + vec α 1 = p.1 + vec α (n + 1 : ℕ)
    rw [Nat.cast_succ, map_add, add_assoc]

/-- The homeomorphism group is not periodic. -/
theorem not_torsion (hα : Irrational α) : ¬TorsionHomeomorphismGroup (Pt α) := by
  intro h
  obtain ⟨n, hn, h1⟩ := h.out (step α)
  have h2 := congrArg Prod.fst ((step_iterate n (pt α 0 true)).symm.trans (congrFun h1 _))
  have h3 : vec α n = 0 := add_eq_left.1 h2
  exact hn.ne' (Nat.cast_eq_zero.1 (vec_eq_zero hα h3))

/-- The translation by one along the leaves has no fixed points. -/
theorem not_fixedPoint (hα : Irrational α) : ¬HomeomorphismFixedPointProperty (Pt α) := by
  intro h
  obtain ⟨p, hp⟩ := h.out (step α)
  have h1 : p.1 + vec α 1 = p.1 := congrArg Prod.fst hp
  exact one_ne_zero (vec_eq_zero hα (add_eq_left.1 h1))

/-! ### A motion with variable speed -/

/-- The length of the motion of a point along its leaf. -/
def speed (z : T) : ℝ := ‖z.1‖ / 2

theorem abs_speed_sub_le (z : T) (s t : ℝ) : |speed (z + vec α s + up t) - speed z| ≤ |s| / 2 := by
  have h1 : (z + vec α s + up t).1 = z.1 + (s : UnitAddCircle) := add_zero _
  have h2 : ‖(s : UnitAddCircle)‖ ≤ |s| := by
    rw [UnitAddCircle.norm_eq]
    simpa using round_le s 0
  have h3 := abs_norm_sub_norm_le (z.1 + (s : UnitAddCircle)) z.1
  rw [add_sub_cancel_left] at h3
  rw [speed, speed, h1, ← sub_div, abs_div, abs_two]
  linarith

/-- The motion of every point along its leaf by its speed. -/
def push (p : Pt α) : Pt α := pt α (p.1 + vec α (speed p.1)) p.2

theorem continuous_push : Continuous (push (α := α)) := by
  refine continuous_def.mpr fun U hU z i h ↦ ?_
  obtain ⟨ε, hε, h'⟩ := isOpen_iff.mp hU _ _ h
  replace h' : box α (z + vec α (speed z)) i ε ⊆ U := h'
  refine ⟨ε / 2, half_pos hε, ?_⟩
  rintro p ⟨s, t, h1, h2, h3, h4, h5⟩
  have h6 := abs_speed_sub_le (α := α) z s (sg i * t)
  rw [← h4] at h6
  refine h' ⟨s + (speed p.1 - speed z), t, ?_, h2, by linarith, ?_, h5⟩
  · linarith [abs_add_le s (speed p.1 - speed z)]
  · change p.1 + vec α (speed p.1) = _
    rw [map_add, map_sub]
    nth_rw 1 [h4]
    abel

theorem bijective_push : Function.Bijective (push (α := α)) := by
  refine ⟨fun p q h ↦ ?_, fun q ↦ ?_⟩
  · have h1 : p.1 + vec α (speed p.1) = q.1 + vec α (speed q.1) := congrArg Prod.fst h
    have h2 : q.1 = p.1 + vec α (speed p.1 - speed q.1) + up 0 := by
      rw [map_sub, map_zero, add_zero, ← add_sub_assoc, h1, add_sub_cancel_right]
    have h3 := abs_speed_sub_le (α := α) p.1 (speed p.1 - speed q.1) 0
    rw [← h2, abs_sub_comm] at h3
    have h4 : speed p.1 - speed q.1 = 0 :=
      abs_eq_zero.1 (le_antisymm (by linarith) (abs_nonneg _))
    rw [h4, map_zero, map_zero, add_zero, add_zero] at h2
    exact Prod.ext h2.symm (congrArg Prod.snd h : (push p).2 = (push q).2)
  · have hc : Continuous fun s : ℝ ↦ s - speed (q.1 - vec α s) :=
      continuous_id.sub ((continuous_fst.comp
        (continuous_const.sub (continuous_vec α))).norm.div_const 2)
    have h0 : (0 : ℝ) - speed (q.1 - vec α 0) ≤ 0 := by
      have := norm_nonneg (q.1 - vec α 0).1
      rw [speed]
      linarith
    have h1 : 0 ≤ (1 : ℝ) - speed (q.1 - vec α 1) := by
      have := AddCircle.norm_le_half_period 1 (x := (q.1 - vec α 1).1) one_ne_zero
      rw [abs_one] at this
      rw [speed]
      linarith
    obtain ⟨s, -, hs⟩ := intermediate_value_Icc zero_le_one hc.continuousOn ⟨h0, h1⟩
    refine ⟨pt α (q.1 - vec α s) q.2, Prod.ext ?_ rfl⟩
    change q.1 - vec α s + vec α (speed (q.1 - vec α s)) = q.1
    rw [← sub_eq_zero.1 hs, sub_add_cancel]

/-- Some homeomorphism fixes a point and moves another one, so the space is not uniquely
homogeneous. -/
theorem not_uniquelyHomogeneous (hα : Irrational α) (hα' : |α| ≤ 1) :
    ¬UniquelyHomogeneousSpace (Pt α) := by
  intro h
  have := compactSpace hα'
  have := t2Space α
  let f : Pt α ≃ₜ Pt α :=
    continuous_push.homeoOfEquivCompactToT2 (f := .ofBijective push bijective_push)
  have hf (p : Pt α) : f p = push p := rfl
  have h0 : f (pt α 0 true) = pt α 0 true := by
    rw [hf]
    refine Prod.ext ?_ rfl
    change 0 + vec α (speed 0) = 0
    rw [speed, Prod.fst_zero, norm_zero, zero_div, map_zero, add_zero]
  have h1 := (h.out (pt α 0 true) (pt α 0 true)).unique h0 (y₂ := .refl _) rfl
  let z : T := (((1 / 2 : ℝ) : UnitAddCircle), 0)
  have h2 : push (pt α z true) = pt α z true := (hf _).symm.trans (DFunLike.congr_fun h1 _)
  have h3 : vec α (speed z) = 0 := add_eq_left.1 (congrArg Prod.fst h2 : z + _ = z)
  have h4 : ‖((1 / 2 : ℝ) : UnitAddCircle)‖ = 1 / 2 := by
    have h5 := AddCircle.norm_half_period_eq (p := (1 : ℝ))
    rwa [abs_one] at h5
  have h5 : speed z = 1 / 4 := by
    change ‖((1 / 2 : ℝ) : UnitAddCircle)‖ / 2 = _
    rw [h4]
    norm_num
  rw [h5] at h3
  exact absurd (vec_eq_zero hα h3) (by norm_num)

/-! ### Countable dense sets -/

/-- A homeomorphism maps the two sides of a point to different sides. -/
theorem side_ne (hα : Irrational α) (hα' : |α| ≤ 1) (f : Pt α ≃ₜ Pt α) (z : T) :
    (f (pt α z false)).2 ≠ (f (pt α z true)).2 := by
  intro h
  obtain ⟨j, hj, -⟩ := displacement hα hα' f.continuous z abs_one
  obtain ⟨θ, -, -, h1⟩ := exists_leaf_map f.symm.continuous (f (pt α z true)).1
    (f (pt α z true)).2
  have h2 : pt α ((f (pt α z true)).1 + vec α j) (f (pt α z true)).2 = f (pt α z false) :=
    Prod.ext hj.symm h.symm
  have h3 : f.symm (pt α (f (pt α z true)).1 (f (pt α z true)).2) = pt α z true :=
    f.symm_apply_apply _
  have h4 := h1 j
  rw [h2, h3, f.symm_apply_apply] at h4
  exact absurd (congrArg Prod.snd h4) (by simp [pt])

/-- The space is not countable dense homogeneous. -/
theorem not_cdh (hα : Irrational α) (hα' : |α| ≤ 1) :
    ¬CountableDenseHomogeneousSpace (Pt α) := by
  intro h
  obtain ⟨K, hK, hKd⟩ := exists_countable_dense T
  let D₁ : Set (Pt α) := {p | p.1 ∈ K ∧ p.2 = true}
  let D₂ : Set (Pt α) := {p | p.1 ∈ K}
  have hsub : D₁ ⊆ D₂ := fun p hp ↦ hp.1
  have hc : D₂.Countable := by
    have : D₂ = K ×ˢ (univ : Set Bool) := Set.ext fun p ↦ ⟨fun hp ↦ ⟨hp, trivial⟩, fun hp ↦ hp.1⟩
    rw [this]
    exact hK.prod countable_univ
  have hd : Dense D₁ := by
    refine dense_iff_inter_open.2 fun U hU ⟨p, hp⟩ ↦ ?_
    obtain ⟨ε, hε, hεU⟩ := isOpen_iff.1 hU p.1 p.2 hp
    obtain ⟨y, δ, hδ, h⟩ := exists_ball hα' p.1 p.2 hε
    obtain ⟨w, hwK, hw⟩ := hKd.exists_mem_open (Metric.isOpen_ball (x := y) (ε := δ))
      ⟨y, Metric.mem_ball_self hδ⟩
    exact ⟨pt α w true, hεU (h w (by rwa [← dist_eq_norm]) true), hwK, rfl⟩
  obtain ⟨f, hf⟩ := h.out D₁ D₂ (hc.mono hsub) hd hc (hd.mono hsub)
  obtain ⟨w, hw⟩ := hKd.nonempty
  have h1 (i : Bool) : (f.symm (pt α w i)).2 = true := by
    obtain ⟨p, hp, hpw⟩ : pt α w i ∈ f '' D₁ := hf ▸ (show w ∈ K from hw)
    rw [← hpw, f.symm_apply_apply]
    exact hp.2
  exact side_ne hα hα' f.symm w ((h1 false).trans (h1 true).symm)

end SplitTorus

open SplitTorus

/-- The split torus for a transcendental slope between zero and one. -/
@[expose] def TranscendentalSplitTorus : Type := Pt exists_transcendental.choose

namespace TranscendentalSplitTorus

instance : TopologicalSpace TranscendentalSplitTorus :=
  inferInstanceAs (TopologicalSpace (Pt exists_transcendental.choose))

instance : Nonempty TranscendentalSplitTorus := ⟨pt _ 0 true⟩

private theorem trans : Transcendental ℤ exists_transcendental.choose :=
  exists_transcendental.choose_spec.1

private theorem irr : Irrational exists_transcendental.choose :=
  Transcendental.irrational fun h ↦ trans ((IsFractionRing.isAlgebraic_iff ℤ ℚ ℝ).mpr h)

private theorem le : |exists_transcendental.choose| ≤ 1 := by
  rw [abs_of_pos exists_transcendental.choose_spec.2.1]
  exact exists_transcendental.choose_spec.2.2.le

/-- The space is Hausdorff. -/
theorem t2 : T2Space TranscendentalSplitTorus := t2Space _

/-- The space is compact. -/
theorem compact : CompactSpace TranscendentalSplitTorus := compactSpace le

/-- The space is connected. -/
theorem preconnected : PreconnectedSpace TranscendentalSplitTorus := preconnectedSpace irr le

/-- A continuous map sends every leaf to a leaf on one side, along a continuous function. -/
theorem leaves {f : TranscendentalSplitTorus → TranscendentalSplitTorus} (hf : Continuous f)
    (z : T) (i : Bool) : ∃ θ : ℝ → ℝ, Continuous θ ∧ θ 0 = 0 ∧
      ∀ s, f (pt exists_transcendental.choose (z + vec exists_transcendental.choose s) i) =
        pt exists_transcendental.choose ((f (pt exists_transcendental.choose z i)).1 +
          vec exists_transcendental.choose (θ s)) (f (pt exists_transcendental.choose z i)).2 :=
  exists_leaf_map (α := exists_transcendental.choose) hf z i

/-- A continuous map sends the two sides of a point to points over one leaf. For the points of some
interval on the transversal circle, the displacement along the leaf is small. -/
theorem two_sides {f : TranscendentalSplitTorus → TranscendentalSplitTorus} (hf : Continuous f) :
    (∀ z : T, ∃ j, (f (pt exists_transcendental.choose z false)).1 =
      (f (pt exists_transcendental.choose z true)).1 + vec exists_transcendental.choose j) ∧
    ∀ ε > 0, ε ≤ 1 / 4 → ∃ a b : ℝ, a < b ∧ ∀ t ∈ Ioo a b, ∃ j, |j| ≤ 2 * ε ∧
      (f (pt exists_transcendental.choose (up t) false)).1 =
        (f (pt exists_transcendental.choose (up t) true)).1 +
          vec exists_transcendental.choose j := by
  refine ⟨fun z ↦ (displacement irr le hf z (d := 1) abs_one).imp fun _ h ↦ h.1,
    fun ε hε hε' ↦ ?_⟩
  obtain ⟨Z, hZ⟩ := exists_good le (continuous_proj.comp hf) hε
  obtain ⟨a, b, hab, h1⟩ := exists_interval irr Z
  refine ⟨a, b, hab, fun t ht ↦ ?_⟩
  obtain ⟨d, hd, h3⟩ := h1 t ht
  obtain ⟨j, h4, h5⟩ := displacement irr le hf (up t) hd
  exact ⟨j, h5 ε hε hε' Z hZ h3, h4⟩

/-- A continuous map acts on the leaves by an affine function, whose slope is not negative if the
image of the upper side of the origin is an upper side. -/
theorem affine_action {f : TranscendentalSplitTorus → TranscendentalSplitTorus}
    (hf : Continuous f) : ∃ l c : ℝ,
      (∀ t, ∃ r, (f (pt exists_transcendental.choose (up t) true)).1 =
        up (l * t + c) + vec exists_transcendental.choose r) ∧
      ((f (pt exists_transcendental.choose (up 0) true)).2 = true → 0 ≤ l) :=
  affine irr le hf

/-- The space is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace TranscendentalSplitTorus := not_metrizableSpace le

/-- The space is homogeneous. -/
theorem homogeneous : HomogeneousSpace TranscendentalSplitTorus := homogeneousSpace _

/-- Some points cannot be interchanged by a homeomorphism. -/
theorem not_bihomogeneous : ¬BihomogeneousSpace TranscendentalSplitTorus := by
  intro h
  obtain ⟨x, hx⟩ :=
    ((countable_heights (α := exists_transcendental.choose)).dense_compl ℝ).nonempty
  obtain ⟨f, h2, h3⟩ := h.out (pt _ (up 0) true) (pt _ (up (x / 2)) true)
  exact no_interchange trans irr le (β := x / 2)
    (by rwa [mul_div_cancel₀ _ two_ne_zero]) f h2 h3

/-- The homeomorphism group is not periodic. -/
theorem not_torsion : ¬TorsionHomeomorphismGroup TranscendentalSplitTorus :=
  SplitTorus.not_torsion irr

/-- Some homeomorphism has no fixed points. -/
theorem not_fixedPoint : ¬HomeomorphismFixedPointProperty TranscendentalSplitTorus :=
  SplitTorus.not_fixedPoint irr

/-- The space is not uniquely homogeneous. -/
theorem not_uniquelyHomogeneous : ¬UniquelyHomogeneousSpace TranscendentalSplitTorus :=
  SplitTorus.not_uniquelyHomogeneous irr le

/-- The space is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace TranscendentalSplitTorus :=
  SplitTorus.not_cdh irr le

end TranscendentalSplitTorus

end TopologyByExample
