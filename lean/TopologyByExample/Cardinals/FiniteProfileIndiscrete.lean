/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileTables
public import TopologyByExample.Theorems.SampleTrivialResolutions

/-!
# Examples with indistinguishable points

In each example the transversal counts distinct least neighbourhoods.
A closed extension of a nontrivial indiscrete space has no closed point,
whereas its open extension has exactly one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

namespace Examples

local notation "PairSpace" => WithTopology Bool ⊤
local notation "TripleSpace" => WithTopology (Fin 3) ⊤

theorem indiscretePair : Profile PairSpace 2 1 1 1 1 0 :=
  (Table.indiscrete Bool).profile_all ![false] ![false] ![false] (fun _ ↦ 0)
    ![false] Fin.elim0 (by decide +kernel) (by decide +kernel)

theorem twoPointIndiscrete :
    Profile SampleTrivialResolutions.TwoPointIndiscrete 2 1 1 1 1 0 := indiscretePair

theorem indiscreteThree : Profile TripleSpace 3 1 1 1 1 0 :=
  (Table.indiscrete (Fin 3)).profile_all ![0] ![0] ![0] (fun _ ↦ 0)
    ![0] Fin.elim0 (by decide +kernel) (by decide +kernel)

theorem indiscretePairOpenExtension : Profile (OpenExtension PairSpace) 3 2 1 1 1 1 :=
  (Table.indiscrete Bool).openExtension.profile_all ![some false] ![none] ![none] (fun _ ↦ 0)
    ![some false, none] ![none] (by decide +kernel) (by decide +kernel)

theorem indiscretePairClosedExtension : Profile (ClosedExtension PairSpace) 3 2 1 1 1 0 :=
  (Table.indiscrete Bool).closedExtension.profile_all ![none] ![some false] ![none] (fun _ ↦ 0)
    ![some false, none] Fin.elim0 (by decide +kernel) (by decide +kernel)

theorem indiscreteThreeOpenExtension : Profile (OpenExtension TripleSpace) 4 2 1 1 1 1 :=
  (Table.indiscrete (Fin 3)).openExtension.profile_all ![some 0] ![none] ![none] (fun _ ↦ 0)
    ![some 0, none] ![none] (by decide +kernel) (by decide +kernel)

theorem indiscreteThreeClosedExtension : Profile (ClosedExtension TripleSpace) 4 2 1 1 1 0 :=
  (Table.indiscrete (Fin 3)).closedExtension.profile_all ![none] ![some 0] ![none] (fun _ ↦ 0)
    ![some 0, none] Fin.elim0 (by decide +kernel) (by decide +kernel)

theorem pointPlusIndiscretePair : Profile (Unit ⊕ PairSpace) 3 2 2 2 2 1 :=
  ((Table.discrete Unit).sum (Table.indiscrete Bool)).profile_all
    ![.inl (), .inr true] ![.inl (), .inr true] ![.inl (), .inr true]
    (Sum.elim (fun _ ↦ 0) (fun _ ↦ 1)) ![.inl (), .inr true] ![.inl ()]
    (by decide +kernel) (by decide +kernel)

theorem twoIndiscretePairs : Profile (PairSpace ⊕ PairSpace) 4 2 2 2 2 0 :=
  ((Table.indiscrete Bool).sum (Table.indiscrete Bool)).profile_all
    ![.inl true, .inr true] ![.inl true, .inr true] ![.inl true, .inr true]
    (Sum.elim (fun _ ↦ 0) (fun _ ↦ 1)) ![.inl true, .inr true] Fin.elim0
    (by decide +kernel) (by decide +kernel)

end Examples

end TopologyByExample.Cardinals.Unfloored
