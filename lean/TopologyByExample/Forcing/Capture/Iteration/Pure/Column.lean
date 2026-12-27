/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Presence
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Projection
public import TopologyByExample.Forcing.Capture.Iteration.Pure.CoverCuts
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Seen

/-!
# Finding a pure witness for one member of a cover

For an arbitrary open cover of the final generic points, decide the
union by one antichain. Its active support along the fixed pattern is
countable. At cuts covering this support, a matching condition yields
a witness for a single member of the original cover at some cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CaptureEvents CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j f δ p s t T u U E F A X x : ZFSet.{u}} {I : C.Iter f i} {G : Set ZFSet.{u}}

/-- Two supported truths at the same prefix and pattern hold together at
some generic point of the augmented order. -/
theorem Iter.Seen.together (he : I.Seen s E G t) (hf : I.Seen s F G u)
    (hg : IsGeneric I.poset G) (hs : IsFunction s)
    (hE : E ∈ M.carrier) (hF : F ∈ M.carrier) (ht : t ∈ M.carrier) (hu : u ∈ M.carrier) :
    ∃ H, IsGeneric I.augmented H ∧ Happens E H t ∧ Happens F H u := by
  obtain ⟨p, hp, b, hb, hbs, h₁⟩ := he
  obtain ⟨q, hq, c, hc, hcs, h₂⟩ := hf
  obtain ⟨r, hr, hrp, hrq⟩ := I.aug_compat hs (hg.toIsFilter.compat hp hq) hb hc hbs hcs
  obtain ⟨H, hH, hrH⟩ := exists_generic M I.augmented hr
  exact ⟨H, hH, h₁.truth hE ht hH (hH.upward hrH hrp.mem_right hrp),
    h₂.truth hF hu hH (hH.upward hrH hrq.mem_right hrq)⟩

/-- Reading a nonempty column at some proper cut, using a single antichain
for the union of all columns. -/
theorem Cuts.witness_column (H : Cuts M.carrier i δ x) (I : C.Iter f i)
    (K : C.Iter f δ) (h : i ⊆ δ) (hc : C.Sound f δ)
    (D : K.Decision (presence E) ∅ A) (hE : Code K.augmented T E)
    (hcover : ∀ L, IsGeneric K.augmented L → ∃ t, Happens E L t) (hs : C.Pattern i s)
    (hu : ∀ p w, ZFSet.pair p w ∈ A → w ⊆ s → dom p ⊆ X)
    (hx : ∀ k ∈ X, ∃ n ∈ ZFSet.omega, k ∈ apply x n)
    (hm : Matches i δ s p C.indices) (hd : X \ i ⊆ dom p)
    (hG : IsGeneric K.poset G) (hpg : p ∈ G) :
    ∃ n ∈ ZFSet.omega, ∃ t ∈ T, K.Witness (apply x n) (C.project (apply x n) G) s E t := by
  obtain ⟨y, hy, hys, hd'⟩ := (hs.tail I.mem K.mem h).spans D hc
  obtain ⟨q, hqg, w, ha, hw⟩ := D.hit_span hy hd' hG
  have hqw := D.max.1.1 ha
  obtain ⟨hq, hw'⟩ := ZFSet.pair_mem_prod.mp hqw
  have hws : w ⊆ s := fun _ h ↦ hys (hw h)
  have hpos := (D.verdict _ ha).resolve_right fun hn ↦ by
    obtain ⟨L, hl, hqL⟩ := exists_generic M K.augmented hqw
    exact hn.false hE.presence hl.toIsFilter hqL (happens_presence.mpr (hcover _ hl))
  obtain ⟨t, ht⟩ := at_presence.mp hpos
  have hq' := hu _ _ ha hws
  obtain ⟨n, hn, hm'⟩ := H.eventually_matches (K.mem_iff.mp (hG.subset hpg))
    (K.mem_iff.mp hq) hm (fun _ hk hi ↦ hd (ZFSet.mem_sdiff.mpr ⟨hq' hk, hi⟩))
    (fun _ hk ↦ hx _ (hq' hk))
  have hv := H.inside n hn
  exact ⟨n, hn, t, (hE.parts ht).2, q, hq, K.cut_mem_project (K.stage _ hv)
    (K.ord.isTransitive _ hv) hG hqg, hm', w, hw', hws, hE.forces ht⟩

end TopologyByExample.Forcing.CaptureIteration.Plan
