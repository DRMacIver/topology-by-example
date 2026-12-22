/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Eval

/-!
# The countable-support iteration of Miller forcing

Reuse the nice names for subsets of the finite sequences from the
Laver iteration. A tree in an extension is a subset of the full tree,
so that passing to a nice name preserves it.

The specification adapts the Laver iteration by Gemini (Google's AI model)
and Codex (OpenAI's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable (M : CTM.{u})

/-- The Miller iterand over a forcing whose top is the empty set. -/
def millerStageForced (P : ForcingPoset M.carrier) (ho : P.one = ∅) : ForcedPosetData M P where
  B := laverNiceB M.carrier P.P P.le
  qP := millerStageQP M.carrier P.P P.le
  qLe := millerStageQle M.carrier P.P P.le
  qOne := check ∅ (finSeqs ZFSet.omega)
  B_mem := laverNiceB_mem P.P_mem P.le_mem
  Q_P_mem := millerStageQP_mem P.P_mem P.le_mem
  Q_le_mem := millerStageQle_mem P.P_mem P.le_mem
  Q_one_mem := check_mem (empty_mem _) (finSeqs_mem_of_mem omega_mem)
  B_names := fun _ ht ↦ isName_of_mem_laverNiceB P ho ht
  Q_P_name := isName_millerStageQP M P ho
  Q_le_name := isName_millerStageQle M P ho
  Q_one_name := isName_check (ho ▸ P.one_mem_P) _
  Q_one_mem_B := check_finSeqs_mem_laverNiceB P ho
  evalPoset := fun {G} hG ↦ ⟨millerPoset (M.extend P hG).carrier,
    (val_millerStageQP M P ho hG).symm, (val_millerStageQle M P ho hG).symm,
    (val_check (ho ▸ hG.one_mem) _).symm⟩
  B_full := by
    intro r hr σ hs hsn hf
    obtain ⟨τ, ht, hval⟩ := exists_laverNiceB_equiv M P ho hs hsn
    refine ⟨τ, ht, (forcesEq_iff_forall_generic M P hr ((mem_laverNiceB P.P_mem).mp ht).1 hs
      (isName_of_mem_laverNiceB P ho ht) hsn).mpr fun G hG hg ↦ ?_⟩
    have hm := (truth_mem hG hs (millerStageQP_mem P.P_mem P.le_mem) hsn
      (isName_millerStageQP M P ho)).mpr ⟨r, hg, hf⟩
    rw [val_millerStageQP M P ho hG, mem_millerP] at hm
    rw [hval G hG]
    ext x
    rw [ZFSet.mem_inter]
    exact ⟨And.left, fun hx ↦ ⟨hx, hm.2.1 hx⟩⟩

/-- The specification of the length-`ω₂` Miller iteration. -/
def millerIterSpec : CSIterSpec M (aleph2In M.carrier) where
  κ_mem := aleph2In_mem
  κ_ord := isOrdinal_aleph2In
  stageB := fun _ ↦ laverNiceB M.carrier
  stageQP := fun _ ↦ millerStageQP M.carrier
  stageQle := fun _ ↦ millerStageQle M.carrier
  stageQone := fun _ _ _ ↦ check ∅ (finSeqs ZFSet.omega)
  stageB_mem := fun _ _ _ _ ↦ laverNiceB_mem
  stageQP_mem := fun _ _ _ _ ↦ millerStageQP_mem
  stageQle_mem := fun _ _ _ _ ↦ millerStageQle_mem
  stageQone_mem := fun _ _ _ _ _ _ ↦ check_mem (empty_mem _) (finSeqs_mem_of_mem omega_mem)
  stageB_def := (definable_laverNiceB M.carrier).reindex (· + 1)
  stageQP_def := (definable_millerStageQP M.carrier).reindex (· + 1)
  stageQle_def := (definable_millerStageQle M.carrier).reindex (· + 1)
  stage_forced := fun _ _ P ho ↦ ⟨millerStageForced M P ho, rfl, rfl, rfl, rfl⟩

/-- The length-`ω₂` countable-support Miller iteration. -/
def millerIterPoset : ForcingPoset M.carrier :=
  csIterPoset M (millerIterSpec M) (ZFSet.mem_insert _ _)

/-- Every iterand evaluates to Miller forcing in the preceding extension. -/
theorem millerIterStageQ_eval {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (millerIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    (csIterStageQ M (millerIterSpec M) hγ).eval hK = millerPoset (M.extend _ hK).carrier := by
  let P := csIterPoset M (millerIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)
  let Q := csIterStageQ M (millerIterSpec M) hγ
  have hp : (Q.eval hK).P = millerP (M.extend P hK).carrier := by
    rw [Q.eval_P hK, csIterStageQ_QP]
    exact val_millerStageQP M P rfl hK
  have hl : (Q.eval hK).le = millerLe (M.extend P hK).carrier := by
    rw [Q.eval_le hK, csIterStageQ_Qle]
    exact val_millerStageQle M P rfl hK
  have ho : (Q.eval hK).one = finSeqs ZFSet.omega := by
    rw [Q.eval_one hK, csIterStageQ_Qone]
    exact val_check (show (∅ : ZFSet.{u}) ∈ K from hK.one_mem) _
  change Q.eval hK = _
  cases h : Q.eval hK
  simp only [h] at hp hl ho
  subst hp hl ho
  rfl

end TopologyByExample.Forcing
