/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Order.ConditionallyCompleteLattice.WithTop
import Mathlib.Order.Int.ConditionallyCompleteOrder
import Mathlib.Order.Hom.WithTopBot
import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
import TopologyByExample.Theorems.LeafBundle011
import TopologyByExample.Theorems.NormalDimension
import all TopologyByExample.Theorems.OrderMoreUpper

/-!
# The integers with an upper endpoint in the Scott topology

Translations give two orbit representatives. The extra point is generic for
the whole space. Every nonempty open contains it, so the cover by the integer
tails has no point-finite open refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Topology.WithUpper

namespace TopologyByExample

/-- The right order topology on the integers with a greatest element adjoined. -/
abbrev IntegerScott := WithUpper (WithTop ℤ)

namespace IntegerScott

/-- The right order topology on this chain is the Scott topology. -/
theorem scott : ScottTopologySpace IntegerScott := RightOrderTopologies.scottTopologySpace

/-- Every nonempty subset has a supremum, which is a generic point if the set is closed. -/
theorem sober : SoberSpace IntegerScott :=
  RightOrderSourceRepresentatives.upper_sober fun S hs ↦
    ⟨sSup S, isLUB_csSup hs (OrderTop.bddAbove S)⟩

/-- Every irreducible closed subset has a generic point. -/
theorem quasiSober : QuasiSober IntegerScott := sober.toQuasiSober

/-- Two points specialise to their minimum. -/
theorem ultraconnected : UltraconnectedSpace IntegerScott :=
  ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦
    ⟨min x y, IsUpper.specializes_iff.mpr (min_le_left _ _),
      IsUpper.specializes_iff.mpr (min_le_right _ _)⟩

/-- The integer tails cover the space but no finite subfamily does. -/
theorem not_countablyCompact : ¬CountablyCompactSpace IntegerScott :=
  RightOrderTopologies.not_countablyCompactSpace
    RightOrderTopologies.countableCoinitial_of_countable

/-- Every nonempty open set contains the greatest element, ruling out a point-finite
open refinement of the cover by tails. -/
theorem not_countablyMetacompact : ¬CountablyMetacompactSpace IntegerScott := by
  intro h
  have := ultraconnected
  exact not_countablyCompact
    countablyCompactSpace_of_ultraconnectedSpace_of_countablyMetacompactSpace

/-- Ultraconnectedness bounds the covering dimension. -/
theorem finiteDimensional : FiniteDimensionalSpace IntegerScott := by
  have := ultraconnected
  exact ⟨1, PolishSpaces.dimAtMostOne_of_ultraconnected.out⟩

private theorem continuous_iso (e : IntegerScott ≃o IntegerScott) : Continuous e := by
  apply IsUpper.continuous_iff_Iic.mpr
  intro x
  have he : e ⁻¹' Iic x = Iic (e.symm x) := Set.ext fun _ ↦ e.le_symm_apply.symm
  rw [he]
  exact isClosed_Iic

private def translate (z : ℤ) : IntegerScott ≃ₜ IntegerScott :=
  let e : IntegerScott ≃o IntegerScott := (OrderIso.addRight z).withTopCongr
  { toEquiv := e.toEquiv
    continuous_toFun := continuous_iso e
    continuous_invFun := continuous_iso e.symm }

/-- Translations fixing the endpoint carry zero to every integer. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace IntegerScott := by
  let p : IntegerScott := toUpper (⊤ : WithTop ℤ)
  let o : IntegerScott := toUpper ((0 : ℤ) : WithTop ℤ)
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨{p, o}, (finite_singleton _).insert _, fun x ↦ ?_⟩
  induction x using WithUpper.rec with
  | toUpper x =>
    induction x with
    | top => exact ⟨p, .inl rfl, Homeomorph.refl _, rfl⟩
    | coe z =>
      refine ⟨o, .inr rfl, translate z, ?_⟩
      change toUpper (↑(0 + z) : WithTop ℤ) = _
      rw [zero_add]

end IntegerScott
end TopologyByExample
