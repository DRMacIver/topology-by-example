/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelSelectionImages
import Mathlib.Data.Nat.Pairing
import Mathlib.SetTheory.Cardinal.Aleph
import Mathlib.Tactic.Linarith

/-!
# Borel's conjecture from a sparse agreement principle

Code points in a unit interval by their cells in the partitions of
mesh 1/i. A cover by sufficiently small balls yields two sequences of
possible cells, one of which agrees infinitely often with each code.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Cardinal

namespace TopologyByExample.SelectionPrinciples

/-- For a family indexed by ω₁ of coordinatewise bounded sequences in which
each pair lies in two coordinate classes separated at all later coordinates,
reindex so that each sequence agrees infinitely often with only countably
many family members. -/
@[expose] def SparseAgreement : Prop :=
  ∀ x : (Ordinal.omega 1 : Ordinal.{0}).ToType → ℕ → ℕ, (∀ α i, x α i ≤ i) →
    (∀ α β, α ≠ β → ∃ k : ℕ, ∀ γ δ, x γ k = x α k → x δ k = x β k →
      ∀ i ≥ k, x γ i ≠ x δ i) →
    ∃ f : ℕ → ℕ, ∀ g : ℕ → ℕ, {α | ∃ᶠ n in atTop, x α (f n) = g n}.Countable

/-- A strong measure zero set admits a cover of any prescribed positive
radii in which each point is covered infinitely often. -/
theorem StrongMeasureZero.frequently_mem {M : Type*} [PseudoMetricSpace M] {S : Set M}
    (h : StrongMeasureZero S) (ε : ℕ → ℝ) (hε : ∀ n, 0 < ε n) :
    ∃ c : ℕ → M, ∀ x ∈ S, ∃ᶠ n in atTop, x ∈ Metric.ball (c n) (ε n) := by
  choose u hu using fun i ↦ h (fun j ↦ ε (Nat.pair i j)) (fun _ ↦ hε _)
  refine ⟨fun n ↦ u (Nat.unpair n).1 (Nat.unpair n).2, fun x hx ↦ ?_⟩
  refine frequently_atTop.mpr fun i ↦ ?_
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hu i hx)
  exact ⟨_, Nat.left_le_pair i j, by simpa only [Nat.unpair_pair] using hj⟩

namespace SparseAgreement

private theorem same_cell_lt {a b : ℝ} (hb : 0 ≤ b) (h : ⌊a⌋₊ = ⌊b⌋₊) :
    a < b + 1 := by
  have ha := Nat.lt_floor_add_one a
  rw [h] at ha
  exact ha.trans_le (add_le_add_left (Nat.floor_le hb) _)

private theorem separated_cells {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) :
    ∃ k : ℕ, ∀ c d : ℝ, 0 ≤ c → 0 ≤ d →
      ⌊(k : ℝ) * c⌋₊ = ⌊(k : ℝ) * a⌋₊ → ⌊(k : ℝ) * d⌋₊ = ⌊(k : ℝ) * b⌋₊ →
      ∀ i ≥ k, ⌊(i : ℝ) * c⌋₊ ≠ ⌊(i : ℝ) * d⌋₊ := by
  have h := sub_pos.mpr hab
  obtain ⟨k, hk⟩ := exists_nat_gt (3 / (b - a))
  have hk' := (div_lt_iff₀ h).mp hk
  refine ⟨k, fun c d hc' hd hc he i hi hh ↦ ?_⟩
  have h₁ := same_cell_lt (by positivity) hc
  have h₂ := same_cell_lt (by positivity) he.symm
  have hgap : 1 < (k : ℝ) * (d - c) := by linarith
  have hpos := pos_of_mul_pos_right (zero_lt_one.trans hgap) (Nat.cast_nonneg k)
  have hg := hgap.trans_le (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hi) hpos.le)
  have hct : 0 ≤ (i : ℝ) * c := by positivity
  linarith [same_cell_lt hct hh.symm]

private theorem floor_dichotomy {t c z : ℝ} (n : ℕ) (ht : z ≤ t)
    (hc : t ∈ Metric.ball c (1 / (4 * ((n : ℝ) + 1)))) :
    let a := ⌊(n : ℝ) * (t - z)⌋₊
    let b := ⌊(n : ℝ) * (c - z - 1 / (4 * ((n : ℝ) + 1)))⌋₊
    a = b ∨ a = b + 1 := by
  let r := 1 / (4 * ((n : ℝ) + 1))
  have hr : (n : ℝ) * (2 * r) < 1 := by
    unfold r
    rw [← mul_assoc, ← mul_div_assoc, mul_one, div_lt_iff₀ (by positivity)]
    linarith
  rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hc
  have ht' : 0 ≤ (n : ℝ) * (t - z) := mul_nonneg (by positivity) (sub_nonneg.mpr ht)
  have hn : 0 ≤ (n : ℝ) := by positivity
  let a := (n : ℝ) * (t - z)
  let b := (n : ℝ) * (c - z - r)
  have h₁ : b ≤ a := mul_le_mul_of_nonneg_left (by unfold r; linarith [hc.1]) hn
  have h₂ : a < b + 1 := by
    have hl : a ≤ b + (n : ℝ) * (2 * r) := by
      unfold a b
      rw [← mul_add]
      exact mul_le_mul_of_nonneg_left (by unfold r; linarith [hc.2]) hn
    exact hl.trans_lt (by linarith)
  have hl := Nat.floor_le_floor h₁
  have hu : ⌊a⌋₊ < ⌊b⌋₊ + 2 := by
    rw [Nat.floor_lt ht']
    push_cast
    linarith [Nat.lt_floor_add_one b]
  change ⌊a⌋₊ = ⌊b⌋₊ ∨ ⌊a⌋₊ = ⌊b⌋₊ + 1
  omega

private theorem countable_piece (h : SparseAgreement) {S : Set ℝ}
    (hs : StrongMeasureZero S) (z : ℝ) : (S ∩ Icc z (z + 1)).Countable := by
  by_contra hn
  let T := S ∩ Icc z (z + 1)
  have : Uncountable T := not_countable_iff.mp (fun e ↦ hn (countable_coe_iff.mp e))
  let I := (Ordinal.omega 1 : Ordinal.{0}).ToType
  have he : #I ≤ #T := by
    unfold I
    rw [mk_toType, Ordinal.card_omega]
    exact aleph_one_le_iff.mpr aleph0_lt_mk
  obtain ⟨e⟩ := he
  let t (α : I) := (e α).val
  let y (α : I) := t α - z
  have hy (α : I) : 0 ≤ y α := sub_nonneg.mpr (e α).property.2.1
  have hy' (α : I) : y α ≤ 1 := by
    rw [show y α = t α - z from rfl, sub_le_iff_le_add, add_comm]
    exact (e α).property.2.2
  let x (α : I) (i : ℕ) := ⌊(i : ℝ) * y α⌋₊
  have hb (α : I) (i : ℕ) : x α i ≤ i := by
    simpa [x] using Nat.floor_le_floor
      (mul_le_mul_of_nonneg_left (hy' α) (Nat.cast_nonneg (α := ℝ) i))
  have hd (α β : I) (hab : α ≠ β) : ∃ k : ℕ, ∀ γ δ, x γ k = x α k → x δ k = x β k →
      ∀ i ≥ k, x γ i ≠ x δ i := by
    have hyne : y α ≠ y β := fun eq ↦
      hab (e.injective (Subtype.ext (sub_left_inj.mp eq)))
    rcases lt_or_gt_of_ne hyne with hlt | hlt
    · obtain ⟨k, hk⟩ := separated_cells (hy α) hlt
      exact ⟨k, fun γ δ ↦ hk _ _ (hy γ) (hy δ)⟩
    obtain ⟨k, hk⟩ := separated_cells (hy β) hlt
    exact ⟨k, fun γ δ hγ hδ i hi ↦ (hk _ _ (hy δ) (hy γ) hδ hγ i hi).symm⟩
  obtain ⟨f, hf⟩ := h x hb hd
  let r (n : ℕ) := 1 / (4 * ((f n : ℝ) + 1))
  obtain ⟨c, hc⟩ := hs.frequently_mem r (fun _ ↦ by unfold r; positivity)
  let g (n : ℕ) := ⌊(f n : ℝ) * (c n - z - r n)⌋₊
  have hI : (univ : Set I).Countable := by
    refine ((hf g).union (hf fun n ↦ g n + 1)).mono fun α _ ↦ ?_
    exact frequently_or_distrib.mp ((hc (t α) (e α).property.1).mono fun n hmem ↦
      floor_dichotomy (f n) (e α).property.2.1 hmem)
  have : Countable I := countable_univ_iff.mp hI
  have hle : #I ≤ ℵ₀ := mk_le_aleph0
  unfold I at hle
  rw [mk_toType, Ordinal.card_omega] at hle
  exact aleph0_lt_aleph_one.not_ge hle

/-- Sparse agreement implies Borel's conjecture for all subsets of the reals. -/
theorem borelConjecture (h : SparseAgreement) : BorelConjecture := by
  intro S hs
  refine (countable_iUnion fun z : ℤ ↦ h.countable_piece hs z).mono fun t ht ↦ ?_
  exact mem_iUnion.mpr ⟨⌊t⌋, ht, Int.floor_le t, (Int.lt_floor_add_one t).le⟩

end SparseAgreement

end TopologyByExample.SelectionPrinciples
