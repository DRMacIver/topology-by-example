/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairedMoore

/-!
# Separation in the sum of two Moore spaces

Points with different indices differ in the coordinate given by the smaller index, so both
summands embed in a power of the circle.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PairedMoore

/-- Different indices give different points of the circle power. -/
theorem injective_embed (b : Bool) : Function.Injective (embed z (colour b)) := by
  have key {β β' : Ω} (h : β < β') : point z (colour b) β ≠ point z (colour b) β' := by
    intro he
    have hc := congrFun he β
    simp only [point, lt_self_iff_false, ite_false, ite_eq_left h] at hc
    exact nsmul_ne_zero_of_linearIndependent exists_linearIndependent_omegaOne.choose_spec β
      (Nat.succ_ne_zero _) hc.symm
  rintro ⟨β⟩ ⟨β'⟩ h
  rcases lt_trichotomy β β' with hl | rfl | hl
  · exact absurd h (key hl)
  · rfl
  · exact absurd h.symm (key hl)

/-- Each summand embeds in a power of the circle. -/
theorem isEmbedding_embed (b : Bool) : IsEmbedding (embed z (colour b)) :=
  ⟨isInducing_embed _ _, injective_embed b⟩

/-- The sum is Hausdorff. -/
theorem t2Space : T2Space Space := by
  have (b : Bool) : T2Space (Copy b) := (isEmbedding_embed b).t2Space
  infer_instance

/-- The sum is completely regular. A function on one summand extends by the constant one. -/
theorem completelyRegularSpace : CompletelyRegularSpace Space := by
  have (b : Bool) : CompletelyRegularSpace (Copy b) := (isInducing_embed _ _).completelyRegularSpace
  constructor
  rintro ⟨b, x⟩ K hK hx
  obtain ⟨f, hf, hfx, hfK⟩ := CompletelyRegularSpace.completely_regular x _
    (hK.preimage (continuous_sigmaMk (i := b))) hx
  classical
  refine ⟨fun p ↦ if h : p.1 = b then f (h ▸ p.2) else 1, ?_, by simpa using hfx, ?_⟩
  · refine continuous_sigma fun c ↦ ?_
    by_cases h : c = b
    · subst h
      simpa using hf
    · simpa [h] using continuous_const
  · rintro ⟨c, y⟩ hy
    by_cases h : c = b
    · subst h
      simpa using hfK hy
    · simp [h]

/-- The sum is Tychonoff. -/
theorem tychonoff : CompletelyRegularSpace Space ∧ T2Space Space :=
  ⟨completelyRegularSpace, t2Space⟩

end TopologyByExample.PairedMoore
