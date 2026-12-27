/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleProjection

/-!
# The Lindelöf criterion for products of complementary Michael spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics MichaelModification ScaleSets SelectionPrinciples CoverGames

namespace Pair

variable (p : Pair)

variable {I : Type} (c : I → Bool)

/-- A two-colouring either uses both colours or is constant. -/
theorem mono_or_mixed (d : I → Bool) : (∃ b, d = fun _ ↦ b) ∨ ∃ i j, d i = false ∧ d j = true := by
  by_cases hf : ∃ i, d i = false
  · obtain ⟨i, hi⟩ := hf
    by_cases ht : ∃ j, d j = true
    · obtain ⟨j, hj⟩ := ht
      exact Or.inr ⟨i, j, hi, hj⟩
    exact Or.inl ⟨false, funext fun j ↦ Bool.eq_false_iff.mpr fun h ↦ ht ⟨j, h⟩⟩
  exact Or.inl ⟨true, funext fun i ↦ Bool.eq_true_of_not_eq_false fun h ↦ hf ⟨i, h⟩⟩

/-- The only Lindelöf products are finite powers of a single member. -/
theorem criterion :
    LindelofSpace (p.Product c) ↔ Finite I ∧ ∃ b, c = fun _ ↦ b := by
  constructor
  · intro h
    rcases mono_or_mixed c with ⟨b, rfl⟩ | hm
    · exact ⟨not_infinite_iff_finite.mp fun _ ↦ (p.side b).fst.family.power_not_lindelof
        (p.side b).fst.large I h, b, rfl⟩
    exact (p.mixed_product c hm h).elim
  · rintro ⟨hi, hc⟩
    obtain ⟨U, _, hu⟩ := p.pure c hc
    exact hu.scheepers.lindelof

theorem not_lindelof [Infinite I] : ¬LindelofSpace (p.Product c) :=
  fun h ↦ not_infinite_iff_finite.mpr ((p.criterion c).mp h).1 inferInstance

theorem not_normal [Infinite I] (h : ∃ b, c = fun _ ↦ b) :
    ¬NormalSpace (p.Product c) := by
  obtain ⟨b, rfl⟩ := h
  exact (p.side b).fst.family.power_not_normal (p.side b).unbounded I

/-- Growth cannot be measured by the same ultrafilter on the two sides. -/
theorem different : p.fst.U ≠ p.snd.U := by
  intro he
  have h := p.swap.chooses
  change Chooses p.snd.U p.swap.Space at h
  rw [← he] at h
  exact p.mixed (p.fst.fast.preserves p.fst.free h).scheepers.lindelof

end Pair

end TopologyByExample.MichaelScale
