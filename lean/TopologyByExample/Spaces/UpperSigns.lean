/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UpperContraction
public import TopologyByExample.Theorems.UpperHomotopy
public import TopologyByExample.Theorems.UpperMotion
public import TopologyByExample.Theorems.UpperStabilizers
public import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Group.Equiv.Opposite
import Mathlib.Algebra.Group.TypeTags.Finite
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Spaces.CWManifoldBase

/-!
# Partial signs with the upper topology

The space of labellings before quotienting is weakly contractible. The quotient
is a homogeneous Alexandrov space whose fundamental group has order two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UpperSigns

open UpperLabels

/-- Infinite coinfinite partial signs modulo simultaneous reversal. -/
abbrev Space := UpperLabels.Space (Multiplicative (ZMod 2))

/-- The even positions can all be labelled by the identity. -/
theorem nonempty : Nonempty Space := inferInstance

/-- Upper sets are closed under intersections. -/
theorem alexandrov : AlexandrovDiscrete Space := UpperLabels.alexandrov

/-- Two points with the same extensions agree up to reversal. -/
theorem t0 : T0Space Space := inferInstance

/-- Permuting positions and changing signs acts transitively. -/
theorem homogeneous : HomogeneousSpace Space := UpperLabels.homogeneous

/-- Four extensions suffice to prevent enlarging the labelled set. -/
theorem compactOpen : CompactOpenHomeoGroup Space := UpperLabels.compactOpen

private theorem upstairs :
    PathConnectedSpace (Total (Multiplicative (ZMod 2))) ∧
    SimplyConnectedSpace (Total (Multiplicative (ZMod 2))) ∧
    AsphericalSpace (Total (Multiplicative (ZMod 2))) :=
  homotopy_of_null_inclusions nullhomotopic

/-- Paths descend along the covering map. -/
theorem pathConnected : PathConnectedSpace Space := by
  have := upstairs.1
  exact quotient_covering.surjective.pathConnectedSpace quotient_covering.continuous

/-- Any two orbits can be joined by a path. -/
theorem path_connected : PathPreconnectedSpace Space := ⟨pathConnected.joined⟩

/-- A sphere map upstairs has compact image and is nullhomotopic. -/
theorem aspherical : AsphericalSpace Space := by
  have := upstairs.2.2
  exact CWComplexes.isCoveringMap_aspherical_of_aspherical
    quotient_covering.isCoveringMap quotient_covering.surjective

/-- The lifted endpoint determines the homotopy class of a loop. -/
theorem fundamentalGroup (x : Space) :
    Nonempty (FundamentalGroup Space x ≃* Multiplicative (ZMod 2)) := by
  have := upstairs.2.1
  have hp := quotient_covering (G := Multiplicative (ZMod 2))
  obtain ⟨v, hv⟩ := hp.surjective x
  exact ⟨((MulEquiv.inv' _).trans (hp.fundamentalGroupEquiv (x := x) ⟨v, hv⟩).symm).symm⟩

attribute [local instance] pathConnected

/-- The fundamental group has order two. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.1

/-- The nonidentity sign gives torsion. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.1

end TopologyByExample.UpperSigns
