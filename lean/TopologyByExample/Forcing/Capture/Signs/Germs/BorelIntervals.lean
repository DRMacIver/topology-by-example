/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.AnswerCuts
public import TopologyByExample.Forcing.Capture.Signs.Germs.BorelLimit

/-!
# Borel projections of variables on all intervals

Induct on the upper endpoint of the interval. At limits, work along
a common sequence of cuts chosen for the whole graph. At successors,
use the prescribed step map and the shorter projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureLocate CaptureFrame CaptureWide CaptureProjection

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {i j δ f o Y E X S : ZFSet.{u}} {K : C.Iter f δ} {L : LabelPlan K o Y E}
  {I : C.Iter f i} {J : C.Iter f j} {ho : o ⊆ i} {hij : i ⊆ j} {hj : j ⊆ δ}

/-- At a limit every chart image admits a Borel restriction of the actual
projected graph. -/
theorem BorelSteps.limit (B : BorelSteps L X S) (D : BorelBefore L X S J hj)
    (P : L.Projection I J ho hij hj) (hi : i ∈ j) (hl : ∀ k ∈ j, insert k k ∈ j) :
    BorelVariables X S P.map := by
  rintro v hv hb ⟨U, hu⟩
  obtain ⟨G, W, hg, hw, rfl⟩ := Product.exists_eq_joint hu
  have hJ := B.kept j J hj
  have hsub := B.pool _ J (fun _ h ↦ hij (ho h)) hj
  obtain ⟨A, he⟩ := hv.events B.base.mem_S B.base.domain
  have ha := he.named hb B.base B.sections
  obtain ⟨x, c, hseed⟩ := answer_cuts B.base hsub he ha hi hl hJ.sound hJ.safe
    (pattern_of_generic (C := C) hw)
  have hh : M.carrier ⊆ (M.extend _ hu).carrier := subset_genericExtension _ hu.one_mem
  have h := B.base.lift hh
  exact PartialGraph.charts_cover h
    ((P.internal B.base.mem_S hv).graph B.base.mem_S B.base.domain ⟨_, hu⟩) fun m hm b hb ↦ by
      rw [← B.base.absolute h hm] at hb
      rw [tuples_ext hh B.base.mem_X hm]
      exact B.chart D P hi hv he ha hg hw hu c hm hb (hseed m hm b hb)

/-- One-step Borel projection suffices on all intervals. -/
theorem BorelSteps.interval (B : BorelSteps L X S)
    (P : L.Projection I J ho hij hj) : BorelVariables X S P.map := by
  induction j using ZFSet.inductionOn generalizing i with
  | h j ih =>
    rcases I.ord.eq_or_mem_of_subset J.ord hij with rfl | hi
    · exact P.borel_self X S
    have D : BorelBefore L X S J hj :=
      fun {_ k} I N ho h hk ↦ ih k hk (L.projection I N ho h
        (fun _ e ↦ hj (J.ord.isTransitive _ hk e)))
    by_cases hs : ∃ m, j = insert m m
    · obtain ⟨m, rfl⟩ := hs
      exact B.successor P D hi
    refine B.limit D P hi fun k hk ↦ ?_
    have hsub : insert k k ⊆ j := fun _ e ↦ (ZFSet.mem_insert_iff.mp e).elim
      (fun e ↦ e ▸ hk) (fun e ↦ J.ord.isTransitive _ hk e)
    exact ((ZFSet.isOrdinal_succ (J.ord.mem hk)).eq_or_mem_of_subset J.ord hsub).resolve_left
      fun e ↦ hs ⟨k, e.symm⟩

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
