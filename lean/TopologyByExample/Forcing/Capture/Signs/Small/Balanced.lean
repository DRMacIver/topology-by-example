/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Lists
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# Balanced coins split every infinite name

If the heads of the selected coins miss all late occurrences of a name on a positive event
where the name is infinite, approximate that event by a member of the dense family. The
probabilities of first occurrences beyond a late threshold add up to almost the whole
probability of the approximant. The joint first occurrence and heads events are disjoint, and
their sum is at least a quarter as large, up to a geometric tail. This contradicts the choice
of approximant. The same proof applies to tails.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel MeasureTheory Filter


open CreatureQSet
open scoped symmDiff

section Probability

variable {α : Type*} [MeasurableSpace α] {μ : Measure α} [IsProbabilityMeasure μ]
  {G H : ℕ → Set α} {U T : Set α}

private theorem hasSum_union (μ : Measure α) [IsProbabilityMeasure μ]
    {A : ℕ → Set α} (hm : ∀ n, MeasurableSet (A n))
    (hd : ∀ i j, i ≠ j → Disjoint (A i) (A j)) :
    HasSum (fun n ↦ μ.real (A n)) (μ.real (⋃ n, A n)) := by
  have he := measure_iUnion (μ := μ) (f := A) (fun {i j} ↦ hd i j) hm
  have hne : ∑' n, μ (A n) ≠ ⊤ := he ▸ measure_ne_top μ (⋃ n, A n)
  rw [measureReal_def, he, ENNReal.tsum_toReal_eq (fun _ ↦ measure_ne_top _ _)]
  exact ENNReal.hasSum_toReal hne

omit [MeasurableSpace α] in
private theorem disjoint_firstHit (G : ℕ → Set α) (U : Set α) (N i j : ℕ) (hne : i ≠ j) :
    Disjoint (firstHit G U N (N + i)) (firstHit G U N (N + j)) := by
  refine Set.disjoint_left.mpr fun r hi hj ↦ ?_
  rcases lt_or_gt_of_ne hne with h | h
  · exact hj.2.2 ⟨N + i, by omega, by omega, hi.2.1⟩
  · exact hi.2.2 ⟨N + j, by omega, by omega, hj.2.1⟩

private theorem firstHit_sum (hG : ∀ n, MeasurableSet (G n)) (hH : ∀ n, MeasurableSet (H n))
    (hU : MeasurableSet U) (N : ℕ)
    (hbal : ∀ n, N ≤ n → 1 < (2 : ℝ) ^ n * μ.real (firstHit G U N n) →
      μ.real (firstHit G U N n) ≤ 4 * μ.real (firstHit G U N n ∩ H n)) :
    μ.real (⋃ i, firstHit G U N (N + i)) ≤
      4 * μ.real (⋃ i, firstHit G U N (N + i) ∩ H (N + i)) + (2⁻¹ : ℝ) ^ N * 2 := by
  have hm (i : ℕ) := measurableSet_firstHit hG hU N (N + i)
  have hs := hasSum_union μ hm (disjoint_firstHit G U N)
  have hs' := hasSum_union μ (fun i ↦ (hm i).inter (hH (N + i))) (fun i j h ↦
    (disjoint_firstHit G U N i j h).mono Set.inter_subset_left Set.inter_subset_left)
  have ht : HasSum (fun i : ℕ ↦ (2⁻¹ : ℝ) ^ (N + i)) ((2⁻¹ : ℝ) ^ N * 2) := by
    have h := (hasSum_geometric_of_lt_one (r := (2⁻¹ : ℝ)) (by norm_num) (by norm_num)).mul_left
      ((2⁻¹ : ℝ) ^ N)
    rw [show (1 - (2⁻¹ : ℝ))⁻¹ = 2 by norm_num] at h
    simpa only [pow_add] using h
  refine hasSum_le (fun i ↦ ?_) hs ((hs'.mul_left 4).add ht)
  by_cases h : 1 < (2 : ℝ) ^ (N + i) * μ.real (firstHit G U N (N + i))
  · exact (hbal _ (Nat.le_add_right N i) h).trans (le_add_of_nonneg_right (by positivity))
  · refine le_add_of_nonneg_of_le (by positivity) ?_
    rw [inv_pow, ← one_div, le_div_iff₀' (by positivity)]
    exact not_lt.mp h

private theorem missed_le (hG : ∀ n, MeasurableSet (G n)) (hH : ∀ n, MeasurableSet (H n))
    (hU : MeasurableSet U) (N : ℕ)
    (hbal : ∀ n, N ≤ n → 1 < (2 : ℝ) ^ n * μ.real (firstHit G U N n) →
      μ.real (firstHit G U N n) ≤ 4 * μ.real (firstHit G U N n ∩ H n))
    (hT : ∀ r ∈ T, ∃ n ≥ N, r ∈ G n) (hmiss : ∀ r ∈ T, ∀ n ≥ N, r ∈ G n → r ∉ H n) :
    μ.real T ≤ 5 * μ.real (T ∆ U) + (2⁻¹ : ℝ) ^ N * 2 := by
  classical
  have hsub : T ⊆ (T ∆ U) ∪ ⋃ i, firstHit G U N (N + i) := by
    intro r hr
    by_cases hu : r ∈ U
    · have h := hT r hr
      obtain ⟨hn, hg⟩ := Nat.find_spec h
      obtain ⟨i, hi⟩ := Nat.exists_eq_add_of_le hn
      refine .inr (Set.mem_iUnion.mpr ⟨i, ?_⟩)
      rw [← hi]
      exact ⟨hu, hg, fun ⟨j, hj, hj', hgj⟩ ↦ Nat.find_min h hj' ⟨hj, hgj⟩⟩
    · exact .inl (.inl ⟨hr, hu⟩)
  have hsub' : (⋃ i, firstHit G U N (N + i) ∩ H (N + i)) ⊆ T ∆ U := by
    intro r hr
    obtain ⟨i, h, h'⟩ := Set.mem_iUnion.mp hr
    exact .inr ⟨h.1, fun hr ↦ hmiss _ hr _ (Nat.le_add_right _ _) h.2.1 h'⟩
  have h₁ := (measureReal_mono (μ := μ) hsub).trans (measureReal_union_le _ _)
  have h₂ := firstHit_sum hG hH hU N hbal
  have h₃ := measureReal_mono (μ := μ) hsub'
  linarith

end Probability

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}
  {G H : ZFSet.{u} → Set m.X} {D : DenseEvents m}

/-- The event of an occurrence of `G` at or above each threshold. -/
private def after (G : ZFSet.{u} → Set m.X) (k : ZFSet.{u}) : Set m.X :=
  {r | ∃ n : ℕ, k ⊆ zfNat n ∧ r ∈ G (zfNat n)}

private theorem isEvent_after (hG : IsEvent m G) : IsEvent m (after G) := by
  refine hG.unionOf (R := fun k i ↦ i ∈ ZFSet.omega ∧ k ⊆ i) (by zfdef) fun k _ r ↦ ?_
  refine ⟨fun ⟨n, h, hg⟩ ↦ ⟨_, nat_mem n, ⟨zfNat_mem_omega n, h⟩, hg⟩, ?_⟩
  rintro ⟨i, -, ⟨hi, h⟩, hg⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  exact ⟨n, h, hg⟩

private def misses (G H : ZFSet.{u} → Set m.X) (k : ZFSet.{u}) : Set m.X :=
  {r | (∀ N : ℕ, r ∈ after G (zfNat N)) ∧ r ∉ after (fun z ↦ G z ∩ H z) k}

private theorem isEvent_misses (hG : IsEvent m G) (hH : IsEvent m H) :
    IsEvent m (misses G H) := by
  have hu : IsEvent m (fun _ ↦ {r | ∃ N : ℕ, r ∉ after G (zfNat N)}) := by
    refine (isEvent_after hG).compl.unionOf (R := fun _ i ↦ i ∈ ZFSet.omega)
      (by zfdef) fun k _ r ↦ ?_
    refine ⟨fun ⟨n, h⟩ ↦ ⟨_, nat_mem n, zfNat_mem_omega n, h⟩, ?_⟩
    rintro ⟨i, -, hi, hg⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    exact ⟨n, hg⟩
  refine (hu.compl.inter (isEvent_after (hG.inter hH)).compl).congr fun k _ ↦ .of_eq ?_
  ext r
  simp [misses]

private theorem misses_null (hG : IsEvent m G) (hH : IsEvent m H)
    (hm : ∀ z, MeasurableSet (G z)) (hm' : ∀ z, MeasurableSet (H z))
    (hbal : Balanced D G H) (K : ℕ) : m.μ (misses G H (zfNat K)) = 0 := by
  let T := misses G H (zfNat K)
  rw [← measureReal_eq_zero_iff]
  by_contra! hne
  have hpos : 0 < m.μ.real T := lt_of_le_of_ne measureReal_nonneg (Ne.symm hne)
  obtain ⟨c, hc, hε⟩ := D.exists_approx (isEvent_misses hG hH) (nat_mem K)
    (ε := m.μ.real T / 10) (by positivity)
  obtain ⟨L, hL⟩ := eventually_atTop.mp (hbal c hc)
  have hlim := tendsto_pow_atTop_nhds_zero_of_lt_one (r := (2⁻¹ : ℝ))
    (by norm_num) (by norm_num)
  obtain ⟨N, hn, hn', hn''⟩ := ((hlim.eventually
    (gt_mem_nhds (show 0 < m.μ.real T / 4 by positivity))).and
    ((eventually_ge_atTop L).and (eventually_ge_atTop K))).exists
  have h := missed_le (μ := m.μ) (G := fun j ↦ G (zfNat j)) (H := fun j ↦ H (zfNat j))
    (T := T) (fun _ ↦ hm _) (fun _ ↦ hm' _) (D.meas c) N
    (fun n hn h ↦ not_lt.mp fun h' ↦ hL n (hn'.trans hn) N hn h (.inl h'))
    (fun r hr ↦ by
      obtain ⟨n, h, hn⟩ := hr.1 N
      exact ⟨n, zfNat_subset_iff.mp h, hn⟩)
    (fun r hr n hNr hg hh ↦ hr.2 ⟨n, zfNat_subset_iff.mpr (hn''.trans hNr), hg, hh⟩)
  change m.μ.real (T ∆ D.sets c) < _ at hε
  linarith

/-- Almost surely every infinite set given by `G` has arbitrarily late occurrences sampled
on heads. -/
private theorem ae_hits (hG : IsEvent m G) (hH : IsEvent m H)
    (hm : ∀ z, MeasurableSet (G z)) (hm' : ∀ z, MeasurableSet (H z))
    (hbal : Balanced D G H) :
    ∀ᵐ r ∂m.μ, (∀ N : ℕ, ∃ n ≥ N, r ∈ G (zfNat n)) →
      ∀ N : ℕ, ∃ n ≥ N, r ∈ G (zfNat n) ∧ r ∈ H (zfNat n) := by
  filter_upwards [ae_all_iff.mpr (fun K ↦ measure_eq_zero_iff_ae_notMem.mp
    (misses_null hG hH hm hm' hbal K))] with r hr h N
  by_contra! h'
  refine hr N ⟨fun K ↦ ?_, ?_⟩
  · obtain ⟨n, hn, hg⟩ := h K
    exact ⟨n, zfNat_subset_iff.mpr hn, hg⟩
  · rintro ⟨n, hn, hg, hh⟩
    exact h' n (zfNat_subset_iff.mp hn) hg hh

/-- Balanced sampling splits a given infinite set almost surely. -/
theorem ae_splits (hG : IsEvent m G) (hH : IsEvent m H)
    (hm : ∀ z, MeasurableSet (G z)) (hm' : ∀ z, MeasurableSet (H z))
    (hbal : Balanced D G H) :
    ∀ᵐ r ∂m.μ, (∀ N : ℕ, ∃ n ≥ N, r ∈ G (zfNat n)) →
      (∀ N : ℕ, ∃ n ≥ N, r ∈ G (zfNat n) ∧ r ∈ H (zfNat n)) ∧
      (∀ N : ℕ, ∃ n ≥ N, r ∈ G (zfNat n) ∧ r ∉ H (zfNat n)) := by
  have hbal' : Balanced D G (fun z ↦ (H z)ᶜ) := by
    intro c hc
    filter_upwards [hbal c hc] with n hn N hN A hp
    simpa only [Biased, compl_compl, or_comm] using hn N hN hp
  filter_upwards [ae_hits hG hH hm hm' hbal,
    ae_hits hG hH.compl hm (fun z ↦ (hm' z).compl) hbal'] with r hr hr' h
  exact ⟨hr h, hr' h⟩

/-- At almost every point, every infinite subset of `ω` in the extension is split by some
row of the ground-model family. -/
theorem ae_split_row (D : DenseEvents m) (C : Coins m) (d : Pairing M.carrier)
    {x : ZFSet.{u}} (hx : RandomColumns M.carrier x) (h : Avoiding M.carrier listWidth x) :
    ∀ᵐ r ∂m.μ, ∀ hG : IsGeneric P (m.pointFilter r),
      ∀ Y ∈ (M.extend P hG).carrier, IsInfiniteSubOmega Y →
      ∃ l ∈ aleph1In M.carrier,
        (∀ N : ℕ, ∃ n ≥ N, zfNat n ∈ Y ∧ r ∈ along C d x l (zfNat n)) ∧
        (∀ N : ℕ, ∃ n ≥ N, zfNat n ∈ Y ∧ r ∉ along C d x l (zfNat n)) := by
  have hall : ∀ᵐ r ∂m.μ, ∀ E ∈ M.carrier,
      (∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) →
      (∀ N : ℕ, ∃ n ≥ N, r ∈ read m E (zfNat n)) →
      ∃ l ∈ aleph1In M.carrier,
        (∀ N : ℕ, ∃ n ≥ N, r ∈ read m E (zfNat n) ∧ r ∈ along C d x l (zfNat n)) ∧
        (∀ N : ℕ, ∃ n ≥ N, r ∈ read m E (zfNat n) ∧ r ∉ along C d x l (zfNat n)) := by
    refine (ae_ball_iff M.countable).mpr fun E hE ↦ ?_
    by_cases hd : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E
    · have he := isEvent_read m hE hd
      have hm (z) : MeasurableSet (read m E z) := m.measurableSet_event _
      obtain ⟨l, hl, hb⟩ := exists_balanced D C d hx h he hm
      filter_upwards [ae_splits he (isEvent_along C d hx hl) hm (measurableSet_along C d x l)
        hb] with r hr _ h
      exact ⟨l, hl, hr h⟩
    · exact .of_forall fun _ h ↦ (hd h).elim
  filter_upwards [hall] with r hr hG Y hY hYi
  obtain ⟨E, hE, hd, he⟩ := exists_read hG omega_mem hY
  have hnat (n : ℕ) := he _ (zfNat_mem_omega n)
  simp only [hnat]
  refine hr E hE hd fun N ↦ ?_
  obtain ⟨n, hn, hN⟩ := hYi.2 _ (zfNat_mem_omega N)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hYi.1 hn)
  exact ⟨n, (zfNat_mem_iff.mp hN).le, (hnat n).mp hn⟩

end TopologyByExample.Forcing.CaptureSmall
