/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Inseparable
public import Mathlib.Topology.Separation.Regular
import Mathlib.Tactic.TypeStar

/-!
# Topological properties under specializing retractions

Suppose that every point specializes to its image on a continuous section. Each closed
set meeting a fibre contains the point of the section in that fibre, so a closed
separation of a preimage would restrict to a separation of the original set.
Conversely, a separation of the traces of two closed sets pulls back to a separation
of those sets if the projection is continuous.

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

/-- Normality lifts along continuous maps whose composite sends each point to a
specialization of itself. The maps need not be inverse on the base. -/
theorem normalSpace_of_specializes [NormalSpace Y] (hi : Continuous i) (hr : Continuous r)
    (hs : ∀ x, x ⤳ i (r x)) : NormalSpace X where
  normal A B ha hb hd := by
    obtain ⟨U, V, hu, hv, hau, hbv, hd'⟩ := normal_separation
      (ha.preimage hi) (hb.preimage hi) (hd.preimage i)
    exact ⟨_, _, hu.preimage hr, hv.preimage hr,
      fun x hx ↦ hau ((hs x).mem_closed ha hx), fun x hx ↦ hbv ((hs x).mem_closed hb hx),
      hd'.preimage r⟩

end TopologyByExample
