/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PointwiseFunctionSpace
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Quasinormal convergence

The rate must be common to all points of the domain, but each
point may have its own starting time. Equivalently for any prescribed
null scale there are cutoffs after which the corresponding accuracy
holds, eventually in the scale index at each point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- The same positive null sequence eventually bounds the absolute
values at each point. -/
def QuasiNull (f : ℕ → C(X, ℝ)) : Prop :=
  ∃ ε : ℕ → ℝ, (∀ n, 0 < ε n) ∧ Tendsto ε atTop (𝓝 0) ∧
    ∀ x, ∀ᶠ n in atTop, |f n x| ≤ ε n

/-- Every pointwise null sequence of continuous real-valued functions
converges quasinormally. -/
def QN (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ f : ℕ → C(X, ℝ), (∀ x, Tendsto (fun n ↦ f n x) atTop (𝓝 0)) → QuasiNull f

/-- Every pointwise null sequence has a quasinormally null subsequence. -/
def wQN (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ f : ℕ → C(X, ℝ), (∀ x, Tendsto (fun n ↦ f n x) atTop (𝓝 0)) →
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ QuasiNull (f ∘ φ)

/-- The whole sequence is an eligible subsequence. -/
theorem QN.weak (h : QN X) : wQN X := fun f hf ↦ ⟨id, strictMono_id, h f hf⟩

variable {f : ℕ → C(X, ℝ)} {r : ℕ → ℝ}

/-- Cutoffs for any prescribed positive accuracies. -/
theorem QuasiNull.cutoffs (h : QuasiNull f) (hr : ∀ i, 0 < r i) :
    ∃ d : ℕ → ℕ, ∀ x, ∀ᶠ i in atTop, ∀ m ≥ d i, |f m x| < r i := by
  obtain ⟨ε, -, hε, he⟩ := h
  choose N hn using fun i ↦ (hε.eventually_lt_const (hr i)).exists_forall_of_atTop
  refine ⟨fun i ↦ max i (N i), fun x ↦ ?_⟩
  obtain ⟨k, hk⟩ := eventually_atTop.mp (he x)
  filter_upwards [eventually_ge_atTop k] with i hi m hm
  obtain ⟨hmi, hmn⟩ := max_le_iff.mp hm
  exact (hk m (hi.trans hmi)).trans_lt (hn i m hmn)

/-- Invert a system of cutoffs by taking the largest index up to m
whose cutoff has already been reached. -/
theorem QuasiNull.of_cutoffs (hp : ∀ i, 0 < r i) (hr : Tendsto r atTop (𝓝 0))
    {d : ℕ → ℕ} (hd : ∀ x, ∀ᶠ i in atTop, ∀ m ≥ d i, |f m x| ≤ r i) : QuasiNull f := by
  let k (m : ℕ) := Nat.findGreatest (fun i ↦ d i ≤ m) m
  have hk : Tendsto k atTop atTop := by
    refine tendsto_atTop.mpr fun i ↦ ?_
    filter_upwards [eventually_ge_atTop i, eventually_ge_atTop (d i)] with m hi hm
    exact Nat.le_findGreatest hi hm
  refine ⟨r ∘ k, fun _ ↦ hp _, hr.comp hk, fun x ↦ ?_⟩
  filter_upwards [hk.eventually (hd x), eventually_ge_atTop (d 0)] with m h hm
  exact h m (Nat.findGreatest_spec (P := fun i ↦ d i ≤ m) (Nat.zero_le m) hm)

/-- A convenient scale of positive errors. -/
noncomputable def accuracy (i : ℕ) : ℝ := 1 / (i + 1 : ℝ)

/-- Each prescribed error is positive. -/
theorem accuracy_pos (i : ℕ) : 0 < accuracy i := by
  unfold accuracy
  positivity

/-- The errors tend to zero. -/
theorem accuracy_tendsto : Tendsto accuracy atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

end TopologyByExample.SelectionPrinciples
