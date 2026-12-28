/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.SectionTest
public import TopologyByExample.Forcing.StringMeasure.Points
import Mathlib.Tactic.Linarith

/-!
# Keeping a large section at a random point

When each horizontal section can fail only on a light set of strings, all
but a small set of points have a large vertical section. As the weights tend
to zero, some large section occurs at the given random point. The masses of
the first coordinate may change throughout the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.PartitionTight Forcing.RandomGuess Forcing.TrivialMiller FairBits
open Filter Topology MeasureTheory

variable {W : Str → Str → Prop} {m : Str → ℝ} {ε δ : ℝ} {𝒩 : Set (Set ℕ)}

/-- A weight bound for the strings excluded at a node. -/
@[expose] def Light (W : Str → Str → Prop) (m : Str → ℝ) (δ : ℝ) :=
  ∀ t, 0 < m t → ∃ S, weight S ≤ ENNReal.ofReal δ ∧
    ∀ v, ¬ W t v → ∃ s ∈ S, s <+: v

private theorem Light.lower (h : Light W m δ) (hm : IsMass m) (hδ : 0 ≤ δ) (n : ℕ) :
    (1 - δ) * m [] ≤ mass₂ W m uniform [] [] n := by
  classical
  rw [← hm.sumAt_eq (s := []) (k := n), ← sumAt_mul]
  refine sumAt_le fun t _ _ ↦ ?_
  rcases (hm.nonneg t).eq_or_lt with he | ht
  · rw [← he, mul_zero, zero_mul]
  obtain ⟨S, hs, he⟩ := h t ht
  rw [mul_comm]
  refine mul_le_mul_of_nonneg_left ?_ ht.le
  let R := {v | ¬W t v}
  have h1 : sumAt (R.indicator uniform) [] n ≤ δ := by
    refine (sumAt_le_bits _ _).trans (ENNReal.toReal_le_of_le_ofReal hδ ?_)
    refine le_trans (measure_mono ?_) ((bits_hits_le S).trans hs)
    intro x hx
    obtain ⟨s, h, hs⟩ := he _ hx
    exact ⟨_, eq_seg hs ▸ h⟩
  have h2 : sec W uniform t [] n + sumAt (R.indicator uniform) [] n = 1 := by
    rw [sec, ← sumAt_add]
    refine (sumAt_congr (g := uniform) fun v _ _ ↦ ?_).trans ?_
    · by_cases hv : W t v <;> simp [R, hv]
    rw [uniform_nearlyFair.sumAt_eq]
    simp [uniform]
  linarith

private theorem Light.measure (h : Light W m δ) (hc : Closed₂ W) (hm : IsMass m)
    (h0 : 0 < m []) (hδ : 0 ≤ δ) (hε : 0 < ε) :
    1 - δ / ε ≤ bits.real (body {v | m [] ≤ seen W m v + ε * m []}) := by
  let C := {v | m [] ≤ seen W m v + ε * m []}
  have hC : MeasuredTrees.Closed C := by
    intro t ht s hs
    obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hs.length_le
    change m [] ≤ seen W m t + ε * m [] at ht
    change m [] ≤ seen W m s + ε * m []
    refine le_trans ht (add_le_add_left ?_ _)
    unfold seen
    rw [hk]
    exact sec_anti hc.flip hm hs (by simp)
  have hu := uniform_nearlyFair.toIsMass
  refine le_trans (le_restrict hu hC 0 fun n _ ↦ ?_) (restrict_le_bits hC)
  have h1 := h.lower hm hδ n
  rw [← mass₂_flip] at h1
  have h2 : mass₂ (fun v t ↦ W t v) uniform m [] [] n ≤
      (1 - ε) * m [] * sumAt uniform [] n + ε * m [] * sumAt (C.indicator uniform) [] n := by
    rw [← sumAt_mul, ← sumAt_mul, ← sumAt_add]
    refine sumAt_le fun v _ hv ↦ ?_
    by_cases h : v ∈ C
    · rw [Set.indicator_of_mem h]
      nlinarith [mul_le_mul_of_nonneg_left (sec_le (W := fun v t ↦ W t v) (t := v)
        (k := n) (s := []) hm) (hu.nonneg v)]
    rw [Set.indicator_of_notMem h, mul_zero, add_zero, mul_comm]
    refine mul_le_mul_of_nonneg_right ?_ (hu.nonneg v)
    have h3 : seen W m v + ε * m [] < m [] := not_le.mp h
    simp only [seen, hv, List.length_nil, zero_add] at h3
    linarith
  rw [hu.sumAt_eq, show uniform [] = 1 by simp [uniform], mul_one] at h2
  rw [sub_le_comm, le_div_iff₀ hε]
  apply le_of_mul_le_mul_right _ h0
  linarith

theorem exists_large_at {A : ℕ → Str → ℝ} {F : ℕ → Str → Str → Prop} {y : ℕ → Bool}
    (h : ArithClosed 𝒩) (ha : ArR 𝒩 fun p : ℕ × Str ↦ A p.1 p.2)
    (hm : ∀ i, IsMass (A i)) (h0 : ∀ i, 0 < A i [])
    (hf : Ar 𝒩 fun p : ℕ × Str × Str ↦ F p.1 p.2.1 p.2.2) (hc : ∀ i, Closed₂ (F i))
    {e : ℕ → ℝ} (he : ∀ i, 0 ≤ e i) (hlim : Tendsto e atTop (𝓝 0))
    (hl : ∀ i, Light (F i) (A i) (e i))
    (hy : ∀ S : Set Str, (Ar 𝒩 fun s ↦ s ∈ S) → weight S ≠ ⊤ → Passes y S) (k : ℕ) :
    ∃ i, ∀ n, A i [] ≤ seen (F i) (A i) (seg y n) + 2⁻¹ ^ k * A i [] := by
  classical
  let ε := (2 : ℝ)⁻¹ ^ k
  have hε : 0 < ε := by unfold ε; positivity
  let T (i) := {v | A i [] ≤ seen (F i) (A i) v + ε * A i []}
  have ht : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ T p.1 := by
    have hs : ArR 𝒩 fun p : ℕ × Str ↦ seen (F p.1) (A p.1) p.2 := by
      have h1 : ArR 𝒩 fun p : (ℕ × Str) × Str ↦ if F p.1.1 p.2 p.1.2 then A p.1.1 p.2 else 0 :=
        ArR.ite h (R := fun p : (ℕ × Str) × Str ↦ F p.1.1 p.2 p.1.2)
          (hf.comp h (f := fun p : (ℕ × Str) × Str ↦ (p.1.1, p.2, p.1.2)) (by arith h))
          (ha.comp h (f := fun p : (ℕ × Str) × Str ↦ (p.1.1, p.2)) (by arith h)) (ArR.nought h)
      refine ((ArR.sumAt h (f := fun p : ℕ × Str ↦
        fun t ↦ if F p.1 t p.2 then A p.1 t else 0) h1).comp h
        (f := fun p : ℕ × Str ↦ (p, [], p.2.length)) (by arith h)).congr fun p ↦ ?_
      unfold seen sec
      exact sumAt_congr fun _ _ _ ↦ by congr
    have h1 := ha.comp h (f := fun p : ℕ × Str ↦ (p.1, [])) (by arith h)
    exact ArR.le h h1 (ArR.add h hs (ArR.mul h ((ArR.halves h).comp h (.const k)) h1))
  have hclosed (i) : TrivialMiller.Closed (T i) := by
    intro s t hs ht
    obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le hs.length_le
    change A i [] ≤ seen (F i) (A i) t + ε * A i [] at ht
    change A i [] ≤ seen (F i) (A i) s + ε * A i []
    refine le_trans ht (add_le_add_left ?_ _)
    unfold seen
    rw [hj]
    exact sec_anti (hc i).flip (hm i) hs (by simp)
  refine exists_body_of_ae h ht hclosed ?_ hy
  rw [ae_iff, show {x | ¬∃ i, x ∈ body (T i)} = (⋃ i, body (T i))ᶜ by ext; simp]
  have h1 : 1 ≤ bits.real (⋃ i, body (T i)) := by
    have h2 := (hlim.div_const ε).const_sub 1
    rw [zero_div, sub_zero] at h2
    exact le_of_tendsto' h2 fun i ↦ ((hl i).measure (hc i) (hm i) (h0 i) (he i) hε).trans
      (measureReal_mono (Set.subset_iUnion (fun j ↦ body (T j)) i) (measure_ne_top _ _))
  rw [← ofReal_measureReal (measure_ne_top _ _), probReal_compl_eq_one_sub
    (MeasurableSet.iUnion fun i ↦ measurableSet_body _)]
  exact ENNReal.ofReal_eq_zero.mpr (sub_nonpos.mpr h1)

end TopologyByExample.MeasuredTrees
