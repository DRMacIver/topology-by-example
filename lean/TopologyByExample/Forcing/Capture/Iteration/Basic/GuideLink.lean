/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.LastProjection
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideTable
public import TopologyByExample.Forcing.Capture.Iteration.Basic.AppendRow
public import TopologyByExample.Forcing.Capture.Iteration.Basic.MixGuide

/-!
# A common successor construction for covered orders

Every row of a guided iteration is obtained by comparing names by
forced inclusion. If each guide names a family closed under intersection,
the comparison row is legal and allows mixing. In each extension we
can recover the iterand from the cover used there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G : Set ZFSet.{u}}
  {j f X p q t n e a b : ZFSet.{u}} {I : C.Iter f (insert j j)}
  {hg : IsGeneric I.prev.poset G} {Q : ForcingPoset (M.extend _ hg).carrier}

/-- A table implementing the last row of an iteration. -/
structure GuideLink (I : C.Iter f (insert j j)) (W : I.prev.poset.Name) (X : ZFSet.{u}) :
    Prop where
  table : GuideTable I.prev.poset W X wide
  eq : apply f j = row M.carrier I.prev.poset.P I.prev.poset.le X wide

/-- The law at the next coordinate follows from closure at every guide. -/
theorem Iter.law_of_guides (J : C.Iter f j) {W : J.poset.Name} (h : GuideTable J.poset W X wide)
    (he : apply f j = row M.carrier J.poset.P J.poset.le X wide) : C.Law f j :=
  J.law_of_table he h.names.name fun _ _ _ hn hξ hη ↦ h.meet hn hξ hη

/-- The local form of the law, before the next coordinate has been added. -/
theorem Iter.law_appended_of_guides (J : C.Iter f j) {W : J.poset.Name} {T y : ZFSet.{u}}
    (hf : ZFSet.IsFunc j T f) (hy : y ∈ M.carrier) (hyt : y ∈ T)
    (h : GuideTable J.poset W X wide) (he : y = row M.carrier J.poset.P J.poset.le X wide) :
    C.Law (CaptureTraces.append j f y) j :=
  J.law_appended_of_table hf hy hyt he h.names.name fun _ _ _ hn hξ hη ↦ h.meet hn hξ hη

namespace GuideLink

variable {W : I.prev.poset.Name} (B : GuideLink I W X)
include B

theorem mixes : Mixes I.prev := by
  intro n hn A hr hnum huniq
  obtain ⟨ξ, hξ, h⟩ := B.table.names.mix hn (B.table.encode hn) hr hnum huniq
  have hx := mem_entries.mpr ⟨hn, hξ⟩
  refine ⟨ξ, hξ, fun u hu e he hat ↦ ?_⟩
  rw [Test, Test, B.eq, B.table.names.row_iff hu hx he, B.table.names.row_iff hu he hx]
  exact ⟨fun G hg hug ↦ by rw [h u hu e he hat G hg hug],
    fun G hg hug ↦ by rw [h u hu e he hat G hg hug]⟩

/-- The realization can be chosen after fixing the prefix generic. -/
theorem lastMap (hg : IsGeneric I.prev.poset G) {Q : ForcingPoset (M.extend _ hg).carrier}
    (h : GuideCover Q C.indices (W.eval hg)) : LastMap I X hg Q where
  names := B.table.names
  eq := B.eq
  le _ _ := ⟨fun e ↦ ⟨e.mem_left, e.mem_right, h.order.subset e⟩,
    fun ⟨hp, hq, e⟩ ↦ (h.order.le_iff hp hq).mpr e⟩
  condition _ he := by
    obtain ⟨n, hn, i, hi, rfl⟩ := ZFSet.mem_prod.mp he
    exact h.subset hn (B.table.table.valid hn hi hg)
  entry _ hp := by
    obtain ⟨n, hn, ht⟩ := h.cover hp
    obtain ⟨i, hi, he⟩ := B.table.tag hg hn ht
    exact ⟨_, mem_entries.mpr ⟨hn, hi⟩, he⟩

theorem push_tag (h : GuideCover Q C.indices (W.eval hg)) (hn : n ∈ C.indices)
    (hp : p ∈ apply (W.eval hg) n) :
    ∃ i ∈ aleph1In M.carrier, ∀ u ∈ G,
      (B.lastMap hg h).read (push j u (ZFSet.pair n i)) = p := by
  obtain ⟨i, hi, he⟩ := B.table.tag hg hn hp
  exact ⟨i, hi, fun u hu ↦ ((B.lastMap hg h).read_push (I.prev.mem_iff.mp (hg.subset hu))
    (mem_entries.mpr ⟨hn, hi⟩)).trans he⟩

end GuideLink

end TopologyByExample.Forcing.CaptureIteration.Plan
