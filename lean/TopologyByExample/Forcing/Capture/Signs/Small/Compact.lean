/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Weight
import Mathlib.Topology.Sequences
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Bases
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Coefficientwise compactness

The union of the supports in a sequence is countable. Thus the usual
diagonal compactness argument applies even if there are uncountably many
possible labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter Topology
variable {κ : Type*} {F : ℕ → Series κ} {d : ℕ} {C : ℝ}

theorem Weight.subseq (h : ∀ n, Weight (F n) d C) :
    ∃ g : Series κ, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Weight g d C ∧
      ∀ a, Tendsto (fun n ↦ F (φ n) a) atTop (𝓝 (g a)) := by
  classical
  let S := ⋃ n, Function.support (F n)
  have hs : S.Countable := Set.countable_iUnion fun n ↦ (h n).support
  let := hs.to_subtype
  let G (n : ℕ) (a : S) := F n a
  have hg : ∀ n, G n ∈ Set.Icc (fun _ ↦ -C) (fun _ ↦ C) :=
    fun n ↦ ⟨fun a ↦ (_root_.abs_le.mp ((h n).abs_le a)).1,
      fun a ↦ (_root_.abs_le.mp ((h n).abs_le a)).2⟩
  obtain ⟨g, _, φ, hφ, ht⟩ := isCompact_Icc.tendsto_subseq hg
  let f (a : Finset κ) : ℝ := if ha : a ∈ S then g ⟨a, ha⟩ else 0
  have hf (a : Finset κ) : Tendsto (fun n ↦ F (φ n) a) atTop (𝓝 (f a)) := by
    by_cases ha : a ∈ S
    · rw [show f a = g ⟨a, ha⟩ from dite_eq_left ha]
      exact tendsto_pi_nhds.mp ht ⟨a, ha⟩
    have hz (n : ℕ) : F n a = 0 := by
      by_contra hne
      exact ha (Set.mem_iUnion.mpr ⟨n, hne⟩)
    simp only [hz, f, dite_eq_right ha]
    exact tendsto_const_nhds
  exact ⟨f, φ, hφ, Weight.lim (.of_forall fun n ↦ h (φ n)) hf, hf⟩

theorem vanish {f g : ℕ → ℝ} (hg : Tendsto g atTop (𝓝 0))
    (h : ∀ n, |f n| ≤ g n) : Tendsto f atTop (𝓝 0) := by
  have hh : Tendsto (fun n ↦ -g n) atTop (𝓝 0) := by simpa using hg.neg
  exact hh.squeeze hg (fun n ↦ (abs_le.mp (h n)).1) (fun n ↦ (abs_le.mp (h n)).2)

/-- A row accepts a coefficientwise limit when evaluations reach its value
up to arbitrarily small losses on arbitrarily late terms. -/
def Accept (z : κ → Bool) (F : ℕ → Series κ) (f : Series κ) : Prop :=
  ∀ a < value f z, ∃ᶠ n in atTop, a < value (F n) z

/-- One test of the sign assignment by a converging sequence of bounded series. -/
structure Challenge (κ : Type*) where
  /-- Sequence of polynomials. -/
  tests : ℕ → Series κ
  /-- The coefficientwise limit. -/
  target : Series κ
  /-- Convergence at every monomial. -/
  limit : ∀ a, Tendsto (fun n ↦ tests n a) atTop (𝓝 (target a))
  /-- Uniform bounds on degree and weight. -/
  bounded : ∃ d C, ∀ n, Weight (tests n) d C

/-- A row meets this test. -/
def Challenge.Met (c : Challenge κ) (z : κ → Bool) := Accept z c.tests c.target

end Walsh

end TopologyByExample.Forcing.CaptureSmall
