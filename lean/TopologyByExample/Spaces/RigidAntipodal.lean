/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.RigidCountableBouquet
import TopologyByExample.Theorems.CWCompact1D

/-!
# The rigid extension of antipodal pairs of nonzero sequences

Collapsing the finite chains to their attachment points preserves
the homotopy type. Thus the rigid extension of the space of antipodal
pairs is aspherical and retains torsion in its fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample

namespace RigidRetraction

variable {X : Type*} [TopologicalSpace X] [Nonempty X] [SeparableSpace X]

/-- Collapsing the finite chains preserves and reflects asphericity. -/
theorem aspherical_iff : AsphericalSpace (Space X) ↔ AsphericalSpace X :=
  CWComplexes.asphericalSpace_iff_of_homotopyEquiv (homotopyEquiv X)

/-- The chain attachment preserves and reflects torsion freedom of the fundamental groups. -/
theorem torsionFreeFundamentalGroup_iff :
    TorsionFreeFundamentalGroupSpace (Space X) ↔ TorsionFreeFundamentalGroupSpace X :=
  CWComplexes.torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (homotopyEquiv X)

end RigidRetraction

namespace RigidAntipodal

attribute [local instance] AntipodalSequences.nonempty AntipodalSequences.second_countable
  AntipodalSequences.hausdorff

/-- Attach a chain of each positive finite length along a dense sequence of antipodal pairs. -/
def Space := RigidRetraction.Space AntipodalSequences.Space

instance : TopologicalSpace Space :=
  inferInstanceAs (TopologicalSpace (RigidRetraction.Space AntipodalSequences.Space))

instance : Nonempty Space :=
  inferInstanceAs (Nonempty (RigidRetraction.Space AntipodalSequences.Space))

/-- Every homeomorphism fixes all chains and hence the whole Hausdorff base. -/
theorem rigid : RigidSpace Space := RigidRetraction.rigid (X := AntipodalSequences.Space)

/-- The asphericity of the space of antipodal pairs passes to the extension. -/
theorem aspherical : AsphericalSpace Space :=
  RigidRetraction.aspherical_iff.mpr AntipodalSequences.aspherical

/-- The torsion in the fundamental group survives chain attachment. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  fun h ↦ AntipodalSequences.not_torsionFreeFundamentalGroup
    (RigidRetraction.torsionFreeFundamentalGroup_iff.mp h)

end RigidAntipodal

end TopologyByExample
