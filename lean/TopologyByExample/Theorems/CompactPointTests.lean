/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointConsequences
public import TopologyByExample.Theorems.CompactClosuresQuotient
public import TopologyByExample.Theorems.FiniteDimensionTorsion
import all TopologyByExample.Theorems.NetworkMultiplicity
import Mathlib.Tactic.TypeStar

/-!
# Compact point closures, indistinguishable points and singular simplices

Two tests give compact closures of singular simplices. Collectionwise
Hausdorffness can be applied to the closed points. Pseudonormality
can instead use countability of the classes of indistinguishable points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CompactPointClosures

open CWComplexes.CyclicChains

variable {X : Type*} [TopologicalSpace X]

/-- The Kolmogorov quotient of a T₀ space has singleton fibres. -/
theorem fibres_t0 [T0Space X] (x : X) : {y : X | Inseparable y x}.Countable :=
  (countable_singleton x).mono fun _ h ↦ (show Inseparable _ x from h).eq

/-- Permuting a class gives homeomorphisms, so an abelian group bounds its size by two. -/
theorem fibres_abelian [AbelianHomeomorphismGroup X] (x : X) :
    {y : X | Inseparable y x}.Countable :=
  NetworkMultiplicity.abelian x

/-- With countably many homeomorphisms each class lies in a countable orbit. -/
theorem fibres_countable [CountableHomeomorphismGroup X] (x : X) :
    {y : X | Inseparable y x}.Countable :=
  NetworkMultiplicity.countable x

/-- An infinite class would allow a permutation of infinite order. -/
theorem fibres_torsion [TorsionHomeomorphismGroup X] (x : X) :
    {y : X | Inseparable y x}.Countable :=
  NetworkMultiplicity.torsion x

/-- In a collectionwise Hausdorff space, closed specialisations of points
of a simplex suffice to make its closure compact. -/
theorem simplex_cwh [T0Space X] [CollectionwiseHausdorffSpace X]
    (hc : CompactPointClosures X) : CompactSimplexClosures X :=
  compact_simplex_closure OrbitIntervals.separates_of_collectionwiseHausdorff hc.points

/-- In a pseudonormal space use the closed-point retraction on the Kolmogorov quotient. -/
theorem simplex_pseudo [PseudonormalSpace X] (hc : CompactPointClosures X)
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : CompactSimplexClosures X :=
  fun _ s ↦ SmallClassRetraction.compactClosure hc hf (isCompact_range s.continuous)

end TopologyByExample.CompactPointClosures
