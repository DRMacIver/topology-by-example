/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileTables

/-!
# Discrete spaces, Sierpiński spaces and finite one-point constructions

For each example the six parameters are size, weight, density,
Lindelöf degree, spread and extent, in that order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

namespace Examples

theorem emptySpace : Profile Empty 0 0 0 0 0 0 :=
  profile_discrete (by simp)

theorem onePointSpace : Profile Unit 1 1 1 1 1 1 :=
  profile_discrete (by simp)

theorem finiteDiscrete : Profile Bool 2 2 2 2 2 2 :=
  profile_discrete (by simp)

theorem discreteThree : Profile (Fin 3) 3 3 3 3 3 3 :=
  profile_discrete (by simp)

theorem threePointDiscrete : Profile ThreePointDiscrete 3 3 3 3 3 3 :=
  discreteThree

theorem sierpinskiSpace : Profile Prop 2 2 1 1 1 1 :=
  Table.sierpinski.profile_t0 ![true] ![false] ![true] (fun _ ↦ 0) (by decide +kernel)

theorem onePointOpenExtension : Profile (OpenExtension Unit) 2 2 1 1 1 1 :=
  (Table.discrete Unit).openExtension.profile_t0 ![some ()] ![none] ![none]
    (fun _ ↦ 0) (by decide +kernel)

theorem particularPointFinite : Profile (ClosedExtension Bool) 3 3 1 2 2 2 :=
  (Table.discrete Bool).closedExtension.profile_t0 ![none] ![some false, some true]
    ![some false, some true] (fun i ↦ if i = some true then 1 else 0) (by decide +kernel)

theorem excludedPointCountable : Profile (OpenExtension Bool) 3 3 2 1 2 1 :=
  (Table.discrete Bool).openExtension.profile_t0 ![some false, some true] ![none]
    ![some false, some true] (fun i ↦ if i = some true then 1 else 0) (by decide +kernel)

theorem opcSierpinskiSpace : Profile (OnePoint Prop) 3 3 2 2 2 2 :=
  Table.sierpinski.compactification.profile_t0 ![none, some true] ![none, some false]
    ![none, some true] (fun i ↦ if i = none then 1 else 0) (by decide +kernel)

theorem pointPlusSierpinski : Profile (Unit ⊕ Prop) 3 3 2 2 2 2 :=
  ((Table.discrete Unit).sum Table.sierpinski).profile_t0
    ![.inl (), .inr true] ![.inl (), .inr false] ![.inl (), .inr true]
    (Sum.elim (fun _ ↦ 0) (fun _ ↦ 1)) (by decide +kernel)

private def chainThree : Table (Fin 3) (Topology.WithUpper (Fin 3)) where
  point := Topology.WithUpper.toUpper
  rel i j := decide (j ≤ i)
  spec i j := by
    rw [Topology.IsUpper.specializes_iff, decide_eq_true_eq]
    rfl

theorem rightOrderReverseWellOrdered :
    Profile (Topology.WithUpper (Fin 3)) 3 3 1 1 1 1 :=
  chainThree.profile_t0 ![2] ![0] ![1] (fun _ ↦ 0) (by decide +kernel)

end Examples

end TopologyByExample.Cardinals.Unfloored
