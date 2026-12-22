/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StratifiedPower
import TopologyByExample.Theorems.SeparationVariants
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# The stratified Cantor set and the stratified Hilbert cube

These are the refinements of the Cantor set and of the Hilbert cube by the dense stratification
of `TopologyByExample.Theorems.StratifiedPower`. They are second countable, semiregular and
pseudocompact, and not countably metacompact. The first is totally separated and the second is
injectively path connected and locally so.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample

namespace StratifiedCantor

/-- The stratification of the Cantor set. -/
noncomputable def data : DenseStrata (ℕ → Bool) StratifiedPower.Stratum :=
  StratifiedPower.data Function.injective_id

/-- The stratified Cantor set. -/
abbrev Space := data.Space

instance : Nonempty Space := ⟨data.forget.symm fun _ ↦ false⟩

instance : SemiregularSpace Space :=
  have : SemiregularSpace (ℕ → Bool) := semiregularSpace_of_regularSpace
  StratifiedPower.semiregularSpace _

theorem not_regularSpace : ¬RegularSpace Space := StratifiedPower.not_regularSpace _

theorem isMeagre_univ : IsMeagre (univ : Set Space) := StratifiedPower.isMeagre_univ _

theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Space :=
  StratifiedPower.not_countablyMetacompactSpace _

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space := data.not_sigmaCompactSpace

theorem pseudocompactSpace : PseudocompactSpace Space :=
  data.pseudocompactSpace_iff.2 ⟨fun f ↦
    ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩⟩

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr data.forget]
  simp

end StratifiedCantor

namespace StratifiedCube

local instance : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace

local instance : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace

/-- The endpoints of the unit interval. -/
def endpoint (i : Bool) : I := bif i then 1 else 0

theorem endpoint_injective : Function.Injective endpoint := by
  rintro (_ | _) (_ | _) h
  exacts [rfl, (zero_ne_one h).elim, (one_ne_zero h).elim, rfl]

/-- The stratification of the Hilbert cube. -/
noncomputable def data : DenseStrata (ℕ → I) StratifiedPower.Stratum :=
  StratifiedPower.data endpoint_injective

/-- The stratified Hilbert cube. -/
abbrev Space := data.Space

instance : Nonempty Space := ⟨data.forget.symm fun _ ↦ 0⟩

instance : SemiregularSpace Space :=
  have : SemiregularSpace (ℕ → I) := semiregularSpace_of_regularSpace
  StratifiedPower.semiregularSpace _

instance : InjectivelyPathConnectedSpace Space :=
  DenseStrata.injectivelyPathConnectedSpace (StratifiedPower.powerTail_subset endpoint_injective)

instance : LocallyInjectivelyPathConnectedSpace Space :=
  DenseStrata.locallyInjectivelyPathConnectedSpace
    (StratifiedPower.powerTail_subset endpoint_injective)

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space :=
  DenseStrata.not_hasCountableDispersionSet (StratifiedPower.powerTail_subset endpoint_injective)

theorem not_regularSpace : ¬RegularSpace Space := StratifiedPower.not_regularSpace _

theorem isMeagre_univ : IsMeagre (univ : Set Space) := StratifiedPower.isMeagre_univ _

theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Space :=
  StratifiedPower.not_countablyMetacompactSpace _

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space := data.not_sigmaCompactSpace

theorem pseudocompactSpace : PseudocompactSpace Space :=
  data.pseudocompactSpace_iff.2 ⟨fun f ↦
    ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩⟩

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr data.forget]
  simp [Cardinal.mk_unitInterval]

end StratifiedCube

end TopologyByExample
