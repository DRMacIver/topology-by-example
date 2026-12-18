/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.Separable
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.PolSpace
public import TopologyByExample.Spaces.PolishInterlace
public import TopologyByExample.Theorems.TinyBundle030
public import TopologyByExample.Theorems.LocalProperties
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.LeafBundle020`

Sparse DAG bundle of 6 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CantorSetCofiniteArcs
section _Consolidated_001

/-!
# Cantor set with cofinite arcs across dyadic gaps

We construct the space `TopologyByExample.CantorCofiniteArcs`, obtained from the unit interval
`[0, 1]` by replacing the topology on each complementary gap of the middle-thirds Cantor set with
the cofinite topology while requiring every neighbourhood of a gap endpoint to contain the whole
gap.

The Cantor set is represented via the Cantor function `cantorFun : ℝ → ℝ` as the complement of the
open set `locConst` of points near which `cantorFun` is locally constant. The identity from `[0, 1]`
is a continuous bijection, which immediately yields compactness, connectedness and arc
connectedness. We also prove `PrespectralSpace`, `LocallyArcConnectedSpace`, `T0Space`,
`¬ T1Space`, `¬ FSpace`, and `¬ IsMeagre Set.univ`.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it, incorporating the Cantor function and gap space
definitions drafted by Claude (Anthropic's AI model).
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample

namespace CantorCofiniteArcs

/-! ### The Cantor function -/

/-- One step of the self-similar iteration defining the Cantor function. -/
noncomputable def step (f : ℝ → ℝ) (t : ℝ) : ℝ :=
  if t ≤ 1 / 3 then f (3 * t) / 2 else if t ≤ 2 / 3 then 1 / 2 else (1 + f (3 * t - 2)) / 2

/-- The iterates, started at the clamp of the identity to `[0, 1]`. -/
noncomputable def approx : ℕ → ℝ → ℝ
  | 0 => fun t ↦ max 0 (min t 1)
  | n + 1 => step (approx n)

/-- The conditions preserved by `step`. -/
private structure Good (f : ℝ → ℝ) : Prop where
  cont : Continuous f
  mono : Monotone f
  zero : ∀ t ≤ 0, f t = 0
  one : ∀ t, 1 ≤ t → f t = 1

private theorem Good.nonneg {f : ℝ → ℝ} (h : Good f) (t : ℝ) : 0 ≤ f t := by
  have := h.mono (min_le_left t 0)
  rw [h.zero _ (min_le_right t 0)] at this
  exact this

private theorem Good.le_one {f : ℝ → ℝ} (h : Good f) (t : ℝ) : f t ≤ 1 := by
  have := h.mono (le_max_left t 1)
  rw [h.one _ (le_max_right t 1)] at this
  exact this

private theorem Good.step {f : ℝ → ℝ} (h : Good f) : Good (step f) := by
  have h0 := h.zero 0 le_rfl
  have h1 := h.one 1 le_rfl
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hg2 : Continuous fun t : ℝ ↦
        if t ≤ 2 / 3 then (1 / 2 : ℝ) else (1 + f (3 * t - 2)) / 2 := by
      refine Continuous.if_le continuous_const ?_ continuous_id continuous_const ?_
      · exact (continuous_const.add (h.cont.comp (by fun_prop))).div_const 2
      · intro x hx
        have : x = 2 / 3 := hx
        subst this
        norm_num [h0]
    unfold CantorCofiniteArcs.step
    refine Continuous.if_le ((h.cont.comp (by fun_prop)).div_const 2) hg2 continuous_id
      continuous_const ?_
    intro x hx
    have : x = 1 / 3 := hx
    subst this
    norm_num [h1]
  · intro a b hab
    unfold CantorCofiniteArcs.step
    have m1 : f (3 * a) ≤ f (3 * b) := h.mono (by linarith)
    have m2 : f (3 * a - 2) ≤ f (3 * b - 2) := h.mono (by linarith)
    have a1 := h.le_one (3 * a)
    have a2 := h.nonneg (3 * b - 2)
    have a3 := h.nonneg (3 * a - 2)
    have a4 := h.le_one (3 * b)
    split_ifs <;> linarith
  · intro t ht
    have h3 : t ≤ 1 / 3 := by linarith
    simp only [CantorCofiniteArcs.step, h3, ↓reduceIte, h.zero (3 * t) (by linarith)]
    norm_num
  · intro t ht
    have h3 : ¬ t ≤ 1 / 3 := by linarith
    have h4 : ¬ t ≤ 2 / 3 := by linarith
    simp only [CantorCofiniteArcs.step, h3, h4, ↓reduceIte, h.one (3 * t - 2) (by linarith)]
    norm_num

private theorem good_approx (n : ℕ) : Good (approx n) := by
  induction n with
  | zero =>
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact continuous_const.max (continuous_id.min continuous_const)
    · intro a b hab
      exact max_le_max le_rfl (min_le_min hab le_rfl)
    · intro t ht
      simp only [approx, min_le_iff, ht, true_or, sup_of_le_left]
    · intro t ht
      simp only [approx, ht, inf_of_le_right, zero_le_one, sup_of_le_right]
  | succ n ih => exact ih.step

private theorem step_sub_le {f g : ℝ → ℝ} {δ : ℝ} (h : ∀ s, |f s - g s| ≤ δ) (t : ℝ) :
    |step f t - step g t| ≤ δ / 2 := by
  unfold CantorCofiniteArcs.step
  have h1 := abs_le.1 (h (3 * t))
  have h2 := abs_le.1 (h (3 * t - 2))
  rw [abs_le]
  split_ifs <;> constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]

private theorem approx_sub_le (n : ℕ) (t : ℝ) : |approx (n + 1) t - approx n t| ≤ (1 / 2) ^ n := by
  induction n generalizing t with
  | zero =>
    have h0 := good_approx 0
    have h1 := good_approx 1
    rw [abs_le]
    have := h0.nonneg t; have := h0.le_one t; have := h1.nonneg t; have := h1.le_one t
    constructor <;> simp <;> linarith
  | succ n ih =>
    have := step_sub_le (f := approx (n + 1)) (g := approx n) ih t
    simpa only [approx, div_eq_mul_inv, one_mul, pow_succ, inv_pow, mul_comm, ge_iff_le] using this

private theorem summable_approx_sub (t : ℝ) : Summable fun n ↦ approx (n + 1) t - approx n t :=
  Summable.of_norm_bounded (summable_geometric_of_lt_one (by norm_num) (by norm_num))
    fun n ↦ approx_sub_le n t

/-- The Cantor function on `ℝ`, extended by `0` on `(-∞, 0]` and `1` on `[1, ∞)`. -/
noncomputable def cantorFun (t : ℝ) : ℝ := approx 0 t + ∑' n, (approx (n + 1) t - approx n t)

theorem continuous_cantorFun : Continuous cantorFun := by
  have h0 : Continuous (approx 0) := (good_approx 0).cont
  have : Continuous fun t ↦ ∑' n, (approx (n + 1) t - approx n t) :=
    continuous_tsum (fun n ↦ ((good_approx (n + 1)).cont.sub (good_approx n).cont))
      (summable_geometric_of_lt_one (by norm_num) (by norm_num : (1 / 2 : ℝ) < 1))
      fun n t ↦ by simpa only [Real.norm_eq_abs, one_div, inv_pow] using approx_sub_le n t
  exact h0.add this

private theorem tendsto_approx (t : ℝ) : Tendsto (fun n ↦ approx n t) atTop (𝓝 (cantorFun t)) := by
  have h := (summable_approx_sub t).hasSum.tendsto_sum_nat
  have h2 := h.const_add (approx 0 t)
  refine h2.congr fun n ↦ ?_
  rw [Finset.sum_range_sub (fun i ↦ approx i t)]
  ring

theorem cantorFun_monotone : Monotone cantorFun := fun a b hab ↦
  le_of_tendsto_of_tendsto' (tendsto_approx a) (tendsto_approx b) fun n ↦ (good_approx n).mono hab

theorem cantorFun_eq_zero {t : ℝ} (ht : t ≤ 0) : cantorFun t = 0 :=
  tendsto_nhds_unique (tendsto_approx t)
    (tendsto_const_nhds.congr fun n ↦ ((good_approx n).zero t ht).symm)

theorem cantorFun_eq_one {t : ℝ} (ht : 1 ≤ t) : cantorFun t = 1 :=
  tendsto_nhds_unique (tendsto_approx t)
    (tendsto_const_nhds.congr fun n ↦ ((good_approx n).one t ht).symm)

private theorem cantorFun_step (t : ℝ) : cantorFun t = step cantorFun t := by
  have h1 : Tendsto (fun n ↦ approx (n + 1) t) atTop (𝓝 (cantorFun t)) :=
    (tendsto_approx t).comp (tendsto_add_atTop_nat 1)
  have h2 : Tendsto (fun n ↦ approx (n + 1) t) atTop (𝓝 (step cantorFun t)) := by
    simp only [approx, step]
    split_ifs
    · exact (tendsto_approx _).div_const 2
    · exact tendsto_const_nhds
    · exact ((tendsto_approx _).const_add 1).div_const 2
  exact tendsto_nhds_unique h1 h2

theorem cantorFun_of_le_third {t : ℝ} (ht : t ≤ 1 / 3) : cantorFun t = cantorFun (3 * t) / 2 := by
  conv_lhs => rw [cantorFun_step t]
  simp only [step, ht, ↓reduceIte]

theorem cantorFun_of_two_thirds_lt {t : ℝ} (ht : 2 / 3 < t) :
    cantorFun t = (1 + cantorFun (3 * t - 2)) / 2 := by
  have h3 : ¬ t ≤ 1 / 3 := by linarith
  have h4 : ¬ t ≤ 2 / 3 := by linarith
  conv_lhs => rw [cantorFun_step t]
  simp only [step, h3, h4, ↓reduceIte]

theorem cantorFun_of_mem_Icc {t : ℝ} (ht : t ∈ Icc (1 / 3 : ℝ) (2 / 3)) : cantorFun t = 1 / 2 := by
  rcases eq_or_lt_of_le ht.1 with h | h
  · rw [← h, cantorFun_of_le_third (by norm_num)]
    norm_num [cantorFun_eq_one]
  · have h3 : ¬ t ≤ 1 / 3 := by linarith
    conv_lhs => rw [cantorFun_step t]
    simp only [step, h3, ht.2, ↓reduceIte]

theorem cantorFun_pow_third (n : ℕ) : cantorFun ((1 / 3 : ℝ) ^ n) = (1 / 2 : ℝ) ^ n := by
  induction n with
  | zero => simp only [one_div, pow_zero, cantorFun_eq_one le_rfl]
  | succ n ih =>
    have hle : (1 / 3 : ℝ) ^ (n + 1) ≤ 1 / 3 := by
      calc (1 / 3 : ℝ) ^ (n + 1) = (1 / 3 : ℝ) ^ n * (1 / 3) := pow_succ _ _
        _ ≤ 1 * (1 / 3) := by gcongr; exact pow_le_one₀ (by norm_num) (by norm_num)
        _ = 1 / 3 := one_mul _
    rw [cantorFun_of_le_third hle]
    have hmul : 3 * (1 / 3 : ℝ) ^ (n + 1) = (1 / 3 : ℝ) ^ n := by
      rw [pow_succ]; ring
    rw [hmul, ih, pow_succ]
    ring

theorem cantorFun_one_sub_pow_third (n : ℕ) :
    cantorFun (1 - (1 / 3 : ℝ) ^ n) = 1 - (1 / 2 : ℝ) ^ n := by
  induction n with
  | zero => simp only [one_div, pow_zero, sub_self, cantorFun_eq_zero le_rfl]
  | succ n ih =>
    cases n with
    | zero =>
      norm_num [cantorFun_of_mem_Icc]
    | succ m =>
      have hpow : (1 / 3 : ℝ) ^ (m + 2) < 1 / 3 := by
        calc (1 / 3 : ℝ) ^ (m + 2) = (1 / 3 : ℝ) ^ (m + 1) * (1 / 3) := pow_succ _ _
          _ < 1 * (1 / 3) := by
            gcongr
            exact pow_lt_one₀ (by norm_num) (by norm_num) (Nat.succ_ne_zero m)
          _ = 1 / 3 := one_mul _
      rw [cantorFun_of_two_thirds_lt (by linarith)]
      have hmul : 3 * (1 - (1 / 3 : ℝ) ^ (m + 2)) - 2 = 1 - (1 / 3 : ℝ) ^ (m + 1) := by
        rw [pow_succ]; ring
      rw [hmul, ih, pow_succ]
      ring

/-- The set of points near which the Cantor function is locally constant. -/
def locConst : Set ℝ :=
  {t | ∃ a b, a < t ∧ t < b ∧ ∀ s ∈ Ioo a b, cantorFun s = cantorFun t}

theorem isOpen_locConst : IsOpen locConst := by
  refine isOpen_iff_forall_mem_open.2 fun t ⟨a, b, hat, htb, h⟩ ↦
    ⟨Ioo a b, ?_, isOpen_Ioo, hat, htb⟩
  intro t' ht'
  exact ⟨a, b, ht'.1, ht'.2, fun s hs ↦ (h s hs).trans (h t' ht').symm⟩

private theorem dense_aux (n : ℕ) :
    ∀ u v : ℝ, (1 / 3) ^ n < v - u → ∃ t ∈ Ioo u v, t ∈ locConst := by
  induction n with
  | zero =>
    intro u v huv
    simp only [pow_zero] at huv
    by_cases hu : u < 0
    · have hmin : u < min v 0 := lt_min (by linarith) hu
      have h0 := min_le_right v 0
      have h1 := min_le_left v 0
      refine ⟨(u + min v 0) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      refine ⟨(u + min v 0) / 2 - 1, 0, by linarith, by linarith, fun s hs ↦ ?_⟩
      rw [cantorFun_eq_zero hs.2.le, cantorFun_eq_zero (by linarith)]
    · have hv : 1 < v := by linarith [not_lt.1 hu]
      have : max u 1 < v := max_lt (by linarith) hv
      have h1 := le_max_right u 1
      have h2 := le_max_left u 1
      refine ⟨(max u 1 + v) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      refine ⟨1, (max u 1 + v) / 2 + 1, by linarith, by linarith, fun s hs ↦ ?_⟩
      rw [cantorFun_eq_one hs.1.le, cantorFun_eq_one (by linarith)]
  | succ n ih =>
    intro u v huv
    have hpow : (1 / 3 : ℝ) ^ (n + 1) = (1 / 3) ^ n / 3 := by ring
    by_cases hu : u < 0
    · have : u < min v 0 := lt_min
        (by rw [pow_succ] at huv; nlinarith [pow_pos (by norm_num : (0 : ℝ) < 1 / 3) n]) hu
      have h0 := min_le_right v 0
      have h1 := min_le_left v 0
      refine ⟨(u + min v 0) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      refine ⟨(u + min v 0) / 2 - 1, 0, by linarith, by linarith, fun s hs ↦ ?_⟩
      rw [cantorFun_eq_zero hs.2.le, cantorFun_eq_zero (by linarith)]
    by_cases hv : 1 < v
    · have : max u 1 < v :=
        max_lt (by linarith [pow_pos (by norm_num : (0 : ℝ) < 1 / 3) (n + 1)]) hv
      have h1 := le_max_right u 1
      have h2 := le_max_left u 1
      refine ⟨(max u 1 + v) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      refine ⟨1, (max u 1 + v) / 2 + 1, by linarith, by linarith, fun s hs ↦ ?_⟩
      rw [cantorFun_eq_one hs.1.le, cantorFun_eq_one (by linarith)]
    push Not at hu hv
    by_cases hm : u < 2 / 3 ∧ 1 / 3 < v
    · obtain ⟨hm1, hm2⟩ := hm
      have hpos3 : (0 : ℝ) < (1 / 3 : ℝ) ^ (n + 1) := by positivity
      have hlt : max u (1 / 3) < min v (2 / 3) :=
        max_lt_iff.2 ⟨lt_min (by linarith) hm1, lt_min hm2 (by norm_num)⟩
      have a1 := le_max_left u (1 / 3)
      have a2 := le_max_right u (1 / 3)
      have a3 := min_le_left v (2 / 3)
      have a4 := min_le_right v (2 / 3)
      refine ⟨(max u (1 / 3) + min v (2 / 3)) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      refine ⟨1 / 3, 2 / 3, by linarith, by linarith, fun s hs ↦ ?_⟩
      rw [cantorFun_of_mem_Icc ⟨hs.1.le, hs.2.le⟩, cantorFun_of_mem_Icc ⟨by linarith, by linarith⟩]
    · rw [not_and_or] at hm
      push Not at hm
      rcases hm with hm | hm
      · have hlen : (1 / 3 : ℝ) ^ n < (3 * v - 2) - (3 * u - 2) := by linarith
        obtain ⟨t', ht', a', b', ha', hb', h'⟩ := ih (3 * u - 2) (3 * v - 2) hlen
        refine ⟨(t' + 2) / 3, ⟨by linarith [ht'.1], by linarith [ht'.2]⟩, ?_⟩
        refine ⟨max ((a' + 2) / 3) (2 / 3), (b' + 2) / 3, ?_, by linarith, fun s hs ↦ ?_⟩
        · exact max_lt (by linarith) (by linarith [ht'.1])
        · have h23 : 2 / 3 < s := lt_of_le_of_lt (le_max_right _ _) hs.1
          have hmem : 3 * s - 2 ∈ Ioo a' b' :=
            ⟨by linarith [le_max_left ((a' + 2) / 3) (2 / 3), hs.1], by linarith [hs.2]⟩
          have e1 := cantorFun_of_two_thirds_lt h23
          have e2 := cantorFun_of_two_thirds_lt (t := (t' + 2) / 3) (by linarith [ht'.1])
          rw [show 3 * ((t' + 2) / 3) - 2 = t' by ring] at e2
          rw [e1, e2, h' _ hmem]
      · have hlen : (1 / 3 : ℝ) ^ n < 3 * v - 3 * u := by linarith
        obtain ⟨t', ht', a', b', ha', hb', h'⟩ := ih (3 * u) (3 * v) hlen
        refine ⟨t' / 3, ⟨by linarith [ht'.1], by linarith [ht'.2]⟩, ?_⟩
        refine ⟨a' / 3, min (b' / 3) (1 / 3), by linarith,
          lt_min (by linarith) (by linarith [ht'.2]), fun s hs ↦ ?_⟩
        have hs3 : s ≤ 1 / 3 := (hs.2.le).trans (min_le_right _ _)
        have hmem : 3 * s ∈ Ioo a' b' :=
          ⟨by linarith [hs.1], by linarith [hs.2, min_le_left (b' / 3) (1 / 3)]⟩
        have e1 := cantorFun_of_le_third hs3
        have e2 := cantorFun_of_le_third (t := t' / 3) (by linarith [ht'.2])
        rw [show 3 * (t' / 3) = t' by ring] at e2
        rw [e1, e2, h' _ hmem]

/-- The set of points near which the Cantor function is locally constant is dense. -/
theorem exists_locConst_mem_Ioo {u v : ℝ} (huv : u < v) : ∃ t ∈ Ioo u v, t ∈ locConst := by
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (sub_pos.2 huv) (by norm_num : (1 / 3 : ℝ) < 1)
  exact dense_aux n u v hn

theorem zero_notMem_locConst : (0 : ℝ) ∉ locConst := by
  rintro ⟨a, b, ha, hb, h⟩
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hb (by norm_num : (1 / 3 : ℝ) < 1)
  have hpos : (0 : ℝ) < (1 / 3 : ℝ) ^ n := by positivity
  have hmem : (1 / 3 : ℝ) ^ n ∈ Ioo a b := ⟨by linarith, hn⟩
  have heq := h _ hmem
  rw [cantorFun_pow_third, cantorFun_eq_zero le_rfl] at heq
  exact (show (0 : ℝ) < (1 / 2 : ℝ) ^ n by positivity).ne' heq

theorem one_notMem_locConst : (1 : ℝ) ∉ locConst := by
  rintro ⟨a, b, ha, hb, h⟩
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (sub_pos.2 ha) (by norm_num : (1 / 3 : ℝ) < 1)
  have hpos : (0 : ℝ) < (1 / 3 : ℝ) ^ n := by positivity
  have hmem : 1 - (1 / 3 : ℝ) ^ n ∈ Ioo a b := ⟨by linarith, by linarith⟩
  have heq := h _ hmem
  rw [cantorFun_one_sub_pow_third, cantorFun_eq_one le_rfl] at heq
  have : (1 / 2 : ℝ) ^ n = 0 := by linarith
  exact (show (0 : ℝ) < (1 / 2 : ℝ) ^ n by positivity).ne' this

/-! ### The Cantor set and its gaps in `I` -/

/-- The Cantor set inside `I`, defined as the complement of `locConst`. -/
def cantorSetI : Set I := (Subtype.val ⁻¹' locConst)ᶜ

/-- The gap through `x` in `I`: the order-connected component of `x` in the complement of the
Cantor set (empty when `x ∈ cantorSetI`). -/
noncomputable def gap (x : I) : Set I := ordConnectedComponent cantorSetIᶜ x

theorem mem_cantorSetI_compl {x : I} : x ∈ cantorSetIᶜ ↔ x.val ∈ locConst := by
  simp only [cantorSetI, compl_compl, mem_preimage]

theorem isOpen_cantorSetI_compl : IsOpen (cantorSetIᶜ : Set I) := by
  simpa only [cantorSetI, compl_compl] using isOpen_locConst.preimage continuous_subtypeVal

theorem zero_mem_cantorSetI : (0 : I) ∈ cantorSetI := zero_notMem_locConst

theorem one_mem_cantorSetI : (1 : I) ∈ cantorSetI := one_notMem_locConst

theorem mem_gap_self {x : I} : x ∈ gap x ↔ x ∈ cantorSetIᶜ := by
  rw [gap, mem_ordConnectedComponent, uIcc_self, singleton_subset_iff]

theorem gap_subset (x : I) : gap x ⊆ cantorSetIᶜ := ordConnectedComponent_subset

theorem gap_eq_of_mem {x y : I} (hy : y ∈ gap x) : gap y = gap x :=
  (ordConnectedComponent_eq (mem_ordConnectedComponent.1 hy)).symm

theorem gap_eq_empty_of_notMem {x : I} (hx : x ∉ cantorSetIᶜ) : gap x = ∅ := by
  ext y
  simp only [mem_empty_iff_false, iff_false]
  intro hy
  exact hx (mem_ordConnectedComponent.1 hy left_mem_uIcc)

theorem gap_ordConnected (x : I) : (gap x).OrdConnected := by
  refine ⟨fun u hu v hv z hz ↦ ?_⟩
  rw [gap, mem_ordConnectedComponent] at hu hv ⊢
  intro w hw
  rcases le_total x z with hxz | hzx
  · rw [uIcc_of_le hxz] at hw
    rcases le_total x v with hxv | hvx
    · exact hv (by rw [uIcc_of_le hxv]; exact ⟨hw.1, hw.2.trans hz.2⟩)
    · have : z = x := le_antisymm (hz.2.trans hvx) hxz
      subst this
      have : w = z := le_antisymm hw.2 hw.1
      subst this
      exact hv (left_mem_uIcc)
  · rw [uIcc_of_ge hzx] at hw
    rcases le_total u x with hux | hxu
    · exact hu (by rw [uIcc_of_ge hux]; exact ⟨hz.1.trans hw.1, hw.2⟩)
    · have : z = x := le_antisymm hzx (hxu.trans hz.1)
      subst this
      have : w = z := le_antisymm hw.2 hw.1
      subst this
      exact hu (left_mem_uIcc)

theorem subset_gap_of_ordConnected {x : I} {s : Set I} (hs : s.OrdConnected) (hx : x ∈ s)
    (hsub : s ⊆ cantorSetIᶜ) : s ⊆ gap x := fun _ hy ↦
  mem_ordConnectedComponent.2 ((hs.uIcc_subset hx hy).trans hsub)

theorem gap_zero : gap 0 = ∅ := gap_eq_empty_of_notMem (by simp [zero_mem_cantorSetI])

theorem gap_one : gap 1 = ∅ := gap_eq_empty_of_notMem (by simp [one_mem_cantorSetI])

theorem isOpen_gap (x : I) : IsOpen (gap x) := by
  rw [isOpen_iff_forall_mem_open]
  intro y hy
  obtain ⟨a, b, ha, hb, hloc⟩ := mem_cantorSetI_compl.1 (gap_subset x hy)
  refine ⟨Subtype.val ⁻¹' Ioo a b, ?_, isOpen_Ioo.preimage continuous_subtypeVal, ha, hb⟩
  have hsub : Subtype.val ⁻¹' Ioo a b ⊆ cantorSetIᶜ := fun z hz ↦
    mem_cantorSetI_compl.2 ⟨a, b, hz.1, hz.2, fun s hs ↦ (hloc s hs).trans (hloc z.val hz).symm⟩
  have hord : (Subtype.val ⁻¹' Ioo a b : Set I).OrdConnected :=
    ordConnected_Ioo.preimage_mono (Subtype.mono_coe _)
  rw [← gap_eq_of_mem hy]
  exact subset_gap_of_ordConnected hord ⟨ha, hb⟩ hsub

theorem cantorFun_const_on_gap {x y : I} (hy : y ∈ gap x) : cantorFun y.val = cantorFun x.val := by
  have hconn : IsPreconnected (gap x) := (gap_ordConnected x).isPreconnected
  let U : Set I := {z | cantorFun z.val = cantorFun x.val}
  let V : Set I := {z | cantorFun z.val ≠ cantorFun x.val}
  have hU : IsOpen (gap x ∩ U) := by
    rw [isOpen_iff_forall_mem_open]
    intro z ⟨hzg, hzu⟩
    obtain ⟨a, b, ha, hb, hloc⟩ := mem_cantorSetI_compl.1 (gap_subset x hzg)
    refine ⟨gap x ∩ Subtype.val ⁻¹' Ioo a b, ?_,
      (isOpen_gap x).inter (isOpen_Ioo.preimage continuous_subtypeVal), hzg, ha, hb⟩
    intro w ⟨hwg, hwa, hwb⟩
    exact ⟨hwg, (hloc w.val ⟨hwa, hwb⟩).trans hzu⟩
  have hV : IsOpen (gap x ∩ V) := by
    rw [isOpen_iff_forall_mem_open]
    intro z ⟨hzg, hzv⟩
    obtain ⟨a, b, ha, hb, hloc⟩ := mem_cantorSetI_compl.1 (gap_subset x hzg)
    refine ⟨gap x ∩ Subtype.val ⁻¹' Ioo a b, ?_,
      (isOpen_gap x).inter (isOpen_Ioo.preimage continuous_subtypeVal), hzg, ha, hb⟩
    intro w ⟨hwg, hwa, hwb⟩
    exact ⟨hwg, fun h ↦ hzv ((hloc w.val ⟨hwa, hwb⟩).symm.trans h)⟩
  have hcov : gap x ⊆ (gap x ∩ U) ∪ (gap x ∩ V) := fun z hz ↦ by
    by_cases h : cantorFun z.val = cantorFun x.val
    · exact Or.inl ⟨hz, h⟩
    · exact Or.inr ⟨hz, h⟩
  have hx : x ∈ gap x := mem_gap_self.2 (by
    by_contra h
    rw [gap_eq_empty_of_notMem h] at hy
    exact hy)
  by_contra hne
  obtain ⟨z, _, ⟨_, hz1⟩, ⟨_, hz2⟩⟩ :=
    hconn (gap x ∩ U) (gap x ∩ V) hU hV hcov ⟨x, hx, hx, rfl⟩ ⟨y, hy, hy, hne⟩
  exact hz2 hz1

theorem closure_gap_diff_gap_subset_cantorSetI (y : I) :
    closure (gap y) \ gap y ⊆ cantorSetI := by
  intro x ⟨hxcl, hxg⟩
  by_contra hx
  have hxmem : x ∈ gap x := mem_gap_self.2 hx
  obtain ⟨z, hzx, hzy⟩ := mem_closure_iff.1 hxcl (gap x) (isOpen_gap x) hxmem
  have heq : gap x = gap y := (gap_eq_of_mem hzx).symm.trans (gap_eq_of_mem hzy)
  exact hxg (heq ▸ hxmem)

/-! ### The space `CantorCofiniteArcs` -/

/-- The Cantor set with a cofinite arc of size continuum attached across each dyadic gap,
realised on the underlying set `I = [0, 1]`. -/
def Space : Type := I

end CantorCofiniteArcs

/-- The Cantor set with a cofinite arc of size continuum attached across each dyadic gap. -/
abbrev CantorCofiniteArcs : Type := CantorCofiniteArcs.Space

namespace CantorCofiniteArcs

instance : Nonempty Space := inferInstanceAs (Nonempty I)

instance : Nontrivial Space := inferInstanceAs (Nontrivial I)

instance : TopologicalSpace Space where
  IsOpen U :=
    @IsOpen I _ (U : Set I) ∧
    (∀ y : I, y ∈ (U : Set I) → (gap y \ (U : Set I)).Finite) ∧
    ∀ x : I, x ∈ (U : Set I) → ∀ y : I, x ∈ @closure I _ (gap y) → x ∉ gap y → gap y ⊆ (U : Set I)
  isOpen_univ :=
    ⟨isOpen_univ, fun _ _ ↦ finite_empty.subset fun _ h ↦ h.2 trivial,
      fun _ _ _ _ _ ↦ subset_univ _⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun y hy ↦ ?_, fun x hx y hxy hxg ↦ ?_⟩
    · refine ((hs.2.1 y hy.1).union (ht.2.1 y hy.2)).subset fun z hz ↦ ?_
      by_cases h : z ∈ (s : Set I)
      · exact Or.inr ⟨hz.1, fun h' ↦ hz.2 ⟨h, h'⟩⟩
      · exact Or.inl ⟨hz.1, h⟩
    · exact subset_inter (hs.2.2 x hx.1 y hxy hxg) (ht.2.2 x hx.2 y hxy hxg)
  isOpen_sUnion S hS := by
    refine ⟨isOpen_sUnion fun U hU ↦ (hS U hU).1, fun y ⟨U, hUS, hyU⟩ ↦ ?_,
      fun x ⟨U, hUS, hxU⟩ y hxy hxg ↦ ?_⟩
    · exact ((hS U hUS).2.1 y hyU).subset fun z hz ↦ ⟨hz.1, fun h ↦ hz.2 ⟨U, hUS, h⟩⟩
    · exact ((hS U hUS).2.2 x hxU y hxy hxg).trans (subset_sUnion_of_mem hUS)

private theorem isOpen_space_iff (U : Set Space) :
    IsOpen U ↔
      @IsOpen I _ (U : Set I) ∧
      (∀ y : I, y ∈ (U : Set I) → (gap y \ (U : Set I)).Finite) ∧
      ∀ x : I, x ∈ (U : Set I) → ∀ y : I, x ∈ @closure I _ (gap y) → x ∉ gap y →
        gap y ⊆ (U : Set I) := Iff.rfl

/-- The identity map from the unit interval `I` to `CantorCofiniteArcs`. -/
def toSpace : I → Space := id

theorem continuous_toSpace : Continuous toSpace := continuous_def.2 fun _ hU ↦ hU.1

instance compactSpace : CompactSpace Space := by
  have h : toSpace '' (univ : Set I) = univ := by
    ext x; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨x, trivial, rfl⟩⟩
  exact ⟨h ▸ (isCompact_univ (X := I)).image continuous_toSpace⟩

instance connectedSpace : ConnectedSpace Space :=
  (show Function.Surjective toSpace from fun x ↦ ⟨x, rfl⟩).connectedSpace continuous_toSpace

/-- Linear interpolation path in `I`. -/
private noncomputable def linearPathI (x y : I) : Path x y where
  toFun t := ⟨(1 - t.val) * x.val + t.val * y.val, by
    have hx0 := x.prop.1; have hx1 := x.prop.2; have hy0 := y.prop.1; have hy1 := y.prop.2
    have ht0 := t.prop.1; have ht1 := t.prop.2
    constructor <;> nlinarith⟩
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    fun_prop
  source' := by ext; simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero]
  target' := by ext; simp only [Icc.coe_one, sub_self, zero_mul, one_mul, zero_add]

private theorem linearPathI_injective {x y : I} (hxy : x ≠ y) :
    Function.Injective (linearPathI x y) := by
  intro s t hst
  have hval : (1 - s.val) * x.val + s.val * y.val = (1 - t.val) * x.val + t.val * y.val :=
    congrArg Subtype.val hst
  have hne : y.val - x.val ≠ 0 := sub_ne_zero.2 fun h ↦ hxy (Subtype.ext h.symm)
  have hmul : (s.val - t.val) * (y.val - x.val) = 0 := by linarith
  exact Subtype.ext (sub_eq_zero.1 ((mul_eq_zero.1 hmul).resolve_right hne))

private theorem linearPathI_mem_Icc (x y t : I) :
    linearPathI x y t ∈ Icc (min x y) (max x y) := by
  have ht0 := t.prop.1; have ht1 := t.prop.2
  rcases le_total x y with hxy | hyx
  · rw [min_eq_left hxy, max_eq_right hxy]
    have hxy' : x.val ≤ y.val := hxy
    exact ⟨show x.val ≤ (1 - t.val) * x.val + t.val * y.val by nlinarith,
      show (1 - t.val) * x.val + t.val * y.val ≤ y.val by nlinarith⟩
  · rw [min_eq_right hyx, max_eq_left hyx]
    have hyx' : y.val ≤ x.val := hyx
    exact ⟨show y.val ≤ (1 - t.val) * x.val + t.val * y.val by nlinarith,
      show (1 - t.val) * x.val + t.val * y.val ≤ x.val by nlinarith⟩

instance injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  refine ⟨(linearPathI x y).map continuous_toSpace, ?_⟩
  exact linearPathI_injective hxy

/-! ### Cofinite open subsets of a gap -/

private theorem isOpen_cofinite_gap {x : I} {U : Set Space} (hU : (U : Set I) ⊆ gap x)
    (hfin : (gap x \ (U : Set I)).Finite) : IsOpen U := by
  rw [isOpen_space_iff]
  refine ⟨?_, ?_, ?_⟩
  · have heq : (U : Set I) = gap x \ (gap x \ (U : Set I)) := by
      ext z
      exact ⟨fun hz ↦ ⟨hU hz, fun h ↦ h.2 hz⟩,
        fun ⟨hzg, h⟩ ↦ by_contra fun hnu ↦ h ⟨hzg, hnu⟩⟩
    rw [heq]
    exact (isOpen_gap x).sdiff hfin.isClosed
  · intro y hy
    rw [gap_eq_of_mem (hU hy)]
    exact hfin
  · intro z hz y hzcl hzg
    exfalso
    have hzmem : z ∈ cantorSetI := closure_gap_diff_gap_subset_cantorSetI y ⟨hzcl, hzg⟩
    exact gap_subset x (hU hz) hzmem

private theorem isCompact_cofinite_gap {x : I} {U : Set Space} (hU : (U : Set I) ⊆ gap x) :
    IsCompact U := by
  rw [isCompact_iff_finite_subcover]
  intro ι O hO hcov
  rcases U.eq_empty_or_nonempty with rfl | ⟨u₀, hu₀⟩
  · exact ⟨∅, by simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, Std.le_refl]⟩
  · obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov hu₀)
    have hrem : (U \ O i₀).Finite := by
      have hge : gap u₀ = gap x := gap_eq_of_mem (hU hu₀)
      have h1 : (gap x \ (O i₀ : Set I)).Finite := hge ▸ (hO i₀).2.1 u₀ hi₀
      exact h1.subset fun z hz ↦ ⟨hU hz.1, hz.2⟩
    have hchoose : ∀ z ∈ U \ O i₀, ∃ i, z ∈ O i := fun z hz ↦ mem_iUnion.1 (hcov hz.1)
    choose f hf using hchoose
    classical
    refine ⟨insert i₀ (hrem.toFinset.attach.image fun z ↦ f z.val (hrem.mem_toFinset.1 z.prop)), ?_⟩
    intro z hz
    by_cases h0 : z ∈ O i₀
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, h0⟩
    · have hzm : z ∈ U \ O i₀ := ⟨hz, h0⟩
      refine mem_iUnion₂.2 ⟨f z hzm, Finset.mem_insert_of_mem ?_, hf z hzm⟩
      exact Finset.mem_image.2 ⟨⟨z, hrem.mem_toFinset.2 hzm⟩, Finset.mem_attach _ _, rfl⟩

/-- Any open interval in `ℝ` minus a finite set contains a nonempty open subinterval. -/
private theorem exists_Ioo_subset_Ioo_diff_finite {a b : ℝ} (hab : a < b) {F : Set ℝ}
    (hF : F.Finite) : ∃ c d : ℝ, c < d ∧ Ioo c d ⊆ Ioo a b \ F := by
  induction F, hF using Set.Finite.induction_on generalizing a b with
  | empty => exact ⟨a, b, hab, by simp only [sdiff_empty, Std.le_refl]⟩
  | @insert r s _ _ ih =>
    by_cases hr : r ∈ Ioo a b
    · obtain ⟨c, d, hcd, hsub⟩ := ih hr.1
      refine ⟨c, d, hcd, fun z hz ↦ ?_⟩
      have hz' := hsub hz
      refine ⟨⟨hz'.1.1, hz'.1.2.trans hr.2⟩, ?_⟩
      rintro (rfl | hzs)
      · exact hz'.1.2.ne rfl
      · exact hz'.2 hzs
    · obtain ⟨c, d, hcd, hsub⟩ := ih hab
      refine ⟨c, d, hcd, fun z hz ↦ ?_⟩
      have hz' := hsub hz
      refine ⟨hz'.1, ?_⟩
      rintro (rfl | hzs)
      · exact hr hz'.1
      · exact hz'.2 hzs

private theorem injectivelyPathConnectedSpace_cofinite_gap {x : I} {U : Set Space}
    (hU : (U : Set I) ⊆ gap x)
    (hfin : (gap x \ (U : Set I)).Finite) : InjectivelyPathConnectedSpace U := by
  refine ⟨fun p q hpq ↦ ?_⟩
  have hpx : (p.val : I) ∈ gap x := hU p.prop
  obtain ⟨a, b, ha, hb, hloc⟩ := mem_cantorSetI_compl.1 (gap_subset x hpx)
  have hsubI : Subtype.val ⁻¹' Ioo a b ⊆ gap x := by
    have h1 : Subtype.val ⁻¹' Ioo a b ⊆ cantorSetIᶜ := fun z hz ↦
      mem_cantorSetI_compl.2 ⟨a, b, hz.1, hz.2, fun s hs ↦ (hloc s hs).trans (hloc z.val hz).symm⟩
    have hord : (Subtype.val ⁻¹' Ioo a b : Set I).OrdConnected :=
      ordConnected_Ioo.preimage_mono (Subtype.mono_coe _)
    rw [← gap_eq_of_mem hpx]
    exact subset_gap_of_ordConnected hord ⟨ha, hb⟩ h1
  have hlt : max a 0 < min b 1 := by
    have hp0 := (p.val : I).prop.1; have hp1 := (p.val : I).prop.2
    exact max_lt (lt_min (ha.trans hb) (by linarith)) (lt_min (by linarith) zero_lt_one)
  let F : Set ℝ := (Subtype.val '' (gap x \ (U : Set I))) ∪ {(p.val : I).val, (q.val : I).val}
  have hF : F.Finite := (hfin.image _).union ((finite_singleton _).union (finite_singleton _))
  obtain ⟨c, d, hcd, hcd_sub⟩ := exists_Ioo_subset_Ioo_diff_finite hlt hF
  classical
  let g : I → U := fun t ↦
    if ht0 : t = 0 then p
    else if ht1 : t = 1 then q
    else
      ⟨⟨c + (d - c) * t.val, by
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have h0 : 0 ≤ max a 0 := le_max_right _ _
        have h1 : min b 1 ≤ 1 := min_le_right _ _
        exact ⟨by linarith [hmem.1.1], by linarith [hmem.1.2]⟩⟩, by
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        let w : I := ⟨c + (d - c) * t.val,
          ⟨by linarith [hmem.1.1, le_max_right a 0], by linarith [hmem.1.2, min_le_right b 1]⟩⟩
        have hg : w ∈ gap x :=
          hsubI ⟨lt_of_le_of_lt (le_max_left _ _) hmem.1.1,
            lt_of_lt_of_le hmem.1.2 (min_le_left _ _)⟩
        by_contra hnu
        exact hmem.2 (Or.inl ⟨w, ⟨hg, hnu⟩, rfl⟩)⟩
  have hginj : Function.Injective g := by
    intro s t hst
    by_cases hs0 : s = 0 <;> by_cases ht0 : t = 0
    · exact hs0.trans ht0.symm
    · exfalso
      by_cases ht1 : t = 1
      · simp only [g, hs0, ht1, one_ne_zero, ↓reduceDIte] at hst
        exact hpq hst
      · simp only [g, hs0, ht0, ht1, ↓reduceDIte] at hst
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have heq : (p.val : I).val = c + (d - c) * t.val :=
          congrArg (fun z : U ↦ (z.val : I).val) hst
        exact hmem.2 (Or.inr (Or.inl heq.symm))
    · exfalso
      by_cases hs1 : s = 1
      · simp only [g, hs1, ht0, one_ne_zero, ↓reduceDIte] at hst
        exact hpq hst.symm
      · simp only [g, hs0, hs1, ht0, ↓reduceDIte] at hst
        have hs0' : 0 < s.val := lt_of_le_of_ne s.prop.1 (fun h ↦ hs0 (Subtype.ext h.symm))
        have hs1' : s.val < 1 := lt_of_le_of_ne s.prop.2 (fun h ↦ hs1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * s.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have heq : c + (d - c) * s.val = (p.val : I).val :=
          congrArg (fun z : U ↦ (z.val : I).val) hst
        exact hmem.2 (Or.inr (Or.inl heq))
    · by_cases hs1 : s = 1 <;> by_cases ht1 : t = 1
      · exact hs1.trans ht1.symm
      · exfalso
        simp only [g, hs1, ht0, ht1, one_ne_zero, ↓reduceDIte] at hst
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have heq : (q.val : I).val = c + (d - c) * t.val :=
          congrArg (fun z : U ↦ (z.val : I).val) hst
        exact hmem.2 (Or.inr (Or.inr heq.symm))
      · exfalso
        simp only [g, hs0, hs1, ht1, one_ne_zero, ↓reduceDIte] at hst
        have hs0' : 0 < s.val := lt_of_le_of_ne s.prop.1 (fun h ↦ hs0 (Subtype.ext h.symm))
        have hs1' : s.val < 1 := lt_of_le_of_ne s.prop.2 (fun h ↦ hs1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * s.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have heq : c + (d - c) * s.val = (q.val : I).val :=
          congrArg (fun z : U ↦ (z.val : I).val) hst
        exact hmem.2 (Or.inr (Or.inr heq))
      · simp only [g, hs0, hs1, ht0, ht1, ↓reduceDIte] at hst
        have heq : c + (d - c) * s.val = c + (d - c) * t.val :=
          congrArg (fun z : U ↦ (z.val : I).val) hst
        have hne : d - c ≠ 0 := (sub_pos.2 hcd).ne'
        exact Subtype.ext (mul_left_cancel₀ hne (by linarith))
  have hgcont : Continuous g := by
    rw [continuous_def]
    intro W hW
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hW
    rcases (g ⁻¹' (Subtype.val ⁻¹' O)).eq_empty_or_nonempty with hemp | ⟨t₀, ht₀⟩
    · rw [hemp]; exact isOpen_empty
    · have hgt₀ : (g t₀).val ∈ O := ht₀
      have hge : gap (g t₀).val = gap x := gap_eq_of_mem (hU (g t₀).prop)
      have hfinO : (gap x \ (O : Set I)).Finite := hge ▸ hO.2.1 (g t₀).val hgt₀
      have hcompl : (g ⁻¹' (Subtype.val ⁻¹' O))ᶜ.Finite := by
        have hsub : (g ⁻¹' (Subtype.val ⁻¹' O))ᶜ ⊆ g ⁻¹' (Subtype.val ⁻¹' (gap x \ (O : Set I))) :=
          fun s hs ↦ ⟨hU (g s).prop, hs⟩
        exact (hfinO.preimage (Subtype.val_injective.comp hginj).injOn).subset hsub
      exact by simpa only [compl_compl] using hcompl.isClosed.isOpen_compl
  refine ⟨⟨⟨g, hgcont⟩, ?_, ?_⟩, hginj⟩
  · simp only [↓reduceDIte, g]
  · simp only [show (1 : I) ≠ 0 by exact one_ne_zero, ↓reduceDIte, g]

/-! ### Basic open intervals around Cantor points -/

/-- The basic open neighbourhood of a Cantor-set segment `[a, b]`, obtained by adjoining the gaps
through `a` and `b`. -/
noncomputable def basicInterval (a b : I) : Set I := Icc a b ∪ gap a ∪ gap b

/-- The basic open neighbourhood of a Cantor-set segment `[a, b]` viewed as a subset of `Space`. -/
noncomputable def basicIntervalSpace (a b : I) : Set Space := basicInterval a b

private theorem ordConnected_basicInterval {a b : I} (hab : a ≤ b)
    (ha : a = 0 ∨ a ∈ cantorSetIᶜ) (hb : b = 1 ∨ b ∈ cantorSetIᶜ) :
    (basicInterval a b).OrdConnected := by
  refine ⟨fun u hu v hv z hz ↦ ?_⟩
  by_cases hza : z < a
  · rcases hu with (⟨hau, _⟩ | hua) | hub
    · exact absurd (hau.trans hz.1) (not_le.2 hza)
    · have ha' : a ∈ gap a := by
        rcases ha with rfl | ha'
        · rw [gap_zero] at hua; exact hua.elim
        · exact mem_gap_self.2 ha'
      exact Or.inl (Or.inr ((gap_ordConnected a).out hua ha' ⟨hz.1, hza.le⟩))
    · have hb' : b ∈ gap b := by
        rcases hb with rfl | hb'
        · rw [gap_one] at hub; exact hub.elim
        · exact mem_gap_self.2 hb'
      exact Or.inr ((gap_ordConnected b).out hub hb' ⟨hz.1, hza.le.trans hab⟩)
  · push Not at hza
    by_cases hzb : b < z
    · rcases hv with (⟨_, hvb⟩ | hva) | hvb
      · exact absurd (hz.2.trans hvb) (not_le.2 hzb)
      · have ha' : a ∈ gap a := by
          rcases ha with rfl | ha'
          · rw [gap_zero] at hva; exact hva.elim
          · exact mem_gap_self.2 ha'
        exact Or.inl (Or.inr ((gap_ordConnected a).out ha' hva ⟨hab.trans hzb.le, hz.2⟩))
      · have hb' : b ∈ gap b := by
          rcases hb with rfl | hb'
          · rw [gap_one] at hvb; exact hvb.elim
          · exact mem_gap_self.2 hb'
        exact Or.inr ((gap_ordConnected b).out hb' hvb ⟨hzb.le, hz.2⟩)
    · push Not at hzb
      exact Or.inl (Or.inl ⟨hza, hzb⟩)

private theorem isOpen_I_basicInterval {a b : I} (hab : a ≤ b)
    (ha : a = 0 ∨ a ∈ cantorSetIᶜ) (hb : b = 1 ∨ b ∈ cantorSetIᶜ) :
    IsOpen (basicInterval a b) := by
  rw [isOpen_iff_forall_mem_open]
  intro z hz
  rcases hz with (⟨haz, hzb⟩ | hza) | hzb
  · rcases eq_or_lt_of_le haz with rfl | hlt1
    · rcases ha with rfl | hac
      · rcases eq_or_lt_of_le hab with rfl | hltb
        · rcases hb with h01 | h0c
          · exact absurd h01 zero_ne_one
          · exact ⟨gap 0, fun w hw ↦ Or.inr hw, isOpen_gap 0, mem_gap_self.2 h0c⟩
        · exact ⟨Iio b, fun w hw ↦ Or.inl (Or.inl ⟨unitInterval.nonneg w, hw.le⟩),
            isOpen_Iio, hltb⟩
      · exact ⟨gap a, fun w hw ↦ Or.inl (Or.inr hw), isOpen_gap a, mem_gap_self.2 hac⟩
    · rcases eq_or_lt_of_le hzb with rfl | hlt2
      · rcases hb with rfl | hbc
        · exact ⟨Ioi a, fun w hw ↦ Or.inl (Or.inl ⟨hw.le, unitInterval.le_one w⟩),
            isOpen_Ioi, hlt1⟩
        · exact ⟨gap z, fun w hw ↦ Or.inr hw, isOpen_gap z, mem_gap_self.2 hbc⟩
      · exact ⟨Ioo a b, fun w hw ↦ Or.inl (Or.inl ⟨hw.1.le, hw.2.le⟩), isOpen_Ioo, hlt1, hlt2⟩
  · exact ⟨gap a, fun w hw ↦ Or.inl (Or.inr hw), isOpen_gap a, hza⟩
  · exact ⟨gap b, fun w hw ↦ Or.inr hw, isOpen_gap b, hzb⟩

private theorem gap_subset_basicInterval {a b y : I}
    (hy : y ∈ basicInterval a b) : gap y ⊆ basicInterval a b := by
  rcases hy with (⟨hay, hyb⟩ | hya) | hyb
  · by_cases hyc : y ∈ cantorSetIᶜ
    · by_cases hga : y ∈ gap a
      · rw [gap_eq_of_mem hga]
        exact fun z hz ↦ Or.inl (Or.inr hz)
      · by_cases hgb : y ∈ gap b
        · rw [gap_eq_of_mem hgb]
          exact fun z hz ↦ Or.inr hz
        · intro z hz
          have hna : a ∉ gap y := fun h ↦ hga (gap_eq_of_mem h ▸ mem_gap_self.2 hyc)
          have hnb : b ∉ gap y := fun h ↦ hgb (gap_eq_of_mem h ▸ mem_gap_self.2 hyc)
          have hy' : y ∈ gap y := mem_gap_self.2 hyc
          have haz : a ≤ z := by
            by_contra hlt
            push Not at hlt
            exact hna ((gap_ordConnected y).out hz hy' ⟨hlt.le, hay⟩)
          have hzb : z ≤ b := by
            by_contra hlt
            push Not at hlt
            exact hnb ((gap_ordConnected y).out hy' hz ⟨hyb, hlt.le⟩)
          exact Or.inl (Or.inl ⟨haz, hzb⟩)
    · rw [gap_eq_empty_of_notMem hyc]
      exact empty_subset _
  · rw [gap_eq_of_mem hya]
    exact fun z hz ↦ Or.inl (Or.inr hz)
  · rw [gap_eq_of_mem hyb]
    exact fun z hz ↦ Or.inr hz

private theorem isOpen_basicInterval {a b : I} (hab : a ≤ b)
    (ha : a = 0 ∨ a ∈ cantorSetIᶜ) (hb : b = 1 ∨ b ∈ cantorSetIᶜ) :
    IsOpen (basicIntervalSpace a b) := by
  refine ⟨isOpen_I_basicInterval hab ha hb, ?_, ?_⟩
  · intro y hy
    have hsub := gap_subset_basicInterval hy
    exact finite_empty.subset fun z hz ↦ (hz.2 (hsub hz.1)).elim
  · intro x hx y hxcl _
    obtain ⟨z, hzb, hzy⟩ :=
      mem_closure_iff.1 hxcl (basicInterval a b) (isOpen_I_basicInterval hab ha hb) hx
    rw [← gap_eq_of_mem hzy]
    exact gap_subset_basicInterval hzb

private theorem sSup_gap_mem_closure_diff {a x : I} (ha : a ∈ cantorSetIᶜ) (hx : x ∈ cantorSetI)
    (hax : a < x) :
    sSup (gap a) ∈ Icc a x ∧ sSup (gap a) ∈ closure (gap a) ∧ sSup (gap a) ∉ gap a := by
  have hne : (gap a).Nonempty := ⟨a, mem_gap_self.2 ha⟩
  have hle : ∀ z ∈ gap a, z ≤ x := by
    intro z hz
    by_contra hlt
    push Not at hlt
    have hxmem : x ∈ gap a :=
      (gap_ordConnected a).out (mem_gap_self.2 ha) hz ⟨hax.le, hlt.le⟩
    exact gap_subset a hxmem hx
  have hsup_le : sSup (gap a) ≤ x := csSup_le hne hle
  have ha_le : a ≤ sSup (gap a) := le_csSup (OrderTop.bddAbove _) (mem_gap_self.2 ha)
  have hcl : sSup (gap a) ∈ closure (gap a) := csSup_mem_closure hne (OrderTop.bddAbove _)
  have hnotmem : sSup (gap a) ∉ gap a := by
    intro hmem
    have hlt1 : (sSup (gap a)).val < 1 := by
      rcases eq_or_lt_of_le (sSup (gap a)).prop.2 with heq | hlt
      · exfalso
        have h1 : sSup (gap a) = 1 := Subtype.ext heq
        exact gap_subset a (h1 ▸ hmem) one_mem_cantorSetI
      · exact hlt
    obtain ⟨r, hr, hrsub⟩ := Metric.isOpen_iff.1 (isOpen_gap a) (sSup (gap a)) hmem
    let δ : ℝ := min (r / 2) ((1 - (sSup (gap a)).val) / 2)
    have hδ : 0 < δ := lt_min (by linarith) (by linarith)
    let w : I := ⟨(sSup (gap a)).val + δ, ⟨by linarith [(sSup (gap a)).prop.1],
      by linarith [min_le_right (r / 2) ((1 - (sSup (gap a)).val) / 2)]⟩⟩
    have hwmem : w ∈ gap a := hrsub (by
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      have : w.val - (sSup (gap a)).val = δ := by simp only [add_sub_cancel_left, w]
      rw [this, abs_of_pos hδ]
      linarith [min_le_left (r / 2) ((1 - (sSup (gap a)).val) / 2)])
    have hwle : w ≤ sSup (gap a) := le_csSup (OrderTop.bddAbove _) hwmem
    have hwgt : (sSup (gap a)).val < w.val := by simp only [lt_add_iff_pos_right, hδ, w]
    exact (not_le.2 hwgt) hwle
  exact ⟨⟨ha_le, hsup_le⟩, hcl, hnotmem⟩

private theorem sInf_gap_mem_closure_diff {b x : I} (hb : b ∈ cantorSetIᶜ) (hx : x ∈ cantorSetI)
    (hxb : x < b) :
    sInf (gap b) ∈ Icc x b ∧ sInf (gap b) ∈ closure (gap b) ∧ sInf (gap b) ∉ gap b := by
  have hne : (gap b).Nonempty := ⟨b, mem_gap_self.2 hb⟩
  have hge : ∀ z ∈ gap b, x ≤ z := by
    intro z hz
    by_contra hlt
    push Not at hlt
    have hxmem : x ∈ gap b :=
      (gap_ordConnected b).out hz (mem_gap_self.2 hb) ⟨hlt.le, hxb.le⟩
    exact gap_subset b hxmem hx
  have hx_le : x ≤ sInf (gap b) := le_csInf hne hge
  have hinf_le : sInf (gap b) ≤ b := csInf_le (OrderBot.bddBelow _) (mem_gap_self.2 hb)
  have hcl : sInf (gap b) ∈ closure (gap b) := csInf_mem_closure hne (OrderBot.bddBelow _)
  have hnotmem : sInf (gap b) ∉ gap b := by
    intro hmem
    have hgt0 : 0 < (sInf (gap b)).val := by
      rcases eq_or_lt_of_le (sInf (gap b)).prop.1 with heq | hlt
      · exfalso
        have h0 : sInf (gap b) = 0 := Subtype.ext heq.symm
        exact gap_subset b (h0 ▸ hmem) zero_mem_cantorSetI
      · exact hlt
    obtain ⟨r, hr, hrsub⟩ := Metric.isOpen_iff.1 (isOpen_gap b) (sInf (gap b)) hmem
    let δ : ℝ := min (r / 2) ((sInf (gap b)).val / 2)
    have hδ : 0 < δ := lt_min (by linarith) (by linarith)
    let w : I := ⟨(sInf (gap b)).val - δ,
      ⟨by linarith [min_le_right (r / 2) ((sInf (gap b)).val / 2)],
        by linarith [(sInf (gap b)).prop.2]⟩⟩
    have hwmem : w ∈ gap b := hrsub (by
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      have : w.val - (sInf (gap b)).val = -δ := by simp only [sub_sub_cancel_left, w]
      rw [this, abs_neg, abs_of_pos hδ]
      linarith [min_le_left (r / 2) ((sInf (gap b)).val / 2)])
    have hwge : sInf (gap b) ≤ w := csInf_le (OrderBot.bddBelow _) hwmem
    have hwlt : w.val < (sInf (gap b)).val := by simp only [sub_lt_self_iff, hδ, w]
    exact (not_le.2 hwlt) hwge
  exact ⟨⟨hx_le, hinf_le⟩, hcl, hnotmem⟩

private theorem isCompact_basicInterval {a b x : I} (hx : x ∈ cantorSetI)
    (ha : a = 0 ∨ (a ∈ cantorSetIᶜ ∧ a < x)) (hb : b = 1 ∨ (b ∈ cantorSetIᶜ ∧ x < b))
    (hax : a ≤ x) (hxb : x ≤ b) : IsCompact (basicIntervalSpace a b) := by
  rw [isCompact_iff_finite_subcover]
  intro ι O hO hcov
  have hcomp : IsCompact (toSpace '' Icc a b) :=
    (isCompact_Icc (a := a) (b := b)).image continuous_toSpace
  have hcov_icc : (toSpace '' Icc a b) ⊆ ⋃ i, O i := by
    rintro _ ⟨z, hz, rfl⟩
    exact hcov (Or.inl (Or.inl hz))
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover O hO hcov_icc
  refine ⟨t, fun z hz ↦ ?_⟩
  rcases hz with (hz | hza) | hzb
  · exact ht ⟨z, hz, rfl⟩
  · rcases ha with rfl | ⟨hac, halt⟩
    · rw [gap_zero] at hza; exact hza.elim
    · obtain ⟨hmem, hcl, hng⟩ := sSup_gap_mem_closure_diff hac hx halt
      obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht ⟨sSup (gap a), ⟨hmem.1, hmem.2.trans hxb⟩, rfl⟩)
      exact mem_iUnion₂.2 ⟨i, hit, (hO i).2.2 _ hi a hcl hng hza⟩
  · rcases hb with rfl | ⟨hbc, hblt⟩
    · rw [gap_one] at hzb; exact hzb.elim
    · obtain ⟨hmem, hcl, hng⟩ := sInf_gap_mem_closure_diff hbc hx hblt
      obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht ⟨sInf (gap b), ⟨hax.trans hmem.1, hmem.2⟩, rfl⟩)
      exact mem_iUnion₂.2 ⟨i, hit, (hO i).2.2 _ hi b hcl hng hzb⟩

private theorem injectivelyPathConnectedSpace_basicInterval {a b : I} (hab : a ≤ b)
    (ha : a = 0 ∨ a ∈ cantorSetIᶜ) (hb : b = 1 ∨ b ∈ cantorSetIᶜ) :
    InjectivelyPathConnectedSpace (basicIntervalSpace a b) := by
  have hord := ordConnected_basicInterval hab ha hb
  refine ⟨fun p q hpq ↦ ?_⟩
  let pI : I := p.val
  let qI : I := q.val
  have hmem : ∀ t : I, (toSpace (linearPathI pI qI t)) ∈ basicIntervalSpace a b := fun t ↦ by
    have hm := linearPathI_mem_Icc pI qI t
    rcases le_total pI qI with h | h
    · rw [min_eq_left h, max_eq_right h] at hm
      exact hord.out p.prop q.prop hm
    · rw [min_eq_right h, max_eq_left h] at hm
      exact hord.out q.prop p.prop hm
  let g : Path p q :=
    { toFun := fun t ↦ ⟨toSpace (linearPathI pI qI t), hmem t⟩
      continuous_toFun :=
        (continuous_toSpace.comp (linearPathI pI qI).continuous).subtype_mk hmem
      source' := Subtype.ext (linearPathI pI qI).source
      target' := Subtype.ext (linearPathI pI qI).target }
  refine ⟨g, fun s t hst ↦ ?_⟩
  exact linearPathI_injective (fun h ↦ hpq (Subtype.ext h)) (congrArg Subtype.val hst)

private theorem exists_basicInterval_subset {x : I} {U : Set Space} (hx : x ∈ cantorSetI)
    (hU : IsOpen U) (hxU : x ∈ U) :
    ∃ a b : I, a ≤ x ∧ x ≤ b ∧
      (a = 0 ∨ (a ∈ cantorSetIᶜ ∧ a < x)) ∧
      (b = 1 ∨ (b ∈ cantorSetIᶜ ∧ x < b)) ∧
      basicInterval a b ⊆ U := by
  obtain ⟨r, hr, hrsub⟩ := Metric.isOpen_iff.1 hU.1 x hxU
  have hball : ∀ z : I, |z.val - x.val| < r → z ∈ U :=
    fun z hz ↦ hrsub (by
      change dist z x < r
      rw [Subtype.dist_eq, Real.dist_eq]
      exact hz)
  have ha : ∃ a : I, a ≤ x ∧ (a = 0 ∨ (a ∈ cantorSetIᶜ ∧ a < x)) ∧ Icc a x ⊆ U := by
    by_cases hx0 : x = 0
    · subst hx0
      exact ⟨0, le_rfl, Or.inl rfl, fun z hz ↦ by
        have : z = 0 := le_antisymm hz.2 hz.1
        subst this; exact hxU⟩
    · have hxpos : 0 < x.val := lt_of_le_of_ne x.prop.1 (fun h ↦ hx0 (Subtype.ext h.symm))
      have hlt : max (x.val - r) 0 < x.val := max_lt (by linarith) hxpos
      obtain ⟨t, ht, htloc⟩ := exists_locConst_mem_Ioo hlt
      let a : I := ⟨t, ⟨(le_max_right _ _).trans ht.1.le, ht.2.le.trans x.prop.2⟩⟩
      refine ⟨a, ht.2.le, Or.inr ⟨mem_cantorSetI_compl.2 htloc, ht.2⟩, fun z hz ↦ hball z ?_⟩
      rw [abs_lt]
      have h1 : x.val - r < a.val := lt_of_le_of_lt (le_max_left _ _) ht.1
      have h2 : a.val ≤ z.val := hz.1
      have h3 : z.val ≤ x.val := hz.2
      constructor <;> linarith
  have hb : ∃ b : I, x ≤ b ∧ (b = 1 ∨ (b ∈ cantorSetIᶜ ∧ x < b)) ∧ Icc x b ⊆ U := by
    by_cases hx1 : x = 1
    · subst hx1
      exact ⟨1, le_rfl, Or.inl rfl, fun z hz ↦ by
        have : z = 1 := le_antisymm hz.2 hz.1
        subst this; exact hxU⟩
    · have hxlt1 : x.val < 1 := lt_of_le_of_ne x.prop.2 (fun h ↦ hx1 (Subtype.ext h))
      have hlt : x.val < min (x.val + r) 1 := lt_min (by linarith) hxlt1
      obtain ⟨t, ht, htloc⟩ := exists_locConst_mem_Ioo hlt
      let b : I := ⟨t, ⟨x.prop.1.trans ht.1.le, ht.2.le.trans (min_le_right _ _)⟩⟩
      refine ⟨b, ht.1.le, Or.inr ⟨mem_cantorSetI_compl.2 htloc, ht.1⟩, fun z hz ↦ hball z ?_⟩
      rw [abs_lt]
      have h1 : b.val < x.val + r := lt_of_lt_of_le ht.2 (min_le_left _ _)
      have h2 : x.val ≤ z.val := hz.1
      have h3 : z.val ≤ b.val := hz.2
      constructor <;> linarith
  obtain ⟨a, hax, ha', haU⟩ := ha
  obtain ⟨b, hxb, hb', hbU⟩ := hb
  refine ⟨a, b, hax, hxb, ha', hb', ?_⟩
  intro z hz
  rcases hz with (⟨haz, hzb⟩ | hza) | hzb
  · rcases le_total z x with hzx | hxz
    · exact haU ⟨haz, hzx⟩
    · exact hbU ⟨hxz, hzb⟩
  · rcases ha' with rfl | ⟨hac, halt⟩
    · rw [gap_zero] at hza; exact hza.elim
    · obtain ⟨hmem, hcl, hng⟩ := sSup_gap_mem_closure_diff hac hx halt
      exact hU.2.2 _ (haU hmem) a hcl hng hza
  · rcases hb' with rfl | ⟨hbc, hblt⟩
    · rw [gap_one] at hzb; exact hzb.elim
    · obtain ⟨hmem, hcl, hng⟩ := sInf_gap_mem_closure_diff hbc hx hblt
      exact hU.2.2 _ (hbU hmem) b hcl hng hzb

instance prespectralSpace : PrespectralSpace Space := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
  intro x U hxU hU
  by_cases hx : x ∈ cantorSetI
  · obtain ⟨a, b, hax, hxb, ha, hb, hsub⟩ := exists_basicInterval_subset hx hU hxU
    have ha' : a = 0 ∨ a ∈ cantorSetIᶜ := ha.imp_right And.left
    have hb' : b = 1 ∨ b ∈ cantorSetIᶜ := hb.imp_right And.left
    refine ⟨basicIntervalSpace a b,
      ⟨isOpen_basicInterval (hax.trans hxb) ha' hb',
        isCompact_basicInterval hx ha hb hax hxb⟩,
      Or.inl (Or.inl ⟨hax, hxb⟩), hsub⟩
  · have hxmem : (x : I) ∈ gap x := mem_gap_self.2 hx
    let W : Set Space := U ∩ (gap x : Set Space)
    have hfin : (gap x \ (W : Set I)).Finite := by
      refine (hU.2.1 x hxU).subset fun z hz ↦ ⟨hz.1, fun hzu ↦ hz.2 ⟨hzu, hz.1⟩⟩
    refine ⟨W, ⟨isOpen_cofinite_gap inter_subset_right hfin,
      isCompact_cofinite_gap inter_subset_right⟩, ⟨hxU, hxmem⟩, inter_subset_left⟩

instance locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Space := by
  refine ⟨fun x U hU hxU ↦ ?_⟩
  by_cases hx : (x : I) ∈ cantorSetI
  · obtain ⟨a, b, hax, hxb, ha, hb, hsub⟩ := exists_basicInterval_subset hx hU hxU
    have ha' : a = 0 ∨ a ∈ cantorSetIᶜ := ha.imp_right And.left
    have hb' : b = 1 ∨ b ∈ cantorSetIᶜ := hb.imp_right And.left
    refine ⟨basicIntervalSpace a b, isOpen_basicInterval (hax.trans hxb) ha' hb',
      Or.inl (Or.inl ⟨hax, hxb⟩), hsub,
      injectivelyPathConnectedSpace_basicInterval (hax.trans hxb) ha' hb'⟩
  · have hxmem : (x : I) ∈ gap x := mem_gap_self.2 hx
    let W : Set Space := U ∩ (gap x : Set Space)
    have hfin : (gap x \ (W : Set I)).Finite := by
      refine (hU.2.1 x hxU).subset fun z hz ↦ ⟨hz.1, fun hzu ↦ hz.2 ⟨hzu, hz.1⟩⟩
    refine ⟨W, isOpen_cofinite_gap inter_subset_right hfin,
      ⟨hxU, hxmem⟩, inter_subset_left,
      injectivelyPathConnectedSpace_cofinite_gap inter_subset_right hfin⟩

/-! ### Separation axioms: T₀ and not T₁ -/

instance t0Space : T0Space Space := by
  rw [t0Space_iff_inseparable]
  intro x y hxy
  by_contra hne
  let xI : I := x
  let yI : I := y
  have hneI : xI ≠ yI := hne
  by_cases hx : xI ∈ cantorSetI
  · by_cases hy : yI ∈ cantorSetI
    · have hsep : ∀ u v : I, u ∈ cantorSetI → v ∈ cantorSetI → u < v →
          ¬ Inseparable (toSpace u) (toSpace v) := by
        intro u v hu hv huv hinsep
        obtain ⟨t, ht, htloc⟩ := exists_locConst_mem_Ioo huv
        let b : I := ⟨t, ⟨u.prop.1.trans ht.1.le, ht.2.le.trans v.prop.2⟩⟩
        have hopen : IsOpen (basicIntervalSpace 0 b) :=
          isOpen_basicInterval (unitInterval.nonneg b) (Or.inl rfl)
            (Or.inr (mem_cantorSetI_compl.2 htloc))
        have hu_mem : toSpace u ∈ basicIntervalSpace 0 b :=
          Or.inl (Or.inl ⟨unitInterval.nonneg u, ht.1.le⟩)
        have hv_not : toSpace v ∉ basicIntervalSpace 0 b := by
          rintro ((⟨_, hvb⟩ | hv0) | hvb)
          · exact (not_le.2 ht.2) hvb
          · rw [gap_zero] at hv0; exact hv0
          · exact gap_subset b hvb hv
        exact hv_not ((hinsep.mem_open_iff hopen).1 hu_mem)
      rcases lt_or_gt_of_ne hneI with hlt | hgt
      · exact hsep xI yI hx hy hlt hxy
      · exact hsep yI xI hy hx hgt hxy.symm
    · let Gy : Set Space := gap yI
      have hyopen : IsOpen Gy :=
        isOpen_cofinite_gap (U := Gy) Subset.rfl (finite_empty.subset fun z hz ↦ (hz.2 hz.1).elim)
      have hymem : y ∈ Gy := mem_gap_self.2 hy
      have hxnot : x ∉ Gy := fun h ↦ gap_subset yI h hx
      exact hxnot ((hxy.mem_open_iff hyopen).2 hymem)
  · let Gx : Set Space := (gap xI \ {yI} : Set I)
    have hfin : (gap xI \ (Gx : Set I)).Finite :=
      (finite_singleton yI).subset fun z hz ↦ by
        simp only [Gx, Set.mem_sdiff, not_and, not_not] at hz
        exact hz.2 hz.1
    have hxopen : IsOpen Gx := isOpen_cofinite_gap (U := Gx) Set.sdiff_subset hfin
    have hxmem : x ∈ Gx := ⟨mem_gap_self.2 hx, hneI⟩
    have hynot : y ∉ Gx := fun h ↦ h.2 rfl
    exact hynot ((hxy.mem_open_iff hxopen).1 hxmem)

theorem not_t1Space : ¬ T1Space Space := by
  intro ht1
  let mid : I := ⟨1 / 2, by norm_num, by norm_num⟩
  have hmid : mid ∈ cantorSetIᶜ := mem_cantorSetI_compl.2 <| by
    refine ⟨1 / 3, 2 / 3, by norm_num, by norm_num, fun s hs ↦ ?_⟩
    rw [cantorFun_of_mem_Icc ⟨hs.1.le, hs.2.le⟩, cantorFun_of_mem_Icc ⟨by norm_num, by norm_num⟩]
  have h0lt : (0 : I) < mid := show (0 : ℝ) < 1 / 2 by norm_num
  obtain ⟨_, hcl, hng⟩ := sInf_gap_mem_closure_diff hmid zero_mem_cantorSetI h0lt
  have hne : sInf (gap mid) ≠ mid := by
    intro h
    rw [h] at hng
    exact hng (mem_gap_self.2 hmid)
  have hopen : IsOpen (({mid}ᶜ : Set Space)) := isClosed_singleton.isOpen_compl
  have hsub := hopen.2.2 (sInf (gap mid)) hne mid hcl hng
  exact hsub (mem_gap_self.2 hmid) rfl

/-! ### Not an F-space -/

/-- The Cantor function viewed as a continuous real-valued function on `CantorCofiniteArcs`. -/
noncomputable def cantorFunSpace : C(Space, ℝ) where
  toFun x := cantorFun (x : I).val
  continuous_toFun := by
    rw [continuous_def]
    intro V hV
    rw [isOpen_space_iff]
    refine ⟨(continuous_cantorFun.comp continuous_subtypeVal).isOpen_preimage V hV, ?_, ?_⟩
    · intro y hy
      refine finite_empty.subset fun z hz ↦ ?_
      have hconst : cantorFun z.val = cantorFun y.val := cantorFun_const_on_gap hz.1
      exact hz.2 (by change cantorFun z.val ∈ V; rw [hconst]; exact hy)
    · intro x hx y hxcl _ z hz
      have hconst : cantorFun z.val = cantorFun x.val := by
        have hmem : cantorFun x.val ∈ closure ((fun w : I ↦ cantorFun w.val) '' gap y) :=
          image_closure_subset_closure_image (continuous_cantorFun.comp continuous_subtypeVal)
            (mem_image_of_mem _ hxcl)
        have himg : (fun w : I ↦ cantorFun w.val) '' gap y ⊆ {cantorFun z.val} := by
          rintro _ ⟨w, hw, rfl⟩
          rw [mem_singleton_iff]
          exact (cantorFun_const_on_gap hw).trans (cantorFun_const_on_gap hz).symm
        have hsing : cantorFun x.val ∈ ({cantorFun z.val} : Set ℝ) := by
          rw [← isClosed_singleton.closure_eq]
          exact closure_mono himg hmem
        exact hsing.symm
      change cantorFun z.val ∈ V
      rw [hconst]
      exact hx

private noncomputable def oscFun (y : ℝ) : ℝ := (y - 1 / 2) * Real.sin (1 / (y - 1 / 2))

private theorem continuous_oscFun : Continuous oscFun := by
  rw [continuous_iff_continuousAt]
  intro y
  by_cases hy : y = 1 / 2
  · subst hy
    rw [ContinuousAt, Metric.tendsto_nhds_nhds]
    intro ε hε
    refine ⟨ε, hε, fun z hz ↦ ?_⟩
    simp only [oscFun, sub_self, zero_mul, Real.dist_eq, sub_zero, abs_mul] at hz ⊢
    calc |z - 1 / 2| * |Real.sin (1 / (z - 1 / 2))|
        ≤ |z - 1 / 2| * 1 := by gcongr; exact Real.abs_sin_le_one _
      _ = |z - 1 / 2| := mul_one _
      _ < ε := hz
  · have hsub : y - 1 / 2 ≠ 0 := sub_ne_zero.2 hy
    unfold oscFun
    fun_prop (disch := assumption)

theorem not_fSpace : ¬ FSpace Space := by
  intro hF
  let f : C(Space, ℝ) :=
    ⟨fun x ↦ max 0 (oscFun (cantorFunSpace x)),
      continuous_const.max (continuous_oscFun.comp cantorFunSpace.continuous)⟩
  let g : C(Space, ℝ) :=
    ⟨fun x ↦ max 0 (-oscFun (cantorFunSpace x)),
      continuous_const.max (continuous_oscFun.neg.comp cantorFunSpace.continuous)⟩
  have hdisj : Disjoint {x : Space | f x ≠ 0} {x : Space | g x ≠ 0} := by
    rw [Set.disjoint_left]
    intro x hfx hgx
    have h1 : 0 < oscFun (cantorFunSpace x) := by
      by_contra hle; push Not at hle; exact hfx (max_eq_left hle)
    have h2 : 0 < -oscFun (cantorFunSpace x) := by
      by_contra hle; push Not at hle; exact hgx (max_eq_left hle)
    linarith
  have hcl_disj := hF.out f g hdisj
  let pI : I := ⟨1 / 3, by norm_num, by norm_num⟩
  let p : Space := pI
  have hp_val : cantorFun pI.val = 1 / 2 := cantorFun_of_mem_Icc ⟨le_rfl, by norm_num⟩
  have hmem_cl : ∀ (s : ℝ) (_hs : s = 1 ∨ s = -1),
      p ∈ closure {x : Space | 0 < s * oscFun (cantorFunSpace x)} := by
    intro s hs
    rw [mem_closure_iff]
    intro U hU hpU
    obtain ⟨r, hr, hrsub⟩ := Metric.isOpen_iff.1 hU.1 pI hpU
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < 3 * r by linarith)
      (by norm_num : (1 / 3 : ℝ) < 1)
    let sn : ℝ := (1 - (1 / 3 : ℝ) ^ (n + 1)) / 3
    have hsn_lt : sn < 1 / 3 := by
      have hpos : (0 : ℝ) < (1 / 3 : ℝ) ^ (n + 1) := by positivity
      dsimp only [sn]; linarith
    have hsn_gt : 1 / 3 - r < sn := by
      have hpow : (1 / 3 : ℝ) ^ (n + 1) < (1 / 3 : ℝ) ^ n := by
        rw [pow_succ]; nlinarith [pow_pos (by norm_num : (0 : ℝ) < 1 / 3) n]
      dsimp only [sn]; linarith
    have hsn_nonneg : 0 ≤ sn := by
      have hle : (1 / 3 : ℝ) ^ (n + 1) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
      dsimp only [sn]; linarith
    have hcf_sn : cantorFun sn = 1 / 2 - (1 / 2 : ℝ) ^ (n + 2) := by
      rw [cantorFun_of_le_third hsn_lt.le]
      have h3 : 3 * sn = 1 - (1 / 3 : ℝ) ^ (n + 1) := by dsimp only [sn]; ring
      rw [h3, cantorFun_one_sub_pow_third, pow_succ]
      ring
    have hδ : (0 : ℝ) < (1 / 2 : ℝ) ^ (n + 2) := by positivity
    obtain ⟨k, hk⟩ := exists_nat_gt (1 / ((1 / 2 : ℝ) ^ (n + 2) * (2 * Real.pi)))
    let θ : ℝ := if s = 1 then 2 * (k + 1) * Real.pi + Real.pi / 2
                 else 2 * (k + 1) * Real.pi + 3 * Real.pi / 2
    have hθ_pos : 0 < θ := by
      have hpi := Real.pi_pos
      simp only [θ]; split_ifs <;> positivity
    have hθ_gt : 1 / (1 / 2 : ℝ) ^ (n + 2) < θ := by
      have hpi := Real.pi_pos
      have h1 : 1 / (1 / 2 : ℝ) ^ (n + 2) < (k : ℝ) * (2 * Real.pi) := by
        rw [div_lt_iff₀ (by positivity)] at hk
        rw [div_lt_iff₀ hδ]
        nlinarith
      simp only [θ]; split_ifs <;> nlinarith
    let y : ℝ := 1 / 2 - 1 / θ
    have hy_mem : y ∈ Icc (cantorFun sn) (cantorFun pI.val) := by
      rw [hcf_sn, hp_val]
      constructor
      · have : 1 / θ < (1 / 2 : ℝ) ^ (n + 2) := by
          rw [div_lt_iff₀ hθ_pos]
          rw [div_lt_iff₀ hδ] at hθ_gt
          linarith
        dsimp only [y]; linarith
      · have : 0 < 1 / θ := by positivity
        dsimp only [y]; linarith
    obtain ⟨x₀, hx₀_icc, hx₀_eq⟩ :=
      intermediate_value_Icc hsn_lt.le continuous_cantorFun.continuousOn hy_mem
    let xI : I := ⟨x₀, ⟨hsn_nonneg.trans hx₀_icc.1, hx₀_icc.2.trans (by norm_num)⟩⟩
    have hxU : xI ∈ U := by
      refine hrsub ?_
      change dist xI pI < r
      rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
      change -r < x₀ - 1 / 3 ∧ x₀ - 1 / 3 < r
      exact ⟨by linarith [hx₀_icc.1], by linarith [hx₀_icc.2]⟩
    refine ⟨xI, hxU, ?_⟩
    change 0 < s * oscFun (cantorFun x₀)
    rw [hx₀_eq]
    have hsub : y - 1 / 2 = -(1 / θ) := by simp only [one_div, sub_sub_cancel_left, y]
    have hinv : 1 / (y - 1 / 2) = -θ := by rw [hsub]; field_simp
    unfold oscFun
    rw [hinv, hsub, Real.sin_neg]
    rcases hs with rfl | rfl
    · simp only [θ, ↓reduceIte]
      have hsin : Real.sin (2 * (↑k + 1) * Real.pi + Real.pi / 2) = 1 := by
        have : 2 * ((k : ℝ) + 1) * Real.pi + Real.pi / 2 =
            Real.pi / 2 + ((k + 1 : ℕ) : ℝ) * (2 * Real.pi) := by push_cast; ring
        rw [this, Real.sin_add_nat_mul_two_pi, Real.sin_pi_div_two]
      rw [hsin]
      have hpi := Real.pi_pos
      have : 0 < 1 / (2 * ((k : ℝ) + 1) * Real.pi + Real.pi / 2) := by positivity
      linarith
    · simp only [θ, show (-1 : ℝ) ≠ 1 by norm_num, ↓reduceIte]
      have hsin : Real.sin (2 * (↑k + 1) * Real.pi + 3 * Real.pi / 2) = -1 := by
        have : 2 * ((k : ℝ) + 1) * Real.pi + 3 * Real.pi / 2 =
            3 * Real.pi / 2 + ((k + 1 : ℕ) : ℝ) * (2 * Real.pi) := by push_cast; ring
        rw [this, Real.sin_add_nat_mul_two_pi]
        rw [show (3 : ℝ) * Real.pi / 2 = Real.pi / 2 + Real.pi by ring,
          Real.sin_add_pi, Real.sin_pi_div_two]
      rw [hsin]
      have hpi := Real.pi_pos
      have : 0 < 1 / (2 * ((k : ℝ) + 1) * Real.pi + 3 * Real.pi / 2) := by positivity
      linarith
  have hp1 : p ∈ closure {x : Space | f x ≠ 0} := by
    refine closure_mono (fun x hx ↦ ?_) (hmem_cl 1 (Or.inl rfl))
    have : 0 < oscFun (cantorFunSpace x) := by simpa only [one_mul, mem_ofPred_eq] using hx
    exact (lt_of_lt_of_le this (le_max_right _ _)).ne'
  have hp2 : p ∈ closure {x : Space | g x ≠ 0} := by
    refine closure_mono (fun x hx ↦ ?_) (hmem_cl (-1) (Or.inr rfl))
    have : 0 < -oscFun (cantorFunSpace x) := by simpa only [Left.neg_pos_iff, neg_mul, one_mul,
        mem_ofPred_eq] using hx
    exact (lt_of_lt_of_le this (le_max_right _ _)).ne'
  exact Set.disjoint_left.1 hcl_disj hp1 hp2

/-! ### Second category -/

theorem not_isMeagre_univ : ¬ IsMeagre (Set.univ : Set Space) := by
  intro hmeagre
  let mid : I := ⟨1 / 2, by norm_num, by norm_num⟩
  have hmid : mid ∈ cantorSetIᶜ := mem_cantorSetI_compl.2 <| by
    refine ⟨1 / 3, 2 / 3, by norm_num, by norm_num, fun s hs ↦ ?_⟩
    rw [cantorFun_of_mem_Icc ⟨hs.1.le, hs.2.le⟩, cantorFun_of_mem_Icc ⟨by norm_num, by norm_num⟩]
  have hGopen : @IsOpen Space _ (gap mid) := isOpen_cofinite_gap Subset.rfl (by simp)
  have hGsub : Subtype.val ⁻¹' Ioo (1 / 3 : ℝ) (2 / 3) ⊆ gap mid := by
    have h1 : Subtype.val ⁻¹' Ioo (1 / 3 : ℝ) (2 / 3) ⊆ cantorSetIᶜ := fun z hz ↦
      mem_cantorSetI_compl.2 ⟨1 / 3, 2 / 3, hz.1, hz.2, fun s hs ↦
        (cantorFun_of_mem_Icc ⟨hs.1.le, hs.2.le⟩).trans
          (cantorFun_of_mem_Icc ⟨hz.1.le, hz.2.le⟩).symm⟩
    have hord : (Subtype.val ⁻¹' Ioo (1 / 3 : ℝ) (2 / 3) : Set I).OrdConnected :=
      ordConnected_Ioo.preimage_mono (Subtype.mono_coe _)
    exact subset_gap_of_ordConnected hord (by norm_num [mid]) h1
  have hGuncount : ¬ (gap mid).Countable := by
    intro hcount
    have hIoo_count : (Ioo (1 / 3 : ℝ) (2 / 3)).Countable := by
      let emb : Ioo (1 / 3 : ℝ) (2 / 3) → gap mid := fun t ↦
        ⟨⟨t.val, ⟨by linarith [t.prop.1], by linarith [t.prop.2]⟩⟩, hGsub t.prop⟩
      have hinj : Function.Injective emb := fun s t h ↦
        Subtype.ext (congrArg (fun z : gap mid ↦ z.val.val) h)
      have : Countable (gap mid) := hcount.to_subtype
      exact Set.countable_coe_iff.1 (hinj.countable)
    have hcard : Cardinal.mk (Ioo (1 / 3 : ℝ) (2 / 3)) = Cardinal.continuum :=
      Cardinal.mk_Ioo_real (by norm_num)
    have hle : Cardinal.mk (Ioo (1 / 3 : ℝ) (2 / 3)) ≤ Cardinal.aleph0 :=
      Cardinal.mk_le_aleph0_iff.2 hIoo_count.to_subtype
    rw [hcard] at hle
    exact not_le.2 Cardinal.aleph0_lt_continuum hle
  let G : Set Space := gap mid
  have hGopen : IsOpen G := isOpen_cofinite_gap (U := G) Subset.rfl (by simp [G])
  have hnd_fin : ∀ S : Set Space, IsNowhereDense S → (S ∩ G).Finite := by
    intro S hS
    by_contra hinf
    have hcl : G ⊆ closure S := by
      intro x hx
      rw [mem_closure_iff]
      intro U hU hxU
      have hge : gap x = gap mid := gap_eq_of_mem hx
      have hfinU : (gap mid \ (U : Set I)).Finite := hge ▸ hU.2.1 x hxU
      have hne : ((S ∩ G) \ (gap mid \ (U : Set I) : Set Space)).Nonempty :=
        (Set.Infinite.sdiff hinf hfinU).nonempty
      obtain ⟨z, ⟨hzS, hzG⟩, hzn⟩ := hne
      have hzU : z ∈ U := by
        by_contra h
        exact hzn ⟨hzG, h⟩
      exact ⟨z, hzU, hzS⟩
    have hne_int : (interior (closure S)).Nonempty :=
      ⟨mid, mem_interior.2 ⟨G, hcl, hGopen, mem_gap_self.2 hmid⟩⟩
    rw [hS] at hne_int
    exact hne_int.ne_empty rfl
  obtain ⟨S, hSnd, hSc, huniv⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hmeagre
  have hGcov : G ⊆ ⋃ T ∈ S, (T ∩ G) := fun x hx ↦ by
    obtain ⟨T, hTS, hxT⟩ := mem_sUnion.1 (huniv (mem_univ x))
    exact mem_iUnion₂.2 ⟨T, hTS, hxT, hx⟩
  exact hGuncount ((hSc.biUnion fun T hT ↦ (hnd_fin T (hSnd T hT)).countable).mono hGcov)

end CantorCofiniteArcs

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ErdosHomogeneity
section _Consolidated_002

/-!
# Strong 2-homogeneity of rational Erdős space

A rank-one perturbation of the identity takes one vector to another when
they share a nonzero coordinate. Composition and translation then give
transitivity on ordered pairs of distinct points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.ErdosSpace

private def update (i : ℕ) (x y z : ErdosSpace) : ErdosSpace :=
  ⟨inclusion z + (inclusion z i / inclusion x i) • (inclusion y - inclusion x), fun j ↦ by
    refine ⟨coordinate z j + coordinate z i / coordinate x i *
      (coordinate y j - coordinate x j), ?_⟩
    push_cast
    simp only [coordinate_cast]
    rfl⟩

private theorem continuous_update (i : ℕ) (x y : ErdosSpace) :
    Continuous (update i x y) := by
  apply isometry_inclusion.isEmbedding.isInducing.continuous_iff.mpr
  exact isometry_inclusion.continuous.add
    (((continuous_coordinate i).div_const (inclusion x i)).smul
      (continuous_const (y := inclusion y - inclusion x)))

private theorem update_inverse (i : ℕ) (x y : ErdosSpace)
    (hx : inclusion x i ≠ 0) (hy : inclusion y i ≠ 0) :
    Function.LeftInverse (update i y x) (update i x y) := by
  intro z
  have h : inclusion (update i x y z) i / inclusion y i = inclusion z i / inclusion x i := by
    change (inclusion z i + inclusion z i / inclusion x i * (inclusion y i - inclusion x i)) /
      inclusion y i = inclusion z i / inclusion x i
    field_simp
    ring
  apply isometry_inclusion.injective
  change inclusion z + (inclusion z i / inclusion x i) • (inclusion y - inclusion x) +
    (inclusion (update i x y z) i / inclusion y i) • (inclusion x - inclusion y) = inclusion z
  rw [h, add_assoc, ← smul_add, sub_add_sub_cancel, sub_self, smul_zero, add_zero]

private theorem move_of_coordinate (i : ℕ) (x y : ErdosSpace)
    (hx : inclusion x i ≠ 0) (hy : inclusion y i ≠ 0) :
    ∃ e : ErdosSpace ≃ₜ ErdosSpace, e 0 = 0 ∧ e x = y := by
  let e : ErdosSpace ≃ₜ ErdosSpace :=
    { toFun := update i x y
      invFun := update i y x
      left_inv := update_inverse i x y hx hy
      right_inv := update_inverse i y x hy hx
      continuous_toFun := continuous_update i x y
      continuous_invFun := continuous_update i y x }
  refine ⟨e, isometry_inclusion.injective ?_, isometry_inclusion.injective ?_⟩
  · change inclusion 0 + (inclusion 0 i / inclusion x i) • (inclusion y - inclusion x) =
      inclusion 0
    simp only [inclusion_zero, ZeroMemClass.coe_zero, PreLp.zero_apply, zero_div, zero_smul,
        add_zero]
  · change inclusion x + (inclusion x i / inclusion x i) • (inclusion y - inclusion x) =
      inclusion y
    rw [div_self hx, one_smul, add_comm, sub_add_cancel]

private theorem exists_coordinate {x : ErdosSpace} (hx : x ≠ 0) :
    ∃ i, inclusion x i ≠ 0 := by
  by_contra! h
  exact hx (isometry_inclusion.injective (lp.ext (funext h)))

private theorem move_nonzero (x y : ErdosSpace) (hx : x ≠ 0) (hy : y ≠ 0) :
    ∃ e : ErdosSpace ≃ₜ ErdosSpace, e 0 = 0 ∧ e x = y := by
  obtain ⟨i, hi⟩ := exists_coordinate hx
  obtain ⟨j, hj⟩ := exists_coordinate hy
  by_cases h : inclusion y i = 0
  · by_cases k : inclusion x j = 0
    · have hi' : inclusion (x + y) i ≠ 0 := by simpa only [inclusion_add, AddSubgroup.coe_add,
        PreLp.add_apply, h, add_zero, ne_eq] using hi
      have hj' : inclusion (x + y) j ≠ 0 := by simpa only [inclusion_add, AddSubgroup.coe_add,
          PreLp.add_apply, k, zero_add, ne_eq] using hj
      obtain ⟨f, hf, hf'⟩ := move_of_coordinate i x (x + y) hi hi'
      obtain ⟨g, hg, hg'⟩ := move_of_coordinate j (x + y) y hj' hj
      exact ⟨f.trans g, by simp [hf, hg], by simp [hf', hg']⟩
    · exact move_of_coordinate j x y k hj
  · exact move_of_coordinate i x y hi h

/-- Rational Erdős space is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneousSpace : StronglyTwoHomogeneousSpace ErdosSpace := by
  constructor
  intro a b c d hab hcd
  obtain ⟨e, h0, he⟩ := move_nonzero (b - a) (d - c) (sub_ne_zero.mpr hab.symm)
    (sub_ne_zero.mpr hcd.symm)
  refine ⟨((Homeomorph.addRight (-a)).trans e).trans (Homeomorph.addRight c), ?_, ?_⟩
  · simp only [Homeomorph.trans_apply, Homeomorph.coe_addRight, add_neg_cancel, h0, zero_add]
  · simp only [Homeomorph.trans_apply, Homeomorph.coe_addRight, ← sub_eq_add_neg, he,
      sub_add_cancel]

end TopologyByExample.ErdosSpace

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.PolBaire
section _Consolidated_003

/-!
# A closed copy of Baire space in Pol's space

Prepending omega to each sequence makes membership in every extra subbasic open set
independent of the sequence. A coordinatewise retraction then gives a closed embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Pol

noncomputable section

/-- The coordinate ordinals carry the discrete topology in the product. -/
local instance : TopologicalSpace Level := ⊥
local instance : DiscreteTopology Level := ⟨rfl⟩

/-- The first infinite ordinal in the coordinate set. -/
def bound : Level := Ordinal.ToType.mk ⟨Ordinal.omega0, Ordinal.omega0_lt_omega_one⟩

/-- The finite ordinal attached to a natural number. -/
def digit (n : ℕ) : Level :=
  Ordinal.ToType.mk ⟨n, (Ordinal.natCast_lt_omega0 n).trans Ordinal.omega0_lt_omega_one⟩

private theorem digit_lt (n : ℕ) : digit n < bound :=
  Ordinal.ToType.mk.strictMono (Subtype.mk_lt_mk.mpr (Ordinal.natCast_lt_omega0 n))

private theorem digit_injective : Injective digit := by
  intro m n h
  have he : (m : Ordinal.{0}) = n :=
    congrArg Subtype.val (Ordinal.ToType.mk.injective h)
  exact Nat.cast_injective he

/-- Place the first infinite ordinal before a sequence of finite ordinals. -/
def baire (f : ℕ → ℕ) : Space :=
  ⟨fun n ↦ Nat.casesOn n bound (fun k ↦ digit (f k))⟩

private theorem continuous_baire : Continuous baire := by
  refine continuous_inf_rng.mpr ⟨continuous_induced_rng.mpr ?_, continuous_generateFrom_iff.mpr ?_⟩
  · apply continuous_pi
    rintro (_ | n)
    · exact continuous_const
    · change Continuous (fun f : ℕ → ℕ ↦ digit (f n))
      exact (continuous_of_discreteTopology (f := digit)).comp
        (show Continuous (fun f : ℕ → ℕ ↦ f n) from continuous_apply n)
  · rintro _ ⟨a, rfl⟩
    by_cases h : bound < a
    · have he : baire ⁻¹' initial a = univ := by
        apply eq_univ_of_forall
        intro f
        rintro (_ | n)
        · exact h
        · exact (digit_lt (f n)).trans h
      rw [he]
      exact isOpen_univ
    · have he : baire ⁻¹' initial a = ∅ := eq_empty_of_forall_notMem fun _ hf ↦ h (hf 0)
      rw [he]
      exact isOpen_empty

/-- The copy of Baire space with initial coordinate omega is closed. -/
theorem isClosedEmbedding_baire : IsClosedEmbedding baire := by
  have : SubmetrizableSpace Space := submetrizable
  let r : Space → ℕ → ℕ := fun x n ↦ invFun digit (x.coord (n + 1))
  have hr : Continuous r := by
    have hc : Continuous Space.coord :=
      continuous_inf_dom_left (t₂ := generateFrom (Set.range initial))
        (continuous_induced_dom (f := Space.coord) (t := inferInstance))
    apply continuous_pi
    intro n
    exact (continuous_of_discreteTopology (f := invFun digit)).comp
      ((continuous_apply (n + 1)).comp hc)
  have hi : LeftInverse r baire :=
    fun f ↦ funext fun n ↦ leftInverse_invFun digit_injective (f n)
  exact hi.isClosedEmbedding hr continuous_baire

/-- A closed subspace would inherit weak local compactness. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Space :=
  fun _ ↦ BaireSpace.not_weaklyLocallyCompactSpace
    isClosedEmbedding_baire.weaklyLocallyCompactSpace

/-- Baire space cannot be a subspace of a scattered space. -/
theorem not_scatteredSpace : ¬ ScatteredSpace Space := by
  intro h
  have hs := scatteredSpace_of_continuous_of_finite_preimage continuous_baire
    fun y ↦ (finite_singleton y).preimage isClosedEmbedding_baire.injective.injOn
  exact not_subsingleton ℕ (scatteredSpace_pi_nat_iff.mp hs)

/-- Local countability would make the Lindelöf copy of Baire space countable. -/
theorem not_locallyCountableSpace : ¬ LocallyCountableSpace Space := by
  intro h
  have := LocallyCountableSpace.of_embedding isClosedEmbedding_baire.isEmbedding
  have hle := Cardinal.mk_le_aleph0_iff.mpr (LocallyCountableSpace.countable (X := ℕ → ℕ))
  rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat,
    Cardinal.aleph0_power_aleph0] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

end
end TopologyByExample.Pol

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.PolishInterlaceOrder
section _Consolidated_004

/-!
# An obstruction to orderability near an accumulation of intervals

Suppose a real subspace contains an interval ending at zero. On the right of zero
a compact part and its complement accumulate, and the compact part is relatively
open there. In a compatible order a first point of the compact part after a point
of the complement would need an immediate predecessor. A left interval and
accumulation from the right at that predecessor make this impossible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.PolishInterlace

variable {S K : Set ℝ} {δ : ℝ} {X : Type*} [TopologicalSpace X] [LinearOrder X]
  [OrderTopology X] {f : S → X}

private theorem between (hf : IsOpenEmbedding f) {a b y : S}
    (hs : Icc a.val b.val ⊆ S) (h : f y ∈ Icc (f a) (f b)) (hab : a.val ≤ b.val) :
    y.val ∈ Icc a.val b.val := by
  let T : Set S := Subtype.val ⁻¹' Icc a.val b.val
  have hc : IsPreconnected T := by
    unfold T
    rw [← IsInducing.subtypeVal.isPreconnected_image,
      image_preimage_eq_of_subset (by rw [Subtype.range_val]; exact hs)]
    exact isPreconnected_Icc
  have ha : a ∈ T := left_mem_Icc.mpr hab
  have hb : b ∈ T := right_mem_Icc.mpr hab
  obtain ⟨z, hz, he⟩ := (hc.image f hf.continuous.continuousOn).Icc_subset
    (mem_image_of_mem f ha) (mem_image_of_mem f hb) h
  rwa [← hf.injective he]

omit [LinearOrder X] [OrderTopology X] in
private theorem open_radius (hf : IsOpenEmbedding f) {U : Set X} (hu : IsOpen U)
    {x : S} (hx : f x ∈ U) :
    ∃ ε > 0, ∀ y : S, |y.val - x.val| < ε → f y ∈ U := by
  obtain ⟨ε, he, hsub⟩ := Metric.mem_nhds_iff.mp ((hu.preimage hf.continuous).mem_nhds hx)
  exact ⟨ε, he, fun y hy ↦ hsub (show y ∈ Metric.ball x ε by
    rwa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq])⟩

private theorem no_jump (hf : IsOpenEmbedding f) {x : S}
    (hl : ∃ a, a < x.val ∧ Icc a x.val ⊆ S)
    (hr : ∀ ε > 0, ∃ y ∈ S, y ∈ Ioo x.val (x.val + ε))
    {p : X} (hp : f x < p) : ∃ z, f x < z ∧ z < p := by
  by_contra h
  have hmax {z : X} (hz : z < p) : z ≤ f x := le_of_not_gt fun h' ↦ h ⟨z, h', hz⟩
  obtain ⟨l, hlx, hs⟩ := hl
  obtain ⟨ε, he, he'⟩ := open_radius hf isOpen_Iio hp
  obtain ⟨a, ha, hax⟩ := exists_between (max_lt hlx (sub_lt_self x.val he))
  let u : S := ⟨a, hs ⟨le_trans (le_max_left _ _) ha.le, hax.le⟩⟩
  have hux : u.val < x.val := hax
  have hu : f u < p := he' u (abs_lt.mpr ⟨by
    have := (max_lt_iff.mp ha).2
    change -ε < a - x.val
    linarith, (sub_neg.mpr hux).trans he⟩)
  have hlt := lt_of_le_of_ne (hmax hu) (fun e ↦ hux.ne (congrArg Subtype.val (hf.injective e)))
  obtain ⟨r, hr', hsub⟩ := open_radius hf isOpen_Ioo
    (show f x ∈ Ioo (f u) p from ⟨hlt, hp⟩)
  obtain ⟨y, hy, hxy, hyr⟩ := hr r hr'
  let v : S := ⟨y, hy⟩
  have hv := hsub v (show |y - x.val| < r by rw [abs_of_pos (sub_pos.mpr hxy)]; linarith)
  have hm := between hf
    (show Icc u.val x.val ⊆ S from (Icc_subset_Icc_left (max_lt_iff.mp ha).1.le).trans hs)
    (show f v ∈ Icc (f u) (f x) from ⟨hv.1.le, hmax hv.2⟩) hux.le
  exact hxy.not_ge hm.2

private theorem first_after {C : Set X} (hc : IsCompact C) {q c : X} (hq : q ∉ C)
    (hc' : c ∈ C) (hqc : q < c) (ho : ∀ p ∈ C, p ∈ Icc q c → C ∈ 𝓝 p) :
    ∃ b ∈ Icc q c, b ∉ C ∧ ∃ p, b < p ∧ ¬∃ z, b < z ∧ z < p := by
  obtain ⟨p, hp⟩ := (hc.inter_right isClosed_Ici).exists_isLeast ⟨c, hc', hqc.le⟩
  have hpc := hp.2 (show c ∈ C ∩ Ici q from ⟨hc', hqc.le⟩)
  have hqp := lt_of_le_of_ne (show q ≤ p from hp.1.2) (fun e ↦ hq (e.symm ▸ hp.1.1))
  have hn : ∀ b ∈ Ico q p, b ∉ C := fun b hb h ↦ hb.2.not_ge (hp.2 ⟨h, hb.1⟩)
  have hn' : ¬IsLUB (Ico q p) p := by
    intro h
    obtain ⟨b, hb, hb'⟩ := mem_closure_iff_nhds.mp (h.mem_closure ⟨q, le_rfl, hqp⟩)
      C (ho p hp.1.1 ⟨hqp.le, hpc⟩)
    exact hn b hb' hb
  have h : ¬∀ b ∈ upperBounds (Ico q p), p ≤ b :=
    fun h ↦ hn' ⟨fun _ hz ↦ hz.2.le, h⟩
  push Not at h
  obtain ⟨b, hb, hbp⟩ := h
  have hqb := hb (show q ∈ Ico q p from ⟨le_rfl, hqp⟩)
  refine ⟨b, ⟨hqb, hbp.le.trans hpc⟩, hn b ⟨hqb, hbp⟩, p, hbp, ?_⟩
  rintro ⟨z, hz, hz'⟩
  exact hz.not_ge (hb ⟨hqb.trans hz.le, hz'⟩)

variable (hδ : 0 < δ) (hneg : Icc (-1) 0 ⊆ S) (hK : K ⊆ S) (hc : IsCompact K)
  (ho : ∀ x ∈ K, 0 < x → ∃ ε > 0, ∀ y ∈ S, |y - x| < ε → y ∈ K)
  (hk : ∀ ε > 0, ∃ x ∈ K, x ∈ Ioo 0 ε)
  (hq : ∀ ε > 0, ∃ x ∈ S, x ∈ Ioo 0 ε ∧ x ∉ K)
  (hl : ∀ x ∈ S, x ∈ Ioo 0 δ → x ∉ K → ∃ a, a < x ∧ Icc a x ⊆ S)
  (hr : ∀ x ∈ S, x ∈ Ioo 0 δ → x ∉ K → ∀ ε > 0, ∃ y ∈ S, y ∈ Ioo x (x + ε))

include hδ hneg hK hc ho hk hq hl hr

private theorem obstruction (hf : IsOpenEmbedding f) {m o : S} (hm : m.val = -1)
    (hz : o.val = 0) (hmo : f m < f o) : False := by
  have hpos {x : S} (hx : 0 < x.val) (h : f m < f x) : f o < f x := by
    refine lt_of_not_ge fun h' ↦ ?_
    have ht := between hf (a := m) (b := o) (y := x) (by rwa [hm, hz])
      ⟨h.le, h'⟩ (by rw [hm, hz]; exact neg_one_lt_zero.le)
    exact hx.not_ge (ht.2.trans_eq hz)
  let U : Set S := Subtype.val ⁻¹' Ioo (-1) δ
  have hu : IsOpen U := isOpen_Ioo.preimage continuous_subtypeVal
  have hu' : o ∈ U := by
    change o.val ∈ Ioo (-1) δ
    rw [hz]
    exact ⟨neg_one_lt_zero, hδ⟩
  obtain ⟨V, hv, hv', hov, hvu⟩ := exists_isOpen_ordConnected_mem_subset
    (hf.isOpenMap U hu) (mem_image_of_mem f hu')
  obtain ⟨ε, he, he'⟩ := open_radius hf (hv.inter isOpen_Ioi)
    (show f o ∈ V ∩ Ioi (f m) from ⟨hov, hmo⟩)
  obtain ⟨c, hck, hc0, hce⟩ := hk ε he
  let w : S := ⟨c, hK hck⟩
  have hw := he' w (by rw [hz, sub_zero, abs_of_pos (show 0 < w.val from hc0)]; exact hce)
  have how : f o < f w := hpos hc0 hw.2
  obtain ⟨r, hr', hr''⟩ := open_radius hf isOpen_Ioo
    (show f o ∈ Ioo (f m) (f w) from ⟨hmo, how⟩)
  obtain ⟨q, hqs, ⟨hq0, hqr⟩, hqk⟩ := hq r hr'
  let u : S := ⟨q, hqs⟩
  have hu' := hr'' u (by rw [hz, sub_zero, abs_of_pos (show 0 < u.val from hq0)]; exact hqr)
  have hou : f o < f u := hpos hq0 hu'.1
  have hloc (p : X) (hp : p ∈ Icc (f u) (f w)) : ∃ z : S, f z = p ∧ z.val ∈ Ioo 0 δ := by
    have hop := hou.trans_le hp.1
    obtain ⟨z, hzU, rfl⟩ := hvu (hv'.out hov hw.1 (show p ∈ Icc (f o) (f w) from
      ⟨hop.le, hp.2⟩))
    refine ⟨z, rfl, ?_, hzU.2⟩
    by_contra! hn
    have hsub : Icc m.val z.val ⊆ S := by
      rw [hm]
      exact (Icc_subset_Icc_right hn).trans hneg
    have hmz : m.val < z.val := by rw [hm]; exact hzU.1
    have hz' := between hf hsub (show f o ∈ Icc (f m) (f z) from ⟨hmo.le, hop.le⟩) hmz.le
    exact hop.ne (congrArg f (Subtype.ext (le_antisymm hz'.2 (hn.trans_eq hz.symm))))
  let C : Set S := Subtype.val ⁻¹' K
  have hcomp : IsCompact C := by
    unfold C
    rw [Subtype.isCompact_iff, image_preimage_eq_of_subset (by rw [Subtype.range_val]; exact hK)]
    exact hc
  have hq' : f u ∉ f '' C := by
    rintro ⟨z, hzC, hzu⟩
    exact hqk (show u ∈ C from hf.injective hzu ▸ hzC)
  have hopen : ∀ p ∈ f '' C, p ∈ Icc (f u) (f w) → f '' C ∈ 𝓝 p := by
    rintro _ ⟨z, hzC, rfl⟩ hp
    obtain ⟨v, hvz, hv0⟩ := hloc _ hp
    obtain ⟨a, ha, ha'⟩ := ho z.val hzC (show 0 < z.val from hf.injective hvz ▸ hv0.1)
    apply hf.isOpenMap.image_mem_nhds
    refine Metric.mem_nhds_iff.mpr ⟨a, ha, fun y hy ↦ ha' y y.property ?_⟩
    rwa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] at hy
  obtain ⟨b, hb, hbc, p, hbp, hn⟩ := first_after (hcomp.image hf.continuous) hq'
    (mem_image_of_mem f (show w ∈ C from hck)) hu'.2 hopen
  obtain ⟨z, rfl, hz'⟩ := hloc b hb
  have hzk : z.val ∉ K := fun h ↦ hbc (mem_image_of_mem f (show z ∈ C from h))
  exact hn (no_jump hf (hl z z.property hz' hzk) (hr z z.property hz' hzk) hbp)

private theorem no_embedding (hf : IsOpenEmbedding f) : False := by
  let m : S := ⟨-1, hneg (left_mem_Icc.mpr neg_one_lt_zero.le)⟩
  let o : S := ⟨0, hneg (right_mem_Icc.mpr neg_one_lt_zero.le)⟩
  have hne : f m ≠ f o := fun h ↦ neg_one_lt_zero.ne (congrArg Subtype.val (hf.injective h))
  rcases lt_or_gt_of_ne hne with h | h
  · exact obstruction hδ hneg hK hc ho hk hq hl hr hf rfl rfl h
  · exact obstruction (X := Xᵒᵈ) (m := m) (o := o) hδ hneg hK hc ho hk hq hl hr hf rfl rfl h

/-- Interlacing a compact subset and its complement near the right end of an interval
under the given one-sided hypotheses obstructs a compatible linear order even after
adjoining an arbitrary disjoint summand. -/
theorem sum_not_linearlyOrderable {Y : Type*} [TopologicalSpace Y] :
    ¬∃ o : LinearOrder (S ⊕ Y), @OrderTopology (S ⊕ Y) _ o.toPreorder := by
  rintro ⟨o, ht⟩
  exact @no_embedding S K δ (S ⊕ Y) _ o ht Sum.inl hδ hneg hK hc ho hk hq hl hr .inl

end TopologyByExample.PolishInterlace

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.PolishInterlaceExamples
section _Consolidated_005

/-!
# Nonorderable sums with the interlaced intervals

Adding Baire space, with or without an isolated point, preserves the
obstruction to a compatible linear order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.PolishInterlace

/-- Adding Baire space gives a nonorderable sum. -/
theorem not_orderable_baire :
    ¬∃ o : LinearOrder (Space ⊕ (ℕ → ℕ)), @OrderTopology (Space ⊕ (ℕ → ℕ)) _ o.toPreorder :=
  sum_not_linearlyOrderable zero_lt_one hneg hK hc ho hk hq hl hr

/-- The sum is still nonorderable after adding an isolated point. -/
theorem not_orderable_point :
    ¬∃ o : LinearOrder ((Space ⊕ (ℕ → ℕ)) ⊕ Unit),
      @OrderTopology ((Space ⊕ (ℕ → ℕ)) ⊕ Unit) _ o.toPreorder := by
  intro h
  exact sum_not_linearlyOrderable zero_lt_one hneg hK hc ho hk hq hl hr
    ((Homeomorph.linearlyOrderable_iff (Homeomorph.sumAssoc Space (ℕ → ℕ) Unit)).mp h)

end TopologyByExample.PolishInterlace

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.RefinedErdosInfinity
section _Consolidated_006

/-!
# A nonregular dispersion-point refinement

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample
namespace RefinedErdosInfinity

/-- A convergent countable set with dense complement exists at the dispersion point. -/
theorem exists_deletedSet :
    ∃ K : Set CompleteErdosInfinity, K.Countable ∧ CompleteErdosInfinity.point ∉ K ∧
      CompleteErdosInfinity.point ∈ closure K ∧
      IsClosed (insert CompleteErdosInfinity.point K) ∧ Dense Kᶜ := by
  let : Nontrivial CompleteErdosInfinity :=
    ⟨⟨CompleteErdosInfinity.ofErdos 0, CompleteErdosInfinity.point,
      CompleteErdosInfinity.ofErdos_ne_point 0⟩⟩
  let : ConnectedSpace CompleteErdosInfinity := ⟨inferInstance⟩
  exact exists_refinement_sequence_set CompleteErdosInfinity.point

/-- The countable set whose complement is declared open. -/
def deletedSet : Set CompleteErdosInfinity := exists_deletedSet.choose

/-- The chosen set's convergence and density properties. -/
theorem deletedSet_spec : deletedSet.Countable ∧ CompleteErdosInfinity.point ∉ deletedSet ∧
    CompleteErdosInfinity.point ∈ closure deletedSet ∧
    IsClosed (insert CompleteErdosInfinity.point deletedSet) ∧ Dense deletedSetᶜ :=
  exists_deletedSet.choose_spec

end RefinedErdosInfinity

/-- The complete Erdős dispersion space with the convergent set's complement made open. -/
def RefinedErdosInfinity : Type := CompleteErdosInfinity

namespace RefinedErdosInfinity

/-- The identity equivalence to the original space. -/
def toOriginal : RefinedErdosInfinity ≃ CompleteErdosInfinity := Equiv.refl _

instance : TopologicalSpace RefinedErdosInfinity :=
  induced toOriginal inferInstance ⊓ generateFrom {toOriginal ⁻¹' deletedSetᶜ}

/-- The original dispersion point. -/
def point : RefinedErdosInfinity := toOriginal.symm CompleteErdosInfinity.point

instance : Nonempty RefinedErdosInfinity := ⟨point⟩

/-- The refinement map to the original space is continuous. -/
theorem continuous_toOriginal : Continuous toOriginal :=
  continuous_iff_le_induced.mpr inf_le_left

instance : FunctionallyHausdorffSpace RefinedErdosInfinity :=
  FunctionallyHausdorffSpace.of_injective_continuous toOriginal.injective continuous_toOriginal

instance : PreconnectedSpace RefinedErdosInfinity := by
  change @PreconnectedSpace CompleteErdosInfinity
    (induced id inferInstance ⊓ generateFrom {deletedSetᶜ})
  rw [induced_id]
  exact preconnectedSpace_dense_refinement deletedSet_spec.2.2.2.2

/-- The old limit point prevents regularity of the refined topology. -/
theorem not_regularSpace : ¬ RegularSpace RefinedErdosInfinity := by
  change ¬ @RegularSpace CompleteErdosInfinity
    (induced id inferInstance ⊓ generateFrom {deletedSetᶜ})
  rw [induced_id]
  exact not_regularSpace_open_refinement deletedSet_spec.2.2.2.2 deletedSet_spec.2.1
    (by simpa only [compl_compl] using deletedSet_spec.2.2.1)

/-- The added open set has no regular open neighbourhood basis at the dispersion point. -/
theorem not_semiregularSpace : ¬ SemiregularSpace RefinedErdosInfinity := by
  change ¬ @SemiregularSpace CompleteErdosInfinity
    (induced id inferInstance ⊓ generateFrom {deletedSetᶜ})
  rw [induced_id]
  exact not_semiregularSpace_open_refinement deletedSet_spec.2.2.2.2 deletedSet_spec.2.1
    (by simpa only [compl_compl] using deletedSet_spec.2.2.1)

instance : SecondCountableTopology RefinedErdosInfinity :=
  secondCountableTopology_inf
    (secondCountableTopology_induced RefinedErdosInfinity CompleteErdosInfinity toOriginal)
    (@SecondCountableTopology.mk _ (generateFrom _) ⟨_, countable_singleton _, rfl⟩)

instance : HasDispersionPoint RefinedErdosInfinity where
  exists_point := by
    refine ⟨point, isTotallyDisconnected_of_image continuous_toOriginal.continuousOn
      toOriginal.injective ?_⟩
    have hs : toOriginal '' ({point}ᶜ : Set RefinedErdosInfinity) ⊆
        {CompleteErdosInfinity.point}ᶜ := by
      rintro _ ⟨x, hx, rfl⟩
      intro he
      apply hx
      exact toOriginal.injective he
    exact fun S hS hconn =>
      CompleteErdosInfinity.isTotallyDisconnected_compl_point S (hS.trans hs) hconn

instance : MetacompactSpace RefinedErdosInfinity := by
  change @MetacompactSpace CompleteErdosInfinity
    (induced id inferInstance ⊓ generateFrom {deletedSetᶜ})
  rw [induced_id]
  exact metacompactSpace_open_refinement (fun _ => inferInstance)

instance : BaireSpace RefinedErdosInfinity := by
  let : BaireSpace (deletedSetᶜ : Set CompleteErdosInfinity) :=
    deletedSet_spec.1.isGδ_compl.baireSpace_of_dense deletedSet_spec.2.2.2.2
  change @BaireSpace CompleteErdosInfinity
    (induced id inferInstance ⊓ generateFrom {deletedSetᶜ})
  rw [induced_id]
  exact baireSpace_dense_refinement deletedSet_spec.2.2.2.2

/-- The refinement has the same underlying cardinality as the original space. -/
theorem cardinalityContinuum : CardinalityContinuum RefinedErdosInfinity :=
  CompleteErdosInfinity.cardinalityContinuum

/-- Sigma-compactness would pass continuously to the original space. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace RefinedErdosInfinity := by
  intro h
  let := h
  have hs := isSigmaCompact_univ.image continuous_toOriginal
  rw [Set.image_univ_of_surjective toOriginal.surjective] at hs
  exact CompleteErdosInfinity.not_sigmaCompactSpace (isSigmaCompact_univ_iff.mp hs)

/-- Pseudocompactness would make the original second-countable metric space compact. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace RefinedErdosInfinity := by
  intro h
  let := h
  let : PseudocompactSpace CompleteErdosInfinity :=
    PseudocompactSpace.of_surjective continuous_toOriginal toOriginal.surjective
  let : CountablyCompactSpace CompleteErdosInfinity :=
    countablyCompactSpace_of_limitPointCompact
      limitPointCompact_of_normalSpace_of_pseudocompactSpace
  let : CompactSpace CompleteErdosInfinity := LindelofSpace.compactSpace
  exact CompleteErdosInfinity.not_sigmaCompactSpace inferInstance

end RefinedErdosInfinity
end TopologyByExample

end
end
end _Consolidated_006
