/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Iteration
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# The order on conditions with an active last coordinate

A two-step condition gives a successor condition by insertion. Below such
a condition every extension has an active last coordinate and hence comes
from the two-step order.

The projection argument adapts the proof in the countable support library
written by Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverHitting.Successor

open TransitiveModel PPointLimit

variable {M : CTM.{u}} {κ γ : ZFSet.{u}} (spec : CSIterSpec M κ)
  (hγ : γ ∈ κ) (hγ1 : insert γ γ ∈ insert κ κ)

/-- Forcing at the predecessor stage. -/
abbrev stage := P spec (ZFSet.mem_insert_of_mem κ hγ)

/-- The corresponding two-step order. -/
abbrev steps := twoStepPoset M (stage spec hγ) (csIterStageQ M spec hγ)

variable {p q σ τ v : ZFSet.{u}}

theorem project (hv : (P spec hγ1).Le v (insert (ZFSet.pair γ τ) q))
    (hq : ZFSet.pair q τ ∈ (steps spec hγ).P) :
    (steps spec hγ).Le (ZFSet.pair (restrict v γ) (apply v γ)) (ZFSet.pair q τ) ∧
      insert (ZFSet.pair γ (apply v γ)) (restrict v γ) = v := by
  obtain ⟨-, hr, ha⟩ := csIter_succ_insert spec hγ hγ1 hq
  have h := (csIterPoset_le_iff spec hγ1).mp hv
  have hu := (mem_csIterP spec hγ1).mp h.1
  have hd : γ ∈ dom (insert (ZFSet.pair γ τ) q) :=
    mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩
  have hdv := h.2.2.1 hd
  constructor
  · have hq' := hu.2.2.2.2 γ (ZFSet.mem_insert _ _) hdv
    refine twoStepPoset_le_iff.mpr ⟨mem_twoStepP.mpr ⟨res_mem _ hv.mem_left, hq'⟩, hq,
      hr ▸ csIter_le_restrict spec (ZFSet.mem_insert_of_mem _ hγ) hγ1 hv, ?_⟩
    have he := h.2.2.2 γ (ZFSet.mem_insert _ _) hd
    dsimp only at he
    rwa [ha] at he
  ext x
  rw [ZFSet.mem_insert_iff, mem_restrict]
  constructor
  · rintro (rfl | ⟨hx, -⟩)
    · exact pair_apply_mem hu.2.1 hdv
    · exact hx
  intro hx
  obtain ⟨δ, b, rfl⟩ := hu.2.1.1 x hx
  rcases ZFSet.mem_insert_iff.mp (hu.2.2.1 (mem_dom.mpr ⟨b, hx⟩)) with rfl | hδ
  · exact Or.inl (by rw [apply_eq_of_mem hu.2.1 hx])
  · exact Or.inr ⟨hx, δ, hδ, b, rfl⟩

theorem insert_le
    (hle : (steps spec hγ).Le (ZFSet.pair p σ) (ZFSet.pair q τ)) :
    (P spec hγ1).Le (insert (ZFSet.pair γ σ) p) (insert (ZFSet.pair γ τ) q) := by
  obtain ⟨hp, hq, hpre, htail⟩ := twoStepPoset_le_iff.mp hle
  obtain ⟨hp', hr, ha⟩ := csIter_succ_insert spec hγ hγ1 hp
  obtain ⟨hq', hs, hb⟩ := csIter_succ_insert spec hγ hγ1 hq
  refine le_of_tail hp' hq' (hk := ZFSet.mem_insert_of_mem _ hγ)
    (by rw [hr, hs]; exact hpre) ?_
  intro δ hd hn _ _ K hk hv
  have heq : δ = γ := (ZFSet.mem_insert_iff.mp hd).resolve_right hn
  subst δ
  rw [hr] at hv
  refine ⟨mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩, ?_⟩
  rw [ha, hb]
  let A := csIterStageQ M spec hγ
  have hσ := (mem_twoStepP.mp hp).2.1
  have hτ := (mem_twoStepP.mp hq).2.1
  have he := (truth_mem hk
    (opairName_mem (stage spec hγ).one_mem (M.model.trans A.B_mem hσ) (M.model.trans A.B_mem hτ))
    A.Q_le_mem (isName_opairName (stage spec hγ).one_mem_P
      (A.B_names _ hσ) (A.B_names _ hτ)) A.Q_le_name).mpr ⟨_, hv, htail⟩
  rw [val_opairName hk.one_mem, ← A.eval_le hk] at he
  exact he

end TopologyByExample.Forcing.LaverHitting.Successor
