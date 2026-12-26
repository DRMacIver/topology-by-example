/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.Resolved.RefinedLine
import TopologyByExample.Theorems.SparseTwin059
import TopologyByExample.Theorems.UltranormalAndRealcompact
import TopologyByExample.Theorems.OrderExtra

/-!
# Countably paracompact submetrizable spaces

Let `X` be the refined line. If a continuous real function on `X` has the value `1` on the set of
colour `0`, then it takes the value `1` on the set of every even colour. Since the set of colour
`0` and the set of all colours from `2` on are disjoint closed sets, `X` is not normal. It is
countably paracompact, completely regular and has a coarser metrizable topology, and so it is
realcompact.

Now take countably many copies of `X` and one more point `p`. The basic neighbourhoods of `p`
consist of `p` and the points of colour greater than `2 * m` in all but finitely many copies. The
resulting space is countably paracompact and submetrizable. The points of colour `0` form a closed
set that no continuous real function separates from `p`. So the space is not completely regular,
and it is not realcompact in the sense that it has a closed embedding into a power of the line.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RefinedLine

theorem not_countable {a b : ℝ} (h : a < b) {A : Set ℝ} (hA : Ioo a b ⊆ A) : ¬A.Countable := by
  intro hc
  have := (hc.mono hA).le_aleph0
  rw [Cardinal.mk_Ioo_real h] at this
  exact absurd Cardinal.aleph0_lt_continuum (not_lt.mpr this)

/-- Every colour is dense in the usual topology. -/
theorem exists_col (k : ℕ) {a b : ℝ} (h : a < b) : ∃ x, col x = k ∧ val x ∈ Ioo a b := by
  obtain ⟨a', h1, h2⟩ := exists_between h
  obtain ⟨b', h3, h4⟩ := exists_between h2
  obtain ⟨t, ht, ht'⟩ := exists_dense_seq (A := val ⁻¹' Ioo a' b')
    ((nonempty_Ioo.mpr h3).imp fun _ h ↦ h)
  have hsub : Ioo a' b' ⊆ closure (range fun n ↦ val (t n)) := fun x hx ↦ ht' ⟨x, hx, rfl⟩
  obtain ⟨z, hz, hz', -⟩ := D.hit k (fun _ ↦ t)
    (not_countable h3 fun x hx ↦ mem_iInter.mpr fun _ ↦ hsub hx)
  refine ⟨z, hz, ?_⟩
  have : val z ∈ Icc a' b' := closure_minimal
    (range_subset_iff.mpr fun n ↦
      Ioo_subset_Icc_self (show val (t n) ∈ Ioo a' b' from ht n))
    isClosed_Icc (mem_iInter.mp hz' 0)
  exact ⟨h1.trans_le this.1, this.2.trans_lt h4⟩

section Function

variable {f : Line → ℝ} (hf : Continuous f) (h0 : ∀ x, col x = 0 → f x = 1)

include hf h0

/-- The inductive step from an even colour to the next one. -/
theorem chain (n : ℕ) : ∀ (a b : ℝ), a < b → ∀ S : ℕ → Line, (∀ i, col (S i) = 2 * n + 1) →
    Ioo a b ⊆ closure (range fun i ↦ val (S i)) →
    ∃ z, col z = 2 * n ∧ f z = 1 ∧ z ∈ closure (range S) := by
  induction n with
  | zero =>
    intro a b hab S hS hd
    obtain ⟨z, hz, hz'⟩ := exists_limit 0 (fun _ ↦ S)
      (not_countable hab fun x hx ↦ mem_iInter.mpr fun _ ↦ hd hx)
      fun _ j ↦ by rw [hS]; unfold Sees; omega
    exact ⟨z, hz, h0 z hz, hz' 0⟩
  | succ n ih =>
    intro a b hab S hS hd
    let A (j : ℕ) : Set Line :=
      {x | col x = 2 * n + 1 ∧ |f x - 1| < 1 / ((j : ℝ) + 1) ∧ val x ∈ Ioo a b}
    have hA (j : ℕ) (a' b' : ℝ) (h : a' < b') (ha : a ≤ a') (hb : b' ≤ b) :
        ∃ x ∈ A j, val x ∈ Ioo a' b' := by
      obtain ⟨x₀, hx₀⟩ := exists_col (2 * n + 1) h
      obtain ⟨t, ht, ht'⟩ := exists_dense_seq
        (A := {x | col x = 2 * n + 1 ∧ val x ∈ Ioo a' b'}) ⟨x₀, hx₀⟩
      obtain ⟨z, -, hz, hz'⟩ := ih a' b' h t (fun i ↦ (ht i).1) fun x hx ↦ by
        refine closure_minimal ht' isClosed_closure (Metric.mem_closure_iff.mpr fun ε hε ↦ ?_)
        obtain ⟨y, hy, hy'⟩ := exists_col (2 * n + 1)
          (show max a' (x - ε) < min b' (x + ε) from
            max_lt (lt_min h (by linarith [hx.1])) (lt_min (by linarith [hx.2]) (by linarith)))
        refine ⟨val y, ⟨y, ⟨hy, (le_max_left _ _).trans_lt hy'.1,
          hy'.2.trans_le (min_le_left _ _)⟩, rfl⟩, ?_⟩
        rw [Real.dist_eq, abs_lt]
        have h1 := (le_max_right _ _).trans_lt hy'.1
        have h2 := hy'.2.trans_le (min_le_right _ _)
        constructor <;> linarith
      obtain ⟨_, hx, i, rfl⟩ := mem_closure_iff.mp hz' {x | |f x - 1| < 1 / ((j : ℝ) + 1)}
        (_root_.isOpen_lt (by fun_prop) continuous_const)
        (by rw [mem_ofPred_eq, hz, sub_self, abs_zero]; positivity)
      exact ⟨t i, ⟨(ht i).1, hx, ha.trans_lt (ht i).2.1, (ht i).2.2.trans_le hb⟩, (ht i).2⟩
    choose t ht ht' using fun j ↦ exists_dense_seq
      ((hA j a b hab le_rfl le_rfl).imp fun _ h ↦ h.1)
    let S' : ℕ → ℕ → Line
      | 0 => S
      | j + 1 => t j
    have hd' (j : ℕ) : Ioo a b ⊆ closure (range fun i ↦ val (S' j i)) := by
      cases j with
      | zero => exact hd
      | succ j =>
        intro x hx
        refine closure_minimal (ht' j) isClosed_closure
          (Metric.mem_closure_iff.mpr fun ε hε ↦ ?_)
        obtain ⟨y, hy, hy'⟩ := hA j (max a (x - ε)) (min b (x + ε))
            (max_lt (lt_min hab (by linarith [hx.1])) (lt_min (by linarith [hx.2]) (by linarith)))
            (le_max_left _ _) (min_le_left _ _)
        refine ⟨val y, ⟨y, hy, rfl⟩, ?_⟩
        rw [Real.dist_eq, abs_lt]
        have h1 := (le_max_right _ _).trans_lt hy'.1
        have h2 := hy'.2.trans_le (min_le_right _ _)
        constructor <;> linarith
    obtain ⟨z, hz, hz'⟩ := exists_limit (2 * (n + 1)) S'
      (not_countable hab fun x hx ↦ mem_iInter.mpr fun j ↦ hd' j hx) fun j i ↦ by
        cases j with
        | zero => rw [show S' 0 i = S i from rfl, hS]; unfold Sees; omega
        | succ j => rw [show S' (j + 1) i = t j i from rfl, (ht j i).1]; unfold Sees; omega
    refine ⟨z, hz, ?_, hz' 0⟩
    have hle (j : ℕ) : |f z - 1| ≤ 1 / ((j : ℝ) + 1) :=
      closure_minimal (t := {x | |f x - 1| ≤ 1 / ((j : ℝ) + 1)})
        (range_subset_iff.mpr fun i ↦ (ht j i).2.1.le)
        (isClosed_le (by fun_prop) continuous_const) (hz' (j + 1))
    have : |f z - 1| ≤ 0 := ge_of_tendsto' tendsto_one_div_add_atTop_nhds_zero_nat hle
    exact sub_eq_zero.mp (abs_nonpos_iff.mp this)

/-- The function takes the value `1` on every even colour. -/
theorem exists_one (n : ℕ) : ∃ z, col z = 2 * n ∧ f z = 1 := by
  obtain ⟨x₀, hx₀, -⟩ := exists_col (2 * n + 1) (zero_lt_one' ℝ)
  obtain ⟨t, ht, ht'⟩ := exists_dense_seq (A := {x | col x = 2 * n + 1}) ⟨x₀, hx₀⟩
  obtain ⟨z, hz, hz', -⟩ := chain hf h0 n 0 1 zero_lt_one t ht fun x _ ↦ by
    refine closure_minimal ht' isClosed_closure (Metric.mem_closure_iff.mpr fun ε hε ↦ ?_)
    obtain ⟨y, hy, hy'⟩ := exists_col (2 * n + 1) (show x - ε < x + ε by linarith)
    refine ⟨val y, ⟨y, hy, rfl⟩, ?_⟩
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith [hy'.1, hy'.2]
  exact ⟨z, hz, hz'⟩

end Function

theorem isClosed_zero : IsClosed {x : Line | col x = 0} := by
  refine isOpen_compl_iff.mp ?_
  have : {x : Line | col x = 0}ᶜ = {x | 2 * 0 + 1 ≤ col x} := by
    ext x; simp only [mem_compl_iff, mem_ofPred_eq]; omega
  rw [this]
  exact isOpen_ge 0

theorem not_normalSpace : ¬NormalSpace Line := by
  intro h
  have h2 : IsClosed {x : Line | col x < 2 * 1}ᶜ := (isOpen_lt 1).isClosed_compl
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed h2 isClosed_zero
    (disjoint_left.mpr fun x hx hx' ↦ hx (by
      rw [mem_ofPred_eq] at hx' ⊢; omega))
  obtain ⟨z, hz, hz'⟩ := exists_one f.continuous (fun x hx ↦ hf1 hx) 1
  have := hf0 (show z ∈ {x : Line | col x < 2 * 1}ᶜ by
    rw [mem_compl_iff, mem_ofPred_eq, hz]; omega)
  rw [hz'] at this
  simp at this

theorem realcompactSpace : RealcompactSpace Line := by
  have := completelyRegularSpace
  have := submetrizableSpace
  have := SatV3.hereditarilyRealcompactSpace_of_submetrizable (X := Line) (by
    rw [show Cardinal.mk Line = Cardinal.continuum from Cardinal.mk_real]
    exact (Cardinal.cantor _).le)
  exact realcompact_of_hereditary

/-- There is a countably paracompact submetrizable space that is not normal. -/
public theorem op10583 : FrontierMined.Curated100Frontier10583 :=
  ⟨Line, inferInstance, countablyParacompactSpace, submetrizableSpace, not_normalSpace⟩

/-- There is a countably paracompact realcompact space that is not normal. -/
public theorem op11111 : FrontierMined.Curated100Frontier11111 :=
  ⟨Line, inferInstance, countablyParacompactSpace, realcompactSpace, not_normalSpace⟩

end TopologyByExample.OpenProblems.Resolved.RefinedLine
