/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Cuts

/-!
# Propagating events through a sequence of cuts

A supported initial event and implications into the next projected event
yield a single matching condition. Every generic through that condition
sees all the events at its actual prefixes, with the same fixed assignment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c x : ZFSet.{u}}

open CaptureEvents CapturePatterns

variable {G : Set ZFSet.{u}} {e : ZFSet.{u} → ZFSet.{u}}

/-- Changing a cut to an equal one does not change interpretation by a projection. -/
theorem Iter.seen_eq (I : C.Iter f i) (J : C.Iter f j) (he : i = j) :
    I.Seen s E (C.project i G) t ↔ J.Seen s E (C.project j G) t := by
  subst j
  rfl

namespace Thread

variable {K : C.Iter f δ} (H : Thread K i x T e)

/-- All events are supported in their respective projected filters. -/
def Along (s t : ZFSet.{u}) (G : Set ZFSet.{u}) :=
  ∀ n, ∀ hn : n ∈ ZFSet.omega, (H.atCut hn).Seen s (e n) (C.project (apply x n) G) t

/-- Each answer carries the projection of the next answer. -/
def Propagates (s t : ZFSet.{u}) :=
  ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ G, IsGeneric (H.atCut hn).poset G →
    (H.atCut hn).Seen s (e n) G t →
    (H.atCut hn).Seen s (C.rho f (apply x n) (apply x (insert n n)) T (e (insert n n))) G t

/-- Passing an implication between augmented events to support over a pattern. -/
theorem propagates (hT : T ∈ M.carrier) (ht : t ∈ T)
    (h : ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ G, IsGeneric (H.atCut hn).augmented G →
      Happens (e n) G t →
      Happens (C.rho f (apply x n) (apply x (insert n n)) T (e (insert n n))) G t) :
    H.Propagates s t := by
  rintro n hn G - ⟨p, hp, hf⟩
  exact ⟨p, hp, hf.imp (trans hT ht) (H.code n hn) (H.route.projected_code hT hn) (h n hn)⟩

/-- On a filter which follows all the selected continuations, propagation gives truth at
every index, by induction. -/
theorem along (I : C.Iter f i) (hG : IsGeneric K.poset G)
    (h₀ : I.Seen s (e ∅) (C.project i G) t)
    (h : H.Propagates s t) (ha : H.route.Advances s t G) : H.Along s t G := by
  intro n hn
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  induction m with
  | zero =>
    exact (I.seen_eq (H.atCut hn) H.cuts.first.symm).mp h₀
  | succ m ih =>
    have hm := zfNat_mem_omega.{u} m
    have hg := K.project_generic (H.atCut hm) (K.ord.isTransitive _ (H.cuts.inside _ hm)) hG
    exact ha (zfNat m) hm (h _ hm _ hg (ih hm))

end Thread

/-- Fuse a sequence of events along any nondecreasing sequence of proper cuts.
The first supported answer is given by a prescribed initial condition. -/
theorem Mixing.follow {K₀ : C.Iter f δ} (B : Mixing K₀) (I : C.Iter f i) (h : i ⊆ δ)
    (H : Thread K₀ i x T e) (hc : C.Sound f δ)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hs : C.Pattern i s)
    (hx : X ∈ M.carrier) (hsub : X ⊆ δ \ i) (hcnt : IsCountableIn M.carrier X)
    (hq : q ∈ I.poset.P) (h₀ : I.Supported s (e ∅) q t) (hstep : H.Propagates s t) :
    ∃ p ∈ K₀.poset.P, restrict p i = q ∧ Matches i δ s p C.indices ∧ X ⊆ dom p ∧
      ∀ G, IsGeneric K₀.poset G → p ∈ G → H.Along s t G := by
  obtain ⟨p, hp, he, hm, hd, ha⟩ := B.fuse I h H.route hc hT ht hs hx hsub hcnt hq
  refine ⟨p, hp, he, hm, hd, fun G hG hpg ↦ H.along I hG ?_ hstep (ha G hG hpg)⟩
  have hg := K₀.cut_mem_project I h hG hpg
  rw [he] at hg
  exact ⟨q, hg, h₀⟩

/-- The version with ordinary implications between the augmented events. -/
theorem Mixing.follow_events {K₀ : C.Iter f δ} (B : Mixing K₀) (I : C.Iter f i) (h : i ⊆ δ)
    (H : Thread K₀ i x T e) (hc : C.Sound f δ)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hs : C.Pattern i s)
    (hx : X ∈ M.carrier) (hsub : X ⊆ δ \ i) (hcnt : IsCountableIn M.carrier X)
    (hq : q ∈ I.poset.P) (h₀ : I.Supported s (e ∅) q t)
    (hstep : ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ G, IsGeneric (H.atCut hn).augmented G →
      Happens (e n) G t →
      Happens (C.rho f (apply x n) (apply x (insert n n)) T (e (insert n n))) G t) :
    ∃ p ∈ K₀.poset.P, restrict p i = q ∧ Matches i δ s p C.indices ∧ X ⊆ dom p ∧
      ∀ G, IsGeneric K₀.poset G → p ∈ G → H.Along s t G :=
  B.follow I h H hc hT ht hs hx hsub hcnt hq h₀ (H.propagates hT ht hstep)

/-- Specialization to iterations of fans. -/
theorem Built.follow {C : Plan M.carrier} (B : C.Built R Z d f δ)
    (I : C.Iter f i) (h : i ⊆ δ)
    (H : Thread B.iter i x T e) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hs : C.Pattern i s)
    (hx : X ∈ M.carrier) (hsub : X ⊆ δ \ i) (hcnt : IsCountableIn M.carrier X)
    (hq : q ∈ I.poset.P) (h₀ : I.Supported s (e ∅) q t) (hstep : H.Propagates s t) :
    ∃ p ∈ B.iter.poset.P, restrict p i = q ∧ Matches i δ s p ∧ X ⊆ dom p ∧
      ∀ G, IsGeneric B.iter.poset G → p ∈ G → H.Along s t G :=
  B.mixing.follow I h H hc hT ht hs hx hsub hcnt hq h₀ hstep

/-- Specialization to iterations of fans. -/
theorem Built.follow_events {C : Plan M.carrier} (B : C.Built R Z d f δ)
    (I : C.Iter f i) (h : i ⊆ δ)
    (H : Thread B.iter i x T e) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hs : C.Pattern i s)
    (hx : X ∈ M.carrier) (hsub : X ⊆ δ \ i) (hcnt : IsCountableIn M.carrier X)
    (hq : q ∈ I.poset.P) (h₀ : I.Supported s (e ∅) q t)
    (hstep : ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ G, IsGeneric (H.atCut hn).augmented G →
      Happens (e n) G t →
      Happens (C.rho f (apply x n) (apply x (insert n n)) T (e (insert n n))) G t) :
    ∃ p ∈ B.iter.poset.P, restrict p i = q ∧ Matches i δ s p ∧ X ⊆ dom p ∧
      ∀ G, IsGeneric B.iter.poset G → p ∈ G → H.Along s t G :=
  B.mixing.follow_events I h H hc hT ht hs hx hsub hcnt hq h₀ hstep

end Plan

end TopologyByExample.Forcing.CaptureIteration
