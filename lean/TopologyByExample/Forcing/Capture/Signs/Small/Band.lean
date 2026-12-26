/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Outer

/-!
# A sequence of trials at one threshold

The entire packet of tests and exceptional sets can be chosen before the
signs and the additional columns are known. The number of additional columns
is fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Walsh Filter Topology

variable {β γ κ : Type*} [Fintype β] [DecidableEq κ]
  {L P Y b : ZFSet.{u}} {R : ZFSet.{u} → Prop}
  {x : ZFSet.{u} → β → κ} {e : β → Bool} {F : ZFSet.{u} → γ → Series κ}
  {n t q D : ℕ}

/-- Earlier constraints and two quantitative restrictions on the labels and fields. -/
def Screen (R : ZFSet.{u} → Prop) (x : ZFSet.{u} → β → κ)
    (F : ZFSet.{u} → γ → Series κ) (n : ℕ) (l : ZFSet.{u}) : Prop :=
  R l ∧ (∀ i, x l i ∉ past x n) ∧ ∀ a i, |F l a i| ≤ threshold n

/-- A row of the array of trials, at one outer threshold. -/
structure Band (L : ZFSet.{u}) (R : ZFSet.{u} → Prop) (x : ZFSet.{u} → β → κ)
    (F : ZFSet.{u} → γ → Series κ) (n t : ℕ) where
  /-- Order. -/
  order : ℕ
  /-- Above both the current threshold and the prescription size. -/
  high : max n t ≤ order
  /-- Final root index. -/
  depth : ℕ
  /-- Frozen positions. -/
  frozen : Finset β
  /-- Labels at the frozen positions. -/
  labels : β → κ
  /-- The block indices. -/
  index : ℕ → ℕ
  /-- There is space for the bounds and the index grows. -/
  large : ∀ k, k + order + depth + 5 + 2 ^ (Fintype.card β + t + 3) ≤ index k
  /-- Selected witnesses. -/
  ticket : ∀ k, Ticket order (index k)
  /-- The witnesses meet the conditions of their trials. -/
  trial : ∀ k, Trial L (Screen R x F n) x frozen labels depth k (ticket k)

theorem exists_band (h : Big L (Screen R x F n)) (t : ℕ) :
    Nonempty (Band L R x F n t) := by
  obtain ⟨q, hq, hq'⟩ := frequently_atTop.mp h (max n t)
  obtain ⟨d, A, g, hf⟩ := Recurs.freeze hq' x
  let D := d + 1 + Fintype.card β
  have hh (k) := frequently_atTop.mp (hf.trials (D := D) le_rfl k)
    (k + q + D + 5 + 2 ^ (Fintype.card β + t + 3))
  choose j hj u hu using hh
  exact ⟨q, hq, D, A, g, j, hj, u, hu⟩

/-- A small list of exceptional columns at each place. -/
structure Obstacles where
  /-- The lists. -/
  list : ∀ j, Finset (Col j)
  /-- Width estimate. -/
  few : ∀ j, (list j).card ≤ w 3 j

/-- The additional columns eventually avoid these obstacles. -/
def Obstacles.Clear (K : Obstacles) (P b : ZFSet.{u}) :=
  ∀ᶠ j in atTop, ∀ α ∈ b, column P α j ∉ K.list j

namespace Band

variable (a : Band L R x F n t)

theorem room (k) : k + a.order + a.depth + 5 ≤ a.index k :=
  (Nat.le_add_right _ _).trans (a.large k)

theorem grows : Tendsto a.index atTop atTop :=
  tendsto_atTop_mono (fun k ↦ show k ≤ a.index k from by have := a.room k; omega)
    tendsto_id

omit [TransitiveModel V] in
theorem early (hl : Letters V L) : ∃ l ∈ ZFSet.omega,
    (∀ i ∈ a.frozen, x l i = a.labels i) ∧ ∀ i, x l i ∉ past x n := by
  obtain ⟨i, hi⟩ := (a.trial 0).valid.good.nonempty
  have hh := (a.trial 0).keeps i hi
  exact ⟨_, hl.nat _, hh.2, hh.1.2.1⟩

theorem cover : ∃ K : Obstacles, ∀ k, (a.ticket k).exc ⊆ K.list (a.index k) := by
  classical
  let f (j : ℕ) (k : ℕ) : Finset (Col j) :=
    if h : a.index k = j then h ▸ (a.ticket k).exc else ∅
  let g (j : ℕ) := (Finset.range (j+1)).biUnion (f j)
  have hh (j k : ℕ) : (f j k).card ≤ a.order * w 4 j := by
    by_cases h : a.index k = j
    · subst j
      simpa [f] using (a.trial k).valid.bound
    simp [f, h]
  have hg (j : ℕ) : (g j).card ≤ w 3 j := by
    by_cases h : ∃ k, a.index k = j
    · obtain ⟨k, hk⟩ := h
      have hj := a.room k
      have h₁ : (j+1) * a.order ≤ w 4 j := by
        have h₂ := add_two_le_w (show 4 + 1 ≤ j by omega)
        rw [← w_sq (show 4 + 1 ≤ j by omega)]
        exact Nat.mul_le_mul (by omega) (by omega)
      refine (Finset.card_biUnion_le.trans (Finset.sum_le_sum fun i _ ↦ hh j i)).trans ?_
      rw [Finset.sum_const, Finset.card_range, smul_eq_mul, ← Nat.mul_assoc]
      exact (Nat.mul_le_mul_right _ h₁).trans (w_sq (show 3 + 1 ≤ j by omega)).le
    push Not at h
    have hz : g j = ∅ := by ext; simp [g, f, h]
    simp [hz]
  refine ⟨⟨g, hg⟩, fun k _ he ↦ ?_⟩
  have hj := a.room k
  exact Finset.mem_biUnion.mpr ⟨k, Finset.mem_range.mpr (by omega), by simpa [f] using he⟩

theorem obstacles : ∃ K : Obstacles, ∀ P b : ZFSet.{u}, K.Clear P b →
    ∀ᶠ k in atTop, ∀ α ∈ b, column P α (a.index k) ∉ (a.ticket k).exc := by
  obtain ⟨K, hk⟩ := a.cover
  exact ⟨K, fun _ _ hc ↦ (a.grows.eventually hc).mono fun k hh α hα he ↦ hh α hα (hk k he)⟩

end Band

end TopologyByExample.Forcing.CaptureSmall
