/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Within

/-!
# Attaining the finite tests for plates

In each row neighbourhood select an entry meeting the test cylinder and a
subplate lying in the cylinder. Apply recurrence to these subplates. Each
finite list of cylinders meeting the resulting plate can be hit simultaneously
by a selected entry, arbitrarily close to the point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtPoint.RowModel

open TransitiveModel PPointLimit PointProduct PointProduct.Single
open FarRelationRows (fst definable_fst definable_snd fst_mem snd_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {A : Diagram Q} {H J R K θ B p y t I : ZFSet.{u}}
  (h : RowModel A H J R θ K B p y t)
include h

theorem local_plate (hi : Instructions V I H J)
    (ha : (window A p).Available (Frame.Group Q H J R {B})) :
    ∃ j ∈ J, Meets V H j B ∧ NearPlate A H p (Frame.Group Q H J R) j y := by
  let P (m i : ZFSet.{u}) := ∃ q ∈ Q.P, Close A t m p q ∧
    ∃ j ∈ J, Frame.Marked Q R q (fst j) ∅ ∧
      ∀ x ∈ plate V H i, x ∈ plate V H j ∧ Hits x B
  have hd : Definable2 V P := by
    have hC := close_definable A h.point_mem
    have hP := Q.P_mem
    have ho := Q.le_mem
    have hp := h.model.trans h.condition_mem
    have hB := h.model.trans h.cylinder_mem
    have hJ := h.system.reg
    have hR := h.model.trans h.matrix
    have hs := branches_mem h.system.mem
    unfold P Frame.Marked ForcingPoset.Le plate
    zfdef [hC, definable_hits, definable_fst, definable_snd] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  have hB : ({B} : ZFSet.{u}) ∈ K := h.model.finite_mem h.plates
    ((Set.finite_singleton _).subset fun _ h ↦ ZFSet.mem_singleton.mp h)
    fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸ h.cylinder_mem
  obtain ⟨f, hf, hff, hv⟩ := exists_selector_of_definable omega_mem h.system.reg hd fun m hm ↦ by
    obtain ⟨q, -, hq, hg⟩ := h.enter h.condition h.condition_mem (h.toFrame.group_model hB) ha hm
    obtain ⟨j, hj, hj', hh⟩ := (Frame.group_iff h.system
      (fun _ hu ↦ ZFSet.mem_singleton.mp hu ▸ h.cylinder)).mp hg
    obtain ⟨i, hi, his⟩ := h.system.plate_in_slice hj h.cylinder
      (hh B (ZFSet.mem_singleton.mpr rfl))
    exact ⟨i, hi, q, hq.1.mem_left, hq, j, hj, hj', fun _ hx ↦ mem_slice.mp (his hx)⟩
  obtain ⟨j, hj, hh⟩ := (hi.recur f ((mem_funsIn omega_mem h.system.reg).mpr
    ⟨hf, hff⟩)).plate h.system
  refine ⟨j, hj, ?_, fun C hC hU ↦ h.near fun m hm ↦ ?_⟩
  · obtain ⟨x, hx⟩ := (h.system.perfect_plate hj).2.1
    let U := hood x (fst B)
    have hu : U ∈ basic V (aleph1In V) := hood_mem aleph1In_mem (mem_basic h.cylinder).2.1
    obtain ⟨n, hn, -, hmeet⟩ := hh {U} (Set.finite_singleton _)
      (by rintro _ rfl; exact hu) (by rintro _ rfl; exact ⟨x, hx, hits_self⟩) _ ZFSet.omega_zero
    obtain ⟨z, hz, hzu⟩ := hmeet U rfl
    obtain ⟨_, _, _, _, _, _, hs⟩ := hv n hn
    exact ⟨x, hx, (hs z hz).2.congr fun i hi ↦ (hits_hood.mp hzu i hi).symm⟩
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (basic_mem aleph1In_mem)).mp hC
  obtain ⟨n, hn, hmn, hh'⟩ := hh _ hf (fun _ hu ↦ hs hu) hU m hm
  obtain ⟨q, -, hq, i, hi, hi', his⟩ := hv n hn
  refine ⟨q, hq.mono h.point hn (.inr hmn), (Frame.group_iff h.system hs).mpr
    ⟨i, hi, hi', fun U hu ↦ ?_⟩⟩
  obtain ⟨z, hz, hh⟩ := hh' U hu
  exact ⟨z, (his z hz).1, hh⟩

end TopologyByExample.Forcing.SplittingLimit.AtPoint.RowModel
