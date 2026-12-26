/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SignedStep.StageReady

/-!
# The signs pass at a successor stage

Suppose that the signs at the height of a good model pass at the stage `i`. The step at
`i` either carries them to the next stage itself or has its order covered by the guides
of the model. In the first case the exams at the next stage are exams of the iterated
generic submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel Elementary CaptureFrame CaptureSmall CaptureIteration CapturePatterns
open CaptureIteration.Plan GuidedIter CaptureStart

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {i j f e T θ : ZFSet.{u}} {c : ColumnSetup M}
  {hj : j ∈ aleph2In M.carrier} {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
  {s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f}
  {L : LabelBook c e s.iter T} {a : GoodModel M (trans aleph2In_mem hj) hg θ}

private theorem tests_congr {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (h : V = W) (X S : ZFSet.{u}) : tests V X S = tests W X S := by
  subst h
  rfl

/-- The signs pass at the next stage, provided that they pass there whenever the guides
of the model cover the order. -/
theorem BookModel.passesAt_succ (b : BookModel hj s L a) (hi : i ∈ j) (hi' : i ∈ a.K₀)
    (J : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f (insert i i))
    (h : PassesAt c e a J.prev)
    (halg : ∀ y, ∀ hy : IsGeneric J.prev.poset y,
      tests ((M.extend _ hg).extend _ hy).carrier c.X c.S ∈ genericSubmodel J.prev.poset a.K y)
    (hcov : ∀ {W R Z : J.prev.poset.Name} {X : ZFSet.{u}},
      apply T i = ZFSet.pair W.code (ZFSet.pair R.code (ZFSet.pair Z.code X)) →
      ∀ {y : Set ZFSet.{u}} (hy : IsGeneric J.poset y)
        {Q : ForcingPoset ((M.extend _ hg).extend _ (J.prev_generic hy)).carrier},
      GuideCover Q (aleph1In M.carrier) (W.eval (J.prev_generic hy)) →
      (∀ p ∈ Q.P, ∃ k ∈ a.K₀, k ∈ aleph1In M.carrier ∧
        p ∈ apply (W.eval (J.prev_generic hy)) k) →
      c.Passing ((M.extend _ hg).extend _ hy) (genericSubmodel J.poset a.K y) e (insert i i)
        a.height) : PassesAt c e a J := by
  intro y hy
  have hjo := isOrdinal_aleph2In.mem hj
  have hjM : j ∈ M.carrier := trans aleph2In_mem hj
  have hsub : i ⊆ j := hjo.isTransitive _ hi
  have hin : insert i i ⊆ j := fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (· ▸ hi) (hsub ·)
  have hii : insert i i ∈ a.K₀ := a.hK₀.toElemModel.insert hi' hi'
  have hv : FixedCounts M.carrier (M.extend _ hg).carrier :=
    ⟨subset_genericExtension _ hg.one_mem, CapturePatterns.noNew hjM true _ hg⟩
  have hy' := J.prev_generic hy
  obtain ⟨W, R, Z, X, ht, hn, B, -⟩ := L.names i hi J hin
  obtain ⟨Q, sc⟩ := hn.column _ hy'
  have r := b.ready hi hi' J ht B h hy' (halg _ hy') sc.cover
  have hp := b.stage hi' hsub J.prev
  have hcc : HasCCC _ J.prev.poset := (s.localizing.cut J.prev hsub).here.ccc
  rcases sc.crosses r with hc | hc
  · have hQ' : GuideCover Q (widePlan hg hjo).indices (W.eval hy') := by
      change GuideCover Q (aleph1In (M.extend _ hg).carrier) _
      rw [hv.aleph1]
      exact sc.cover
    have hX := (a.hK.unpair (a.hK.unpair (a.hK.unpair
      (ht ▸ a.hK.toElemModel.lookup b.table (a.ground_sub hi'))).2).2).2
    have hpass := hc _ (B.last_generic hy hQ')
    have hE := B.extension_eq hy hQ'
    have ht' : tests ((M.extend _ hg).extend _ hy).carrier c.X c.S =
        tests (((M.extend _ hg).extend _ hy').extend _ (B.last_generic hy hQ')).carrier
          c.X c.S := tests_congr hE _ _
    have hS : c.S ∈ (((M.extend _ hg).extend _ hy').extend _ (B.last_generic hy hQ')).carrier :=
      subset_genericExtension _ (B.last_generic hy hQ').one_mem r.here.base.mem_S
    rw [ColumnSetup.Passing, ht']
    refine hpass.sub fun E hE' ↦ ?_
    obtain ⟨hE₁, hE₂⟩ := ZFSet.mem_inter.mp hE'
    refine ZFSet.mem_inter.mpr ⟨?_, hE₂⟩
    refine B.subset_mem_iterated hy hQ' (b.stage hii hin J) hp a.hK.countable hcc sc.ccc
      r.forcing (a.ground_sub hi') hX a.entries_mem b.space hE₁ ?_
    exact ((mem_powersetIn hS).mp (ZFSet.mem_sep.mp hE₂).1).2
  refine hcov ht hy sc.cover fun p hp' ↦ ?_
  obtain ⟨k, hk, hk1, hpk⟩ := hc p hp'
  have hk' := hp.trace hcc hy' (subset_genericExtension _ hg.one_mem aleph1In_mem) ▸
    ZFSet.mem_inter.mpr ⟨hk, hk1⟩
  exact ⟨k, (a.inter_ground k).mp ⟨(ZFSet.mem_inter.mp hk').1, trans aleph1In_mem hk1⟩, hk1, hpk⟩

end TopologyByExample.Forcing.CaptureWide
