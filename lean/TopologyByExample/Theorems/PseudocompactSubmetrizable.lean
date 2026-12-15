/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Submetrizable

/-!
# Cardinality bound for pseudocompact submetrizable spaces

If a topological space `X` is both pseudocompact and submetrizable, then any coarser metrizable
topology on `X` is also pseudocompact, hence totally bounded (otherwise an `ε`-separated sequence
yields an unbounded continuous real-valued function), hence separable, and therefore `#X ≤ 𝔠`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample

/-- A pseudocompact metric space is totally bounded: for every `ε > 0`, finitely many open
`ε`-balls cover the space. -/
private theorem pseudocompact_metric_totallyBounded {X : Type*} [MetricSpace X]
    (hp : PseudocompactSpace X) {ε : ℝ} (hε : 0 < ε) :
    ∃ F : Finset X, ∀ y : X, ∃ x ∈ F, dist y x < ε := by
  classical
  by_contra hnot
  push Not at hnot
  -- Recursively build a growing finite set and an `ε`-separated sequence `seq : ℕ → X`.
  let next : Finset X → X := fun F ↦ Classical.choose (hnot F)
  have hnext : ∀ F : Finset X, ∀ x ∈ F, ε ≤ dist (next F) x := fun F ↦
    Classical.choose_spec (hnot F)
  let finSeq : ℕ → Finset X := Nat.rec ∅ (fun _ F ↦ insert (next F) F)
  let seq : ℕ → X := fun n ↦ next (finSeq n)
  have hfinSeq_mono : ∀ m n : ℕ, m ≤ n → finSeq m ⊆ finSeq n := by
    intro m n hmn
    induction hmn with
    | refl => exact Subset.rfl
    | @step k _ ih => exact ih.trans (Finset.subset_insert _ _)
  have hseq_mem : ∀ m n : ℕ, m < n → seq m ∈ finSeq n := fun m n hmn ↦
    hfinSeq_mono (m + 1) n hmn (Finset.mem_insert_self _ _)
  have hseq_gt : ∀ m n : ℕ, m < n → ε ≤ dist (seq n) (seq m) := fun m n hmn ↦
    hnext (finSeq n) (seq m) (hseq_mem m n hmn)
  have hseq_sep : ∀ m n : ℕ, m ≠ n → ε ≤ dist (seq m) (seq n) := fun m n hne ↦ by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · rw [dist_comm]; exact hseq_gt m n hlt
    · exact hseq_gt n m hgt
  -- Define a continuous unbounded function `g : X → ℝ` with `g (seq n) = n`.
  let g : X → ℝ := fun y ↦
    if h : ∃ n : ℕ, dist y (seq n) < ε / 3 then
      let n := Classical.choose h
      (n : ℝ) * max 0 (1 - 3 * dist y (seq n) / ε)
    else 0
  have hg_cont : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro y
    by_cases hnear : ∃ n₀ : ℕ, dist y (seq n₀) < ε / 2
    · obtain ⟨n₀, hn₀⟩ := hnear
      have heq : ∀ z ∈ Metric.ball y (ε / 6),
          g z = (n₀ : ℝ) * max 0 (1 - 3 * dist z (seq n₀) / ε) := by
        intro z hz
        rw [Metric.mem_ball] at hz
        have hother : ∀ n : ℕ, n ≠ n₀ → ¬ dist z (seq n) < ε / 3 := by
          intro n hne hlt
          have hsep := hseq_sep n₀ n hne.symm
          have htri : dist (seq n₀) (seq n) ≤
              dist (seq n₀) y + dist y z + dist z (seq n) := by
            calc dist (seq n₀) (seq n) ≤ dist (seq n₀) z + dist z (seq n) := dist_triangle _ _ _
              _ ≤ (dist (seq n₀) y + dist y z) + dist z (seq n) := by
                    gcongr; exact dist_triangle _ _ _
          rw [dist_comm (seq n₀) y, dist_comm y z] at htri
          linarith
        by_cases hz0 : dist z (seq n₀) < ε / 3
        · have hex : ∃ n : ℕ, dist z (seq n) < ε / 3 := ⟨n₀, hz0⟩
          have hch : Classical.choose hex = n₀ := by
            by_contra hne
            exact hother _ hne (Classical.choose_spec hex)
          simp only [g, hex, ↓reduceDIte, hch]
        · have hnex : ¬ ∃ n : ℕ, dist z (seq n) < ε / 3 := by
            rintro ⟨n, hn⟩
            by_cases hne : n = n₀
            · subst hne; exact hz0 hn
            · exact hother n hne hn
          have hle0 : 1 - 3 * dist z (seq n₀) / ε ≤ 0 := by
            have h1 : ε ≤ 3 * dist z (seq n₀) := by linarith
            have h2 : 1 ≤ 3 * dist z (seq n₀) / ε := (one_le_div hε).2 h1
            linarith
          simp only [g, hnex, ↓reduceDIte, max_eq_left hle0, mul_zero]
      have hcont_loc : Continuous (fun z : X ↦ (n₀ : ℝ) * max 0 (1 - 3 * dist z (seq n₀) / ε)) :=
        continuous_const.mul (continuous_const.max
          (continuous_const.sub
            ((continuous_const.mul (continuous_id.dist continuous_const)).div_const ε)))
      exact hcont_loc.continuousAt.congr
        (Filter.eventually_of_mem (Metric.ball_mem_nhds y (by positivity))
          fun z hz ↦ (heq z hz).symm)
    · push Not at hnear
      have heq : ∀ z ∈ Metric.ball y (ε / 6), g z = 0 := by
        intro z hz
        rw [Metric.mem_ball] at hz
        have hnex : ¬ ∃ n : ℕ, dist z (seq n) < ε / 3 := by
          rintro ⟨n, hn⟩
          have hle := hnear n
          have htri := dist_triangle y z (seq n)
          rw [dist_comm z y] at hz
          linarith
        simp only [g, hnex, ↓reduceDIte]
      exact continuousAt_const.congr
        (Filter.eventually_of_mem (Metric.ball_mem_nhds y (by positivity))
          fun z hz ↦ (heq z hz).symm)
  obtain ⟨⟨M, hM⟩, _⟩ := hp.bddAbove_and_bddBelow_range ⟨g, hg_cont⟩
  obtain ⟨N, hN⟩ := exists_nat_gt M
  have hgN : g (seq N) = (N : ℝ) := by
    have hex : ∃ n : ℕ, dist (seq N) (seq n) < ε / 3 := ⟨N, by rw [dist_self]; positivity⟩
    have hch : Classical.choose hex = N := by
      by_contra hne
      have hsep := hseq_sep N (Classical.choose hex) (Ne.symm hne)
      linarith [Classical.choose_spec hex]
    simp only [g, hex, ↓reduceDIte, hch, dist_self, mul_zero, zero_div, sub_zero,
      max_eq_right (zero_le_one' ℝ), mul_one]
  have hle : g (seq N) ≤ M := hM ⟨seq N, rfl⟩
  linarith

/-- Every pseudocompact submetrizable space has cardinality at most the continuum `𝔠`. -/
theorem PseudocompactSpace.card_le_continuum_of_submetrizable
    (X : Type) [τ : TopologicalSpace X] [hp : PseudocompactSpace X] [hs : SubmetrizableSpace X] :
    #X ≤ 𝔠 := by
  obtain ⟨t, hle, hmet⟩ := hs.exists_metrizable_le
  let _ : TopologicalSpace X := t
  have _ : TopologicalSpace.MetrizableSpace X := hmet
  let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have hp_t : @PseudocompactSpace X t := by
    refine ⟨fun f ↦ ?_⟩
    have hf_τ : @Continuous X ℝ τ _ f.toFun :=
      continuous_def.2 fun U hU ↦ hle _ (f.continuous.isOpen_preimage U hU)
    exact @PseudocompactSpace.bddAbove_and_bddBelow_range X τ hp
      (@ContinuousMap.mk X ℝ τ _ f.toFun hf_τ)
  by_cases hne : IsEmpty X
  · simp [Cardinal.mk_eq_zero]
  · rw [not_isEmpty_iff] at hne
    have htb : ∀ k : ℕ, ∃ F : Finset X, ∀ y : X, ∃ x ∈ F, dist y x < 1 / ((k : ℝ) + 1) :=
      fun k ↦ pseudocompact_metric_totallyBounded hp_t (by positivity)
    choose F hF using htb
    let D : Set X := ⋃ k : ℕ, (F k : Set X)
    have hD_count : D.Countable := countable_iUnion fun k ↦ (F k).countable_toSet
    have hD_ne : D.Nonempty := by
      obtain ⟨y⟩ := hne
      obtain ⟨x, hx, _⟩ := hF 0 y
      exact ⟨x, mem_iUnion.2 ⟨0, hx⟩⟩
    obtain ⟨e, he⟩ := hD_count.exists_eq_range hD_ne
    classical
    let φ : X → (ℕ × ℕ → Bool) := fun x p ↦ decide (dist x (e p.1) < 1 / ((p.2 : ℝ) + 1))
    have hφ_inj : Function.Injective φ := by
      intro x y hxy
      by_contra hneq
      have hpos : 0 < dist x y := dist_pos.2 hneq
      obtain ⟨k, hk⟩ := exists_nat_gt (2 / dist x y)
      have hk_lt : 2 / ((k : ℝ) + 1) < dist x y := by
        have h1 : 2 / dist x y < (k : ℝ) + 1 := by linarith
        have h2 : 2 < ((k : ℝ) + 1) * dist x y := (div_lt_iff₀ hpos).1 h1
        exact (div_lt_iff₀ (by positivity : (0 : ℝ) < (k : ℝ) + 1)).2 (by linarith)
      obtain ⟨z, hzF, hxz⟩ := hF k x
      have hzD : z ∈ D := mem_iUnion.2 ⟨k, hzF⟩
      rw [he] at hzD
      obtain ⟨m, rfl⟩ := hzD
      have htrue : φ x (m, k) = true := decide_eq_true hxz
      have htrue_y : φ y (m, k) = true := by rw [← hxy]; exact htrue
      have hyz : dist y (e m) < 1 / ((k : ℝ) + 1) := of_decide_eq_true htrue_y
      have htri : dist x y ≤ dist x (e m) + dist (e m) y := dist_triangle _ _ _
      rw [dist_comm (e m) y] at htri
      have hsum : (1 : ℝ) / ((k : ℝ) + 1) + 1 / ((k : ℝ) + 1) = 2 / ((k : ℝ) + 1) := by ring
      linarith
    calc #X ≤ #(ℕ × ℕ → Bool) := Cardinal.mk_le_of_injective hφ_inj
      _ = 2 ^ (ℵ₀ * ℵ₀) := by simp
      _ = 2 ^ ℵ₀ := by rw [Cardinal.mul_eq_self le_rfl]
      _ = 𝔠 := Cardinal.two_power_aleph0.symm

end TopologyByExample
