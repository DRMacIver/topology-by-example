/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.RigidRetraction
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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

/-- Collapsing the chains leaves the path components unchanged. -/
theorem path_connected : PathPreconnectedSpace Space := by
  have h := pathConnectedSpace_of_homotopyEquiv (RigidRetraction.homotopyEquiv CountableBouquet)
  exact ⟨h.joined⟩

/-- The bouquet has trivial homotopy groups in degrees above one. -/
theorem aspherical : AsphericalSpace Space := by
  have := CountableBouquet.asphericalSpace
  exact CWComplexes.asphericalSpace_of_homotopyEquiv
    (RigidRetraction.homotopyEquiv CountableBouquet)

/-- Generators at every point of the extension would generate at every point of the bouquet. -/
theorem not_fg : ¬FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  apply CountableBouquet.not_finitelyGeneratedFundamentalGroupSpace
  constructor
  intro x
  let e := (RigidRetraction.homotopyEquiv CountableBouquet).symm
  have := h.out (e x)
  let f := (CWComplexes.homotopyEquivFundamentalGroupMulEquiv e x).symm
  exact Group.fg_of_surjective (f := f.toMonoidHom) f.surjective

/-- All fundamental groups are free and hence torsion free. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Space :=
  (CWComplexes.torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv
    (RigidRetraction.homotopyEquiv CountableBouquet)).mpr
      CountableBouquet.torsionFreeFundamentalGroupSpace

/-- The fundamental group of the bouquet is nonabelian. -/
theorem not_abelian : ¬AbelianFundamentalGroupSpace Space :=
  fun h ↦ CountableBouquet.not_abelianFundamentalGroupSpace
    ((CWComplexes.abelianFundamentalGroupSpace_iff_of_homotopyEquiv
      (RigidRetraction.homotopyEquiv CountableBouquet)).mp h)

/-- The first homology group is nontrivial. -/
theorem not_trivialFirst : ¬TrivialFirstHomologySpace Space :=
  fun h ↦ CountableBouquet.not_trivialFirstHomologySpace
    ((CWComplexes.trivialFirstHomologySpace_iff_of_homotopyEquiv
      (RigidRetraction.homotopyEquiv CountableBouquet)).mp h)

/-- The integral homology is free abelian in every degree. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace Space :=
  (CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv
    (RigidRetraction.homotopyEquiv CountableBouquet)).mpr CountableBouquet.torsionFreeHomologySpace

/-- The infinite rank in degree one excludes Euler characteristic zero. -/
theorem not_eulerZero : ¬EulerCharacteristicZeroSpace Space :=
  fun h ↦ CountableBouquet.not_eulerCharacteristicZeroSpace
    ((CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
      (RigidRetraction.homotopyEquiv CountableBouquet)).mp h)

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
