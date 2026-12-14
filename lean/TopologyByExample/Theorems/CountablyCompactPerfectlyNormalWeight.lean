/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.CountablyCompactGDelta
public import TopologyByExample.Theorems.SeparationQuotientWeight
import TopologyByExample.Theorems.CompactPerfectlyNormalSeparable
import TopologyByExample.Theorems.Separation

/-!
# Cardinality and weight of countably compact perfectly normal spaces

A countably compact perfectly normal space is first countable and has the countable chain
condition. If it is T₀, hence Hausdorff, the Hajnal–Juhász inequality for first countable
spaces with the countable chain condition bounds its cardinality by the continuum, and the
union of countable neighbourhood bases is then a base of cardinality at most the continuum.

Without a separation axiom the cardinality is unbounded, since points may be duplicated
freely. The weight bound survives: the separation quotient is T₀, countably compact and
perfectly normal, and its bases pull back to bases of the space.

## Main statements

* `mk_le_continuum_of_countablyCompactSpace_of_perfectlyNormalSpace`: the cardinality bound
  for T₀ spaces.
* `weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace`: the weight bound,
  with no separation axiom.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A countably compact perfectly normal T₀ space has cardinality at most the continuum.
Such a space is Hausdorff, and the T₀ hypothesis cannot be dropped: an indiscrete space of
any cardinality is countably compact and perfectly normal. -/
theorem mk_le_continuum_of_countablyCompactSpace_of_perfectlyNormalSpace [T0Space X]
    [CountablyCompactSpace X] [PerfectlyNormalSpace X] : #X ≤ 𝔠 :=
  have : T6Space X := {}
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  HarvestedImplications.cardinal_le_continuum_of_ccc_firstCountable fun _ hS hd ↦
    countable_of_pairwiseDisjoint_isOpen_of_perfectlyNormalSpace hS hd

/-- A countably compact perfectly normal space has a base of cardinality at most the
continuum. No separation axiom is assumed. -/
theorem weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace
    [CountablyCompactSpace X] [PerfectlyNormalSpace X] : WeightAtMostContinuum X := by
  have : FirstCountableTopology (SeparationQuotient X) :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  have : WeightAtMostContinuum (SeparationQuotient X) :=
    firstCountable_cardAtMostContinuum_weightAtMostContinuum
      mk_le_continuum_of_countablyCompactSpace_of_perfectlyNormalSpace
  exact SeparationQuotient.weightAtMostContinuum_of_weightAtMostContinuum

end TopologyByExample
