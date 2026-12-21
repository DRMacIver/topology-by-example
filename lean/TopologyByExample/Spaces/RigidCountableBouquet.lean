/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.RigidRetraction
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Spaces.RigidLocal

/-!
# A rigid extension of the countable bouquet of circles

The added finite chains collapse to their attachment points by a homotopy.
The extension retains the homology of the bouquet, and the bouquet remains
a closed subspace witnessing failure of α₄.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace

namespace TopologyByExample

/-- Collapsing the chains gives a homotopy equivalence with the original space. -/
def RigidRetraction.homotopyEquiv (X : Type*) [TopologicalSpace X] [Nonempty X]
    [SeparableSpace X] : ContinuousMap.HomotopyEquiv (Space X) X where
  toFun := ⟨retract, continuous_retract⟩
  invFun := ⟨includeBase, continuous_includeBase⟩
  left_inv := by
    symm
    apply SpecializationContractions.homotopic_of_specializes
    rintro (x | ⟨n, i⟩)
    · exact specializes_rfl
    · exact specializes_iff_forall_open.mpr fun _ hu hx ↦ hu.2.2 n hx i
  right_inv := ContinuousMap.Homotopic.refl _

namespace RigidCountableBouquet

/-- Attach a chain of each positive finite length along a dense sequence in the bouquet. -/
abbrev Space := RigidRetraction.Space CountableBouquet

/-- Every homeomorphism fixes all the chains and their attachment points. -/
theorem rigid : RigidSpace Space := RigidRetraction.rigid

/-- The closed copy of the bouquet obstructs α₄. -/
theorem not_alphaFour : ¬Alpha.Space .four Space :=
  fun _ ↦ Alpha.bouquet
    (Alpha.of_embedding RigidRetraction.isClosedEmbedding_includeBase.isEmbedding)

/-- The bouquet's homology is preserved by the collapse of the chains. -/
theorem not_finitelyGeneratedHomologySpace : ¬FinitelyGeneratedHomologySpace Space :=
  fun h ↦ CountableBouquet.not_finitelyGeneratedHomologySpace
    ((CWComplexes.finitelyGeneratedHomologySpace_iff_of_homotopyEquiv
      (RigidRetraction.homotopyEquiv CountableBouquet)).mp h)

/-- The connected neighbourhoods of the bouquet lift through the retraction. -/
theorem locallyConnectedSpace : LocallyConnectedSpace Space := by
  have := CountableBouquet.locallyConnectedSpace
  exact RigidRetraction.locallyConnectedSpace

end RigidCountableBouquet

end TopologyByExample
