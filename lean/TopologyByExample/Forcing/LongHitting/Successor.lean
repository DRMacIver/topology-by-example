/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongHitting.Stages
import TopologyByExample.Forcing.HittingRows.AvoidRows

/-!
# Passing countable tests at a successor

The coordinate filter of a good stage meets the old dense sets, and its monotone tables
read the subsets of `ω₁` in the next extension. The countable tests for an avoiding poset
therefore pass the induction hypothesis to the next stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.LongHitting

open Forcing Forcing.TransitiveModel

open Forcing.ProperPreservation Forcing.RowHitting

namespace Schedule

variable {M : CTM.{u}} {B β R : ZFSet.{u}} (s : Schedule M B) {G : Set ZFSet.{u}}

private theorem next (hβ : β ∈ (frame M).L) (hs : insert β β ∈ (frame M).L)
    {H : Set ZFSet.{u}} (hH : IsGeneric (s.part hs) H)
    (hK : IsGeneric (s.part hβ) ((frame M).res H β))
    (h : Tested (M.extend _ hK).carrier R) :
    Tested (M.extend _ hH).carrier R := by
  let I := frame M
  let Q := I.stagePoset s.mem s.func (ZFSet.mem_insert_of_mem _ hβ)
    (apply_mem_codomain s.func hβ) (s.good hβ) hK
  have hS := I.eval_apply_mem s.mem s.func s.listed hβ hK
  obtain ⟨e, he, hcopy⟩ := s.copy β hβ _ hK
  have hq : HasTests (M.extend _ hK).carrier Q tailRows ∅ :=
    AvoidCoding.hasTests_avoid (proposalRows_mem (subset_genericExtension _ hK.one_mem s.rows) hS)
      hS he hcopy
  let F := I.coord (genericSet (s.part hs) H) β
  refine h.step (H := {x | x ∈ F}) ?_ hq
  have h1 := ccc_aleph1In_eq M _ (s.before _ hβ) hK
  obtain ⟨hu, hd, hm⟩ := I.coord_succ (hβ := hβ) (s.good hβ) hH hK
  refine ⟨I.extension_res_subset s.mem s.func (ZFSet.mem_insert_of_mem _ hs)
      (ZFSet.mem_insert_of_mem _ hβ) hH hK, (ccc_aleph1In_eq M _ (s.before _ hs) hH).trans h1.symm,
    Q.P_mem, Q.le_mem, Q.le_refl, fun _ _ _ _ _ _ h h' ↦ Q.le_trans h h',
    fun _ hx ↦ ZFSet.sep_subset hx, ?_, hu, hd, hm, fun C hC ↦ ?_⟩
  · obtain ⟨x, hx, _⟩ := hm Q.P Q.P_mem fun x hx ↦ ⟨x, hx, hx, Q.le_refl x hx⟩
    exact ⟨x, hx⟩
  obtain ⟨D, hD, hmono, ht⟩ := I.exists_succ_table (hβ := hβ) (s.good hβ) hH hK
    aleph1In_mem hC
  exact ⟨D, hD, fun p _ q _ i ↦ hmono p q i, fun i hi ↦ ht i (h1 ▸ hi)⟩

/-- Countable tests persist through one successor step. -/
theorem successor (hG : IsGeneric s.poset G) (hβ : β ∈ (frame M).L) (hs : insert β β ∈ (frame M).L)
    (h : Tested (s.model hG hβ).carrier R) : Tested (s.model hG hs).carrier R := by
  let I := frame M
  have hr := I.res_res (ZFSet.mem_insert_of_mem _ hβ) (ZFSet.mem_insert_of_mem _ hs)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) G
  have hK : IsGeneric (s.part hβ) (I.res (I.res G (insert β β)) β) :=
    hr ▸ s.generic hG hβ
  have he : (M.extend _ hK).carrier = (s.model hG hβ).carrier := by
    change genericExtension _ _ _ = genericExtension _ _ _
    rw [hr]
  exact s.next hβ hs (s.generic hG hs) hK ((CTM.eq_of_carrier_eq he) ▸ h)

end Schedule

end TopologyByExample.LongHitting
