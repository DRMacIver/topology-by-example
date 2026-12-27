/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.FiniteAgreement
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.HasValue
public import TopologyByExample.Forcing.Capture.Signs.Projections.SelectedProjection

/-!
# A represented event of small oscillation

Around any reading of an exam find a Boolean event that restricts
the labelled polynomial within a prescribed diameter. The test is
a function of just the label list and the single column in question.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh.Readings

open TransitiveModel Capture.Trace Language ForcingPoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {S : ZFSet.{u}}
  {m : Language.{u}} [Numerical m] {v : P.Generics → ℕ ↪ ZFSet.{u}}
  {F : P.Generics → ℕ → Series ℕ} {d : ℕ} {C ε : ℝ}
  (h : Readings S v F)

include h

/-- A single label is a represented variable. -/
theorem fixed (hs : S ∈ M.carrier) (x : P.Generics) (i : ℕ) :
    HasValue fun y ↦ v y i = v x i := by
  obtain ⟨a, ha⟩ := h.names (Nat.pair 0 i)
  simp only [selectVar_basic, id_eq] at ha
  exact (HasValue.fixed a hs x).of_iff fun y ↦ by rw [ha y, ha x]

/-- A finite rational comparison together with all the required label equalities. -/
theorem approximation (hs : S ∈ M.carrier) (x : P.Generics) (n : ℕ)
    (p : RationalCode ℕ) (q : Fraction)
    (ha : HasValue fun y ↦ Trims (F y n) (coefficients p) (fraction q)) :
    HasValue fun y ↦ Approximates p (v x) (fraction q) (v y) (F y n) :=
  ha.and (HasValue.finset (p.biUnion Prod.fst) fun i _ ↦ h.fixed hs x i)

/-- The representing predicate can be chosen in terms of the input data alone. -/
theorem small_event (hs : S ∈ M.carrier) (x : P.Generics) (n : ℕ)
    (hw : ∀ y, Weight (F y n) d C) (he : 0 < ε)
    (ha : ∀ p q, HasValue fun y ↦ Trims (F y n) (coefficients p) (fraction q)) :
    ∃ R : (ℕ ↪ ZFSet.{u}) → Series ℕ → Prop, R (v x) (F x n) ∧
      (HasValue fun y ↦ R (v y) (F y n)) ∧
      Oscillation (fun y ↦ carry (v y) (F y n)) d ε (fun y ↦ R (v y) (F y n)) := by
  obtain ⟨q, hq, hq'⟩ := between.mp (half_pos he)
  obtain ⟨p, hp⟩ := (hw x).exists_trim hq
  refine ⟨Approximates p (v x) (fraction q), ⟨hp, fun _ _ ↦ rfl⟩,
    h.approximation hs x n p q (ha p q), ?_⟩
  intro a ha b hb
  exact (Approximates.oscillation hw p (v x) a ha b hb).mono le_rfl
    ((add_le_add hq'.le hq'.le).trans_eq (add_halves ε))

end TopologyByExample.Forcing.CaptureSmall.Walsh.Readings
