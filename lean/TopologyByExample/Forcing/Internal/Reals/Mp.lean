/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Language.Menger

/-!
# Menger productivity for the ordinary open-cover property

The subspace and product topologies and all sequences of open covers belong
to the specified model. Under countable choice for sets of reals the smaller
cylinder tests give the same answer, with the same factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

/-- Productivity for subspaces of Cantor space using literal open covers. -/
def Mp (M : Set ZFSet.{u}) [TransitiveZF M] : Prop :=
  ∀ X ∈ powersetIn M (cantorRealsIn M), ∀ Y ∈ powersetIn M (cantorRealsIn M),
    MengerOpen M X (cantorOpens M X) → MengerOpen M Y (cantorOpens M Y) →
    MengerOpen M (ZFSet.prod X Y) (productOpens M X (cantorOpens M X) Y (cantorOpens M Y))

open Language in
theorem Mp.language {M : Set ZFSet.{u}} [TransitiveZF M] :
    MembershipModel.Topology.Mp (view M) ↔ Mp M := by
  refine exists_naturals.trans ?_
  simp only [two, functionSpace, exists_eq_left]
  refine all_sub fun X _ ↦ all_sub fun Y _ ↦ ?_
  simp only [cantorOpens_iff, exists_eq_left]
  exact imp_congr mengerOpen (imp_congr mengerOpen mengerProduct)

interpret_membership Mp from MembershipModel.Topology.Mp using Mp.language

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X Y : ZFSet.{u}}

open Cylinders

theorem Menger.of_open (hx : X ∈ powersetIn M (cantorRealsIn M))
    (h : MengerOpen M X (cantorOpens M X)) : Menger M X := by
  rw [← Cylinders.opens hx] at h
  exact (sub hx).mengerTest_of_open (levels M) h

theorem Menger.iff_open (cc : RealChoiceIn M) (hx : X ∈ powersetIn M (cantorRealsIn M)) :
    Menger M X ↔ MengerOpen M X (cantorOpens M X) := by
  rw [← Cylinders.opens hx]
  exact ((sub hx).mengerOpen_iff (levels M) cc).symm

/-- The paired index and point presentations of a product test coincide. -/
theorem MengerProduct.iff_test (hx : X ∈ powersetIn M (cantorRealsIn M))
    (hy : Y ∈ powersetIn M (cantorRealsIn M)) :
    MengerProduct M X Y ↔ ((sub hx).prod (sub hy)).MengerTest
      ((levels M).prod (levels M) rndBinSeqs_mem rndBinSeqs_mem) := by
  unfold MengerProduct CoversProduct SelectsProduct IndexedBasis.MengerTest
  simp only [IndexedBasis.prod, Levels.prod, forall_mem_prod, exists_mem_prod, pairLeft_pair,
    pairRight_pair]
  rfl

theorem MengerProduct.of_open (hx : X ∈ powersetIn M (cantorRealsIn M))
    (hy : Y ∈ powersetIn M (cantorRealsIn M))
    (h : MengerOpen M (ZFSet.prod X Y)
      (productOpens M X (cantorOpens M X) Y (cantorOpens M Y))) : MengerProduct M X Y := by
  rw [← rectangle_opens hx hy] at h
  exact (iff_test hx hy).mpr (((sub hx).prod (sub hy)).mengerTest_of_open _ h)

theorem MengerProduct.iff_open (cc : RealChoiceIn M)
    (hx : X ∈ powersetIn M (cantorRealsIn M)) (hy : Y ∈ powersetIn M (cantorRealsIn M)) :
    MengerProduct M X Y ↔ MengerOpen M (ZFSet.prod X Y)
      (productOpens M X (cantorOpens M X) Y (cantorOpens M Y)) := by
  rw [iff_test hx hy, ← rectangle_opens hx hy]
  exact (((sub hx).prod (sub hy)).mengerOpen_iff _ cc).symm

theorem Mp.iff_cylinders_of_choice (cc : RealChoiceIn M) :
    Mp M ↔ MpCylinders M := by
  unfold Mp MpCylinders
  exact forall_congr' fun X ↦ forall_congr' fun hx ↦ forall_congr' fun Y ↦
    forall_congr' fun hy ↦ imp_congr (Menger.iff_open cc hx).symm
      (imp_congr (Menger.iff_open cc hy).symm (MengerProduct.iff_open cc hx hy).symm)

/-- Use the instance supplied by a model of DC or full Choice. -/
theorem Mp.iff_cylinders {M : Set ZFSet.{u}} [h : ModelOf RealChoiceIn M] :
    Mp M ↔ MpCylinders M :=
  iff_cylinders_of_choice h.holds

end TopologyByExample.Forcing.Internal
