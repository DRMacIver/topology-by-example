/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Theorems.UniformCone

/-!
# TBE-OP-5502: contractible, not `σ`-compact, weakly infinite-dimensional Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x151ContractibleAndNotSigmaCompactAndWeaklyInfiniteDimH82E463`
using `UniformCone (ℕ → ℕ)`. It is contractible (`uniformCone_contractible`), contains Baire space
`ℕ → ℕ` as a closed base (hence not `σ`-compact), decomposes into `{apex}` and `(ℕ → ℕ) × (0, 1]`
(hence countable-dimensional and weakly infinite-dimensional), and carries the complete separable
cone metric `ρ((x, s), (y, t)) = |s - t| + min s t * d_B(x, y)` inducing the `UniformCone`
topology.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5502

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open Set Filter Topology TopologicalSpace

open Classical in
private noncomputable def baireDist (x y : ℕ → ℕ) : ℝ :=
  if h : x = y then 0 else ((1 / 2 : ℝ) ^ Nat.find (Function.ne_iff.1 h))

private theorem baireDist_self (x : ℕ → ℕ) : baireDist x x = 0 := by simp [baireDist]

private theorem baireDist_nonneg (x y : ℕ → ℕ) : 0 ≤ baireDist x y := by
  unfold baireDist; split_ifs <;> positivity

private theorem baireDist_le_one (x y : ℕ → ℕ) : baireDist x y ≤ 1 := by
  unfold baireDist
  split_ifs
  · norm_num
  · exact pow_le_one₀ (by norm_num) (by norm_num)

private theorem baireDist_comm (x y : ℕ → ℕ) : baireDist x y = baireDist y x := by
  by_cases h : x = y
  · subst h; rfl
  · have h' : y ≠ x := Ne.symm h
    simp only [baireDist, h, h', ↓reduceDIte]
    congr 1
    apply le_antisymm
    · exact Nat.find_le (Ne.symm (Nat.find_spec (Function.ne_iff.1 h')))
    · exact Nat.find_le (Ne.symm (Nat.find_spec (Function.ne_iff.1 h)))

private theorem baireDist_eq_zero {x y : ℕ → ℕ} (h : baireDist x y = 0) : x = y := by
  by_contra hne
  simp only [baireDist, hne, ↓reduceDIte] at h
  exact (pow_pos (by norm_num : (0 : ℝ) < 1 / 2) _).ne' h

private theorem baireDist_lt_pow_iff {x y : ℕ → ℕ} (N : ℕ) :
    baireDist x y < (1 / 2 : ℝ) ^ N ↔ ∀ k ≤ N, x k = y k := by
  by_cases h : x = y
  · subst h
    simp [baireDist_self, pow_pos]
  · simp only [baireDist, h, ↓reduceDIte]
    constructor
    · intro hlt k hk
      by_contra hne
      have hle : Nat.find (Function.ne_iff.1 h) ≤ k := Nat.find_le hne
      have hpow : (1 / 2 : ℝ) ^ N ≤ (1 / 2 : ℝ) ^ Nat.find (Function.ne_iff.1 h) :=
        pow_le_pow_of_le_one (by norm_num) (by norm_num) (hle.trans hk)
      linarith
    · intro hall
      have hgt : N < Nat.find (Function.ne_iff.1 h) := by
        by_contra hle
        push Not at hle
        exact Nat.find_spec (Function.ne_iff.1 h) (hall _ hle)
      exact pow_lt_pow_right_of_lt_one₀ (by norm_num) (by norm_num) hgt

private theorem baireDist_triangle (x y z : ℕ → ℕ) :
    baireDist x z ≤ baireDist x y + baireDist y z := by
  have hultra : baireDist x z ≤ max (baireDist x y) (baireDist y z) := by
    by_cases hxz : x = z
    · rw [hxz, baireDist_self]
      exact le_max_of_le_left (baireDist_nonneg z y)
    · let n := Nat.find (Function.ne_iff.1 hxz)
      have hne : x n ≠ z n := Nat.find_spec (Function.ne_iff.1 hxz)
      have hcases : x n ≠ y n ∨ y n ≠ z n := by
        by_contra h; push Not at h; exact hne (h.1.trans h.2)
      rcases hcases with hxy | hyz
      · refine le_max_of_le_left ?_
        have hxy' : x ≠ y := fun h ↦ hxy (congrFun h n)
        simp only [baireDist, hxz, hxy', ↓reduceDIte]
        exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.find_le hxy)
      · refine le_max_of_le_right ?_
        have hyz' : y ≠ z := fun h ↦ hyz (congrFun h n)
        simp only [baireDist, hxz, hyz', ↓reduceDIte]
        exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.find_le hyz)
  exact hultra.trans (max_le (le_add_of_nonneg_right (baireDist_nonneg y z))
    (le_add_of_nonneg_left (baireDist_nonneg x y)))

private noncomputable def coneDist : UniformCone (ℕ → ℕ) → UniformCone (ℕ → ℕ) → ℝ
  | none, none => 0
  | none, some q => q.2.val
  | some p, none => p.2.val
  | some p, some q => |p.2.val - q.2.val| + min p.2.val q.2.val * baireDist p.1 q.1

private theorem coneDist_self (a : UniformCone (ℕ → ℕ)) : coneDist a a = 0 := by
  cases a with
  | none => rfl
  | some p => simp [coneDist, baireDist_self]

private theorem coneDist_comm (a b : UniformCone (ℕ → ℕ)) : coneDist a b = coneDist b a := by
  cases a <;> cases b <;> simp [coneDist, abs_sub_comm, min_comm, baireDist_comm]

private theorem coneDist_eq_zero {a b : UniformCone (ℕ → ℕ)} (h : coneDist a b = 0) : a = b := by
  cases a with
  | none =>
    cases b with
    | none => rfl
    | some q => exact (q.2.property.1.ne' h).elim
  | some p =>
    cases b with
    | none => exact (p.2.property.1.ne' h).elim
    | some q =>
      simp only [coneDist] at h
      have h1 : 0 ≤ |p.2.val - q.2.val| := abs_nonneg _
      have h2 : 0 ≤ min p.2.val q.2.val * baireDist p.1 q.1 :=
        mul_nonneg (le_min p.2.property.1.le q.2.property.1.le) (baireDist_nonneg _ _)
      have habs : |p.2.val - q.2.val| = 0 := by linarith
      have hprod : min p.2.val q.2.val * baireDist p.1 q.1 = 0 := by linarith
      have ht : p.2 = q.2 := Subtype.ext (sub_eq_zero.1 (abs_eq_zero.1 habs))
      have hmpos : 0 < min p.2.val q.2.val := lt_min p.2.property.1 q.2.property.1
      have hd0 : baireDist p.1 q.1 = 0 := (mul_eq_zero.1 hprod).resolve_left hmpos.ne'
      have hx : p.1 = q.1 := baireDist_eq_zero hd0
      cases p; cases q; simp only at hx ht; subst hx; subst ht; rfl

private theorem coneDist_triangle_aux {s u t dxy dyz dxz : ℝ}
    (hs : 0 ≤ s) (hu : 0 ≤ u) (ht : 0 ≤ t)
    (hd1 : 0 ≤ dxy) (hd2 : 0 ≤ dyz)
    (hdle : dxz ≤ 1) (hdtri : dxz ≤ dxy + dyz) :
    |s - t| + min s t * dxz ≤ |s - u| + min s u * dxy + (|u - t| + min u t * dyz) := by
  by_cases hmu : min s t ≤ u
  · have h1 : min s t ≤ min s u := le_min (min_le_left s t) hmu
    have h2 : min s t ≤ min u t := le_min hmu (min_le_right s t)
    have habs : |s - t| ≤ |s - u| + |u - t| := abs_sub_le s u t
    have hmul : min s t * dxz ≤ min s u * dxy + min u t * dyz := by
      have hm0 : 0 ≤ min s t := le_min hs ht
      calc min s t * dxz ≤ min s t * (dxy + dyz) := mul_le_mul_of_nonneg_left hdtri hm0
        _ = min s t * dxy + min s t * dyz := mul_add _ _ _
        _ ≤ min s u * dxy + min u t * dyz :=
          add_le_add (mul_le_mul_of_nonneg_right h1 hd1) (mul_le_mul_of_nonneg_right h2 hd2)
    linarith
  · push Not at hmu
    have hus : u ≤ s := (hmu.trans_le (min_le_left s t)).le
    have hut : u ≤ t := (hmu.trans_le (min_le_right s t)).le
    rw [min_eq_right hus, min_eq_left hut]
    have habs : |s - t| + (min s t - u) ≤ |s - u| + |u - t| := by
      rw [abs_of_nonneg (sub_nonneg.2 hus), abs_of_nonpos (sub_nonpos.2 hut)]
      by_cases hst : s ≤ t
      · rw [min_eq_left hst, abs_of_nonpos (sub_nonpos.2 hst)]; linarith
      · rw [min_eq_right (le_of_not_ge hst), abs_of_nonneg (sub_nonneg.2 (le_of_not_ge hst))]
        linarith
    have hmul : min s t * dxz ≤ (min s t - u) + u * dxy + u * dyz := by
      have h1 : (min s t - u) * dxz ≤ (min s t - u) * 1 :=
        mul_le_mul_of_nonneg_left hdle (by linarith)
      have h2 : u * dxz ≤ u * (dxy + dyz) := mul_le_mul_of_nonneg_left hdtri hu
      linarith
    linarith

private theorem coneDist_triangle (a b c : UniformCone (ℕ → ℕ)) :
    coneDist a c ≤ coneDist a b + coneDist b c := by
  cases a with
  | none =>
    cases b with
    | none => simp [coneDist]
    | some p =>
      cases c with
      | none => simp [coneDist]; linarith [p.2.property.1]
      | some q =>
        simp only [coneDist]
        have h1 : q.2.val ≤ p.2.val + |p.2.val - q.2.val| := by
          linarith [neg_le_abs (p.2.val - q.2.val)]
        have h2 : 0 ≤ min p.2.val q.2.val * baireDist p.1 q.1 :=
          mul_nonneg (le_min p.2.property.1.le q.2.property.1.le) (baireDist_nonneg _ _)
        linarith
  | some p =>
    cases b with
    | none =>
      cases c with
      | none => simp [coneDist]
      | some q =>
        simp only [coneDist]
        have h1 : min p.2.val q.2.val * baireDist p.1 q.1 ≤ min p.2.val q.2.val :=
          mul_le_of_le_one_right (le_min p.2.property.1.le q.2.property.1.le) (baireDist_le_one _ _)
        by_cases hpq : p.2.val ≤ q.2.val
        · rw [min_eq_left hpq] at h1 ⊢
          rw [abs_of_nonpos (sub_nonpos.2 hpq)]; linarith [p.2.property.1]
        · rw [min_eq_right (le_of_not_ge hpq)] at h1 ⊢
          rw [abs_of_nonneg (sub_nonneg.2 (le_of_not_ge hpq))]; linarith [q.2.property.1]
    | some r =>
      cases c with
      | none =>
        simp only [coneDist]
        have h1 : p.2.val ≤ |p.2.val - r.2.val| + r.2.val := by
          linarith [le_abs_self (p.2.val - r.2.val)]
        have h2 : 0 ≤ min p.2.val r.2.val * baireDist p.1 r.1 :=
          mul_nonneg (le_min p.2.property.1.le r.2.property.1.le) (baireDist_nonneg _ _)
        linarith
      | some q =>
        exact coneDist_triangle_aux p.2.property.1.le r.2.property.1.le q.2.property.1.le
          (baireDist_nonneg _ _) (baireDist_nonneg _ _)
          (baireDist_le_one _ _) (baireDist_triangle _ _ _)

private theorem abs_height_sub_le_coneDist (a b : UniformCone (ℕ → ℕ)) :
    |UniformCone.height a - UniformCone.height b| ≤ coneDist a b := by
  cases a with
  | none =>
    cases b with
    | none => simp [coneDist, UniformCone.height]
    | some q => simp [coneDist, UniformCone.height, abs_of_pos q.2.property.1]
  | some p =>
    cases b with
    | none => simp [coneDist, UniformCone.height, abs_of_pos p.2.property.1]
    | some q =>
      simp only [coneDist, UniformCone.height]
      linarith [mul_nonneg (le_min p.2.property.1.le q.2.property.1.le)
        (baireDist_nonneg p.1 q.1)]

@[instance_reducible] private noncomputable def coneMetric : MetricSpace (UniformCone (ℕ → ℕ)) :=
  MetricSpace.ofDistTopology coneDist coneDist_self coneDist_comm coneDist_triangle
    (fun s ↦ by
      rw [UniformCone.isOpen_iff]
      constructor
      · intro ⟨hopen, hapex⟩ z hz
        cases z with
        | none =>
          obtain ⟨ε, hε, hstrip⟩ := hapex hz
          refine ⟨ε, hε, fun w hw ↦ ?_⟩
          cases w with
          | none => exact hz
          | some q => exact hstrip q hw
        | some p =>
          have hp : p ∈ UniformCone.of ⁻¹' s := hz
          rw [isOpen_prod_iff] at hopen
          obtain ⟨U, V, hUo, hVo, hpU, hpV, hsub⟩ := hopen p.1 p.2 hp
          have hpU' : U ∈ nhds p.1 := hUo.mem_nhds hpU
          rw [nhds_pi, Filter.mem_pi'] at hpU'
          obtain ⟨I, t, ht, hIsub⟩ := hpU'
          let N : ℕ := I.sup id
          obtain ⟨δ, hδ, hVball⟩ := Metric.isOpen_iff.1 hVo p.2 hpV
          let r : ℝ := min (p.2.val / 2) (min δ ((p.2.val / 2) * (1 / 2 : ℝ) ^ N))
          have hr : 0 < r := lt_min (half_pos p.2.property.1)
            (lt_min hδ (mul_pos (half_pos p.2.property.1) (pow_pos (by norm_num) N)))
          refine ⟨r, hr, fun w hw ↦ ?_⟩
          cases w with
          | none =>
            have h1 : p.2.val < r := hw
            have h2 : r ≤ p.2.val / 2 := min_le_left _ _
            linarith [p.2.property.1]
          | some q =>
            have hw' : |p.2.val - q.2.val| + min p.2.val q.2.val * baireDist p.1 q.1 < r := hw
            have habs : |p.2.val - q.2.val| < r := by
              have hnonneg : 0 ≤ min p.2.val q.2.val * baireDist p.1 q.1 :=
                mul_nonneg (le_min p.2.property.1.le q.2.property.1.le) (baireDist_nonneg _ _)
              linarith
            have hq2 : p.2.val / 2 < q.2.val := by
              have := (abs_lt.1 habs).2
              linarith [min_le_left (p.2.val / 2) (min δ ((p.2.val / 2) * (1 / 2 : ℝ) ^ N))]
            have hqV : q.2 ∈ V := by
              apply hVball
              rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_sub_comm]
              exact habs.trans_le ((min_le_right _ _).trans (min_le_left _ _))
            have hmin : p.2.val / 2 ≤ min p.2.val q.2.val :=
              le_min (by linarith [p.2.property.1]) hq2.le
            have hbd : baireDist p.1 q.1 < (1 / 2 : ℝ) ^ N := by
              have hprod : min p.2.val q.2.val * baireDist p.1 q.1 <
                  (p.2.val / 2) * (1 / 2 : ℝ) ^ N := by
                have h2 : r ≤ (p.2.val / 2) * (1 / 2 : ℝ) ^ N :=
                  (min_le_right _ _).trans (min_le_right _ _)
                linarith [abs_nonneg (p.2.val - q.2.val)]
              have h3 : (p.2.val / 2) * baireDist p.1 q.1 < (p.2.val / 2) * (1 / 2 : ℝ) ^ N :=
                lt_of_le_of_lt (mul_le_mul_of_nonneg_right hmin (baireDist_nonneg _ _)) hprod
              exact lt_of_mul_lt_mul_left h3 (half_pos p.2.property.1).le
            have hcoord : ∀ k ≤ N, p.1 k = q.1 k := (baireDist_lt_pow_iff N).1 hbd
            have hqU : q.1 ∈ U := by
              apply hIsub
              intro k hk
              have hle : k ≤ N := Finset.le_sup (f := id) hk
              rw [← hcoord k hle]
              exact mem_of_mem_nhds (ht k)
            exact hsub ⟨hqU, hqV⟩
      · intro hball
        constructor
        · rw [isOpen_prod_iff]
          intro x t hxt
          obtain ⟨ε, hε, hεsub⟩ := hball (some (x, t)) hxt
          obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (half_pos hε) (by norm_num : (1 / 2 : ℝ) < 1)
          let U : Set (ℕ → ℕ) := Set.pi (Finset.range (N + 1) : Set ℕ) fun k ↦ {x k}
          let V : Set ConeHeight := Metric.ball t (ε / 2)
          refine ⟨U, V, ?_, Metric.isOpen_ball, ?_, Metric.mem_ball_self (half_pos hε), ?_⟩
          · exact isOpen_set_pi (Finset.finite_toSet _) fun _ _ ↦ isOpen_discrete _
          · intro k _; rfl
          · rintro ⟨y, s⟩ ⟨hyU, hsV⟩
            apply hεsub
            have hcoord : ∀ k ≤ N, x k = y k := fun k hk ↦
              (hyU k (Finset.mem_coe.2 (Finset.mem_range.2 (Nat.lt_succ_of_le hk)))).symm
            have hbd : baireDist x y < (1 / 2 : ℝ) ^ N := (baireDist_lt_pow_iff N).2 hcoord
            have hst : |t.val - s.val| < ε / 2 := by
              rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_sub_comm] at hsV
              exact hsV
            have hmle : min t.val s.val ≤ 1 := (min_le_left _ _).trans t.property.2
            have hmul : min t.val s.val * baireDist x y ≤ baireDist x y :=
              mul_le_of_le_one_left (baireDist_nonneg _ _) hmle
            change |t.val - s.val| + min t.val s.val * baireDist x y < ε
            linarith
        · intro ha
          obtain ⟨ε, hε, hεsub⟩ := hball none ha
          exact ⟨ε, hε, fun p hp ↦ hεsub (some p) hp⟩)
    (fun _ _ ↦ coneDist_eq_zero)

private theorem coneMetric_complete :
    @CompleteSpace (UniformCone (ℕ → ℕ)) coneMetric.toUniformSpace := by
  let _ : MetricSpace (UniformCone (ℕ → ℕ)) := coneMetric
  refine Metric.complete_of_cauchySeq_tendsto fun u hu ↦ ?_
  have hheight : CauchySeq (fun k ↦ UniformCone.height (u k)) := by
    rw [Metric.cauchySeq_iff] at hu ⊢
    intro ε hε
    obtain ⟨N, hN⟩ := hu ε hε
    exact ⟨N, fun m hm n hn ↦ (abs_height_sub_le_coneDist (u m) (u n)).trans_lt (hN m hm n hn)⟩
  obtain ⟨h, hh⟩ := cauchySeq_tendsto_of_complete hheight
  have hh0 : 0 ≤ h := ge_of_tendsto hh (Eventually.of_forall fun k ↦ by
    cases u k with
    | none => exact le_rfl
    | some p => exact p.2.property.1.le)
  have hh1 : h ≤ 1 := le_of_tendsto hh (Eventually.of_forall fun k ↦ by
    cases u k with
    | none => simp [UniformCone.height]
    | some p => exact p.2.property.2)
  rcases eq_or_lt_of_le hh0 with rfl | hhpos
  · refine ⟨none, ?_⟩
    rw [Metric.tendsto_atTop] at hh
    refine Metric.tendsto_atTop.2 fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := hh ε hε
    refine ⟨N, fun n hn ↦ ?_⟩
    have h1 := hN n hn
    cases hu_n : u n with
    | none => change (0 : ℝ) < ε; exact hε
    | some p =>
      rw [hu_n] at h1
      simp only [UniformCone.height, Real.dist_eq, sub_zero, abs_of_pos p.2.property.1] at h1
      exact h1
  · have hev : ∀ᶠ n in atTop, h / 2 < UniformCone.height (u n) :=
      hh.eventually (Ioi_mem_nhds (half_lt_self hhpos))
    obtain ⟨N₀, hN₀⟩ := eventually_atTop.1 hev
    let x : ℕ → (ℕ → ℕ) := fun n ↦ match u n with
      | none => fun _ ↦ 0
      | some p => p.1
    have hbaire_cauchy : ∀ N : ℕ, ∃ M ≥ N₀, ∀ m ≥ M, ∀ n ≥ M, ∀ k ≤ N, x m k = x n k := by
      intro N
      rw [Metric.cauchySeq_iff] at hu
      obtain ⟨M₁, hM₁⟩ := hu ((h / 2) * (1 / 2 : ℝ) ^ N)
        (mul_pos (half_pos hhpos) (pow_pos (by norm_num) N))
      refine ⟨max N₀ M₁, le_max_left _ _, fun m hm n hn ↦ ?_⟩
      have hm0 := hN₀ m ((le_max_left _ _).trans hm)
      have hn0 := hN₀ n ((le_max_left _ _).trans hn)
      have hdist := hM₁ m ((le_max_right _ _).trans hm) n ((le_max_right _ _).trans hn)
      cases hum : u m with
      | none => rw [hum] at hm0; simp only [UniformCone.height] at hm0; linarith
      | some p =>
        cases hun : u n with
        | none => rw [hun] at hn0; simp only [UniformCone.height] at hn0; linarith
        | some q =>
          rw [hum] at hm0; simp only [UniformCone.height] at hm0
          rw [hun] at hn0; simp only [UniformCone.height] at hn0
          rw [hum, hun] at hdist
          have hbd : baireDist p.1 q.1 < (1 / 2 : ℝ) ^ N := by
            have hmin : h / 2 ≤ min p.2.val q.2.val := le_min hm0.le hn0.le
            have hprod : min p.2.val q.2.val * baireDist p.1 q.1 <
                (h / 2) * (1 / 2 : ℝ) ^ N := by
              have h1 : |p.2.val - q.2.val| + min p.2.val q.2.val * baireDist p.1 q.1 <
                  (h / 2) * (1 / 2 : ℝ) ^ N := hdist
              linarith [abs_nonneg (p.2.val - q.2.val)]
            have h3 : (h / 2) * baireDist p.1 q.1 < (h / 2) * (1 / 2 : ℝ) ^ N :=
              lt_of_le_of_lt (mul_le_mul_of_nonneg_right hmin (baireDist_nonneg _ _)) hprod
            exact lt_of_mul_lt_mul_left h3 (half_pos hhpos).le
          simpa [x, hum, hun] using (baireDist_lt_pow_iff N).1 hbd
    choose M hM0 hM using hbaire_cauchy
    let x₀ : ℕ → ℕ := fun k ↦ x (M k) k
    have hx₀ : ∀ N : ℕ, ∀ m ≥ M N, ∀ k ≤ N, x m k = x₀ k := by
      intro N m hm k hk
      let L := max (M N) (M k)
      have h1 : x m k = x L k := hM N m hm L (le_max_left _ _) k hk
      have h2 : x (M k) k = x L k := hM k (M k) le_rfl L (le_max_right _ _) k le_rfl
      exact h1.trans h2.symm
    let lim : UniformCone (ℕ → ℕ) := some (x₀, ⟨h, hhpos, hh1⟩)
    refine ⟨lim, ?_⟩
    rw [Metric.tendsto_atTop] at hh
    refine Metric.tendsto_atTop.2 fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (half_pos hε) (by norm_num : (1 / 2 : ℝ) < 1)
    obtain ⟨K, hK⟩ := hh (ε / 2) (half_pos hε)
    refine ⟨max (max N₀ (M N)) K, fun m hm ↦ ?_⟩
    have hm0 := hN₀ m (((le_max_left _ _).trans (le_max_left _ _)).trans hm)
    have hmM : M N ≤ m := ((le_max_right _ _).trans (le_max_left _ _)).trans hm
    have hmK : K ≤ m := (le_max_right _ _).trans hm
    cases hum : u m with
    | none => rw [hum] at hm0; simp only [UniformCone.height] at hm0; linarith
    | some p =>
      have hcoord : ∀ k ≤ N, p.1 k = x₀ k := by
        simpa [x, hum] using hx₀ N m hmM
      have hbd : baireDist p.1 x₀ < (1 / 2 : ℝ) ^ N := (baireDist_lt_pow_iff N).2 hcoord
      have hht : |p.2.val - h| < ε / 2 := by
        have := hK m hmK
        rw [hum] at this
        simpa [UniformCone.height, Real.dist_eq] using this
      have hmle : min p.2.val h ≤ 1 := (min_le_right _ _).trans hh1
      have hmul : min p.2.val h * baireDist p.1 x₀ ≤ baireDist p.1 x₀ :=
        mul_le_of_le_one_left (baireDist_nonneg _ _) hmle
      change |p.2.val - h| + min p.2.val h * baireDist p.1 x₀ < ε
      linarith

private theorem uniformCone_baire_completelyMetrizable :
    IsCompletelyMetrizableSpace (UniformCone (ℕ → ℕ)) := by
  let _ : MetricSpace (UniformCone (ℕ → ℕ)) := coneMetric
  have _ : CompleteSpace (UniformCone (ℕ → ℕ)) := coneMetric_complete
  infer_instance

private theorem uniformCone_baire_separable : SeparableSpace (UniformCone (ℕ → ℕ)) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense ((ℕ → ℕ) × ConeHeight)
  refine ⟨⟨insert UniformCone.apex (UniformCone.of '' D), (hDc.image _).insert _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨z, hzU⟩ := hUne
  cases z with
  | none => exact ⟨UniformCone.apex, hzU, mem_insert _ _⟩
  | some p =>
    have hpre_open : IsOpen (UniformCone.of ⁻¹' U) := hUo.preimage UniformCone.continuous_of
    obtain ⟨q, hqU, hqD⟩ := (dense_iff_inter_open.1 hDd) _ hpre_open ⟨p, hzU⟩
    exact ⟨UniformCone.of q, hqU, mem_insert_of_mem _ ⟨q, hqD, rfl⟩⟩

private theorem baire_not_sigmaCompact : ¬SigmaCompactSpace (ℕ → ℕ) := by
  intro _
  have hnlc : NowhereLocallyCompactSpace (ℕ → ℕ) :=
    piNat_nowhereLocallyCompact fun _ ↦ by
      obtain ⟨t, ht⟩ := (isCompact_univ (X := ℕ)).elim_finite_subcover (fun n : ℕ ↦ {n})
        (fun n ↦ isOpen_discrete {n}) (fun n _ ↦ mem_iUnion.2 ⟨n, rfl⟩)
      obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
      have hmem := ht (mem_univ m)
      simp only [mem_iUnion, mem_singleton_iff, exists_prop, exists_eq_right'] at hmem
      exact hm hmem
  obtain ⟨K, hKc, hKcov⟩ := SigmaCompactSpace.exists_compact_covering (X := ℕ → ℕ)
  have hdense : ∀ n, Dense (K n)ᶜ := fun n ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    by_contra hdisj
    have hsub : U ⊆ K n := fun y hyU ↦ by
      by_contra hyK
      exact hdisj ⟨y, hyU, hyK⟩
    exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.1 hnlc x)
      ⟨K n, Filter.mem_of_superset (hUo.mem_nhds hxU) hsub, hKc n⟩
  have hopen : ∀ n, IsOpen (K n)ᶜ := fun n ↦ (hKc n).isClosed.isOpen_compl
  have hbaire : Dense (⋂ n, (K n)ᶜ) := dense_iInter_of_isOpen hopen hdense
  obtain ⟨x, hx⟩ := hbaire.nonempty
  have hx' : x ∈ ⋃ n, K n := hKcov ▸ mem_univ x
  obtain ⟨n, hn⟩ := mem_iUnion.1 hx'
  exact (mem_iInter.1 hx n) hn

private theorem uniformCone_baire_weaklyInfiniteDimensional :
    WeaklyInfiniteDimensionalSpace (UniformCone (ℕ → ℕ)) := by
  have _ : IsCompletelyMetrizableSpace (UniformCone (ℕ → ℕ)) :=
    uniformCone_baire_completelyMetrizable
  have _ : SeparableSpace (UniformCone (ℕ → ℕ)) := uniformCone_baire_separable
  let _ : MetricSpace (UniformCone (ℕ → ℕ)) := coneMetric
  have _ : CountableDimensionalSpace (ℕ → ℕ) := zeroDimensional_countableDimensional
  have _ : CountableDimensionalSpace ℝ :=
    have _ := realLine_embeddableInRealLine
    embeddableInRealLine_countableDimensional
  have _ : CountableDimensionalSpace ConeHeight :=
    countableDimensional_of_isEmbedding IsEmbedding.subtypeVal
  have _ : CountableDimensionalSpace ((ℕ → ℕ) × ConeHeight) := prod_countableDimensional
  have hcd : CountableDimensionalSpace (UniformCone (ℕ → ℕ)) := by
    let S : ℕ → Set (UniformCone (ℕ → ℕ))
      | 0 => {UniformCone.apex}
      | _ + 1 => range UniformCone.of
    refine countableDimensional_of_iUnion (A := S) ?_ ?_
    · ext z
      simp only [mem_iUnion, mem_univ, iff_true]
      cases z with
      | none => exact ⟨0, rfl⟩
      | some p => exact ⟨1, ⟨p, rfl⟩⟩
    · intro n
      cases n with
      | zero =>
        have _ : Subsingleton ({UniformCone.apex} : Set (UniformCone (ℕ → ℕ))) :=
          Set.subsingleton_singleton.coe_sort
        exact countableDimensional_of_subsingleton
      | succ k =>
        exact (Homeomorph.countableDimensionalSpace_iff
          UniformCone.isOpenEmbedding_of.isEmbedding.toHomeomorph.symm).2 inferInstance
  exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- TBE-OP-5502: `UniformCone (ℕ → ℕ)` is a contractible, weakly infinite-dimensional,
non-`σ`-compact Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x151ContractibleAndNotSigmaCompactAndWeaklyInfiniteDimH82E463 :=
  by
  exact ⟨UniformCone (ℕ → ℕ), inferInstance, uniformCone_baire_completelyMetrizable,
    uniformCone_contractible, uniformCone_baire_separable,
    fun _ ↦ baire_not_sigmaCompact
      (sigmaCompact_of_isClosedEmbedding UniformCone.isClosedEmbedding_base),
    uniformCone_baire_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5502
