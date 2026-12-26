/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.SuccessorPasses

/-!
# The signs pass at every stage of a good model

Induction over the stages belonging to a good model, from the cases of a limit stage and
of a successor stage whose order is covered by the guides of the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel Elementary CaptureFrame CaptureSmall CaptureIteration CapturePatterns
open CaptureIteration.Plan GuidedIter

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {i j f e T θ : ZFSet.{u}} {c : ColumnSetup M}
  {hj : j ∈ aleph2In M.carrier} {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
  {s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f}
  {L : LabelBook c e s.iter T} {a : GoodModel M (trans aleph2In_mem hj) hg θ}

/-- An ordinal which is not a limit is the successor of one of its elements, and this
element belongs to every elementary submodel containing the ordinal. -/
private theorem eq_insert {k : ZFSet.{u}} (hi : i.IsOrdinal) (hk : k ∈ i) (h : insert k k ∉ i) :
    i = insert k k := by
  have hs : insert k k ⊆ i := fun x hx ↦
    (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hk) (hi.isTransitive _ hk ·)
  exact (((ZFSet.isOrdinal_succ (hi.mem hk)).subset_iff_eq_or_mem hi).mp hs).resolve_right h |>.symm

/-- The signs at the height of a good model pass at every stage of the model. -/
theorem BookModel.passesAt (b : BookModel hj s L a)
    (h : Check.Graded c.S (tests M.carrier c.X c.S) (a.K ∩ tests M.carrier c.X c.S) c.S
      (apply c.signs a.height))
    (hlim : ∀ {i : ZFSet.{u}} (I : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f i),
      i ∈ a.K₀ → i ⊆ j → i ≠ ∅ → (∀ k ∈ i, insert k k ∈ i) →
      (∀ k ∈ a.K₀, ∀ hk : k ∈ i, PassesAt c e a (I.stage _ hk)) → PassesAt c e a I)
    (hsucc : ∀ {i : ZFSet.{u}}, i ∈ j → i ∈ a.K₀ →
      ∀ J : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f (insert i i),
        PassesAt c e a J.prev → PassesAt c e a J) :
    ∀ i, i.IsOrdinal → i ∈ a.K₀ → i ⊆ j →
      ∀ I : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f i, PassesAt c e a I := by
  intro i
  induction i using ZFSet.inductionOn with
  | _ i ih =>
  intro ho hi hij I
  by_cases h0 : i = ∅
  · subst h0
    exact b.passesAt_zero I hi h
  by_cases hl : ∀ k ∈ i, insert k k ∈ i
  · exact hlim I hi hij h0 hl fun k hk hki ↦
      ih k hki (ho.mem hki) hk (fun _ h ↦ hij (ho.isTransitive _ hki h)) _
  push Not at hl
  obtain ⟨k, hki, hn⟩ := hl
  have hko := ho.mem hki
  obtain rfl := eq_insert ho hki hn
  have hk : k ∈ a.K₀ := by
    have he : ZFSet.sUnion (insert k k) = k := ZFSet.ext fun x ↦
      ⟨fun hx ↦ by
        obtain ⟨y, hy, hx⟩ := ZFSet.mem_sUnion.mp hx
        exact (ZFSet.mem_insert_iff.mp hy).elim (· ▸ hx) (hko.isTransitive _ · hx),
      fun hx ↦ ZFSet.mem_sUnion.mpr ⟨k, ZFSet.mem_insert _ _, hx⟩⟩
    exact he ▸ a.hK₀.toElemModel.sUnion_mem hi
  exact hsucc (hij hki) hk I (ih k hki hko hk (fun _ h ↦ hij (ho.isTransitive _ hki h)) _)

end TopologyByExample.Forcing.CaptureWide
