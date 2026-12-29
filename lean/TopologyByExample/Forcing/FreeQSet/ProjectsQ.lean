/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.MeetQ
public import TopologyByExample.Forcing.HechlerSplitting.Pairing
import TopologyByExample.Forcing.FreeQSet.Order

/-!
# Projection and transfer for separation orders

A condition restricting a common test has a stem consistent with all the
test's promises. A matching condition on the other side is therefore compatible
with that test. This complements the simultaneous extension of matching stems.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {R R' Y Y' e e' p q t U δ : ZFSet.{u}}

/-- A common test forced on the first side remains possible on the second. -/
theorem test_q (h : Copy V Y R e) (h' : Copy W Y' R' e') (hy' : Y' ∈ W)
    (hp : p ∈ aleph1In V) (hq : q ∈ aleph1In W) (hm : MatchQ V W e e' p q)
    (ht : t ∈ aleph1In V) (ht' : t ∈ aleph1In W) (he : apply e t = apply e' t)
    (hpt : ZFSet.pair p t ∈ R) : ∃ z, ZFSet.pair z q ∈ R' ∧ ZFSet.pair z t ∈ R' := by
  obtain ⟨a, -, A, -, d, -, E, -, hep, het, hda, hEA⟩ := (h.le _ hp _ ht).mp hpt
  obtain ⟨b, hb, B, hB, heq, hnc⟩ := exists_of_mem_sepP (h'.mem hq)
  rw [MatchQ, hep, heq, FarRelationRows.fst_pair, FarRelationRows.fst_pair] at hm
  subst b
  have htq := h'.mem ht'
  have het' := he.symm.trans het
  rw [het'] at htq
  obtain ⟨hd, hE, -⟩ := mem_sepP.mp htq
  have hap := h.mem hp
  rw [hep] at hap
  have hce : NoConflict a E :=
    fun n hn s hs hns x hx ↦ (mem_sepP.mp hap).2.2 n hn s hs hns x (hEA hx)
  obtain ⟨hBE, hc⟩ := union_promises hy' hB hE hnc hce
  obtain ⟨z, hz, hez⟩ := h'.onto _ (mem_sepP.mpr ⟨hb, hBE, hc⟩)
  exact ⟨z, (h'.le _ hz _ hq).mpr ⟨a, hb, _, hBE, a, hb, B, hB, hez, heq,
      fun _ hx ↦ hx, fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)⟩,
    (h'.le _ hz _ ht').mpr ⟨a, hb, _, hBE, d, hd, E, hE, hez, het',
      hda, fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩⟩

/-- Dense extension and transfer of tests across a pair of separation orders. -/
theorem projects_q (h : Copy V Y R e) (h' : Copy W Y' R' e')
    (he : e ∈ V) (hY : Y ∈ V) (hY' : Y' ∈ W) (hs' : Y' ⊆ cantorRealsIn W)
    (pre : Hechler.IsPre (aleph1In V) R) (hu : U ∈ V) (hn : NoBlockers V U)
    (hs : cantorRealsIn V \ U ⊆ Y) (ha : ∀ x ∈ Y', x ∈ V → x ∈ Y)
    (ho : aleph1In V = aleph1In W) (hk : δ ⊆ aleph1In V)
    (agree : ∀ t ∈ δ, apply e t = apply e' t) :
    Pairing.Projects V (aleph1In V) R R' δ (MatchQ V W e e') where
  meet p hp q hq hm D hd hdense := by
    obtain ⟨r, hr, hrp, hq'⟩ := meet_q (ι := Unit) (W := fun _ ↦ W)
      (R' := fun _ ↦ R') (Y' := fun _ ↦ Y') (e' := fun _ ↦ e') (q := fun _ ↦ q)
      h (fun _ ↦ h') he hY (fun _ ↦ hY') (fun _ ↦ hs') pre hu hn hs (fun _ ↦ ha)
      hp (fun _ ↦ ho ▸ hq) (fun _ ↦ hm) hd hdense
    obtain ⟨z, hz, hm'⟩ := hq' ()
    exact ⟨r, hr, z, hrp, hz, hm'⟩
  test _ hp _ hq hm t ht hpt :=
    test_q h h' hY' hp (ho ▸ hq) hm (hk ht) (ho ▸ hk ht) (agree t ht) hpt

end TopologyByExample.Forcing.FreeQSet
