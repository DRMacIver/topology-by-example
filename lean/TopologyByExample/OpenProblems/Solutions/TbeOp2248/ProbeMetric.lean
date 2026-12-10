/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3116.Dugundji
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic

/-!
# A compatible metric with prescribed distance probes

A closed discrete set supplies points whose large distances detect small neighborhoods of
assigned centers in a disjoint closed set. The coordinates live in a supremum-norm space;
Dugundji extension provides the continuous interpolation away from the discrete set.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Function Topology Metric BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

variable {X : Type} [old : MetricSpace X]

private def cut (x y : X) := min (dist x y) (1 / 4)

private theorem cut_triangle (x y z : X) : cut x z ≤ cut x y + cut y z := by
  dsimp [cut]
  rcases le_total (dist x y) (1 / 4) with h | h <;>
    rcases le_total (dist y z) (1 / 4) with k | k <;>
    simp only [min_eq_left h, min_eq_right h, min_eq_left k, min_eq_right k] <;>
    first | exact (min_le_left _ _).trans (dist_triangle ..)
          | linarith [min_le_right (dist x z) (1 / 4), dist_nonneg (x := x) (y := y),
              dist_nonneg (x := y) (y := z)]

private theorem continuous_cut (x : X) : Continuous (cut x) := by unfold cut; fun_prop

@[instance_reducible] private def combine {E : Type*} [MetricSpace E] (f : X → E)
    (hf : Continuous f) : MetricSpace X :=
  MetricSpace.ofDistTopology (fun x y ↦ max (cut x y) (dist (f x) (f y)))
    (fun x ↦ by norm_num [cut])
    (fun x y ↦ by simp only [cut, dist_comm x y, dist_comm (f x) (f y)])
    (fun x y z ↦ max_le
      ((cut_triangle ..).trans (add_le_add (le_max_left ..) (le_max_left ..)))
      ((dist_triangle ..).trans (add_le_add (le_max_right ..) (le_max_right ..))))
    (fun s ↦ by
      constructor
      · intro hs x hx
        obtain ⟨r, hr, hsub⟩ := isOpen_iff.mp hs x hx
        refine ⟨min r (1 / 4), lt_min hr (by norm_num), fun y hy ↦ hsub ?_⟩
        have hc := (le_max_left _ _).trans_lt hy
        change min (dist x y) (1 / 4) < min r (1 / 4) at hc
        rcases min_lt_iff.mp hc with hd | hd
        · exact mem_ball.mpr (dist_comm x y ▸ hd.trans_le (min_le_left ..))
        · exact (hd.not_ge (min_le_right ..)).elim
      · intro h
        apply isOpen_iff_mem_nhds.mpr
        intro x hx
        obtain ⟨r, hr, hsub⟩ := h x hx
        have hc : Continuous (fun y ↦ max (cut x y) (dist (f x) (f y))) :=
          (continuous_cut x).max (continuous_const.dist hf)
        apply Filter.mem_of_superset ((isOpen_lt hc continuous_const).mem_nhds (x := x) ?_) hsub
        simp [cut, hr])
    (fun x y h ↦ by
      apply dist_eq_zero.mp
      have hmin := (le_max_left _ _).trans h.le
      dsimp [cut] at hmin
      rcases min_le_iff.mp hmin with hd | hd
      · exact hd.antisymm dist_nonneg
      · norm_num at hd)

private def distances {P Y : Set X} [DiscreteTopology P] (c : P → Y) (x : X) : P →ᵇ ℝ :=
  mkOfBound ⟨fun p ↦ cut x (c p).val, continuous_of_discreteTopology⟩ 1 fun a b ↦ by
    change dist (cut x (c a).val) (cut x (c b).val) ≤ 1
    rw [Real.dist_eq, abs_le]
    have h (p : P) : cut x (c p).val ∈ Icc 0 (1 / 4) :=
      ⟨le_min dist_nonneg (by norm_num), min_le_right ..⟩
    constructor <;> linarith [(h a).1, (h a).2, (h b).1, (h b).2]

private theorem continuous_distances {P Y : Set X} [DiscreteTopology P] (c : P → Y) :
    Continuous (distances c) := by
  apply LipschitzWith.continuous (K := 1)
  apply LipschitzWith.of_dist_le_mul
  intro x y
  rw [NNReal.coe_one, one_mul]
  apply (BoundedContinuousFunction.dist_le dist_nonneg).mpr
  intro p
  change dist (min (dist x (c p).val) (1 / 4)) (min (dist y (c p).val) (1 / 4)) ≤ dist x y
  rw [Real.dist_eq]
  apply (abs_min_sub_min_le_max ..).trans (max_le ?_ ?_)
  · rw [abs_le]
    constructor <;> linarith [dist_triangle x y (c p).val, dist_triangle y x (c p).val,
      dist_comm y x]
  · simp


private def peak {P : Set X} [DiscreteTopology P] (p : P) : P →ᵇ ℝ := by
  classical
  exact mkOfBound ⟨fun q ↦ if p = q then 1 else 1 / 2, continuous_of_discreteTopology⟩ 1
    fun a b ↦ by dsimp; split_ifs <;> norm_num [Real.dist_eq]

/-- Given closed disjoint target and probe sets with the latter discrete, a compatible metric
makes distance from each probe detect proximity to its assigned target. -/
theorem exists_probe_metric {P Y : Set X} (hP : IsClosed P) (hY : IsClosed Y)
    [DiscreteTopology P] (hd : Disjoint Y P) (c : P → Y) :
    ∃ m : MetricSpace X,
      m.toUniformSpace.toTopologicalSpace = old.toUniformSpace.toTopologicalSpace ∧
      (∀ (p : P) (x : X), @dist X m.toDist p x ≤
        1 - min (@dist X old.toDist x (c p).val) (1 / 4)) ∧
      ∀ (p : P) (y : Y), 1 - min (@dist X old.toDist y.val (c p).val) (1 / 4) ≤
        @dist X m.toDist p y := by
  classical
  obtain ⟨w, hwY, hwP, hw⟩ := exists_continuous_zero_one_of_isClosed hY hP hd
  obtain ⟨E, hE, he⟩ := TbeOp3116.exists_continuous_extension_of_isClosed_of_metricSpace
    hP (peak (P := P)) continuous_of_discreteTopology
  let mid : P →ᵇ ℝ := BoundedContinuousFunction.const P (1 / 2)
  let one : P →ᵇ ℝ := BoundedContinuousFunction.const P 1
  let F (x : X) := distances c x ⊔ (w x • ((E x ⊔ mid) ⊓ one))
  have hF : Continuous F := (continuous_distances c).sup
    (w.continuous.smul ((hE.sup continuous_const).inf continuous_const))
  have b (x : X) (p : P) : cut x (c p).val ∈ Icc 0 (1 / 4) :=
    ⟨le_min dist_nonneg (by norm_num), min_le_right ..⟩
  have calcF (x : X) (q : P) : F x q = max (cut x (c q).val)
      (w x * min (max (E x q) (1 / 2)) 1) := rfl
  have bounds (x : X) (q : P) : cut x (c q).val ≤ F x q ∧ F x q ≤ 1 := by
    rw [calcF]
    refine ⟨le_max_left .., max_le ((b x q).2.trans (by norm_num)) ?_⟩
    exact (mul_le_mul_of_nonneg_left (min_le_right ..) (hw x).1).trans (by simpa using (hw x).2)
  have hp (p q : P) : F p.val q = if p = q then 1 else 1 / 2 := by
    rw [calcF, he p, show w p = 1 from hwP p.property]
    change max (cut p.val (c q).val)
      (1 * min (max (if p = q then 1 else 1 / 2) (1 / 2)) 1) = _
    split_ifs <;> norm_num <;> linarith [(b p q).2]
  have hy (y : Y) (p : P) : F y.val p = cut y.val (c p).val := by
    rw [calcF, show w y = 0 from hwY y.property, zero_mul, max_eq_left (b y p).1]
  refine ⟨combine F hF, rfl, fun p x ↦ ?_, fun p y ↦ ?_⟩
  · change max (cut p.val x) (dist (F p.val) (F x)) ≤ 1 - cut x (c p).val
    have hbig : (1 / 2 : ℝ) ≤ 1 - cut x (c p).val := by linarith [(b x p).2]
    apply max_le (by linarith [show cut p.val x ≤ 1 / 4 from min_le_right ..])
    apply (BoundedContinuousFunction.dist_le (by linarith : 0 ≤ 1 - cut x (c p).val)).mpr
    intro q
    rw [Real.dist_eq, hp, abs_le]
    have hb := bounds x q
    have hpos := (b x q).1
    by_cases h : p = q
    · subst q
      simp only [ite_true]
      constructor <;> linarith
    · simp only [ite_eq_right h]
      constructor <;> linarith
  · change 1 - cut y.val (c p).val ≤ max _ (dist (F p.val) (F y.val))
    have h := dist_coe_le_dist (f := F p.val) (g := F y.val) p
    rw [Real.dist_eq, hp, hy, ite_eq_left (rfl : p = p),
      abs_of_nonneg (by linarith [(b y p).2])] at h
    exact h.trans (le_max_right ..)

end TopologyByExample.OpenProblems.Solutions.TbeOp2248
