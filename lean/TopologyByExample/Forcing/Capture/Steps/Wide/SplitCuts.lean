/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.PointRows
public import TopologyByExample.Forcing.Capture.Steps.Wide.EarlierTask
public import TopologyByExample.Forcing.Capture.Steps.Wide.LocalRules
public import TopologyByExample.Forcing.Capture.Steps.Wide.RequestDomain

/-!
# Splitting by one family throughout the iteration

For splitting by given rows it suffices to check proper nonzero
prefixes in their own preparations. An infinite set of natural
numbers is a calendar request. At a late enough occurrence it belongs
to that prefix extension, and the witness there works in the full
extension because the first uncountable ordinal is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureTraces CaptureIteration CaptureSmall
open CaptureIteration.Plan

variable {M : CTM.{u}} {B Z X d U f : ZFSet.{u}} {α : Requirement.{u}}
  {G H : Set ZFSet.{u}} {hg : IsGeneric (prep (aleph2In_mem (M := M.carrier)) true) G}

/-- The sign rows split in each proper nonempty prefix with the
preparation restricted to that prefix. -/
def SplitCuts (M : CTM.{u}) (α : Requirement.{u}) (B Z X U : ZFSet.{u}) : Prop :=
  ∀ i, ∀ hi : i ∈ aleph2In M.carrier, ∅ ∈ i →
    ∀ G, ∀ hg : IsGeneric (prep (trans aleph2In_mem hi) true) G, ∀ f,
    ∀ s : LocalizedSequence hg (isOrdinal_aleph2In.mem hi) α B Z X f,
    ∀ H, ∀ hh : IsGeneric s.iter.poset H, SplitsAt ((M.extend _ hg).extend _ hh).carrier U

/-- Test only the cuts where a row is chosen. -/
theorem SplitCuts.final (hU : SplitCuts M α B Z X U)
    (r : LocalRules (aleph2In_mem (M := M.carrier)) isOrdinal_aleph2In α B Z X)
    (hb : B ∈ M.carrier) (hx : X ∈ M.carrier)
    (hf : Full M.carrier X) (hl : Localizes M.carrier M.carrier X)
    (h : GroundCalendar M.carrier (domain M.carrier) true d) (hCH : CHIn M.carrier)
    (s : LocalizedSequence hg isOrdinal_aleph2In α B Z X f) (hh : IsGeneric s.iter.poset H) :
    SplitsAt ((M.extend _ hg).extend _ hh).carrier U := by
  intro A ha hi
  have hc := s.localizing.here.ccc
  have hs : A ⊆ domain M.carrier :=
    fun _ hm ↦ domain.requests (indices_subset (omega_subset_aleph1In (hi.1 hm)))
  obtain ⟨j, hj, hj₀, hk, ha', hac, -⟩ := h.exhaust_earlier hCH hg s.iter
    s.toPreparedSequence.earlierRows hc hh ha hs
    (omega_subset_alephNatIn 2 (ZFSet.omega_succ ZFSet.omega_zero))
  have hjs := s.iter.ord.isTransitive _ hj
  have p := r.localize hb hx hf hl hjs (s.toPreparedSequence.stage hb hj)
  obtain ⟨δ, hδ, he⟩ := hU _ hj (hj₀ (ZFSet.mem_insert _ _)) _ _ _ p _ hk A ha' hi
  refine ⟨δ, ?_, he⟩
  rw [← hac.aleph1, ccc_aleph1In_eq _ _ (s.localizing.previous j hj).ccc
    (s.iter.project_generic _ hjs hh)] at hδ
  rwa [ccc_aleph1In_eq _ _ hc hh]

end TopologyByExample.Forcing.CaptureWide
