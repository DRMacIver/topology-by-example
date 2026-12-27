/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Simple
public import TopologyByExample.Spaces.KanThurston.Twist
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# Data for finite aspherical replacement

A finite acyclic aspherical order supplies the auxiliary factor, and
a finite contractible order parametrises the loop in that factor. The
lifted loop has an integer height increasing by one at each traversal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston

/-- The data for the finite aspherical replacement construction. -/
structure Seed where
  /-- A finite aspherical acyclic order. -/
  H : Type
  [ordH : PartialOrder H]
  [finH : Finite H]
  [topH : TopologicalSpace H]
  [upperH : Topology.IsUpperSet H]
  [acyclic : AcyclicSpace H]
  [aspherical : AsphericalSpace H]
  /-- A finite contractible parameter order. -/
  J : Type
  [ordJ : PartialOrder J]
  [finJ : Finite J]
  [topJ : TopologicalSpace J]
  [upperJ : Topology.IsUpperSet J]
  [contractible : ContractibleSpace J]
  /-- The auxiliary states for the transport. -/
  K : Type
  [neK : Nonempty K]
  /-- A loop with a lift raising the integer coordinate by one. -/
  loop : RisingLoop J H K

attribute [instance] Seed.ordH Seed.finH Seed.topH Seed.upperH Seed.acyclic Seed.aspherical
  Seed.ordJ Seed.finJ Seed.topJ Seed.upperJ Seed.contractible Seed.neK

theorem Seed.splits (D : Seed) : Splits D.J := splits_of_simplyConnected _

end TopologyByExample.KanThurston
