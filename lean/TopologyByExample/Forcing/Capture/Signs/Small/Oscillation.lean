/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.LabelSeries

/-!
# Transferring a bound at a reading of small oscillation

If the possible readings have diameter at most ε in total weight,
compare the projected polynomial with any one of those readings.
The resulting estimate holds at every sign assignment, including
ones external to the model supplying the names.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter ForcingPoset

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {S T : ZFSet.{u}}
  {f : BoundedLatticeHom Q.completion P.completion}
  {A : GermMap f S T} {x : P.Generics} {v : Q.Generics → ℕ ↪ ZFSet.{u}}
  {u : ℕ ↪ ZFSet.{u}} {g : Series ZFSet.{u}}
  {F : Q.Generics → ℕ → Series ℕ} {G : ℕ → Series ℕ} {d e n : ℕ} {C D b ε : ℝ}

/-- Small variation among all the possible readings on a given event. -/
def Oscillation {α ι : Type*} (F : α → Series ι) (d : ℕ) (ε : ℝ) (R : α → Prop) :=
  ∀ x, R x → ∀ y, R y → Weight (fun a ↦ F y a - F x a) d ε

namespace Projection

variable (h : Projection A x v F u G)
include h

/-- A fixed polynomial is recovered on the labels even if the varying
bases include arbitrarily many unused positions. -/
theorem fixed_series (hs : S ∈ M.carrier) (hg : Weight g d C) (ho : OnAlphabet S g)
    (he : ∀ᶠ y in germFilter f x, carry (v y) (F y n) = g) :
    carry u (G n) = g := by
  funext a
  exact tendsto_nhds_unique_of_eventuallyEq (h.projects_carry hs n a)
    (h.reps.projects_fixed hs hg ho a)
    (he.mono fun _ hy ↦ congrFun hy _)

/-- The output evaluation is close to that of any fixed approximation. -/
theorem close_value (hs : S ∈ M.carrier) (hg : Weight g d C) (ho : OnAlphabet S g)
    (hw : ∀ᶠ y in germFilter f x, Weight (F y n) e D)
    (he : ∀ᶠ y in germFilter f x,
      Weight (fun a ↦ carry (v y) (F y n) a - g a) e ε)
    (z : ZFSet.{u} → Bool) : |value (G n) (z ∘ u) - value g z| ≤ ε := by
  have hg' := ((h.projects n).weight h.reps.distinct.separates hw).carry u
  rw [← value_carry, ← hg'.value_sub hg]
  exact (h.close hs hg ho he).bound z

/-- At an event of small oscillation a bound on the input evaluation
passes to the output up to the diameter of the event. -/
theorem le_of_oscillation {R : Q.Generics → Prop}
    (hs : S ∈ M.carrier) (hv : ∀ y i, v y i ∈ S)
    (hw : ∀ᶠ y in germFilter f x, Weight (F y n) d C)
    (ho : Oscillation (fun y ↦ carry (v y) (F y n)) d ε R)
    (hr : ∀ᶠ y in germFilter f x, R y) (z : ZFSet.{u} → Bool)
    (hb : ∀ᶠ y in germFilter f x, value (F y n) (z ∘ v y) ≤ b) :
    value (G n) (z ∘ u) ≤ b + ε := by
  obtain ⟨y, ⟨hy, hyw⟩, hyb⟩ := ((hr.and hw).and hb).exists
  have ht := h.close_value hs (hyw.carry (v y)) (.carry_of_mem (hv y) _) hw
    (hr.mono (ho y hy)) z
  rw [value_carry] at ht
  rw [add_comm]
  exact (sub_le_iff_le_add.mp (abs_le.mp ht).2).trans (add_le_add_right hyb ε)

end Projection

end TopologyByExample.Forcing.CaptureSmall.Walsh
