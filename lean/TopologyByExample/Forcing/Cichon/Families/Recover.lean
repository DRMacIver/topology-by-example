/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Cells
import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Recovering one ground code for an internal set

Given an arbitrary set in the extension and an arbitrary domain in the
ground model, its membership tests on that domain are all represented
by one visible code. The proof uses the maximal antichain representation
of a name in the collapsed model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open Filter

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]

private theorem nice (t : Frame B) {X T : ZFSet.{u}} (hX : X ∈ t.s.model.carrier)
    (hT : T ∈ t.N) :
    ∃ A ∈ t.s.carrier, ∃ Y, ZFSet.IsFunc X Y (t.s.π A) ∧
      ∀ x ∈ X, x ∈ T ↔ ∃ p ∈ apply (t.s.π A) x, p ∈ t.G := by
  obtain ⟨τ, hτ, hn, rfl⟩ := hT
  obtain ⟨U, hU, _, hu⟩ := ccc_nice_antichain_map t.s.model t.P hX hτ hn
  obtain ⟨hUm, hf⟩ := (TransitiveModel.mem_funsIn hX (antichainsIn_mem t.P)).mp hU
  obtain ⟨A, hA, rfl⟩ := hUm
  exact ⟨A, hA, _, hf, fun x hx => hu x hx t.G t.generic⟩

/-- A single visible ground code reads membership on the entire ground domain. -/
theorem eventually_recover (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, ∀ X ∈ t.s.model.carrier, ∀ T ∈ t.N,
      ∃ A ∈ t.s.carrier, ∀ z ∈ t.s.carrier, t.s.π z ∈ X →
        (t.s.π z ∈ T ↔ t.w (cell B A z)) := by
  filter_upwards [eventually_cell hc, eventually_frame (eventually_closed output)]
    with t hcell hout X hX T hT
  obtain ⟨A, hA, _, hf, hu⟩ := nice t hX hT
  refine ⟨A, hA, fun z hz hx => ?_⟩
  rw [hu _ hx, hcell A hA z hz, t.s.output_eq hA hz (hout A hA z hz) hf hx]

end TopologyByExample.Forcing.Reflection
