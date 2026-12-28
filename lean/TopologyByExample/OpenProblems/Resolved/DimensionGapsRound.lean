/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsGauge
import Mathlib.Tactic

/-!
# Clopen dyadic scales

Apply the pre-distance construction of uniform metrization (Melikhov,
as in Mathlib) with clopen entourages. The separating scale is constant
near any pair of distinct letters.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.Pairing

open scoped Uniformity NNReal SetRel
variable {X : Type} [MetricSpace X]

private theorem scales (h : ∀ U ∈ 𝓤 X, ∃ V ∈ 𝓤 X, IsClopen V ∧ V ⊆ U) :
    ∃ R : ℕ → SetRel X X, (𝓤 X).HasAntitoneBasis R ∧
      (∀ n, IsClopen (R n) ∧ (R n).IsSymm) ∧
      ∀ n, R (n + 1) ○ (R (n + 1) ○ R (n + 1)) ⊆ R n := by
  have B : (𝓤 X).HasBasis (fun V : SetRel X X ↦ V ∈ 𝓤 X ∧ IsClopen V ∧ V.IsSymm) id := by
    refine ⟨fun U ↦ ⟨fun hu ↦ ?_, fun ⟨_, hv, hs⟩ ↦ mem_of_superset hv.1 hs⟩⟩
    obtain ⟨V, hv, hc, hs⟩ := h U hu
    exact ⟨SetRel.symmetrize V, ⟨symmetrize_mem_uniformity hv,
      hc.inter (hc.preimage continuous_swap), inferInstance⟩, fun _ hp ↦ hs hp.1⟩
  obtain ⟨V, hv, b⟩ := B.exists_antitone_subbasis
  obtain ⟨f, -, hf, bf⟩ := b.subbasis_with_rel fun m ↦
    b.tendsto_smallSets.eventually (eventually_uniformity_iterate_comp_subset (b.mem m) 2)
  exact ⟨V ∘ f, bf, fun n ↦ (hv (f n)).2, fun n ↦ hf (Nat.lt_succ_self n)⟩

private theorem metrize {Y : Type} (t : Y → Y → ℝ≥0) (refl : ∀ x, t x x = 0)
    (comm : ∀ x y, t x y = t y x)
    (bound : ∀ x a b y, t x y ≤ 2 * max (t x a) (max (t a b) (t b y))) :
    ∃ d : Y → Y → ℝ, (∀ x y, d x y ≤ t x y) ∧ (∀ x y, ↑(t x y) ≤ 2 * d x y) ∧
      (∀ x y, 0 ≤ d x y) ∧ (∀ x y, d x y = d y x) ∧
      (∀ x y z, d x z ≤ d x y + d y z) ∧ ∀ x, d x x = 0 := by
  let _ := PseudoMetricSpace.ofPreNNDist t refl comm
  exact ⟨dist, PseudoMetricSpace.dist_ofPreNNDist_le t refl comm,
    PseudoMetricSpace.le_two_mul_dist_ofPreNNDist t refl comm bound,
    fun _ _ ↦ dist_nonneg, dist_comm, dist_triangle, dist_self⟩

/-- Produce compatible lengths from a clopen basis of the uniformity. -/
theorem gauge_exists (h : ∀ U ∈ 𝓤 X, ∃ V ∈ 𝓤 X, IsClopen V ∧ V ⊆ U) :
    ∃ D : Gauge X, D.Fits := by
  classical
  obtain ⟨R, B, hR, ht⟩ := scales h
  let L (x y : X) := ∃ n, (x, y) ∉ R n
  have sep {x y : X} : L x y ↔ x ≠ y := by
    rw [← not_iff_not, not_not]
    simpa [L] using (B.inseparable_iff_uniformity (x := x) (y := y)).symm
  let t (x y : X) : ℝ≥0 := if e : L x y then (1 / 2) ^ Nat.find e else 0
  have refl (x : X) : t x x = 0 := dite_eq_right (by simp [sep])
  have comm (x y : X) : t x y = t y x := by
    have hs (n : ℕ) : (x, y) ∈ R n ↔ (y, x) ∈ R n := by
      let := (hR n).2
      exact (R n).comm
    simp only [t, L, hs]
  have test (x y : X) (n : ℕ) : t x y < (1 / 2) ^ n ↔ (x, y) ∈ R n := by
    by_cases e : L x y
    · unfold t
      rw [dite_eq_left e, (pow_right_strictAnti₀ (by norm_num : (0 : ℝ≥0) < 1 / 2)
        (by norm_num : (1 / 2 : ℝ≥0) < 1)).lt_iff_gt]
      exact ⟨fun hh ↦ not_not.mp (Nat.find_min e hh), fun hx ↦
        lt_of_not_ge fun he ↦ Nat.find_spec e (B.antitone he hx)⟩
    · rw [show t x y = 0 from dite_eq_right e]
      exact iff_of_true (by positivity) (by_contra fun hn ↦ e ⟨n, hn⟩)
  have bound (x a b y : X) : t x y ≤ 2 * max (t x a) (max (t a b) (t b y)) := by
    by_cases e : L x y
    · by_contra! hh
      have he : t x y = (1 / 2) ^ Nat.find e := dite_eq_left e
      rw [he, ← lt_div_iff₀' zero_lt_two, ← mul_one_div, ← pow_succ, max_lt_iff,
        max_lt_iff, test, test, test] at hh
      exact Nat.find_spec e (ht _ ⟨a, hh.1, b, hh.2.1, hh.2.2⟩)
    · rw [show t x y = 0 from dite_eq_right e]
      exact zero_le
  obtain ⟨d, low, high, dn, ds, dt, d0⟩ := metrize t refl comm bound
  have ts : ∀ x y, (t x y : ℝ) = t y x := fun x y ↦ congrArg NNReal.toReal (comm x y)
  refine ofLengths dn ?_ ds dt ts low high ?_ ?_
  · refine fun x y ↦ ⟨fun hd ↦ by_contra fun hn ↦ ?_, fun he ↦ he ▸ d0 x⟩
    have hp : 0 < t x y := by
      unfold t
      rw [dite_eq_left (sep.mpr hn)]
      positivity
    linarith [high x y, NNReal.coe_pos.mpr hp]
  · intro x
    have key (y : X) (n : ℕ) : (↑(t x y) : ℝ) < (1 / 2) ^ n ↔ (x, y) ∈ R n := by
      rw [← test, ← NNReal.coe_lt_coe (r₁ := t x y)]
      simp only [NNReal.coe_pow, NNReal.coe_div, NNReal.coe_one, NNReal.coe_two]
    rw [nhds_eq_comap_uniformity]
    constructor
    intro U
    rw [(B.toHasBasis.comap (Prod.mk x)).mem_iff]
    constructor
    · rintro ⟨n, -, hn⟩
      refine ⟨(1 / 2) ^ n / 2, by positivity, fun y hy ↦ hn ((key y n).mp ?_)⟩
      change d x y < _ at hy
      linarith [high x y]
    · rintro ⟨r, hr, hs⟩
      obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hr (by norm_num : (1 / 2 : ℝ) < 1)
      exact ⟨n, trivial, fun y hy ↦ hs ((low x y).trans_lt (((key y n).mpr hy).trans hn))⟩
  · intro x y hxy
    have e := sep.mpr hxy
    let n := Nat.find e
    have hit : ∀ᶠ p in 𝓝 (x, y), p ∉ R n :=
      (hR n).1.1.isOpen_compl.mem_nhds (Nat.find_spec e)
    have early : ∀ᶠ p in 𝓝 (x, y), ∀ k ∈ Finset.range n, p ∈ R k := by
      rw [Filter.eventually_all_finset]
      exact fun k hk ↦ (hR k).1.2.mem_nhds
        (not_not.mp (Nat.find_min e (Finset.mem_range.mp hk)))
    filter_upwards [hit, early] with p hp he
    have ep : L p.1 p.2 := ⟨n, hp⟩
    have eq : Nat.find ep = n := le_antisymm (Nat.find_min' ep hp)
      (le_of_not_gt fun hlt ↦ Nat.find_spec ep (he _ (Finset.mem_range.mpr hlt)))
    simp only [t, dite_eq_left ep, dite_eq_left e, eq, n]

end TopologyByExample.OpenProblems.Resolved.Pairing
