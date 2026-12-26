/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.MarkedCuts
public import TopologyByExample.Forcing.Capture.Signs.Stages.AllStages
public import TopologyByExample.Forcing.Capture.Signs.Stages.BookExams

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

/-- The two estimates for the signs at the height of a good model which do not follow from
the estimates for a single step: a limit stage, and a step whose order is covered by the
guides of the model. -/
structure CarriesSigns {G : Set ZFSet.{u}} {j f e T θ : ZFSet.{u}} {c : ColumnSetup M}
    (hj : j ∈ aleph2In M.carrier) {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
    (s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f)
    (L : LabelBook c e s.iter T) (a : GoodModel M (trans aleph2In_mem hj) hg θ) : Prop where
  /-- The signs pass at a limit stage if they pass at the earlier stages of the model. -/
  limit : ∀ {i : ZFSet.{u}} (I : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f i),
    i ∈ a.K₀ → i ⊆ j → i ≠ ∅ → (∀ k ∈ i, insert k k ∈ i) →
    (∀ k ∈ a.K₀, ∀ hk : k ∈ i, PassesAt c e a (I.stage _ hk)) → PassesAt c e a I
  /-- The signs pass at the next stage if the guides of the model cover the order. -/
  covered : ∀ {i : ZFSet.{u}}, i ∈ j → i ∈ a.K₀ →
    ∀ J : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f (insert i i),
    PassesAt c e a J.prev → ∀ {W R Z : J.prev.poset.Name} {X : ZFSet.{u}},
    apply T i = ZFSet.pair W.code (ZFSet.pair R.code (ZFSet.pair Z.code X)) →
    ∀ {y : Set ZFSet.{u}} (hy : IsGeneric J.poset y)
      {Q : ForcingPoset ((M.extend _ hg).extend _ (J.prev_generic hy)).carrier},
    GuideCover Q (aleph1In M.carrier) (W.eval (J.prev_generic hy)) →
    (∀ p ∈ Q.P, ∃ k ∈ a.K₀, k ∈ aleph1In M.carrier ∧
      p ∈ apply (W.eval (J.prev_generic hy)) k) →
    c.Passing ((M.extend _ hg).extend _ hy) (genericSubmodel J.poset a.K y) e (insert i i)
      a.height

/-- The signs split at every cut, given the steps of the iteration and the two estimates
for good models containing one further parameter `U`. -/
theorem splitCuts_of_steps (c : ColumnSetup M) (K : StepKind.{u})
    (hsol : ∀ {G : Set ZFSet.{u}} {j f e : ZFSet.{u}} (hj : j ∈ aleph2In M.carrier)
      {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
      (_ : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input
        c.X f), e ∈ M.carrier → IsInjection j (aleph1In M.carrier) e → ∀ i ∈ j,
      ∀ J : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f (insert i i), ∀ W R Z,
        K.Named c e J W R Z → StepNames c e J W R Z)
    (hex : ∀ {G : Set ZFSet.{u}} {j f e : ZFSet.{u}} (hj : j ∈ aleph2In M.carrier)
      {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
      (_ : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input
        c.X f), e ∈ M.carrier → ∀ i ∈ j,
      ∀ J : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f (insert i i),
        ∃ W R Z, K.Named c e J W R Z)
    (hsigns : ∀ {G : Set ZFSet.{u}} {j f e T : ZFSet.{u}} (hj : j ∈ aleph2In M.carrier)
      {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
      (s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f)
      (L : LabelBook c e s.iter T), e ∈ M.carrier → IsInjection j (aleph1In M.carrier) e →
      ∃ U ∈ (M.extend _ hg).carrier, ∀ θ, ∀ a : GoodModel M (trans aleph2In_mem hj) hg θ,
        BookModel hj s L a → U ∈ a.K → CarriesSigns hj s L a) :
    SplitCuts M c.requirement (rows M) c.input c.X c.signs := by
  intro j hj _ G hg f s H hh
  obtain ⟨e, he, hin⟩ := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hj
  obtain ⟨T, hT, ⟨L⟩⟩ := exists_labelBook s he K (hsol hj s he hin) (hex hj s he)
  obtain ⟨U, hU, hsign⟩ := hsigns hj s L he hin
  let A : ZFSet.{u} := ZFSet.pair c.X (ZFSet.pair c.S (ZFSet.pair c.spec.w (ZFSet.pair c.spec.q
    (ZFSet.pair c.spec.H (ZFSet.pair c.m (ZFSet.pair (seeds M.carrier c.X c.S)
      (ZFSet.pair PartitionTight.primSet (ZFSet.pair f (ZFSet.pair T (ZFSet.pair L.Y
        (ZFSet.pair L.books (ZFSet.pair j U))))))))))))
  have up {x : ZFSet.{u}} (hx : x ∈ M.carrier) : x ∈ (M.extend _ hg).carrier :=
    subset_genericExtension _ hg.one_mem hx
  have hA : A ∈ (M.extend _ hg).carrier :=
    pair_mem (up c.base.mem_X) (pair_mem (up c.base.mem_S) (pair_mem (up c.spec.vertices)
      (pair_mem (up c.spec.num) (pair_mem (up c.spec.rows) (pair_mem (up c.numbering.mem)
        (pair_mem (up c.base.seeds_mem) (pair_mem PartitionTight.primSet_mem
          (pair_mem s.mem (pair_mem hT (pair_mem L.plan.alphabets (pair_mem L.books_mem
            (pair_mem (up (trans aleph2In_mem hj)) hU))))))))))))
  refine s.splitsAt_markers hj hh c.initial.ch c.base c.origin c.schedule he hin hA
    (T := ∅) (empty_mem _) ?_
  intro θ a he' hf hA' _ _ hm hg'
  obtain ⟨hX, h1⟩ := a.hK.unpair hA'
  obtain ⟨hS, h2⟩ := a.hK.unpair h1
  obtain ⟨hw, h3⟩ := a.hK.unpair h2
  obtain ⟨hq, h4⟩ := a.hK.unpair h3
  obtain ⟨hH, h5⟩ := a.hK.unpair h4
  obtain ⟨hmm, h6⟩ := a.hK.unpair h5
  obtain ⟨hs, h7⟩ := a.hK.unpair h6
  obtain ⟨hprim, h8⟩ := a.hK.unpair h7
  obtain ⟨hff, h9⟩ := a.hK.unpair h8
  obtain ⟨hT', h10⟩ := a.hK.unpair h9
  obtain ⟨hY, h11⟩ := a.hK.unpair h10
  obtain ⟨hE, h12⟩ := a.hK.unpair h11
  obtain ⟨hjj, hU'⟩ := a.hK.unpair h12
  have hj' := (a.inter_ground _).mp ⟨hjj, trans aleph2In_mem hj⟩
  have b : BookModel hj s L a :=
    { forcing := hf, vertices := hX, space := hS, number := hw, device := hq, schedule := hH
      stems := hmm, seeds := hs, primitives := hprim, ground := he, inj := hin, stages := he'
      cut := hj', book := hff, table := hT', alphabets := hY, exams := hE, markers := hm }
  have h := hsign θ a b hU'
  exact b.passesAt hg' h.limit (fun hi hi' J hJ ↦ b.passesAt_succ hi hi' J hJ
    (h.covered hi hi' J hJ)) j (isOrdinal_aleph2In.mem hj) hj' (fun _ h ↦ h) s.iter H hh

end TopologyByExample.Forcing.CaptureWide
