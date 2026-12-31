/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CS.ClosedName
public import TopologyByExample.Forcing.Iteration.Iterand.Basic
public import TopologyByExample.Forcing.NoNewReals.Base
import TopologyByExample.Forcing.Boolean.Evaluation
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.PPoint.LimitOrder
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Active entries of a countable chain of iteration conditions

In the generic extension by the iteration before a coordinate, retain
the entries at this coordinate whose corresponding restrictions belong to
the generic filter. These entries always evaluate to a countable chain in
the iterand. Its lower bound is valid even when only a part of the original
chain is active.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProperIteration.Closed

open TransitiveModel NoNewReals PPointLimit

variable {M : CTM.{u}} {κ C ξ : ZFSet.{u}} {S : CSIterSpec M κ}

/-- One admissible name lowers every active entry at a given coordinate. -/
theorem exists_entry (h : Supplies S fun N Q ↦ IsCountablyClosedIn N.carrier Q)
    (hC : C ∈ M.carrier) (hc : IsCountableIn M.carrier C) (hs : C ⊆ (full S).P)
    (hl : ∀ p ∈ C, ∀ q ∈ C, (full S).Le p q ∨ (full S).Le q p) (hξ : ξ ∈ κ) :
    let R := before S hξ
    let Q := csIterStageQ M S hξ
    ∃ τ ∈ Q.B, ForcesMem R ∅ τ Q.qP ∧ ∀ p ∈ C, ξ ∈ dom p →
      ForcesMem R (restrict p ξ) (opairName ∅ τ (apply p ξ)) Q.qLe := by
  let R := before S hξ
  let Q := csIterStageQ M S hξ
  have hx := trans S.κ_mem hξ
  let Y := ZFSet.pairSep (fun σ r ↦ ∃ p ∈ C, ZFSet.pair ξ σ ∈ p ∧ r = restrict p ξ) Q.B R.P
  have hY : Y ∈ M.carrier := pairSep_mem (by zfdef) Q.B_mem R.P_mem
  have hn : IsName R.P Y := isName_iff.mpr fun z hz ↦ by
    obtain ⟨σ, hσ, r, hr, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨σ, r, rfl, hr, Q.B_names _ hσ⟩
  have hv {G : Set ZFSet.{u}} {v} :
      v ∈ val G Y ↔ ∃ p ∈ C, ξ ∈ dom p ∧ restrict p ξ ∈ G ∧ val G (apply p ξ) = v := by
    constructor
    · intro hv
      obtain ⟨σ, r, hr, hrG, rfl⟩ := mem_val.mp hv
      obtain ⟨-, -, p, hp, hσ, rfl⟩ := pair_mem_pairSep.mp hr
      exact ⟨p, hp, mem_dom.mpr ⟨σ, hσ⟩, hrG, by rw [apply_eq_of_mem (spec_of (hs hp)).2.1 hσ]⟩
    · rintro ⟨p, hp, hd, hpG, rfl⟩
      obtain ⟨hb, hf⟩ := entry (hs hp) hξ hd
      exact mem_val.mpr ⟨_, _, pair_mem_pairSep.mpr
        ⟨hb, hf.1, p, hp, pair_apply_mem (spec_of (hs hp)).2.1 hd, rfl⟩, hpG, rfl⟩
  have hcount (G) (hg : IsGeneric R G) :
      IsCountableIn (M.extend R hg).carrier (val G Y) := by
    have hsub : M.carrier ⊆ (M.extend R hg).carrier := subset_genericExtension R hg.one_mem
    have hξ' := hsub hx
    let e := (R.evaluation Q.B_mem).eval hg
    have he : e ∈ (M.extend R hg).carrier := (R.evaluation Q.B_mem).eval_mem hg
    refine SouslinPair.countable_of_relation (show val G Y ∈ (M.extend R hg).carrier from
      ⟨Y, hY, hn, rfl⟩) (hsub hC) ⟨hc.choose, hsub hc.choose_spec.1, hc.choose_spec.2⟩
      (R := fun v p ↦ ZFSet.pair (apply p ξ) v ∈ e) (by zfdef) (fun v hv' ↦ ?_) ?_
    · obtain ⟨p, hp, hd, -, rfl⟩ := hv.mp hv'
      have hb := (entry (hs hp) hξ hd).1
      exact ⟨p, hp, (R.pair_mem_evaluation Q.B_mem hg).mpr ⟨hb, Q.B_names _ hb, rfl⟩⟩
    · exact fun _ _ _ _ _ _ hv hw ↦ (R.evaluation_func Q.B_mem hg).2 _ _ _ hv hw
  obtain ⟨τ, ht, hm, hb⟩ := Q.chain_name hY hn (h.stage ξ hξ) fun G hg ↦ by
    refine ⟨hcount G hg, fun v hv' ↦ ?_, fun v hv' w hw ↦ ?_⟩
    · obtain ⟨p, hp, hd, hpG, rfl⟩ := hv.mp hv'
      exact (eval_le (.refl (hs hp)) hξ hd hg hpG).2.mem_left
    · obtain ⟨p, hp, hd, hpG, rfl⟩ := hv.mp hv'
      obtain ⟨q, hq, hd', hqG, rfl⟩ := hv.mp hw
      exact (hl p hp q hq).imp (fun hle ↦ (eval_le hle hξ hd' hg hpG).2)
        (fun hle ↦ (eval_le hle hξ hd hg hqG).2)
  refine ⟨τ, ht, hm, fun p hp hd ↦ ?_⟩
  obtain ⟨hσ, hr⟩ := entry (hs hp) hξ hd
  refine (forcesMem_iff_forall_generic M R hr.1
    (opairName_mem R.one_mem (trans Q.B_mem ht) (trans Q.B_mem hσ))
    Q.Q_le_mem (isName_opairName R.one_mem_P (Q.B_names _ ht) (Q.B_names _ hσ))
    Q.Q_le_name).mpr fun G hg hpg ↦ ?_
  rw [val_opairName hg.one_mem, ← Q.eval_le hg]
  exact hb G hg _ (hv.mpr ⟨p, hp, hd, hpg, rfl⟩)

end TopologyByExample.Forcing.ProperIteration.Closed
