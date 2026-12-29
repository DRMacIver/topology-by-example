/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Inseparable
import Mathlib.Tactic.TypeStar

/-!
# Preimages under specializing retractions

Suppose that every point specializes to its image on a continuous section. Each closed
set meeting a fibre contains the point of the section in that fibre, so a closed
separation of a preimage would restrict to a separation of the original set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {r : X → Y} {i : Y → X}

/-- A continuous section to which every point specializes lifts preconnectedness. -/
theorem isPreconnected_preimage_of_specializes (hi : Continuous i) (hri : LeftInverse r i)
    (hs : ∀ x, x ⤳ i (r x)) {S : Set Y} (hS : IsPreconnected S) :
    IsPreconnected (r ⁻¹' S) := by
  apply isPreconnected_closed_iff.mpr
  rintro A B ha hb hcov ⟨a, has, ha'⟩ ⟨b, hbs, hb'⟩
  have hsub : S ⊆ i ⁻¹' (r ⁻¹' S) := fun y hy ↦ by
    rwa [mem_preimage, mem_preimage, hri y]
  obtain ⟨y, hy, hya, hyb⟩ := isPreconnected_closed_iff.mp hS _ _
    (ha.preimage hi) (hb.preimage hi) (fun _ hy ↦ hcov (hsub hy))
    ⟨r a, has, (hs a).mem_closed ha ha'⟩ ⟨r b, hbs, (hs b).mem_closed hb hb'⟩
  exact ⟨i y, hsub hy, hya, hyb⟩

/-- A continuous section to which every point specializes lifts connectedness. -/
theorem isConnected_preimage_of_specializes (hi : Continuous i) (hri : LeftInverse r i)
    (hs : ∀ x, x ⤳ i (r x)) {S : Set Y} (hS : IsConnected S) :
    IsConnected (r ⁻¹' S) :=
  ⟨hS.nonempty.preimage hri.surjective, isPreconnected_preimage_of_specializes hi hri hs hS.2⟩

end TopologyByExample
