/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCharacter.Countable
public import TopologyByExample.Theorems.AlphaCharacter.Derivative
public import TopologyByExample.Theorems.AlphaChoice.Neighbourhoods
public import Mathlib.Tactic.TFAE
import TopologyByExample.Cardinals.TinyBundle004

/-!
# Countable character on the derivative and selection games

In a Hausdorff space of pointwise countable type, the Gδ condition on
the first derivative detects a Markov strategy for converging ranges
together with Fréchet–Urysohn closure. In particular it yields the
W-space property and α₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open Cardinals Choice

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- Both characterizations of the countable case, without an a priori
assumption on sequential closure. -/
theorem derivative_game_criteria (h : PointwiseCountableType X) :
    let D := cbDerivedSet (univ : Set X)
    List.TFAE [∀ y : D, IsGδ ({y} : Set D), FirstCountableTopology D,
      ∀ x : X, HasBaseModFinite x ℵ₀,
      FrechetUrysohnSpace X ∧ ∀ x : X, CountablyTested x univ,
      FrechetUrysohnSpace X ∧ ∀ x : X, RangeMarkov x] := by
  intro D
  obtain ⟨he, hb⟩ := derived_character h
  tfae_have 1 ↔ 2 := by
    rw [← pseudocharacter_eq_aleph0_iff, ← character_eq_aleph0_iff, he]
  tfae_have 3 ↔ 2 := by
    rw [hb _ le_rfl, ← character_eq_aleph0_iff]
    exact ⟨fun h ↦ le_antisymm h (aleph0_le_character _), fun h ↦ h.le⟩
  tfae_have 3 ↔ 5 := bases_iff_rangeMarkov
  tfae_have 5 ↔ 4 := and_congr_right fun _ ↦ forall_congr' fun _ ↦ rangeMarkov_iff
  tfae_finish

/-- A Gδ condition on the derivative already gives a full winning
neighbourhood strategy on X. -/
theorem wSpace_of_derived_gdelta (h : PointwiseCountableType X)
    (hg : ∀ y : cbDerivedSet (univ : Set X), IsGδ ({y} : Set (cbDerivedSet univ))) :
    WSpace X := by
  obtain ⟨hf, hc⟩ := ((derivative_game_criteria h).out 1 4).mp hg
  exact history_iff_w.mp fun x ↦ history_of_tested (hc x)

/-- At a Fréchet–Urysohn space this is an exact strategic criterion. -/
theorem derived_first_iff_rangeMarkov [FrechetUrysohnSpace X] (h : PointwiseCountableType X) :
    FirstCountableTopology ↥(cbDerivedSet (univ : Set X)) ↔ ∀ x : X, RangeMarkov x :=
  ((derivative_game_criteria h).out 2 5).trans
    (and_iff_right (inferInstance : FrechetUrysohnSpace X))

end TopologyByExample.Alpha
