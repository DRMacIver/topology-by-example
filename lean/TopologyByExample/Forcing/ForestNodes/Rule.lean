/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestNodes.Special
import TopologyByExample.Forcing.TraceForest.Rule
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.TreeCentred.Levels
import TopologyByExample.Forcing.FreeTower.Rule

/-!
# Bookkeeping for numbered forests

The stage rule asks for a common specialisation order, together with a witness that it is the
order on a fixed listing of finite relations. Both requirements are uniform in the same pair
of ground-model parameters. The rule ignores the input name so it works without listing all
names for relations.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel TreePoset FreeTower TraceForest

private theorem uniform_forestStage : Uniform.{u} fun V _ ρ ↦ ForestStage V (ρ 0) (ρ 1) := by
  have he : Uniform.{u} fun _ _ ρ ↦ EarlyPredecessors (ρ 0) (ρ 1) :=
    .of_pure (delta0_earlyPredecessors 0 1).toPureFormula
  have hn : Uniform.{u} fun _ _ ρ ↦ Numbered (ρ 0) (ρ 1) (ρ 2) (ρ 3) :=
    .of_pure (delta0_numbered 0 1 2 3).toPureFormula
  unfold ForestStage
  uform_auto [uniform_indexTree, he, hn]

private def Task (V : Set ZFSet.{u}) [TransitiveModel V] (R G α z : ZFSet.{u}) : Prop :=
  ∃ A ∈ V, ∃ ρ ∈ V, z = ZFSet.pair A ρ ∧ Special V R G α A ∧ ForestStage V R ρ

private theorem uniform_task : Uniform.{u} fun V _ ρ ↦ Task V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Task
  uform_auto [TraceForest.uniform_special, uniform_forestStage]

variable {M : CTM.{u}} {A ρ : ZFSet.{u}}

/-- At a specialisation stage the prepared tables and the fixed listing are both used. -/
def forestRule (A ρ : ZFSet.{u}) : Book.Rule M := fun B _ F α hα ↦
  ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    Special (M.extend _ hK).carrier (B.listed (B.index_lt hα) F K)
      (genericSet (B.poset (B.index_lt hα)) K) α A ∧
    ForestStage (M.extend _ hK).carrier (B.listed (B.index_lt hα) F K) ρ

theorem followable_forest (h : Ground M A) (hr : ρ ∈ M.carrier)
    (hl : IsFiniteListing (aleph1In M.carrier) ρ) :
    (forestRule (M := M) A ρ).Followable := by
  refine (followable_filter (P := fun V _ ↦ Task V) (pair_mem h.mem hr)
    uniform_task ?_).congr ?_
  · intro B α hα G hg
    have hs : M.carrier ⊆ (M.extend _ hg).carrier := B.subset_ext (B.index_lt hα) hg
    obtain ⟨R, hR, hRs, h'⟩ := exists_numbered_special (hs hr)
      ((B.aleph1_stage _ hg).symm ▸ hl) (h.available B α hα G hg)
    exact ⟨R, hR, hRs, A, hs h.mem, ρ, hs hr, rfl, h'⟩
  intro B _ _ F _ α hα
  refine forall₂_congr fun G hG ↦ ?_
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := B.subset_ext (B.index_lt hα) hG
  refine ⟨?_, fun h' ↦ ⟨A, hs h.mem, ρ, hs hr, rfl, h'⟩⟩
  rintro ⟨A', _, ρ', _, he, h'⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h'

end TopologyByExample.Forcing.PnRows
