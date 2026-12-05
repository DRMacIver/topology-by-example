/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCompactGraphStages
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Graph fusion with finite intersections with closed obstacles

The uniform limit retains the selected interpolation points. Shrinking
protected annuli force each obstacle intersection into the finite list of
pins present when that obstacle was registered.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ZeroDimensionalSpace X]

/-- A graph can meet each thin closed obstacle in finitely many exact interpolation points. -/
theorem exists_compact_graph_of_sequences (T : Set (X × ℝ)) (hT : Dense T)
    (E : ℕ → Set (X × ℝ)) (hE : ∀ j, IsClosed (E j))
    (hthin : ∀ j (x : X), IsNowhereDense {y : ℝ | (x, y) ∈ E j})
    (U : ℕ → Set X) (hU : ∀ n, IsOpen (U n)) (hUne : ∀ n, (U n).Nonempty)
    (f : C(X, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧
      (∀ j, ∃ F : Finset (X × ℝ), (∀ p ∈ F, p ∈ T) ∧
        ∀ x, (x, g x) ∈ E j → (x, g x) ∈ F) ∧
      ∀ n, ∃ x ∈ U n, (x, g x) ∈ T := by
  classical
  obtain ⟨P₀, hP₀⟩ := exists_initial_compactStage T E hE hthin f hε
  choose next hradius hexceptions hpins hstep hhit using fun n (P : CompactStage T E n) ↦
    exists_next_compactStage T hT E hE hthin n P (hU n) (hUne n)
  let P : (n : ℕ) → CompactStage T E n := Nat.rec P₀ next
  let r : ℕ → ℝ := fun i ↦ (P i).radius i
  let u : ℕ → C(X, ℝ) := fun n ↦ (P n).map
  have rpos (i : ℕ) : 0 < r i := (P i).radius_pos i
  have radius_eq (i n : ℕ) (hin : i ≤ n) : (P n).radius i = r i := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      rfl
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rfl
      · have hn : i ≤ n := by omega
        exact (hradius n (P n) i hn).trans (ih hn)
  have exceptions_eq (i n : ℕ) (hin : i ≤ n) :
      (P n).exceptions i = (P i).exceptions i := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      rfl
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rfl
      · have hn : i ≤ n := by omega
        exact (hexceptions n (P n) i hn).trans (ih hn)
  have hbound (i n : ℕ) (hin : i ≤ n) : dist (u n) (u (n + 1)) ≤ r i / 2 / 2 ^ n := by
    have h := hstep n (P n) i hin
    rw [radius_eq i n hin] at h
    exact h
  have hcauchy : CauchySeq u := cauchySeq_of_le_geometric_two (C := r 0)
    (fun n ↦ hbound 0 n (Nat.zero_le n))
  obtain ⟨g, hg⟩ := cauchySeq_tendsto_of_complete hcauchy
  have herror (i : ℕ) : dist (u i) g ≤ r i := by
    let v : ℕ → C(X, ℝ) := fun n ↦ u (max i n)
    have hvs (n : ℕ) : dist (v n) (v (n + 1)) ≤ r i / 2 / 2 ^ n := by
      have hr := rpos i
      by_cases hin : i ≤ n
      · simpa only [v, max_eq_right hin, max_eq_right (show i ≤ n + 1 by omega)]
          using hbound i n hin
      · simp only [v, max_eq_left (show n ≤ i by omega),
          max_eq_left (show n + 1 ≤ i by omega), dist_self]
        positivity
    have heq : v =ᶠ[atTop] u := by
      filter_upwards [eventually_ge_atTop i] with n hn
      exact congrArg u (max_eq_right hn)
    have hv : Tendsto v atTop (𝓝 g) := hg.congr' heq.symm
    have hb := dist_le_of_le_geometric_two_of_tendsto₀ (C := r i) hvs hv
    simpa only [v, max_eq_left (Nat.zero_le i)] using hb
  have hretained {i j : ℕ} (hij : i ≤ j) : (P i).pins ⊆ (P j).pins := by
    induction j, hij using Nat.le_induction with
    | base => exact Finset.Subset.refl _
    | succ j hij ih => exact ih.trans (hpins j (P j))
  have hpersistent (i : ℕ) (p : X × ℝ) (hp : p ∈ (P i).pins) : g p.1 = p.2 := by
    have heq : (fun n ↦ u n p.1) =ᶠ[atTop] (fun _ ↦ p.2) := by
      filter_upwards [eventually_ge_atTop i] with n hn
      exact (P n).pins_eq p (hretained hn hp)
    have hlim : Tendsto (fun n ↦ u n p.1) atTop (𝓝 (g p.1)) :=
      (continuous_eval_const p.1).continuousAt.tendsto.comp hg
    exact tendsto_nhds_unique hlim (tendsto_const_nhds.congr' heq.symm)
  refine ⟨g, ?_, ?_, ?_⟩
  · have he := herror 0
    have ht := dist_triangle g (u 0) f
    rw [dist_comm g (u 0)] at ht
    change dist P₀.map f + r 0 < ε at hP₀
    change dist (u 0) f + r 0 < ε at hP₀
    linarith
  · intro j
    let F := (P j).exceptions j
    have hFp (p : X × ℝ) (hp : p ∈ F) : p ∈ (P j).pins :=
      (P j).exceptions_subset j le_rfl hp
    refine ⟨F, fun p hp ↦ (P j).pins_mem p (hFp p hp), ?_⟩
    intro x hxE
    by_contra hxF
    have hdist (p : X × ℝ) (hp : p ∈ F) : 0 < dist x p.1 := by
      apply dist_pos.mpr
      intro he
      have hgy := hpersistent j p (hFp p hp)
      have hpEq : (x, g x) = p := Prod.ext he (by simpa only [he] using hgy)
      exact hxF (hpEq.symm ▸ hp)
    have hev : ∀ᶠ n : ℕ in atTop, ∀ p ∈ F, 1 / ((n : ℝ) + 1) < dist x p.1 := by
      rw [eventually_all_finset]
      intro p hp
      exact tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (hdist p hp))
    obtain ⟨n, hn, hnp⟩ := (eventually_ge_atTop j |>.and hev).exists
    have hr := rpos n
    have hgr : dist g (P n).map ≤ 2 * (P n).radius n := by
      have hh := herror n
      rw [dist_comm] at hh
      change dist g (P n).map ≤ r n at hh
      change dist g (P n).map ≤ 2 * r n
      linarith
    apply (P n).avoids g hgr j hn x
    refine ⟨hxE, ?_⟩
    intro p hp
    rw [exceptions_eq j n hn] at hp
    exact (hnp p hp).le
  · intro n
    obtain ⟨p, hp, hpU⟩ := hhit n (P n)
    refine ⟨p.1, hpU, ?_⟩
    rw [hpersistent (n + 1) p hp]
    exact (P (n + 1)).pins_mem p hp

end TopologyByExample.MillerGraphs
