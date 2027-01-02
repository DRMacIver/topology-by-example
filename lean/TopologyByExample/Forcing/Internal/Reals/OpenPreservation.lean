/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MpPreservation
public import TopologyByExample.Forcing.Internal.Small
import TopologyByExample.Forcing.Preservation.Families

/-!
# Agreement on open-cover Menger selection

Use the relation on integers and opens directly. Agreement on sets of
reals suffices for a topology whose opens admit real codes. This proof
works in ZF even when there is no choice principle to pass from basic
covers to arbitrary open covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N] {X Y τ : ZFSet.{u}}

/-- A sequence of families of opens is determined by its incidence relation. -/
theorem SameRealSets.covers (h : SameRealSets M N) (ht : τ ∈ M) (hs : Small M τ) :
    funsIn N ZFSet.omega (powersetIn N τ) = funsIn M ZFSet.omega (powersetIn M τ) := by
  have hw := omega_mem (M := M)
  have ho : Small M ZFSet.omega := hasInjectionIn_self_powersetIn hw
  exact funsIn_powerset_eq_of_relations h.subset hw ht
    (h.powerset_eq (prod_mem hw ht) (ho.prod hs hw ht)) (h.powerset_eq ht hs)

/-- Absolute for every fixed topology with real codes for opens. -/
theorem MengerOpen.sameRealSets_iff (h : SameRealSets M N) (ht : τ ∈ M) (hs : Small M τ) :
    MengerOpen N X τ ↔ MengerOpen M X τ := by
  unfold MengerOpen
  rw [h.covers ht hs]
  refine forall_congr' fun C ↦ forall_congr' fun hc ↦ ?_
  have hf := ((mem_funsIn omega_mem (powersetIn_mem ht)).mp hc).2
  have he (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) :
      finSubsetsIn N (apply C n) = finSubsetsIn M (apply C n) :=
    finSubsetsIn_eq_of_subset h.subset (trans (powersetIn_mem ht) (apply_mem_codomain hf hn))
  exact imp_congr_right fun _ ↦ exists_congr fun D ↦ and_congr_right fun _ ↦
    and_congr_left fun _ ↦ forall_congr' fun n ↦ forall_congr' fun hn ↦ by rw [he n hn]

namespace Cylinders

theorem small (hx : X ∈ powersetIn M (cantorRealsIn M)) : Small M X :=
  Small.of_subset hasInjectionIn_cantorRealsIn_powerset_omega
    (trans (powersetIn_mem cantorRealsIn_mem) hx) cantorRealsIn_mem
    ((mem_powersetIn cantorRealsIn_mem).mp hx).2

theorem opens_eq (h : SameRealSets M N) (hx : X ∈ powersetIn M (cantorRealsIn M)) :
    cantorOpens N X = cantorOpens M X := by
  rw [cantorOpens, cantorOpens, h.powerset_eq
    (trans (powersetIn_mem cantorRealsIn_mem) hx) (small hx)]

theorem menger_iff (h : SameRealSets M N) (hx : X ∈ powersetIn M (cantorRealsIn M)) :
    MengerOpen N X (cantorOpens N X) ↔ MengerOpen M X (cantorOpens M X) := by
  rw [opens_eq h hx, ← opens hx]
  exact MengerOpen.sameRealSets_iff h (sub hx).space.opens_mem
    ((sub hx).small_opens (levels M).count)

theorem product_iff (h : SameRealSets M N)
    (hx : X ∈ powersetIn M (cantorRealsIn M)) (hy : Y ∈ powersetIn M (cantorRealsIn M)) :
    MengerOpen N (ZFSet.prod X Y) (productOpens N X (cantorOpens N X) Y (cantorOpens N Y)) ↔
    MengerOpen M (ZFSet.prod X Y) (productOpens M X (cantorOpens M X) Y (cantorOpens M Y)) := by
  have hm := powersetIn_mem (cantorRealsIn_mem (M := M))
  have hxm := trans hm hx
  have hym := trans hm hy
  have he : productOpens N X (cantorOpens N X) Y (cantorOpens N Y) =
      productOpens M X (cantorOpens M X) Y (cantorOpens M Y) := by
    rw [productOpens, productOpens, opens_eq h hx, opens_eq h hy,
      h.powerset_eq (prod_mem hxm hym) ((small hx).prod (small hy) hxm hym)]
  rw [he, ← rectangle_opens hx hy]
  exact MengerOpen.sameRealSets_iff h ((sub hx).prod (sub hy)).space.opens_mem
    (((sub hx).prod (sub hy)).small_opens
      ((levels M).prod (levels M) rndBinSeqs_mem rndBinSeqs_mem).count)

end Cylinders

/-- Absolute for the full open-cover formulation, without countable choice. -/
theorem Mp.sameRealSets_iff (h : SameRealSets M N) : Mp N ↔ Mp M := by
  unfold Mp
  rw [h.cantor]
  exact forall_congr' fun X ↦ forall_congr' fun hx ↦ forall_congr' fun Y ↦
    forall_congr' fun hy ↦ imp_congr (Cylinders.menger_iff h hx)
      (imp_congr (Cylinders.menger_iff h hy) (Cylinders.product_iff h hx hy))

end TopologyByExample.Forcing.Internal
