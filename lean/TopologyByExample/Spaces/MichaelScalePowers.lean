/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleSlices
public import TopologyByExample.Theorems.HurewiczPowers
public import TopologyByExample.Theorems.OmegaSelectionPowers
public import TopologyByExample.Theorems.FunctionallyCountableGames
public import TopologyByExample.Theorems.StrategicMengerHurewicz
import all TopologyByExample.Theorems.CoverGames

/-!
# Selection principles in the finite powers of a Michael scale

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics CoverGames SelectionPrinciples

namespace Scale

variable (s : Scale)

/-- The two product theorems can be applied successively to every finite power. -/
theorem finite_powers (hb : boundingNumber = ℵ₁) (n : ℕ) :
    Hurewicz (Fin n → s.Space) ∧ Wins .point .one .sequence (Fin n → s.Space) := by
  induction n with
  | zero =>
    have h : Wins .point .one .history (Fin 0 → s.Space) := markov_of_countable.strategic
    exact ⟨Hurewicz.of_strategicallyMenger h.finite, h.selection⟩
  | succ n ih =>
    let f (z : s.Space × (Fin n → s.Space)) : Fin (n + 1) → s.Space := Fin.cons z.1 z.2
    have hc : Continuous f :=
      Continuous.finCons (A := fun _ : Fin (n + 1) ↦ s.Space) continuous_fst continuous_snd
    have hf : Function.Surjective f := fun x ↦ ⟨(x 0, Fin.tail x), Fin.cons_self_tail x⟩
    exact ⟨(s.preserves hb ih.1).image hc hf, (s.preserves_one hb ih.1 ih.2).point_image hc hf⟩

/-- Every finite power has Hurewicz finite powers. -/
theorem omega_hurewicz (I : Type*) [Finite I] (hb : boundingNumber = ℵ₁) :
    OmegaHurewicz (I → s.Space) :=
  OmegaHurewicz.pi (X := s.Space) (fun n ↦ (s.finite_powers hb n).1) I

/-- Every finite power satisfies the one-choice principle for ω-covers. -/
theorem omega_rothberger (I : Type*) [Finite I] (hb : boundingNumber = ℵ₁) :
    Wins .omega .one .sequence (I → s.Space) :=
  (omega_selection_of_fin (X := s.Space) (fun n ↦ (s.finite_powers hb n).2)).omega_power I

end Scale

end TopologyByExample.MichaelScale
