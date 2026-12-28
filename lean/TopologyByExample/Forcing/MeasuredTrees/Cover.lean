/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.ArithFusion
public import TopologyByExample.Forcing.MeasuredTrees.PointDense
public import TopologyByExample.Forcing.TrivialMiller.Counting

/-!
# Residual mass outside an increasing sequence of closed sets

If a random point is outside the entire sequence, the residual mass is positive.
Computing it as the limit of differences gives its code in the same model, without
a choice of approximating open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.PartitionTight Forcing.RandomGuess Forcing.TrivialMiller FairBits
open Filter Topology MeasureTheory

variable {𝒩 : Set (Set ℕ)} {T : ℕ → Set Str} {U : Set Str} {y : ℕ → Bool}
  {m r : Str → ℝ}

/-- A mass bounded by `m` and supported on a closed set is bounded by the restriction. -/
theorem IsMass.le_restrict (hr : IsMass r) (hm : IsMass m) (hU : MeasuredTrees.Closed U)
    (h : r ≤ m) (hs : supp r ⊆ U) : r ≤ restrict m U := by
  intro s
  refine MeasuredTrees.le_restrict hm hU 0 fun k _ ↦ ?_
  rw [← hr.sumAt_eq (k := k)]
  refine sumAt_le fun t _ _ ↦ ?_
  by_cases ht : t ∈ U
  · rw [Set.indicator_of_mem ht]
    exact h _
  rw [Set.indicator_of_notMem ht]
  exact not_lt.mp fun h ↦ ht (hs h)

theorem sumAt_le_bits (U : Set Str) (n : ℕ) :
    sumAt (U.indicator uniform) [] n ≤ bits.real {x | seg x n ∈ U} := by
  classical
  rw [bits_count (· ∈ U)]
  obtain ⟨l, -, h, he⟩ := count_spec (· ∈ U) n
  rw [← he]
  suffices ∀ l : List Str, (∀ s, s.length = n → s ∈ U → s ∈ l) →
      sumAt (U.indicator uniform) [] n ≤ l.length / (2 : ℝ) ^ n by
    exact this l fun _ hs ht ↦ (h _).mpr ⟨hs, ht⟩
  intro l
  suffices ∀ E : Set Str, (∀ s, s.length = n → s ∈ E → s ∈ l) →
      sumAt (E.indicator uniform) [] n ≤ l.length / (2 : ℝ) ^ n from this U
  induction l with
  | nil =>
    intro E he
    have h1 : sumAt (E.indicator uniform) [] n ≤ sumAt (fun _ ↦ 0) [] n := by
      refine sumAt_le fun t _ ht ↦ ?_
      exact (Set.indicator_of_notMem (fun h ↦ by cases he t (by simpa using ht) h) uniform).le
    have h2 : sumAt (fun _ ↦ 0) [] n ≤ 0 := by
      simpa using (sumAt_ite_le (u := []) (C := 0) (s := []) (k := n) le_rfl)
    simpa using h1.trans h2
  | cons a l ih =>
    intro E he
    have h1 := ih (E \ {a}) fun s hs h ↦ (List.mem_cons.mp (he s hs h.1)).resolve_left h.2
    have h2 := sumAt_ite_le (u := a) (s := []) (k := n) (show (0 : ℝ) ≤ 1 / 2 ^ n by positivity)
    rw [List.length_cons, Nat.cast_add, Nat.cast_one, add_div]
    refine le_trans ?_ (add_le_add h1 h2)
    rw [← sumAt_add]
    refine sumAt_le fun t _ ht ↦ ?_
    by_cases h : t = a
    · rw [ite_eq_left h]
      have h3 : t ∉ E \ {a} := fun h' ↦ h'.2 h
      rw [Set.indicator_of_notMem h3, zero_add]
      refine le_trans (Set.indicator_le_self' (fun t _ ↦ (uniform_pos t).le) t) ?_
      simp [uniform, ht, inv_pow]
    simp [Set.indicator_apply, h]

theorem restrict_le_bits (hU : MeasuredTrees.Closed U) :
    restrict uniform U [] ≤ bits.real (body U) := by
  classical
  have hU' : TrivialMiller.Closed U := fun _ _ h ht ↦ hU _ ht _ h
  refine le_of_tendsto_of_tendsto' (tendsto_restrict uniform_nearlyFair.toIsMass hU)
    (tendsto_count hU') fun n ↦ ?_
  rw [← bits_count]
  exact sumAt_le_bits U n

theorem ArR.restrictions (h : ArithClosed 𝒩)
    (ht : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ T p.1) :
    ArR 𝒩 fun p : ℕ × Str ↦ MeasuredTrees.restrict MeasuredTrees.uniform (T p.1) p.2 := by
  classical
  have h1 : ArR 𝒩 fun p : ℕ × Str ↦ (T p.1).indicator MeasuredTrees.uniform p.2 :=
    (ArR.ite h ht ((ArR.uniform h).comp h .snd) (ArR.nought h)).congr fun p ↦ by
      rw [Set.indicator_apply]
  exact ArR.iInf h (g := fun p : ℕ × Str ↦ MeasuredTrees.sumAt
    ((T p.1).indicator MeasuredTrees.uniform) p.2)
    ((ArR.sumAt h (f := fun i ↦ (T i).indicator MeasuredTrees.uniform) h1).comp h
    (f := fun p : (ℕ × Str) × ℕ ↦ (p.1.1, p.1.2, p.2)) (by arith h))

/-- Residual mass can be added to any of the covered masses. -/
theorem exists_residual (h : ArithClosed 𝒩) (ht : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ T p.1)
    (hc : ∀ i, MeasuredTrees.Closed (T i)) (hmono : Monotone T)
    (hy : ∀ F : Set Str, (Ar 𝒩 fun s ↦ s ∈ F) → weight F ≠ ⊤ → Passes y F)
    (hout : ∀ i, y ∉ body (T i)) :
    ∃ r ∈ masses 𝒩, 0 < r [] ∧
      (∀ i s, restrict uniform (T i) s + r s ≤ uniform s) ∧
      Tendsto (fun i ↦ restrict uniform (T i) []) atTop (𝓝 (1 - r [])) := by
  have hu := uniform_nearlyFair.toIsMass
  let m (i) := restrict uniform (T i)
  let a (i) (s) := uniform s - m i s
  have hm (i) : IsMass (m i) := isMass_restrict hu (hc i)
  have hle (i) : m i ≤ uniform := fun _ ↦ restrict_le hu
  have ha (i) : IsMass (a i) := by
    refine ⟨fun s ↦ sub_nonneg.mpr (hle i s), fun s ↦ ?_⟩
    unfold a
    rw [sub_add_sub_comm, hu.add, (hm i).add]
  have ham (s) : Antitone (fun i ↦ a i s) := by
    intro i j hij
    exact sub_le_sub_left ((hm i).le_restrict hu (hc j) (hle i)
      (fun _ hx ↦ hmono hij (mem_of_restrict hu hx)) s) _
  let r (s) := ⨅ i, a i s
  have hr (s) : Tendsto (fun i ↦ a i s) atTop (𝓝 (r s)) :=
    tendsto_atTop_ciInf (ham s) ⟨0, by rintro _ ⟨i, rfl⟩; exact (ha i).nonneg _⟩
  have hmr : IsMass r := ⟨fun s ↦ ge_of_tendsto' (hr s) (fun i ↦ (ha i).nonneg s),
    fun s ↦ tendsto_nhds_unique ((hr _).add (hr _)) ((hr s).congr' (Eventually.of_forall
      fun i ↦ ((ha i).add s).symm))⟩
  have hlim : Tendsto (fun i ↦ m i []) atTop (𝓝 (1 - r [])) := by
    have h1 := (hr []).const_sub 1
    simpa [a, uniform] using h1
  have hup (i s) : m i s + r s ≤ uniform s := by
    have h1 := le_of_tendsto (hr s) ((eventually_ge_atTop i).mono fun _ h ↦ ham s h)
    unfold a at h1
    linarith
  have hfair := uniform_nearlyFair.of_le hmr zero_le_one fun s ↦ by
    rw [one_mul]
    linarith [(hm 0).nonneg s, hup 0 s]
  have har : ArR 𝒩 r := by
    have h1 := ArR.absSub h ((ArR.uniform h).comp h (f := fun p : Str × ℕ ↦ p.1) .fst)
      ((ArR.restrictions h ht).comp h (f := fun p : Str × ℕ ↦ (p.2, p.1)) (by arith h))
    exact ArR.iInf h (g := fun s i ↦ a i s)
      (h1.congr fun p ↦ (abs_of_nonneg ((ha p.2).nonneg p.1)).symm)
  refine ⟨r, ⟨hfair, har⟩, ?_, hup, hlim⟩
  by_contra! hh
  have hbody := measurableSet_body
  have h1 := MeasurableSet.iUnion (fun i ↦ hbody (T i))
  have h2 : 1 ≤ bits.real (⋃ i, body (T i)) := by
    exact (show 1 ≤ 1 - r [] by linarith).trans (le_of_tendsto' hlim fun i ↦
      (restrict_le_bits (hc i)).trans (measureReal_mono (fun x hx ↦ Set.mem_iUnion.mpr ⟨i, hx⟩)))
  obtain ⟨i, hi⟩ := exists_body_of_ae h ht (fun i _ _ h ht ↦ hc i _ ht _ h) (by
    rw [ae_iff, show {x | ¬∃ i, x ∈ body (T i)} = (⋃ i, body (T i))ᶜ by ext; simp]
    rw [← ofReal_measureReal (measure_ne_top _ _), probReal_compl_eq_one_sub h1]
    exact ENNReal.ofReal_eq_zero.mpr (sub_nonpos.mpr h2)) hy
  exact hout i hi

end TopologyByExample.MeasuredTrees
