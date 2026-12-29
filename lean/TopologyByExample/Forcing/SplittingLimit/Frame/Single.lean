/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.ManyPoints
public import TopologyByExample.Forcing.SplittingLimit.Frame.Approximation

/-!
# Visibility for a single family of extensions

At a limit of the iteration we must work within the conditions whose restrictions
are in a particular generic filter. They allow all finite decisions. Every chosen row
therefore admits an approximating branch, and arbitrarily many separated rows give
an infinite set to which we can apply the test for sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Frame

open TransitiveModel FarRelationRows PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {H J R θ K E : ZFSet.{u}}

/-- One box with all the moves in the indicated set. -/
def single (P : ForcingPoset V) (E : ZFSet.{u}) : Window P :=
  ⟨{∅}, {∅}, ZFSet.prod {∅} E⟩

theorem single_available (hs : E ⊆ P.P) {F : ZFSet.{u} → Prop} :
    (single P E).Available F ↔ ∃ p ∈ E, F p := by
  simp only [Window.Available, single, ZFSet.mem_singleton, exists_eq_left, forall_eq,
    ZFSet.notMem_empty, not_false_eq_true, true_implies, ZFSet.pair_mem_prod,
    true_and]
  exact ⟨fun ⟨p, _, he⟩ ↦ ⟨p, he⟩, fun ⟨p, he⟩ ↦ ⟨p, hs he.1, he⟩⟩

variable (h : Frame H J P R θ K)
include h

theorem single_internal (hE : E ∈ K) : (single P E).Internal K := by
  have htr : ({∅} : ZFSet.{u}) ∈ K :=
    h.model.finite_mem h.plates
      ((Set.finite_singleton ∅).subset fun _ hh ↦ ZFSet.mem_singleton.mp hh)
      fun _ hh ↦ (ZFSet.mem_singleton.mp hh) ▸ h.zero
  exact ⟨htr, htr, h.model.prod_mem htr hE⟩

theorem single_visible (hr : Rich V H J) (hE : E ∈ V) (hs : E ⊆ P.P) (hd : Decides P R E) :
    (single P E).Visible H J R := by
  constructor
  · intro B hB hav
    let A := ZFSet.sep (fun x ↦ Hits x B ∧ ∀ U ∈ basic V (aleph1In V), Hits x U →
      ∃ p ∈ E, Hit P H J R U p) (branches V H)
    have hA : A ∈ V := by
      have := trans (basic_mem aleph1In_mem) hB
      exact sep_mem_of_definable (by zfdef [h.definable_hit]) (branches_mem h.system.mem)
    have hinf : {x | x ∈ A}.Infinite := by
      intro hfin
      let n := {x | x ∈ A}.ncard + 1
      obtain ⟨p, hp, hl⟩ := (single_available hs).mp (hav _ (zfNat_mem_omega n))
      obtain ⟨_, _, x, hx, hx'⟩ := hl.outside hfin (Nat.lt_succ_self _)
        (F := fun _ x ↦ x ∈ A) (by
          intro i hi hv hf _
          obtain ⟨x, hx, he⟩ := h.approx hE hd hp hi hv
          refine ⟨x, he.matches, ZFSet.mem_sep.mpr ⟨hx, he.matches.hits hB hf, ?_⟩⟩
          intro U hu hu'
          obtain ⟨q, hq, hle, hf⟩ := he U hu hu'
          exact ⟨q, hq, i, hi, hv.mono hle, hf⟩)
      exact hx hx'
    obtain ⟨j, hj, hm, he⟩ := plate_of_infinite hr h.system hB hA ZFSet.sep_subset
      (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2.1) hinf
    refine ⟨j, hj, fun U hu hU ↦ ?_, hm⟩
    obtain ⟨x, hx, hh⟩ := he U hu (mem_contacts.mp hU).2.2
    exact (single_available hs).mpr ((ZFSet.mem_sep.mp hx).2.2 U hu hh)
  intro B hB hav
  obtain ⟨p, hp, j, hj, k, hk, he, hm, hh⟩ := (single_available hs).mp hav
  refine ⟨j, hj, fun C _ hc ↦ ?_, (mem_contacts.mp (hh B (ZFSet.mem_singleton.mpr rfl))).2.2⟩
  exact (single_available hs).mpr ⟨p, hp, j, hj, k, hk, he, hm, hc⟩

end TopologyByExample.Forcing.SplittingLimit.Frame
