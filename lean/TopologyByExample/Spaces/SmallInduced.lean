/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallLabels
public import TopologyByExample.Spaces.InducedLabels

/-!
# A countable homogeneous Alexandrov space for the induced group

The subspace of upper labellings is aspherical and acyclic, with a
nontrivial involution in its finitely generated fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.SmallInduced

open InducedLabels UpperLabels

/-- A countable homogeneous model with open point stabilizers exists. -/
theorem existence : ∃ S : Set (UpperLabels.Space G), SmallModel S := by
  obtain ⟨g, hg, -⟩ := InducedLabels.torsion
  have : Nontrivial G := ⟨g, 1, hg⟩
  have := InducedLabels.countable
  exact small_model G

/-- Fix such a subspace of upper labellings. -/
abbrev Space := ↥existence.choose

theorem nonempty : Nonempty Space := existence.choose_spec.connected.nonempty

theorem countable : Countable Space := existence.choose_spec.countable

theorem alexandrov : AlexandrovDiscrete Space := inferInstance

theorem t0 : T0Space Space := inferInstance

theorem homogeneous : HomogeneousSpace Space := existence.choose_spec.homogeneous

theorem compactOpen : CompactOpenHomeoGroup Space := existence.choose_spec.compactOpen

theorem path_connected : PathPreconnectedSpace Space := ⟨existence.choose_spec.connected.joined⟩

theorem aspherical : AsphericalSpace Space := existence.choose_spec.aspherical

/-- The induced group is identified with the fundamental group at every point. -/
theorem fundamentalGroup (x : Space) : Nonempty (G ≃* FundamentalGroup Space x) :=
  existence.choose_spec.group x

theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  InducedLabels.fg_fundamentalGroup fundamentalGroup

theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  have := nonempty
  exact InducedLabels.not_torsionFree fundamentalGroup

/-- The two factors in the split extension provide fillings in every positive degree. -/
theorem acyclic : AcyclicSpace Space := by
  have := existence.choose_spec.connected
  have := aspherical
  exact InducedLabels.acyclic fundamentalGroup

end TopologyByExample.SmallInduced
