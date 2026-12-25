/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.ProperModels.Reals

/-!
# Free stages and tree stages in a mixed iteration

The bookkeeping distinguishes tasks, tree stages and the empty entry.
A supplied property of the iterands used at empty entries occurs cofinally,
independently of the coding posets and the choice of whether to destroy trees.
The same argument applies if we reserve only a subset of the tasks for coding.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.CreatureModel.Model`, `Forcing.FiniteNorm.AlternateModel` and
`Forcing.RandomGuess.Model`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel PartitionForcing ProperIteration BoundedQSet

variable {M : CTM.{u}} {b k I : ZFSet.{u}} (hb : b ∈ M.carrier) (hk : k ∈ M.carrier)
    (A R : CSIterSpec M (aleph2In M.carrier))

/-- Inserting tree stages into a mix uses the right trees at the tagged stages. -/
theorem usesTrees_mix (hf : IsFunction b) :
    UsesTrees hb hk (mix A (withTrees hb hk R) (tasks_mem hb)) := by
  intro β hβ c hc h0 K hK
  have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0
  have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
  refine (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by
      simp only [withTrees, mix, ite_eq_right hs, ite_eq_left ht]
      rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by
      simp only [withTrees, mix, ite_eq_right hs, ite_eq_left ht]
      rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by
      simp only [withTrees, mix, ite_eq_right hs, ite_eq_left ht]
      rfl)

variable (sh : Bool) {R} {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hf : IsFunction b)
    (hs : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β ∅ ∈ b)

include hf hs in
/-- The empty entries are free for the other iterands, including in the presence of
the optional tree stages. -/
theorem cofinally_mix (hI : I ∈ M.carrier)
    (hskip : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → β ∉ I)
    (h : Supplies R Φ) :
    Cofinally (mix A (if sh then withTrees hb hk R else R) hI) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hβb⟩ := hs α hα
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  have hn := hskip β hβ hβb
  have ht : β ∉ tagged M b := fun h ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp h)
  cases sh with
  | false => exact mix_of_notMem hI h hβ hn hK
  | true =>
    refine h β hβ _ rfl _ ?_ ?_ ?_ K hK
    · exact (csIterStageQ_QP _ hβ).trans (by
        simp only [ite_true, withTrees, mix, ite_eq_right hn, ite_eq_right ht]
        rfl)
    · exact (csIterStageQ_Qle _ hβ).trans (by
        simp only [ite_true, withTrees, mix, ite_eq_right hn, ite_eq_right ht]
        rfl)
    · exact (csIterStageQ_Qone _ hβ).trans (by
        simp only [ite_true, withTrees, mix, ite_eq_right hn, ite_eq_right ht]
        rfl)

include hf hs in
/-- A specialisation to iterations using every task. -/
theorem cofinally_tasks (h : Supplies R Φ) :
    Cofinally (mix A (if sh then withTrees hb hk R else R) (tasks_mem hb)) Φ :=
  cofinally_mix hb hk A sh hf hs (tasks_mem hb)
    (fun _ hβ hβb h ↦ ((mem_tasks hf hβ hβb).mp h).1 rfl) h

end TopologyByExample.Forcing.UniverseProfile.Pattern
