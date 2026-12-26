/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Advance

/-!
# Following all projected answers by a single condition

No generic extensions are used to choose the instructions. We can work
entirely in the ground model after fixing a single pattern that covers
the deciding antichains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c : ZFSet.{u}}

open CaptureEvents CapturePatterns

/-- Simultaneous fusion over disjoint segments with any prescribed initial condition.
Every positive projected answer on the actual prefixes is followed along the
same fixed pattern. -/
theorem Mixing.fuse {K₀ : C.Iter f δ} (B : Mixing K₀) (I : C.Iter f i) (h : i ⊆ δ)
    (Q : C.Route f i δ T) (hc : C.Sound f δ)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hs : C.Pattern i s)
    (hx : X ∈ M.carrier) (hsub : X ⊆ δ \ i) (hcnt : IsCountableIn M.carrier X)
    (hq : q ∈ I.poset.P) :
    ∃ p ∈ K₀.poset.P, restrict p i = q ∧ Matches i δ s p C.indices ∧ X ⊆ dom p ∧
      ∀ G, IsGeneric K₀.poset G → p ∈ G → Q.Advances s t G := by
  have K := K₀
  obtain ⟨A, D⟩ := Q.decisions I.book hT ht
  obtain ⟨L, S⟩ := Q.choices I.book hT ht
  obtain ⟨y, hy, hys, hx', hd⟩ := D.span I h hs hc hx (fun _ h ↦
    interval_sub (fun _ h ↦ h : i ⊆ i) K.sub (hsub h)) hcnt
  have hy' := System.restriction K.mem (show y ∈ (C.sys.tail I.mem).P from hy)
  obtain ⟨r, hr, hg, hf⟩ := B.mix_guide hy' (Route.instructions D S K hT ht hy)
  have hr' : dom r ⊆ δ \ i := by
    rw [← hr.dom_eq, hg, dom_restrict]
    intro k hk
    obtain ⟨hk, hk'⟩ := ZFSet.mem_inter.mp hk
    exact ZFSet.mem_sdiff.mpr ⟨hk', (ZFSet.mem_sdiff.mp ((mem_onSet.mp hy).2 hk)).2⟩
  have hr'' : C.Valid (δ \ i) r := { hr with bound := hr' }
  have hq' := I.mem_iff.mp hq
  have hp := hr.splice hq' K.mem I.mem h
  have hle : K.poset.Le (splice δ i r q) r :=
    K.le_of_subset hp hr (by
      intro x hx
      apply ZFSet.mem_union.mpr
      right
      rw [hr''.cut_eq (fun _ h ↦ h)]
      exact hx)
  refine ⟨_, K.mem_iff.mpr hp, splice_cut hq', ?_, ?_, ?_⟩
  · unfold Matches
    rw [← guide_restrict, splice_tail hq', guide_restrict, hg]
    exact fun _ h ↦ hys (mem_restrict.mp (mem_restrict.mp h).1).1
  · intro k hk
    apply (K.le_iff.mp hle).2.2.1
    rw [← hr.dom_eq, hg, dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨hx' hk, (ZFSet.mem_sdiff.mp (hsub hk)).1⟩
  · intro G hG hp
    exact Route.advances D S K I.mem hs.fn hy hys hd hG (hG.upward hp hle.mem_right hle) hg hf

/-- Specialization to iterations of fans. -/
theorem Built.fuse {C : Plan M.carrier} (B : C.Built R Z d f δ)
    (I : C.Iter f i) (h : i ⊆ δ)
    (Q : C.Route f i δ T) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hs : C.Pattern i s)
    (hx : X ∈ M.carrier) (hsub : X ⊆ δ \ i) (hcnt : IsCountableIn M.carrier X)
    (hq : q ∈ I.poset.P) :
    ∃ p ∈ B.iter.poset.P, restrict p i = q ∧ Matches i δ s p ∧ X ⊆ dom p ∧
      ∀ G, IsGeneric B.iter.poset G → p ∈ G → Q.Advances s t G :=
  B.mixing.fuse I h Q hc hT ht hs hx hsub hcnt hq

end Plan

end TopologyByExample.Forcing.CaptureIteration
