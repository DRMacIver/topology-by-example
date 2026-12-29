/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.PointChain
public import TopologyByExample.Forcing.PointChains.Last
import TopologyByExample.Forcing.FormulaMeta.Combinators

/-!
# Scheduling the point families

Use the point family at the current entry of the list at limit stages.
The selection process at the remaining stages has an empty class of candidates,
so the order chosen there consists only of the largest element.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel ProperIteration NoNewReals PointProduct.Single

/-- A selection scheme which always defaults to the trivial order. -/
def idleScheme : OrderScheme.{u} where
  Matches _ _ := False
  form _ _ := False
  pure := FormulaMeta.pf_false
  holds _ _ _ _ := Iff.rfl

variable {M : CTM.{u}} {b : ZFSet.{u}} (hb : b ∈ M.carrier)

theorem idle : Supplies (idleScheme.choice M hb).orders.spec fun _ Q ↦ ∀ q ∈ Q.P, q = ∅ :=
  idleScheme.supplies hb (fun _ _ _ h ↦ False.elim h) (fun _ _ h ↦ h)

/-- List the point families at limit stages and use the trivial order elsewhere. -/
@[expose] def pointIteration : CSIterSpec M (aleph2In M.carrier) :=
  limitMix (pointChoice M hb).orders.spec (idleScheme.choice M hb).orders.spec

theorem point_pic : AllPic (pointIteration hb) :=
  allPic_mix (limits_mem aleph2In_mem) ((eligible hb).mono fun _ _ h ↦ h.proper.1)
    ((idle hb).mono fun _ _ h ↦ (trivial_stage h).2.1)

theorem point_chain :
    PointChain (pointIteration hb) (ZFSet.prod (aleph2In M.carrier) {∅}) := by
  refine ⟨.constant (empty_mem _) ?_, (point_pic hb).proper, ?_⟩
  · intro c hc
    rw [csIterStageQ_Qone]
    simp only [pointIteration, limitMix, mix]
    split <;> rfl
  intro c hc
  by_cases hl : c ∈ limits (aleph2In M.carrier)
  · exact .inl ⟨pairStage_limit (ZFSet.mem_sep.mp hl).2,
      fun _ hG ↦ mix_of_mem (limits_mem aleph2In_mem) (eligible hb) hc hl hG⟩
  exact .inr fun _ hG ↦ mix_of_notMem (limits_mem aleph2In_mem) (idle hb) hc hl hG

theorem point_small (hCH : CHIn M.carrier) :
    ∀ α (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      (csIterPoset M (pointIteration hb) hα).P ⊆ PartitionForcing.Small M.carrier :=
  Iterand.small_conditions_of_stage _ ((point_pic hb).aleph2CC hCH)
    (.mix (limits_mem aleph2In_mem) (pointChoice M hb).orders.names_small
      (idleScheme.choice M hb).orders.names_small)

theorem point_free (hCH : CHIn M.carrier) (hl : ListsNames M.carrier b)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (pointIteration hb)) G) :
    PointFamiliesFreeIn (M.extend _ hG).carrier :=
  free_of_sites hCH hl ((point_pic hb).chStages hCH) ((point_chain hb).fusion.noNew _)
    (point_small hb hCH) hG hb fun _ hβ hl ↦
      .mix_left (limits_mem aleph2In_mem) (ZFSet.mem_sep.mpr ⟨hβ, hl⟩)

end TopologyByExample.Forcing.SplittingLimit
