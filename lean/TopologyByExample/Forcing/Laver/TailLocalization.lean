/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.Tail
import TopologyByExample.Forcing.Laver.TailDensity
import TopologyByExample.Forcing.Laver.TailRead
import TopologyByExample.Forcing.TreeIteration.Schedule

/-!
# The Laver property relative to every initial segment

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

attribute [local instance] laverTreeIteration

/-- Every real added by the iteration can be localized wherever it is bounded by
an earlier real. The list of candidates belongs to the earlier extension, while
the sequence of list sizes is bounded by a real of the original ground model. -/
theorem laverIter_localization (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverIterPoset M) G) : LaverAgreementTail M hG := by
  intro δ hδ N MG f hf g hg
  have := N.model
  have := MG.model
  obtain ⟨⟨σ, hs, hsn, rfl⟩, hff⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨⟨τ, ht, htn, rfl⟩, hgg⟩ := mem_omegaFunsIn.mp hg
  have hd := TreePrefixDense.definable M hδ (TailLocalization.success_def M hδ hs ht)
  obtain ⟨q, hq, _, w, hw, hall⟩ :=
    treeIter_schedule_generic M (ZFSet.mem_insert _ _) hG hG.one_mem hd
      (fun _ _ _ _ _ _ hle h ↦ h.mono hle fun _ _ h' a ↦ a.mono h')
      (fun n _ hu ↦ TailLocalization.dense M hδ hs ht n hu.mem_left)
  exact ⟨w, hw, TailLocalization.read M hδ hG hs ht hsn htn hff hgg hq hw hall⟩

end TopologyByExample.Forcing
