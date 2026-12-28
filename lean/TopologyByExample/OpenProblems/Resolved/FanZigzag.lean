/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import TopologyByExample.OpenProblems.Resolved.FanGlue

/-!
# Arcs that zigzag along a given arc

Every arc `L` from the origin that uses finitely many coordinates, and on whose end point the
first coordinate equals `1`, is a limit of arcs of the same kind that run back and forth along `L`
as often as we like. Iterating this gives, for every countable ordinal `α`, a countable compact
set of arcs in which a prescribed arc lies in the derivative of order `α` taken along the arcs
that are unions of `n` preconnected sets of small oscillation.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter unitInterval TopologicalSpace Ordinal
open TopologyByExample.FanGlue TopologyByExample.FanRank TopologyByExample.FanChains

namespace TopologyByExample.FanZigzag

/-- The labels: a nonempty compact set with a point. -/
abbrev Label : Type := NonemptyCompacts (ℝ × Linf) × (ℝ × Linf)

/-- The labels `(L, w)` where `L` is an arc from the origin to `w` with finitely many nonzero
coordinates, and the first coordinate of `w` is `1`. -/
def Good (z : Label) : Prop :=
  ∃ (N : ℕ) (γ : I → ℝ × Linf), Continuous γ ∧ Function.Injective γ ∧ γ 0 = 0 ∧ γ 1 = z.2 ∧
    range γ = (z.1 : Set (ℝ × Linf)) ∧ z.2.1 = 1 ∧ ∀ s, ∀ n, N ≤ n → (γ s).2 n = 0

theorem Good.isArcLabel {z : Label} (h : Good z) : IsArcLabel z := by
  obtain ⟨N, γ, h1, h2, h3, h4, h5, -⟩ := h
  exact ⟨γ, h1, h2, h3, h4, h5⟩

theorem coarse_mono {n m : ℕ} (h : n ≤ m) : Coarse Linf n ⊆ Coarse Linf m := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  rintro z ⟨A, h1, h2⟩
  refine ⟨Fin.append A fun _ ↦ ∅, fun i ↦ ?_, ?_⟩
  · induction i using Fin.addCases with
    | left i => simpa only [Fin.append_left] using h1 i
    | right i =>
      rw [Fin.append_right]
      exact ⟨isPreconnected_empty, fun _ hx ↦ (notMem_empty _ hx).elim⟩
  · rw [iUnion_append, ← h2]
    simp only [iUnion_empty, union_empty]

/-- The zigzag of the unit interval with `m` monotone pieces. -/
noncomputable def zig (m : ℕ) (s : I) : I :=
  ⟨(1 - Real.cos (m * Real.pi * s)) / 2, by
    constructor
    · linarith [Real.cos_le_one (m * Real.pi * s)]
    · linarith [Real.neg_one_le_cos (m * Real.pi * s)]⟩

theorem continuous_zig (m : ℕ) : Continuous (zig m) :=
  Continuous.subtype_mk ((continuous_const.sub (Real.continuous_cos.comp
    (continuous_const.mul continuous_subtypeVal))).div_const 2) _

/-- The `j`th turning point. -/
noncomputable def turn (m : ℕ) (j : ℕ) (h : j ≤ m) : I :=
  ⟨(j : ℝ) / m, by positivity, div_le_one_of_le₀ (by exact_mod_cast h) (by positivity)⟩

theorem zig_turn {m j : ℕ} (hm : 0 < m) (h : j ≤ m) :
    (zig m (turn m j h) : ℝ) = (1 - (-1) ^ j) / 2 := by
  have hm' : (m : ℝ) ≠ 0 := by positivity
  have h1 : (m : ℝ) * Real.pi * ((j : ℝ) / m) = j * Real.pi := by
    field_simp
  simp only [zig, turn]
  rw [h1, Real.cos_nat_mul_pi]

theorem turn_lt {m i j : ℕ} (hi : i ≤ m) (hj : j ≤ m) (h : i < j) : turn m i hi < turn m j hj := by
  have hm : (0 : ℝ) < m := by exact_mod_cast (Nat.zero_le i).trans_lt (h.trans_le hj)
  refine Subtype.coe_lt_coe.mp ?_
  simp only [turn]
  gcongr

theorem zig_zero (m : ℕ) : zig m 0 = 0 := by
  refine Subtype.ext ?_
  simp [zig]

theorem zig_one (n : ℕ) : zig (2 * n + 1) 1 = 1 := by
  have h : (1 : I) = turn (2 * n + 1) (2 * n + 1) le_rfl := by
    refine Subtype.ext ?_
    have : ((2 * n + 1 : ℕ) : ℝ) ≠ 0 := by positivity
    simp only [turn, Icc.coe_one, div_self this]
  refine Subtype.ext ?_
  conv_lhs => rw [h]
  rw [zig_turn (by positivity) le_rfl, pow_succ, pow_mul]
  norm_num

theorem surjective_zig (n : ℕ) : Function.Surjective (zig (2 * n + 1)) := by
  intro t
  have h := intermediate_value_univ 0 1 (continuous_zig (2 * n + 1))
  rw [zig_zero, zig_one] at h
  exact h ⟨t.property.1, t.property.2⟩

/-- Near every good label there is a good label that is not a union of `n` preconnected sets of
small oscillation. -/
theorem exists_zigzag {z : Label} (hz : Good z) (n : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ w, Good w ∧ dist w z ≤ ε ∧ w ∉ Coarse Linf n := by
  obtain ⟨N, γ, hc, hi, h0, h1, hr, hz1, hN⟩ := hz
  obtain ⟨m, hmn⟩ : ∃ m, m = 2 * n + 1 := ⟨_, rfl⟩
  have hm1 : zig m 1 = 1 := by rw [hmn, zig_one]
  have hms : Function.Surjective (zig m) := hmn ▸ surjective_zig n
  let e (t : ℝ) : Linf := lp.single ⊤ N t
  have hec : Continuous e := (lp.isometry_single (E := fun _ : ℕ ↦ ℝ) (p := ⊤) N).continuous
  have hen (t : ℝ) : ‖e t‖ = |t| := lp.norm_single (E := fun _ : ℕ ↦ ℝ) ENNReal.zero_lt_top N t
  have heN (t : ℝ) : e t N = t := lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) ⊤ N t
  have heN' (t : ℝ) {k : ℕ} (hk : k ≠ N) : e t k = 0 :=
    lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) ⊤ N t hk
  have he0 : e 0 = 0 := norm_eq_zero.mp (by rw [hen, abs_zero])
  let δ (s : I) : ℝ × Linf := γ (zig m s) + (0, e (ε * s))
  have hδc : Continuous δ := (hc.comp (continuous_zig m)).add
    (continuous_const.prodMk (hec.comp (continuous_const.mul continuous_subtypeVal)))
  have hδ1 (s : I) : (δ s).1 = (γ (zig m s)).1 := by simp only [δ, Prod.fst_add, add_zero]
  have hδ2 (s : I) (k : ℕ) : (δ s).2 k = (γ (zig m s)).2 k + e (ε * s) k := by
    simp only [δ, Prod.snd_add, lp.coeFn_add, Pi.add_apply]
  have hδi : Function.Injective δ := by
    intro s t hst
    have h := congrArg (fun x : ℝ × Linf ↦ x.2 N) hst
    simp only [hδ2, hN _ N le_rfl, heN, zero_add] at h
    exact Subtype.ext (mul_left_cancel₀ hε.ne' h)
  have hδd (s : I) : dist (δ s) (γ (zig m s)) ≤ ε := by
    rw [dist_eq_norm]
    simp only [δ, add_sub_cancel_left, Prod.norm_mk, norm_zero, hen]
    refine max_le hε.le ?_
    rw [abs_of_nonneg (mul_nonneg hε.le s.property.1)]
    exact mul_le_of_le_one_right hε.le s.property.2
  let K : NonemptyCompacts (ℝ × Linf) := ⟨⟨range δ, isCompact_range hδc⟩, range_nonempty δ⟩
  have hK : (K : Set (ℝ × Linf)) = range δ := rfl
  refine ⟨(K, δ 1), ⟨N + 1, δ, hδc, hδi, ?_, rfl, rfl, ?_, ?_⟩, ?_, ?_⟩
  · simp only [δ, zig_zero, h0, Icc.coe_zero, mul_zero, he0, zero_add]
    rfl
  · simp only [hδ1, hm1, h1, hz1]
  · intro s k hk
    rw [hδ2, hN _ k (by omega), heN' _ (by omega), add_zero]
  · rw [Prod.dist_eq]
    refine max_le ?_ ?_
    · rw [NonemptyCompacts.dist_eq, hK, ← hr]
      refine Metric.hausdorffDist_le_of_mem_dist hε.le ?_ ?_
      · rintro _ ⟨s, rfl⟩
        exact ⟨_, mem_range_self _, hδd s⟩
      · rintro _ ⟨t, rfl⟩
        obtain ⟨s, rfl⟩ := hms t
        exact ⟨δ s, mem_range_self s, by rw [dist_comm]; exact hδd s⟩
    · have h := hδd 1
      rwa [hm1, h1] at h
  · rintro ⟨A, hA, hU⟩
    rw [hK] at hU
    have hle (j : Fin (n + 1)) : (j : ℕ) ≤ m :=
      (Nat.le_of_lt_succ j.isLt).trans (by rw [hmn]; omega)
    have hj (j : Fin (n + 1)) : ∃ i, δ (turn m j (hle j)) ∈ A i := by
      rw [← mem_iUnion, ← hU]
      exact mem_range_self _
    choose i hi' using hj
    obtain ⟨a, b, hab, hiab⟩ := Fintype.exists_ne_map_eq_of_card_lt i (by simp)
    wlog hlt : a < b generalizing a b
    · exact this b a hab.symm hiab.symm (lt_of_le_of_ne (not_lt.mp hlt) hab.symm)
    have hlt' : (a : ℕ) + 1 ≤ b := hlt
    have ham : (a : ℕ) + 1 ≤ m := hlt'.trans (hle b)
    have ha := hi' a
    have hb := hi' b
    rw [← hiab] at hb
    have hAsub : A (i a) ⊆ range δ := hU ▸ subset_iUnion A (i a)
    have hpre : IsPreconnected (δ ⁻¹' A (i a)) := by
      rw [← (hδc.isClosedEmbedding hδi).isInducing.isPreconnected_image,
        image_preimage_eq_of_subset hAsub]
      exact (hA (i a)).1
    have hmid : δ (turn m (a + 1) ham) ∈ A (i a) := by
      refine hpre.ordConnected.out ha hb ⟨(turn_lt _ _ (Nat.lt_succ_self _)).le, ?_⟩
      rcases hlt'.eq_or_lt with h | h
      · have h' : turn m (a + 1) ham = turn m b (hle b) := by simp only [h]
        exact h'.le
      · exact (turn_lt _ _ h).le
    have hosc := (hA (i a)).2 _ ha _ hmid
    have hm : 0 < m := (Nat.succ_pos _).trans_le ham
    have hval (j : ℕ) (hj : j ≤ m) : (δ (turn m j hj)).1 = (1 - (-1) ^ j) / 2 := by
      rw [hδ1]
      have hz := zig_turn hm hj
      rcases neg_one_pow_eq_or ℝ j with h | h
      · have : zig m (turn m j hj) = 0 := Subtype.ext (by rw [hz, h]; simp)
        rw [this, h0, h]
        simp
      · have : zig m (turn m j hj) = 1 := Subtype.ext (by rw [hz, h]; norm_num)
        rw [this, h1, hz1, h]
        norm_num
    rw [hval, hval, pow_succ] at hosc
    rcases neg_one_pow_eq_or ℝ (a : ℕ) with h | h
    · rw [h] at hosc
      norm_num at hosc
    · rw [h] at hosc
      norm_num at hosc

end TopologyByExample.FanZigzag
