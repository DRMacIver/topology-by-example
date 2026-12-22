/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallLabels
public import TopologyByExample.Spaces.PartialAlternating

/-!
# A countable homogeneous coherent model for the alternating group

The subspace of upper labellings retains finite generators for the
intersections of principal open sets because the label group is finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.SmallAlternating

open UpperLabels

/-- The five-letter alternating group gives a coherent countable model. -/
theorem existence : ∃ S : Set (UpperLabels.Space (alternatingGroup (Fin 5))), SmallModel S :=
  small_model _

/-- A fixed subspace of the upper labellings. -/
abbrev Space := ↥existence.choose

theorem nonempty : Nonempty Space := existence.choose_spec.connected.nonempty

theorem countable : Countable Space := existence.choose_spec.countable

theorem alexandrov : AlexandrovDiscrete Space := inferInstance

theorem t0 : T0Space Space := inferInstance

theorem homogeneous : HomogeneousSpace Space := existence.choose_spec.homogeneous

theorem compactOpen : CompactOpenHomeoGroup Space := existence.choose_spec.compactOpen

theorem coherent : CoherentSpace Space := existence.choose_spec.coherent inferInstance

theorem path_connected : PathPreconnectedSpace Space := ⟨existence.choose_spec.connected.joined⟩

theorem aspherical : AsphericalSpace Space := existence.choose_spec.aspherical

/-- The fundamental group at each point is the group of even permutations. -/
theorem fundamentalGroup (x : Space) :
    Nonempty (FundamentalGroup Space x ≃* alternatingGroup (Fin 5)) :=
  (existence.choose_spec.group x).map MulEquiv.symm

theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space :=
  ⟨fun x ↦ Finite.of_equiv _ (fundamentalGroup x).some.symm.toEquiv⟩

theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  have := existence.choose_spec.connected
  exact PartialAlternating.torsion_of_equiv fundamentalGroup

theorem trivialFirst : TrivialFirstHomologySpace Space := by
  have := existence.choose_spec.connected
  exact PartialAlternating.trivialFirst_of_equiv fundamentalGroup

end TopologyByExample.SmallAlternating
