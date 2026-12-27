/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Answers
public import TopologyByExample.Forcing.Capture.Iteration.Pure.GuideDecisions
public import TopologyByExample.Forcing.Capture.Iteration.Pure.GuideTag
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Slice
public import TopologyByExample.Forcing.Model.Elements

/-!
# Pure decisions for a successor chosen in the prefix extension

The last forcing needs a decision at any prescribed guide. Given a
decision on the pulled event, choose a tag for its condition and attach
it to a suitable prefix. In the negative case the two slices together
cover every generic, so refuting the first slice forces the other.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel CapturePatterns CaptureEvents

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G : Set ZFSet.{u}}
  {j f X p q t n : ZFSet.{u}} {I : C.Iter f (insert j j)}
  {hg : IsGeneric I.prev.poset G} {Q : ForcingPoset (M.extend _ hg).carrier}

variable {T E s y : ZFSet.{u}} {π : ZFSet.{u} → ZFSet.{u}}

private theorem witness_of_tag (D : DenseMap (I.quotient I.prev hg) Q π)
    (hn : n ∈ C.indices) (hsn : ZFSet.pair j n ∈ s) (hT : T ∈ M.carrier)
    (ht : t ∈ T) (hE : Code I.augmented T E)
    (hy : y ∈ (C.sys.tail I.mem).P) (hys : y ⊆ s)
    (he : ∃ i ∈ aleph1In M.carrier, ∀ u ∈ G, π (push j u (ZFSet.pair n i)) = p)
    (hf : CaptureEvents.Forces Q (D.pull T (I.slice y T E)) p t) :
    I.Witness j G s E t := by
  obtain ⟨q, hq, hu, hm, hf'⟩ := D.match_of_tag hn hsn hT ht (I.slice_code hy hT hE) he hf
  exact ⟨_, hq, hu, hm, y, hy, hys, I.forces_of_slice hE hf'⟩

/-- Any dense presentation with decisions at each guide supplies answers. -/
theorem Answers.of_guides (hc : C.Sound f (insert j j))
    (h : ∀ G, ∀ hg : IsGeneric I.prev.poset G, ∃ Q : ForcingPoset (M.extend _ hg).carrier,
      ∃ π, DenseMap (I.quotient I.prev hg) Q π ∧ ∀ n ∈ C.indices, ∃ R,
        GuideDecisions Q R ∧ ∀ p ∈ Q.P, R p → ∃ i ∈ aleph1In M.carrier, ∀ u ∈ G,
          π (push j u (ZFSet.pair n i)) = p) : Answers I.prev I := by
  intro s hs G hg T E t hT ht hE
  obtain ⟨n, hn, hsn⟩ := hs.value I.last_mem (ZFSet.mem_irrefl _)
  obtain ⟨A, D⟩ := I.decision hE.mem (trans hT ht)
  obtain ⟨y, hy, hys, hd⟩ := (hs.tail I.prev.mem I.mem (subset_insert_self _)).spans D hc
  obtain ⟨Q, π, L, hl⟩ := h G hg
  obtain ⟨_, hdec, htag⟩ := hl n hn
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hN := opposite_code I.augmented hT hE.mem
  have hYes := L.pull_code (hv hT) (hv (I.slice_code hy hT hE).mem)
  have hNo := L.pull_code (hv hT) (hv (I.slice_code hy hT hN).mem)
  obtain ⟨p, hp, hr, hf | hf⟩ := hdec (hv hT) hYes ht
  · exact .inl (witness_of_tag L hn hsn hT ht hE hy hys (htag p hp hr) hf)
  refine .inr (witness_of_tag L hn hsn hT ht hN hy hys (htag p hp hr)
    ((CaptureEvents.forces_iff (M := M.extend _ hg) hNo (hv (trans hT ht))).mpr ?_))
  intro K hk hpk
  have ha := I.from_quotient I.prev (subset_insert_self _) hg (L.inverse_generic hk)
  exact (L.happens_pull hk ht).mpr ((D.slices ha hy hd hT ht hE).resolve_left
    fun h ↦ hf.false hYes hk.toIsFilter hpk ((L.happens_pull hk ht).mpr h))

/-- At a link it suffices to decide events in the chosen extension order. -/
theorem GuideLink.answers {W : I.prev.poset.Name} (B : GuideLink I W X)
    (h : ∀ G, ∀ hg : IsGeneric I.prev.poset G, ∃ Q : ForcingPoset (M.extend _ hg).carrier,
      GuideCover Q C.indices (W.eval hg) ∧
      ∀ n ∈ C.indices, GuideDecisions Q fun p ↦ p ∈ apply (W.eval hg) n)
    (hc : C.Sound f (insert j j)) : Answers I.prev I := by
  refine Answers.of_guides hc fun G hg ↦ ?_
  obtain ⟨Q, hq, hd⟩ := h G hg
  exact ⟨Q, _, (B.lastMap hg hq).dense, fun n hn ↦
    ⟨_, hd n hn, (B.guideTags hg hq hn).tag⟩⟩

end Plan

end TopologyByExample.Forcing.CaptureIteration
