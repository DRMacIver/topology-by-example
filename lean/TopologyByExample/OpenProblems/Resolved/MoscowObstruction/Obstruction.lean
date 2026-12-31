/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MoscowObstruction.Transfer
public import TopologyByExample.OpenProblems.Resolved.MoscowObstruction.Complete
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# An isometry group with no Moscow overgroup

A homomorphism into a Moscow group cannot detect the unit displacement of the
zero function. An arbitrarily small initial translation grows to unit size by
a finite number of crossings. Thus even one continuous real-valued function
on this Raĭkov complete group defeats every such factorization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.MoscowObstruction

open ArhangelskiiTkachenkoGroups2

/-- Displacement at the zero function. -/
def displacement (g : Motion Stage) : ℝ := dist (g 0) 0

theorem displacement_cont : Continuous displacement :=
  (eval_cont 0).dist continuous_const

private theorem small (d : ℝ) (hd : 0 < d) (k : ℕ) (i : Row) (j : ℝ) :
    dist (liftAt k (initial d 0 i j)) 0 ≤ d := by
  apply (ContinuousMap.dist_le hd.le).mpr
  intro x
  change dist (initial d 0 i j (x k).1) 0 ≤ d
  rw [initial_eq, height, Real.dist_eq, sub_zero]
  rcases gap_cases i j (x k).1.1 with h | h | h <;> simp [h, abs_of_pos hd, hd.le]

private theorem large (n k : ℕ) :
    1 ≤ displacement (tr (liftAt k (initial ((1 / 2) ^ n) n ∅ 0))) := by
  let x : Stage := fun _ ↦ ((flat 1, fun _ ↦ true), Classical.ofNonempty)
  let f := liftAt k (initial ((1 / 2) ^ n) n ∅ 0)
  change 1 ≤ dist (f + 0) 0
  rw [add_zero]
  apply le_trans _ (ContinuousMap.dist_apply_le_dist x)
  change 1 ≤ dist (initial ((1 / 2) ^ n) n ∅ 0 (flat 1, fun _ ↦ true)) 0
  rw [initial_eq, Real.dist_eq]
  dsimp only
  rw [height_top, flat_gap, ← mul_pow]
  norm_num [score]

private theorem obstruction {H : Type} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] (hm : IsMoscowSpace H)
    (φ : Motion Stage →* H) (hc : Continuous φ) {W : Set H} (hw : W ∈ 𝓝 (1 : H))
    (hsmall : ∀ g, φ g ∈ W → displacement g < 1) : False := by
  obtain ⟨B, hb, hbw⟩ := halve hw
  obtain ⟨U, hu, hub⟩ := halve hb
  have ht : Tendsto (φ ∘ tr) (𝓝 0) (𝓝 1) := by
    simpa using (hc.comp tr_cont).tendsto 0
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp (ht hu)
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 : ℝ) / 2 < 1)
  let d : ℝ := (1 / 2) ^ n
  have h₀ (k : ℕ) (i : Row) (j : ℝ) : φ (tr (liftAt k (initial d 0 i j))) ∈ U :=
    he (Metric.mem_ball.mpr ((small d (by unfold d; positivity) k i j).trans_lt hn))
  have hinv : Tendsto (Inv.inv : H → H) (𝓝 1) (𝓝 1) := by
    simpa using (continuous_inv (G := H)).tendsto 1
  obtain ⟨k, hk⟩ := (propagate φ hc hm d U h₀ n (inter_mem (hinv hu) hb)).exists
  obtain ⟨x, hx, a, ha, b, h, heq⟩ := hk ∅ 0
  refine (large n k).not_gt (hsmall _ ?_)
  change φ (tr (liftAt k (initial d n ∅ 0))) ∈ W
  rw [heq]
  exact hbw _ (hub _ ha.1 _ hx) _ h.2

/-- No embedding can pull back the neighbourhood controlling the displacement. -/
theorem op865 : ¬ EveryGroupEmbedsInMoscowGroup := by
  intro hall
  obtain ⟨H, _, _, φ, _, _, hm, he⟩ := hall (Motion Stage) inferInstance inferInstance
  have hv : {g : Motion Stage | displacement g < 1} ∈ 𝓝 1 :=
    (isOpen_lt displacement_cont continuous_const).mem_nhds (by simp [displacement])
  rw [he.isInducing.nhds_eq_comap, map_one] at hv
  obtain ⟨W, hw, h⟩ := mem_comap.mp hv
  exact obstruction hm φ he.continuous hw fun _ hg ↦ h hg

/-- In particular there cannot always be a closed embedding. -/
theorem op1138 : ¬ EveryGroupClosedEmbedsInMoscowGroup := by
  intro hall
  apply op865
  intro G _ _ h t
  obtain ⟨H, _, _, φ, a, b, c, e⟩ := hall G h t
  exact ⟨H, _, _, φ, a, b, c, e.isEmbedding⟩

theorem not_projective : ¬ IsProjectivelyMoscow (Motion Stage) := by
  intro hp
  obtain ⟨H, _, _, φ, f, _, _, hm, hc, hf, he⟩ := hp displacement displacement_cont
  have h₁ : 0 = f 1 := by simpa [displacement] using he 1
  have hw : {x | f x < 1} ∈ 𝓝 (1 : H) :=
    (isOpen_lt hf continuous_const).mem_nhds (by simp [← h₁])
  exact obstruction hm φ hc hw fun g hg ↦ (he g).trans_lt hg

/-- Even Raĭkov completeness does not suffice for the factorization. -/
theorem op1527 : ¬ RaikovCompleteGroupProjectivelyMoscow :=
  fun h ↦ not_projective (h (Motion Stage) raikov)

/-- The example is a strong PT-group as well. -/
theorem op1529 : ¬ StrongPTGroupProjectivelyMoscow :=
  fun h ↦ not_projective (h (Motion Stage) (strong raikov))

assert_standard_axioms op865
assert_standard_axioms op1138
assert_standard_axioms op1527
assert_standard_axioms op1529

end TopologyByExample.OpenProblems.Resolved.MoscowObstruction
