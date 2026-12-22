/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Supplement
public import TopologyByExample.Slices.Dispersion.DisjointChoices
public import TopologyByExample.Slices.Dispersion.PriorDirect
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Realising the combined dispersion families

The additional assignments come from bridges retaining at least one arc
property, locally arc connected sums, and direct examples. All witnesses
are unconditional.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Pilot.Supplement

open PilotPriorDirect

/-- Every additional index has a witness. -/
theorem witness (i : Index) :
    ∃ (X : Type) (_ : TopologicalSpace X), (signs i).Matches X := by
  rcases i with ⟨a, b, ⟨⟨g, m, s, h, w⟩, hg, hm, hw⟩⟩ |
      ⟨a, s, ⟨⟨b, g, m, h, F⟩, hf, hg, hm⟩⟩ |
      ⟨a, b, s, ⟨⟨g, m, h, F⟩, hf, hg, hm⟩⟩ |
      ⟨a, b, ⟨⟨p, g, m, s, h, w⟩, hp, hm, hw⟩⟩ |
      ⟨a, b, z, p, w⟩ | s | s | ⟨⟨F, h⟩, hf⟩
  · apply arcRows
    exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, fun e ↦ by contradiction, hg, hm,
      fun e ↦ ⟨mt hw e, Bool.false_ne_true⟩⟩
  · apply arcRows
    exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, fun e ↦ ⟨rfl, (hf e).1, fun _ ↦ (hf e).2⟩,
      hg, hm, fun e ↦ (e rfl).elim⟩
  · apply arcRows
    exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, fun e ↦ ⟨rfl, hf e, fun u ↦ (Bool.false_ne_true u).elim⟩,
      hg, hm, fun e ↦ (e rfl).elim⟩
  · apply sumRows
    exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, hp, hm, fun e ↦ hw e.1 e.2⟩
  · exact open_witness a b z p true w
  · exact closed_choice s
  · exact countable_choice s
  · cases h
    · cases F
      · exact ⟨_, _, circle⟩
      · exact (Bool.false_ne_true (hf rfl)).elim
    · exact tiny_choice F

/-- A witness for every assignment in the combined list. -/
theorem realize_of_accepts {r : Signs} (h : accepts r) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  rcases h with h | ⟨i, rfl⟩
  · exact Expanded.realize_of_accepts h
  · exact witness i

/-- Witnesses for all 34,959 distinct assignments. -/
theorem coverage :
    ∃ S : Finset Signs, S.card = 34959 ∧
      ∀ r ∈ S, ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  obtain ⟨S, hS, h⟩ := chosen
  exact ⟨S, hS, fun r hr ↦ realize_of_accepts (h r hr)⟩

/-- The lower bound in the standard slice notation. -/
theorem slice_card :
    34959 ≤ {r : Slices.Row 16 | ∃ X : TopCat.{0}, Slices.Realises prop X r}.ncard :=
  le_slice_card coverage

assert_standard_axioms slice_card

end TopologyByExample.Pilot.Supplement
