/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RepeatedSigns
import all TopologyByExample.Spaces.RepeatedSigns
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.AsphericalFiniteGroupHomology
import TopologyByExample.Theorems.AveragedCones
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.CWComplexExclusionsBase
import Mathlib.Topology.LocalAtTarget

/-!
# Local properties and homology of repeated signs

Inducing surjections preserve and reflect the existence of a basis of
contractible open sets. The homotopy equivalence to eventual signs gives
finite fundamental groups, and their torsion forces integral homology
in arbitrarily high degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology

namespace TopologyByExample.RepeatedSigns

/-- A quotient point and a natural number specify a copy. -/
theorem countable : Countable Space := by
  have := countable_base
  apply Injective.countable (f := fun x : Space ↦ (x.point, x.index.val))
  rintro ⟨a, i⟩ ⟨b, j⟩ he
  change (a, i.val) = (b, j.val) at he
  obtain ⟨rfl, hij⟩ := Prod.mk.inj he
  rw [Fin.ext hij]

/-- A countable basis passes to the quotient and then pulls back to the copies. -/
theorem secondCountable : SecondCountableTopology Space := by
  have := EventualSigns.secondCountable
  have : SecondCountableTopology Base :=
    SeparationQuotient.isOpenQuotientMap_mk.secondCountableTopology
  exact TopologicalSpace.secondCountableTopology_induced _ _ Space.point

private theorem local_iff {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hi : IsInducing f) (hs : Surjective f) :
    LocalHomotopy.LocalContractible X ↔ LocalHomotopy.LocalContractible Y := by
  have hc (V : Set Y) :=
    (inducedEquiv (hi.restrictPreimage V) (hs.restrictPreimage V)).contractibleSpace_iff
  constructor
  · intro h y U hu
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨W, hw, ho, hsub, hk⟩ := h x _ (hi.continuous.continuousAt.preimage_mem_nhds hu)
    obtain ⟨V, hv, rfl⟩ := hi.isOpen_iff.mp ho
    have hx := mem_of_mem_nhds hw
    exact ⟨V, hv.mem_nhds hx, hv,
      hs.preimage_subset_preimage_iff.mp hsub, (hc V).mp hk⟩
  · intro h x U hu
    rw [hi.nhds_eq_comap] at hu
    obtain ⟨W, hw, hsub⟩ := Filter.mem_comap.mp hu
    obtain ⟨V, hv, ho, hvw, hk⟩ := h (f x) W hw
    exact ⟨f ⁻¹' V, hi.continuous.continuousAt.preimage_mem_nhds hv, ho.preimage hi.continuous,
      (preimage_mono hvw).trans hsub, (hc V).mpr hk⟩

/-- The two projections to the common quotient transfer local contractibility. -/
theorem localContractible : LocalHomotopy.LocalContractible Space :=
  (local_iff inducing onto).mpr ((local_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).mp EventualSigns.localContractible)

/-- The homotopy equivalence identifies the fundamental groups with finite groups. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space := by
  constructor
  intro x
  have := EventualSigns.finiteFundamentalGroup.out (equiv x)
  exact Finite.of_injective _ (CWComplexes.homotopyEquivFundamentalGroupMulEquiv equiv x).injective

attribute [local instance] aspherical finiteFundamentalGroup nonempty

/-- Every finite group is finitely generated. -/
theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  CWComplexes.finiteFundamentalGroup_finitelyGeneratedFundamentalGroup

/-- Finite generation of integral homology would force the finite fundamental
groups of this aspherical space to be torsion free. -/
theorem not_finitelyGeneratedHomology : ¬FinitelyGeneratedHomologySpace Space :=
  fun _ ↦ not_torsionFreeFundamentalGroup AveragedCones.torsionFree_of_finite_fg

/-- The positive rational homology vanishes and there is at least one component. -/
theorem not_euler : ¬EulerCharacteristicZeroSpace Space := AveragedCones.not_euler

end TopologyByExample.RepeatedSigns
