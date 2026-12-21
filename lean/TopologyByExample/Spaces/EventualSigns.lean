/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EventualMotion
public import TopologyByExample.Theorems.EventualCount
public import TopologyByExample.Theorems.EventualOrder
public import TopologyByExample.Theorems.EventualLocal
public import TopologyByExample.Theorems.LabelQuotient
public import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Group.TypeTags.Finite
import TopologyByExample.Spaces.CWManifoldBase

/-!
# Eventually constant signs on the even positions

The alternating pattern of occupied and blank positions can be changed
at finitely many indices. The two possible eventual signs give a double
cover of a countable homogeneous aspherical space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.EventualSigns

open EventualLabels

/-- Sequences of signs and blanks satisfying the tail condition, modulo reversal. -/
abbrev Space := EventualLabels.Space (Multiplicative (ZMod 2))

/-- One sign on the even positions gives a point. -/
theorem nonempty : Nonempty Space := ⟨project (first _)⟩

/-- Each sequence is specified by a finite prefix and a sign. -/
theorem countable : Countable Space := EventualLabels.countable

/-- There are countably many single-sign tests. -/
theorem secondCountable : SecondCountableTopology Space := EventualLabels.secondCountable

/-- A common tail gives a common specialisation. -/
theorem ultraconnected : UltraconnectedSpace Space := EventualLabels.ultraconnected

/-- Hold the prescribed entries fixed in the shift contraction. -/
theorem localContractible : LocalHomotopy.LocalContractible Space :=
  EventualLabels.localContractible

/-- Coordinate permutations and sign changes preserving the tails act transitively. -/
theorem homogeneous : HomogeneousSpace Space := EventualLabels.homogeneous

/-- The contraction preserves the tail condition. -/
theorem aspherical : AsphericalSpace Space :=
  LabelCover.aspherical_of_cover quotient_covering contractible

/-- The total space is contractible. -/
theorem pathConnected : PathConnectedSpace Space := by
  have := contractible (G := Multiplicative (ZMod 2))
  exact quotient_covering.surjective.pathConnectedSpace quotient_covering.continuous

/-- Paths in the total space project to paths. -/
theorem path_connected : PathPreconnectedSpace Space := ⟨pathConnected.joined⟩

/-- Lifting loops identifies the fundamental group with the group of signs. -/
theorem fundamentalGroup (x : Space) :
    Nonempty (FundamentalGroup Space x ≃* Multiplicative (ZMod 2)) := by
  obtain ⟨e⟩ := LabelCover.group_of_cover quotient_covering contractible x
  exact ⟨e.symm⟩

attribute [local instance] pathConnected

/-- All fundamental groups have order two. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.1

/-- The sign change gives torsion at every basepoint. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.1

end TopologyByExample.EventualSigns
