/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.GroupingStep
public import TopologyByExample.Forcing.Miller.ReflectGrouping
public import TopologyByExample.Forcing.Bridge.MillerPrinciples

/-!
# The grouping principle in the Miller extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel MillerGrouping

/-- Under CH the full iteration satisfies the grouping principle,
given the single-step generics over its initial segments. -/
theorem millerIter_grouping (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (millerIterPoset M) G)
    (hstage : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ H,
      ∃ hH : IsGeneric (millerPoset (millerReflectStage M hG hα).carrier) H,
        ((millerReflectStage M hG hα).extend _ hH).carrier ⊆ (M.extend _ hG).carrier) :
    MillerGroupingIn (M.extend _ hG).carrier := by
  intro D hd hsmall h
  obtain ⟨α, hα, href⟩ := millerReflect_grouping M hCH hG hd hsmall h
  obtain ⟨H, hH, hsub⟩ := hstage α hα
  have hx := (mem_omegaFunsIn.mp
    (millerReal_mem_omegaFunsIn (millerReflectStage M hG hα) hH)).1
  refine ⟨_, hsub (records_mem hx), records_infinite hH, fun d hd ↦ ?_⟩
  obtain ⟨E, he, hes, _, hi⟩ := href d hd
  obtain ⟨a, ha, hb⟩ := miller_records_grouping hH he hi
  exact ⟨a, hes ha, hb⟩

end TopologyByExample.Forcing
