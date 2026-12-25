/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.Represented

/-!
# Truth values on Boolean evaluations

Package the evaluation of a given Boolean value with its interpretation.
Implication on the evaluation filter gives the order between values, while
countable quantifiers correspond to joins and meets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.Point

open Filter hiding map_inf map_sup map_top map_bot

variable {B : Type u} [CompleteBooleanAlgebra B] {a b : B}
variable {p q : Point B → Prop} {ι : Sort v}

/-- The Boolean value b represents p on the evaluation filter. -/
def Rep (b : B) (p : Point B → Prop) : Prop :=
  ∀ᶠ w in evaluations B, w b ↔ p w

namespace Rep

theorem le (ha : Rep a p) (hb : Rep b q) (h : ∀ᶠ w in evaluations B, p w → q w) : a ≤ b := by
  refine le_of_eventually ?_
  filter_upwards [ha, hb, h] with _ hw hw' hp using fun hx => hw'.mpr (hp (hw.mp hx))

theorem eq (ha : Rep a p) (hb : Rep b p) : a = b :=
  le_antisymm (ha.le hb (Eventually.of_forall fun _ => id))
    (hb.le ha (Eventually.of_forall fun _ => id))

theorem congr (ha : Rep a p) (h : ∀ᶠ w in evaluations B, p w ↔ q w) : Rep a q := by
  filter_upwards [ha, h] with _ hw hw' using hw.trans hw'

theorem iff (ha : Rep a p) (h : ∀ w, p w ↔ q w) : Rep a q :=
  ha.congr (Eventually.of_forall h)

theorem top : Rep (⊤ : B) (fun _ => True) :=
  Eventually.of_forall fun w => by rw [map_top]; exact Iff.rfl

theorem bot : Rep (⊥ : B) (fun _ => False) :=
  Eventually.of_forall fun w => by rw [map_bot]; exact Iff.rfl

theorem compl (ha : Rep a p) : Rep aᶜ (fun w => ¬ p w) := by
  filter_upwards [ha] with w hw
  rw [map_compl']
  exact not_congr hw

theorem inf (ha : Rep a p) (hb : Rep b q) : Rep (a ⊓ b) (fun w => p w ∧ q w) := by
  filter_upwards [ha, hb] with w hw hw'
  rw [map_inf]
  exact and_congr hw hw'

theorem sup (ha : Rep a p) (hb : Rep b q) : Rep (a ⊔ b) (fun w => p w ∨ q w) := by
  filter_upwards [ha, hb] with w hw hw'
  rw [map_sup]
  exact or_congr hw hw'

variable [Countable ι] {f : ι → B} {P : ι → Point B → Prop}

theorem iSup (h : ∀ i, Rep (f i) (P i)) :
    Rep (⨆ i, f i) (fun w => ∃ i, P i w) := by
  have hall : ∀ᶠ w in evaluations B, ∀ i, w (f i) ↔ P i w :=
    eventually_countable_forall.mpr h
  filter_upwards [eventually_iSup f, hall] with _ h₁ h₂ using h₁.trans (exists_congr h₂)

theorem iInf (h : ∀ i, Rep (f i) (P i)) :
    Rep (⨅ i, f i) (fun w => ∀ i, P i w) := by
  have hall : ∀ᶠ w in evaluations B, ∀ i, w (f i) ↔ P i w :=
    eventually_countable_forall.mpr h
  filter_upwards [eventually_iInf f, hall] with _ h₁ h₂ using h₁.trans (forall_congr' h₂)

end Rep

end TopologyByExample.Forcing.Point
