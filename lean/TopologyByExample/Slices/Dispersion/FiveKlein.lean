/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Five
public import TopologyByExample.Slices.Dispersion.FivePairs
public import TopologyByExample.Spaces.KleinHigman
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The Klein bottle attachment and the four choices of algebraic signs

Joining the Klein bottle to the Higman complex along a circle kills the
free part of first homology. The remaining generator has order two, but
the fundamental group is torsion-free. This yields the last of the four
combinations of torsion-freeness and trivial first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotKlein

open Pilot

/-- Thicken the Klein bottle attachment by a closed interval. -/
abbrev Space := I × KleinHigman.Space

/-- All signs hold except countable dispersion, trivial first homology and having a cut point. -/
abbrev signs : Signs := PilotPolyhedra.signs true false

/-- The prism has torsion-free fundamental group and nontrivial first homology. -/
theorem data : PilotPolyhedra.PrismData Space true false := by
  have := KleinHigman.cw
  have := KleinHigman.compact
  have := KleinHigman.rational
  have := KleinHigman.nontrivial
  exact PilotPolyhedra.prism (by simpa using KleinHigman.torsionFree)
    (by simpa using KleinHigman.first)

/-- The sixteen signs of the prism. -/
theorem profile : signs.Matches Space := data.profile

/-- The signs needed for disjoint sums. -/
theorem summand : Summand Space True False True False := by simpa using data.summand

/-- A marked point inside an open cell. -/
abbrev root : Space := data.root

/-- The marked point is closed. -/
theorem closed_root : IsClosed ({root} : Set Space) := data.closed_root

/-- The marked point is a countable intersection of open sets. -/
theorem isGδ_root : IsGδ ({root} : Set Space) := data.isGδ_root

/-- The open cell contracts onto the marked point while fixing it throughout. -/
theorem pointed_root : ∃ A : Set Space, IsOpen A ∧
    ∃ hx : root ∈ A, Nonempty (WedgeAt.PointedContraction (⟨root, hx⟩ : A)) := data.pointed_root

assert_standard_axioms profile

end TopologyByExample.PilotKlein

namespace TopologyByExample.PilotPolyhedra

/-- Torsion-freeness of the fundamental group and trivial first homology vary
independently in compact rationally acyclic prisms with marked points. -/
theorem available (t h : Bool) : ∃ (X : Type) (_ : TopologicalSpace X), PrismData X t h := by
  cases t <;> cases h
  · exact ⟨_, _, projective⟩
  · exact ⟨_, _, PilotFive.data⟩
  · exact ⟨_, _, PilotKlein.data⟩
  · exact ⟨_, _, square⟩

assert_standard_axioms available

end TopologyByExample.PilotPolyhedra
