/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Guided
public import TopologyByExample.Forcing.Iteration.Iterand.Basic
public import TopologyByExample.Forcing.NoNewReals.Induct
import TopologyByExample.Forcing.Capture.Mixed.Masters.Tower
import TopologyByExample.Forcing.Capture.Mixed.Pictures.Common
import TopologyByExample.Forcing.Capture.Mixed.Pictures.Reserve

/-!
# Iterating guided markings without adding reals

Use product masters along towers for the auxiliary models. For the first model,
take the set of names of conditions obtained by fusion in a reference extension.
Reservation gives a lower bound for the same names in every suitable extension.
This is exactly the common names criterion for uniform extension of filters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open NoNewReals CaptureMarks ProperIteration

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {R : ForcedPosetData M P}
  {κ o : ZFSet.{u}} {S : CSIterSpec M κ}

/-- A marking poset has masters along chains of models. -/
theorem CaptureMarks.Guided.chainProper (h : Guided M P) : ChainProper P := by
  obtain ⟨Q, A, hs, hf, rfl⟩ := h
  constructor
  · intro p q hpq hqp
    obtain ⟨a, F, rfl⟩ := unpack hpq.mem_left
    obtain ⟨b, H, rfl⟩ := unpack hpq.mem_right
    obtain ⟨ha, hF⟩ := (pack_le.mp hpq).2.2
    obtain ⟨hb, hH⟩ := (pack_le.mp hqp).2.2
    have he : b = a := ZFSet.ext fun _ ↦ ⟨fun hx ↦ ha hx, fun hx ↦ hb hx⟩
    have hf : H = F := ZFSet.ext fun _ ↦ ⟨fun hx ↦ hF hx, fun hx ↦ hH hx⟩
    rw [he, hf]
  · intro θ T p ht _ hc hp hpt
    obtain ⟨q, hq, hm⟩ := hs.chain hf ht hc hp hpt
    exact ⟨q, hq, fun K hK ↦ (hm K hK).basic⟩

/-- Reservation in a reference extension provides common names. -/
theorem CaptureLift.Marking.common (hr : CaptureLift.Marking R) :
    CommonNames P (fun _ hg ↦ R.eval hg) Further := by
  intro C θ θ' K N g G₀ σ hn hc hv hK hN hi hu ht h₀ hσ hx
  have hf : Quiet P := fun _ hg ↦ ⟨subset_genericExtension _ hg.one_mem, hn _ hg⟩
  obtain ⟨T, he⟩ := hr.scope hf hc hv hK hN hi hu ht
  simp only [he G₀ h₀] at hx ⊢
  obtain ⟨X, Q, hX, hs⟩ := T.reference h₀ hσ hx
  refine ⟨X, hX.names_mem, hX.names_sub, hs, fun _ hx ↦ hX.conditions h₀ hx,
    fun _ hd hs hd' ↦ hX.meets h₀ hd hs hd', ?_⟩
  intro G hG
  rw [he G hG]
  obtain ⟨p, hp, hb⟩ := hX.lower hG
  exact ⟨p, hp, fun _ hx ↦ (poset_le.mp (hb _ hx)).2.2⟩

/-- Countable support iterations of guided markings add no countable subsets
of old sets. The guide and the family may vary with the stage and the generic. -/
theorem CaptureMarks.noNew_of_guided (ht : TopName S o) (hp : CSIterAllProper M S)
    (hm : Supplies S Guided) : NoNew (full S) := by
  have h : ChainIter S o :=
    ⟨ht, hp, fun c hc G hG ↦
      ChainMasters.withParams (hm.stage c hc G hG).chainProper.masters⟩
  refine FusionIter.noNew (h.fusion_of_uniform ?_) (ZFSet.mem_insert _ _)
  intro c hc θ K
  have hs : UniformStage S o c Further := by
    refine ⟨ht, hp, pure_further, fun h h' ↦ h.trans h', ?_, ?_⟩
    · intro h G hG p q
      obtain ⟨Q, A, hs, -, he⟩ := hm.stage c h G hG
      simp only [he]
      exact poset_le
    · intro h
      exact CaptureLift.Marking.common (R := csIterStageQ M S h) (hm.stage c h)
  intro θ₁ N g p hn
  exact hs.extendsFilters hc hn

end TopologyByExample.Forcing
