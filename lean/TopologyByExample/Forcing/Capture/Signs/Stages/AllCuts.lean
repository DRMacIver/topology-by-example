/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Wide.MarkedCuts
public import TopologyByExample.Forcing.Capture.Signs.Stages.BookExams
public import TopologyByExample.Forcing.Capture.Signs.Stages.CoveredStep

/-!
# The signs split at every cut of the iteration

A good model containing the parameters of the iteration carries the signs at its height
through every stage. So the signs split at each cut, and the iteration gives the required
model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel Elementary CaptureFrame CaptureSmall CaptureIteration CapturePatterns
open CaptureIteration.Plan GuidedIter

variable {M : CTM.{u}}

/-- The signs split at every cut if every step has a certificate of the kind `K`, and every
such certificate gives an order with the properties of a step. -/
theorem splitCuts_of_steps (c : ColumnSetup M) (K : StepKind.{u})
    (hsol : ∀ {V : CTM.{u}} {e i I W : ZFSet.{u}}, Prefix M V c.X c.S → W ∈ V.carrier →
      e ∈ M.carrier → IsInjection I (aleph1In M.carrier) e → i ∈ M.carrier → i ⊆ I → i ∈ I →
      K.Solves c V e i W)
    (hex : ∀ {G : Set ZFSet.{u}} {j f e : ZFSet.{u}} (hj : j ∈ aleph2In M.carrier)
      {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
      (_ : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input
        c.X f), e ∈ M.carrier → ∀ i ∈ j,
      ∀ J : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f (insert i i),
        ∃ W R Z, K.Named c e J W R Z) :
    SplitCuts M c.requirement (rows M) c.input c.X c.signs := by
  intro j hj _ G hg f s H hh
  obtain ⟨e, he, hin⟩ := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hj
  obtain ⟨T, hT, ⟨L⟩⟩ := exists_labelBook s he K (fun i hi J W R Z hn ↦ hn.stepNames fun L hh ↦
    have hsub := (isOrdinal_aleph2In.mem hj).isTransitive _ hi
    hsol (s.here (hj := hj) hsub J.prev hh) (W.mem_extend hh) he hin
      (trans (trans aleph2In_mem hj) hi) hsub hi) (hex hj s he)
  obtain ⟨U, hU, hsign⟩ := exists_carriesSigns hj s L
  let A : ZFSet.{u} := ZFSet.pair c.S (ZFSet.pair c.spec.w (ZFSet.pair c.spec.H (ZFSet.pair c.m
    (ZFSet.pair (seeds M.carrier c.X c.S) (ZFSet.pair PartitionTight.primSet (ZFSet.pair T
      (ZFSet.pair L.Y (ZFSet.pair L.books (ZFSet.pair j U)))))))))
  have up {x : ZFSet.{u}} (hx : x ∈ M.carrier) : x ∈ (M.extend _ hg).carrier :=
    subset_genericExtension _ hg.one_mem hx
  have hA : A ∈ (M.extend _ hg).carrier :=
    pair_mem (up c.base.mem_S) (pair_mem (up c.spec.vertices) (pair_mem (up c.spec.rows)
      (pair_mem (up c.numbering.mem) (pair_mem (up c.base.seeds_mem)
        (pair_mem PartitionTight.primSet_mem (pair_mem hT (pair_mem L.plan.alphabets
          (pair_mem L.books_mem (pair_mem (up (trans aleph2In_mem hj)) hU)))))))))
  refine s.splitsAt_markers hj hh c.initial.ch c.base c.origin c.schedule he hin hA
    (T := ∅) (empty_mem _) ?_
  intro θ a he' hf hA' _ _ hm hg'
  obtain ⟨hS, h1⟩ := a.hK.unpair hA'
  obtain ⟨hw, h2⟩ := a.hK.unpair h1
  obtain ⟨hH, h3⟩ := a.hK.unpair h2
  obtain ⟨hmm, h4⟩ := a.hK.unpair h3
  obtain ⟨hs, h5⟩ := a.hK.unpair h4
  obtain ⟨hprim, h6⟩ := a.hK.unpair h5
  obtain ⟨hT', h7⟩ := a.hK.unpair h6
  obtain ⟨hY, h8⟩ := a.hK.unpair h7
  obtain ⟨hE, h9⟩ := a.hK.unpair h8
  obtain ⟨hjj, hU'⟩ := a.hK.unpair h9
  have hj' := (a.inter_ground _).mp ⟨hjj, trans aleph2In_mem hj⟩
  have b : BookModel hj s L a :=
    { forcing := hf, space := hS, number := hw, schedule := hH, stems := hmm, seeds := hs
      primitives := hprim, inj := hin, stages := he', table := hT', alphabets := hY
      exams := hE, markers := hm }
  have h := hsign θ a b hU'
  exact b.passesAt hg' h.limit (fun hi hi' J hJ ↦ b.passesAt_succ hi hi' J hJ
    (h.covered hi hi' J hJ)) j (isOrdinal_aleph2In.mem hj) hj' (fun _ h ↦ h) s.iter H hh

end TopologyByExample.Forcing.CaptureWide
