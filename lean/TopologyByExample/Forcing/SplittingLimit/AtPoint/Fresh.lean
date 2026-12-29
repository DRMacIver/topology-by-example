/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Pinned
public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Register

/-!
# Attaining the point tests with fresh rows

For each row neighbourhood choose a plate from the perfect set of attainable
words. The recurrence property supplies a plate whose hits can be obtained in
arbitrarily small row neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtPoint.RowModel

open TransitiveModel PointProduct PointProduct.Single SplittingLimit.Frame
open FarRelationRows (fst)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {A : Diagram Q} {H J R K θ B p y t I : ZFSet.{u}}
  (h : RowModel A H J R θ K B p y t)
include h

theorem local_fresh (hi : Instructions V I H J) (hf : FreshRows A H J R K B p t) :
    PointPlate A H J R B p y := by
  let P (m j : ZFSet.{u}) := ∀ U ∈ basic V (aleph1In V), Meets V H j U →
    ∃ q ∈ Q.P, Close A t m p q ∧ ∃ i ∈ aleph1In V,
      Valid Q H J R q i ∧ Fixes Q R q i B ∧ Fixes Q R q i U
  have hd : Definable2 V P := by
    have hc := close_definable A h.point_mem
    have hp := h.model.trans h.condition_mem
    have hB := h.model.trans h.cylinder_mem
    have hQ := Q.P_mem
    have hh := h.system.mem
    have hv := h.toFrame.definable_valid
    have hfix := h.toFrame.definable_fixes
    have hu := basic_mem (aleph1In_mem (M := V))
    unfold P
    zfdef [definable_meets, hc, hv, hfix]
  obtain ⟨f, hf, hff, hv⟩ := exists_selector_of_definable omega_mem h.system.reg hd fun m hm ↦ by
    obtain ⟨q, hq, hqp, i, hi, hiK, hv, hb, hf⟩ := hf m hm
    obtain ⟨j, hj, hh⟩ := h.register hm hqp.1.mem_left hq hi hiK hv hf
    refine ⟨j, hj, fun U hu hU ↦ ?_⟩
    obtain ⟨r, -, hc, hr⟩ := hh U hu hU
    exact ⟨r, hc.1.mem_left, hqp.trans hc, i, hi, hv.mono hc.1, hb.mono hc.1, hr⟩
  obtain ⟨j, hj, hh⟩ := (hi.recur f ((mem_funsIn omega_mem h.system.reg).mpr
    ⟨hf, hff⟩)).plate h.system
  have hh' (U) (hu : U ∈ basic V (aleph1In V)) (hU : Meets V H j U) (n) (hn : n ∈ ZFSet.omega) :
      ∃ q, Close A t n p q ∧ ∃ i ∈ aleph1In V,
        Valid Q H J R q i ∧ Fixes Q R q i B ∧ Fixes Q R q i U := by
    obtain ⟨m, hm, hnm, hmeet⟩ := hh {U} (Set.finite_singleton _)
      (by rintro _ rfl; exact hu) (by rintro _ rfl; exact hU) n hn
    obtain ⟨q, -, hc, hq⟩ := hv m hm U hu (hmeet U rfl)
    exact ⟨q, hc.mono h.point hm (.inr hnm), hq⟩
  refine ⟨j, hj, ?_, fun U hu hU ↦ h.near fun n hn ↦ ?_⟩
  · obtain ⟨x, hx⟩ := (h.system.perfect_plate hj).2.1
    have hu := hood_mem (x := x) aleph1In_mem (mem_basic h.cylinder).2.1
    obtain ⟨q, hc, i, hi, hv, hb, hf⟩ := hh' _ hu ⟨x, hx, hits_self⟩ _ ZFSet.omega_zero
    obtain ⟨z, -, hm⟩ := h.toFrame.exists_matching hc.1.mem_left hi hv
    exact ⟨x, hx, (hm.hits h.cylinder hb).congr
      fun k hk ↦ (hits_hood.mp (hm.hits hu hf) k hk).symm⟩
  obtain ⟨q, hc, i, hi, hv, -, hf⟩ := hh' U hu hU n hn
  exact ⟨q, hc, i, hi, hv, hf⟩

theorem local_point (hr : Rich V H J) (hi : Instructions V I H J)
    (ha : ∀ n ∈ ZFSet.omega, (window A p).Available (Large Q H J R B n)) :
    PointPlate A H J R B p y := by
  by_cases hf : FreshRows A H J R K B p t
  exacts [h.local_fresh hi hf, h.local_pinned hr ha hf]

end TopologyByExample.Forcing.SplittingLimit.AtPoint.RowModel
