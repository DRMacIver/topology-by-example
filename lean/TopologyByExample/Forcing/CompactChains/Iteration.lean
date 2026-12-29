/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Schedule
public import TopologyByExample.Forcing.CompactChains.Closed.Masters
public import TopologyByExample.Forcing.CompactChains.Closed.Common
import TopologyByExample.Forcing.NoNewReals.Main

/-!
# Preservation of CH through the compact point iteration

The preparation uses the criterion for countably closed orders. The
point order can use two auxiliary models since it is scheduled at the
immediate successor of a limit. The remaining stages eliminate Souslin
trees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open TransitiveModel ProperIteration NoNewReals PartitionForcing.SmallTrees

variable {b : ZFSet.{u}} {M : CTM.{u}} (hb : b ∈ M.carrier)

/-- The two point stages can use a constant top name. -/
theorem partners_one (i P L : ZFSet.{u}) : (partners hb).stageQone i P L = ∅ := by
  by_cases h : i ∈ limits (aleph2In M.carrier) <;>
    simp only [partners, mix, h, ite_true, ite_false] <;> rfl

/-- The local fusion argument is independent of the other stages. -/
theorem partners_step {S : CSIterSpec M (aleph2In M.carrier)} (hp : CSIterAllProper M S)
    {o i} (ht : TopName S o) (hi : i ∈ aleph2In M.carrier) (hs : PairStage i)
    (hm : SameStage S (partners hb) i) :
    (∀ G (hG : IsGeneric (before S hi) G), ChainMasters ((csIterStageQ M S hi).eval hG)) ∧
      ∀ θ K, ExtendsAt S o θ K hi := by
  have h1 (G) (hG : IsGeneric (before S hi) G) := aleph1_stage hp _ hG
  by_cases hl : i ∈ limits (aleph2In M.carrier)
  · have h : SameStage S (firstScheme.choice M hb).orders.spec i :=
      hm.trans (.mix_left _ hl)
    have hc (G) (hG : IsGeneric (before S hi) G) := (h.stage (supplies_first hb) hi hG).1
    exact ⟨fun G hG ↦ Closed.chainMasters (hc G hG),
      fun _ _ ↦ .inl (ExtendsFiltersWith.single
        (extendsFiltersWith ht hi hp (Closed.common h1 hc Eq)))⟩
  have h : SameStage S (secondScheme.choice M hb).orders.spec i :=
    hm.trans (.mix_right _ hl)
  have hq (G) (hG : IsGeneric (before S hi) G) := h.stage (supplies_second hb) hi hG
  exact ⟨fun G hG ↦ (hq G hG).chainMasters, fun _ _ ↦
    .inr ⟨hs, extendsFiltersWith ht hi hp (common h1 hq)⟩⟩

/-- No countable subsets of ground sets are added, even at intermediate stages. -/
theorem noNew_iteration {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    NoNew (csIterPoset M (iteration hb) hα) := by
  have hp := (pic hb).proper
  obtain ⟨o, hf⟩ := fusion_mix (partners hb) (slots_mem aleph2In_mem)
    (fun i _ ↦ partners_one hb i) hp fun {_} ht _ hi h ↦
      partners_step hb hp ht hi (ZFSet.mem_sep.mp h).2 (.mix_left _ h)
  exact hf.noNew hα

/-- The last model has CH and no Souslin trees. -/
theorem last_model (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (iteration hb) (ZFSet.mem_insert _ _)) G) :
    CHIn (M.extend _ hG).carrier ∧ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  ⟨(noNew_iteration hb _).chIn hG (aleph1_stage (pic hb).proper _ hG) hCH,
    not_existsBinarySouslinTreeIn_of_smallTree (pic hb) hCH (fun _ ↦ cofinally_tree hb) hG⟩

end TopologyByExample.Forcing.CompactPoints.Cells
