/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Polyhedra
public import TopologyByExample.Spaces.Presentation.Results
import TopologyByExample.Spaces.LeafBundle001
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A prism with trivial first homology and torsion in its fundamental group

The five-sheet presentation complex is a compact acyclic CW complex.
Its two attaching relations and the monodromy of the covering detect
a nontrivial element whose tenth power is the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotFive

open CWComplexes Pilot

/-- Thicken the acyclic presentation complex by a closed interval. -/
abbrev Space := I × Presentation.Five.Space

/-- All signs hold except countable dispersion, torsion-freeness and having a cut point. -/
abbrev signs : Signs := PilotPolyhedra.signs false true

/-- The prism retains the integral acyclicity and torsion obstruction of its base. -/
theorem data : PilotPolyhedra.PrismData Space false true := by
  have := Presentation.Five.cw
  have := Presentation.Five.compact
  have := Presentation.Five.acyclic
  have := acyclic_rationallyAcyclic (X := Presentation.Five.Space)
  have := FivePresentation.nontrivial
  exact PilotPolyhedra.prism (by simpa using FivePresentation.not_torsionFree)
    (by simpa using acyclic_trivialFirstHomology (X := Presentation.Five.Space))

/-- The sixteen signs of the prism. -/
theorem profile : signs.Matches Space := data.profile

/-- The signs needed for disjoint sums. -/
theorem summand : Summand Space True False False True := by simpa using data.summand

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

end TopologyByExample.PilotFive
