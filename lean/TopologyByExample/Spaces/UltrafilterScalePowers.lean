/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScalePreserve
public import TopologyByExample.Spaces.UltrafilterScaleImplications
public import TopologyByExample.Spaces.MichaelScalePowers

/-!
# Finite powers of fast Michael families

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open CoverGames SelectionPrinciples

namespace Family.FastAlong

variable {A : Family} {U : Filter ℕ} (ha : A.FastAlong U) (hu : U ≤ atTop)

include ha hu

/-- Every finite power admits finite selections along the same filter. -/
theorem fin (n : ℕ) : Chooses U (Fin n → A.space) := by
  induction n with
  | zero =>
    have h : Wins .point .one .history (Fin 0 → A.space) := markov_of_countable.strategic
    exact .of_hurewicz hu (.of_strategicallyMenger h.finite)
  | succ n ih =>
    let f (z : A.space × (Fin n → A.space)) : Fin (n + 1) → A.space := Fin.cons z.1 z.2
    have hc : Continuous f :=
      Continuous.finCons (A := fun _ : Fin (n + 1) ↦ A.space) continuous_fst continuous_snd
    have hf : Function.Surjective f := fun x ↦ ⟨(x 0, Fin.tail x), Fin.cons_self_tail x⟩
    exact (ha.preserves hu ih).image hc hf

/-- An arbitrary finite index type gives the same selection property. -/
theorem power (I : Type*) [Finite I] : Chooses U (I → A.space) := by
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin I
  let f (z : Fin n → A.space) : I → A.space := fun i ↦ z (e i)
  exact (ha.fin hu n).image (f := f) (continuous_pi fun i ↦ continuous_apply (e i))
    (fun x ↦ ⟨fun i ↦ x (e.symm i), funext fun i ↦ congrArg x (e.symm_apply_apply i)⟩)

/-- Finite powers of a fast family satisfy the ω-Menger selection principle. -/
theorem omega [U.NeBot] (I : Type*) [Finite I] : Wins .omega .fin .sequence (I → A.space) :=
  (omega_selection_of_fin (X := A.space) (fun n ↦ (ha.fin hu n).menger)).omega_power I

/-- The original space admits the same finite selections. -/
theorem chooses : Chooses U A.space :=
  (ha.fin hu 1).image (continuous_apply 0) (fun x ↦ ⟨fun _ ↦ x, rfl⟩)

end Family.FastAlong

end TopologyByExample.MichaelScale
