/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Evaluation
public import TopologyByExample.Forcing.Capture.Signs.Small.Records

/-!
# An arithmetic description of a probe

One integer bound suffices for the weights, degrees and column sums.
The comparison of a test against its negative margin at a finite pattern
is arithmetic in the same data.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

variable {m : Language.{u}} {α β γ δ : Type*} [Codec m α] [Codec m β] [Codec m γ] [Codec m δ]

open Walsh

variable {κ : Type*} [Codec m κ]

/-- The array under consideration is the numerical part of a probe. -/
def IsProbe (P : ℕ → Series κ) := ∃ p : Probe κ, p.tests = P

/-- The countable comparisons defining a probe. -/
theorem isProbe_iff {P : ℕ → Series κ} : IsProbe P ↔
    ∃ d : ℕ, (∀ n, Weight (P n) d d) ∧
      ∀ a, ∀ s : Finset ℕ, ∑ i ∈ s, |P i a| ≤ (d : ℝ) := by
  constructor
  · rintro ⟨p, rfl⟩
    obtain ⟨d, hd⟩ := exists_nat_gt (max p.cost (max p.budget p.degree))
    have he := (max_le_iff.mp hd.le).2
    have hd' : p.degree ≤ d := Nat.cast_le.mp (max_le_iff.mp he).2
    refine ⟨d, fun n ↦ (p.limited n).mono hd' (max_le_iff.mp hd.le).1, fun a s ↦ ?_⟩
    exact (p.column a s).trans (max_le_iff.mp he).1
  rintro ⟨d, hd, hs⟩
  exact ⟨⟨_, d, d, d, hd, hs⟩, rfl⟩

variable {P : ZFSet.{u} → Oracle.{u} → α → ℕ → Series κ} [Numerical m]

theorem arith_probe
    (h : m.Expansion fun t f (p : α × ℕ) ↦ P t f p.1 p.2) :
    m.Arith fun t f a ↦ IsProbe (P t f a) := by
  simp_rw [isProbe_iff]
  apply Arith.ex
  apply Arith.and
  · apply Arith.all
    exact (h.comp (Simple.id.fst.fst.pair Simple.id.snd).fn).weight
      Simple.id.fst.snd.fn (Scalar.of_nat Simple.id.fst.snd.fn)
  apply Arith.all
  apply Arith.all
  apply Scalar.le _ (Scalar.of_nat Simple.id.fst.fst.snd.fn)
  apply Scalar.sum Simple.id.snd.fn
  exact (Scalar.comp h
    (((Simple.id.fst.fst.fst.fst.pair Simple.id.snd).pair Simple.id.fst.fst.snd).fn)).abs

/-- A row of a two-dimensional array, indexed first by row then by test. -/
def matrix (A : ℕ × ℕ × Finset κ → ℝ) (n k : ℕ) : Series κ :=
  fun a ↦ A (n, k, a)

variable {A : ZFSet.{u} → Oracle.{u} → ℕ × ℕ × Finset κ → ℝ}
  {n k : ZFSet.{u} → Oracle.{u} → α → ℕ}
  {U : ZFSet.{u} → Oracle.{u} → α → Finset κ}

omit [Numerical m] in
theorem Scalar.matrix (ha : m.Scalar A) (hn : m.Fn n) (hk : m.Fn k) :
    m.Expansion fun t f a ↦ Language.matrix (A t f) (n t f a) (k t f a) :=
  ha.comp ((hn.pull Simple.id.fst).pair ((hk.pull Simple.id.fst).pair Simple.id.snd.fn))

theorem Scalar.isProbe (ha : m.Scalar A) (hn : m.Fn n) :
    m.Arith fun t f a ↦ IsProbe (Language.matrix (A t f) (n t f a)) :=
  arith_probe (ha.matrix (hn.pull Simple.id.fst) Simple.id.snd.fn)

/-- A comparison on a finite pattern. -/
def High [DecidableEq κ] (b : ℕ) (P : Series κ) (U : Finset κ) :=
  -prob (b + 2) < value P (finiteSigns U)

theorem Scalar.high [DecidableEq κ] (b : ℕ) (ha : m.Scalar A)
    (hn : m.Fn n) (hk : m.Fn k) (hu : m.Fn U) :
    m.Arith fun t f a ↦ High b (Language.matrix (A t f) (n t f a) (k t f a)) (U t f a) := by
  have hs : m.Scalar fun _ _ (_ : α) ↦ -prob (b+2) := by
    refine Scalar.neg ((of_fraction (Fn.const (1, 0, 2^(b+2)-1))).of_eq ?_)
    intro _ _ _
    have hp : 1 ≤ 2^(b+2) := Nat.two_pow_pos _
    simp [fraction, prob, Nat.cast_sub hp]
  apply hs.lt
  apply (ha.matrix hn hk).eval
  exact (Arith.mem Simple.id.snd.fn (hu.pull Simple.id.fst)).of_iff
    fun _ _ _ _ _ ↦ by simp [finiteSigns]

end Language

end TopologyByExample.Forcing.CaptureSmall
