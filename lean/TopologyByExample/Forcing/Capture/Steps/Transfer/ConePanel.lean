/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Transfer.ConeGround
public import TopologyByExample.Forcing.Capture.Steps.Transfer.ConeAlphabet
public import TopologyByExample.Forcing.Capture.Iteration.Wide.TraceTransfer
public import TopologyByExample.Forcing.Capture.Steps.Cone.Panel

/-!
# Preserving the guide panel of a positive cone

A countable definable family of joint Borel tests has an old table of
graphs. Present the family by this table to get discrepancy lists in
the smaller model. Keeping these lists and renumbering the alphabet
then transfers the whole panel, including the witnesses for jointly
positive tests, when both the extension and the ground are enlarged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureStart CaptureFrame CaptureTraces CaptureEvents CaptureVertices

variable {M N V W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  [TransitiveModel V] [TransitiveModel W] {X U m n I Ω Y : ZFSet.{u}}

/-- A countable old index set of joint Borel tests has an old presentation. -/
theorem CaptureStart.FixedCounts.joint_table (k : FixedCounts V W) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) (hi : I ∈ V) (hc : IsCountableIn V I)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable3 W R)
    (hr : ∀ i ∈ I, BorelPair W X m n (R i)) :
    ∃ E ∈ V, ∀ i ∈ I, ∀ x ∈ tuples V X m, ∀ z ∈ tuples V X n,
      ZFSet.pair x z ∈ apply E i ↔ R i x z := by
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  have hu := tuples_mem _ hx _ (trans omega_mem hn)
  have hp := prod_mem ht hu
  have he : Definable2 W fun i A ↦ ∀ x ∈ tuples V X m, ∀ z ∈ tuples V X n,
      ZFSet.pair x z ∈ A ↔ R i x z := by
    have ht' := k.sub ht
    have hu' := k.sub hu
    zfdef [hd]
  obtain ⟨E, hE, hf, hh⟩ := exists_selector_of_definable (k.sub hi)
    (k.sub (powersetIn_mem hp)) he fun i hi ↦ by
      have hb := (k.borelPair_down hx hm hn (hr _ hi)).relation_mem hx hm hn
      refine ⟨_, (mem_powersetIn hp).mpr ⟨hb, Filling.pairSep_subset⟩, fun x hx z hz ↦ ?_⟩
      rw [pair_mem_pairSep, and_iff_right hx, and_iff_right hz]
  exact ⟨_, k.func hi (k.up hc) (powersetIn_mem hp) hE hf, hh⟩

namespace PositiveCone

variable {C : PositiveCone V X n}

/-- For a fixed alphabet ground, the same guide captures all the new
definable arrays of jointly Borel tests. -/
theorem Captures.lift (l : C.Captures M U) (g : C.Guide U) (e : M ⊆ V)
    (k : FixedCounts V W) : (C.lift k).Captures M U := by
  intro m hm c hc Y H ha T hd hr hu
  rw [tuples_ext k.sub C.ground hm] at hu ⊢
  have hd' : Definable3 W fun a x z ↦ T z a x := by zfdef [hd]
  obtain ⟨E, hE, he⟩ := k.joint_table C.ground hm C.arity (e ha.mem)
    (alphabet_countable (ha.mono e)) hd' hr
  let R (z a x : ZFSet.{u}) := ZFSet.pair x z ∈ apply E a
  have hR : Definable3 V R := by unfold R; zfdef [def_app, app_mem]
  obtain ⟨L, hl, hl'⟩ := l m hm c hc Y H ha R hR
    (fun a ha ↦ (k.borelPair_down C.ground hm C.arity (hr _ ha)).of_iff
      fun _ hx _ hz ↦ (he _ ha _ hx _ hz).symm)
    (fun z hz x hx j hj y y' ha ha' hv hv' ↦ hu z hz x hx j hj y y' ha ha'
      ((he _ ha _ hx _ (C.base_subset hz)).mp hv) ((he _ ha' _ hx _ (C.base_subset hz)).mp hv'))
  refine ⟨_, ⟨k.sub hl.mem, hl.sub, hl.bound⟩, fun x hx ↦ ?_⟩
  obtain ⟨A, hA, hA'⟩ := hl' _ hx
  refine ⟨_, hA, fun z hz a ha hv ↦ ?_⟩
  have hv' := (he _ ha _ hx _ (C.tuple (g.filter.subset hA) hz)).mpr hv
  rcases hA' _ hz _ ha hv' with h | ⟨B, hB, hB'⟩
  · exact .inl h
  exact .inr ⟨_, hB, fun w hw ↦
    (he _ ha _ hx _ (C.tuple (g.filter.subset hB) hw)).mp (hB' w hw)⟩

/-- A panel in paired extensions transfers along with its indexed family
of guides, simultaneously changing the alphabet ground. -/
theorem Panel.lift (p : C.Panel M Ω Y) (h : FixedCounts M N) (k : FixedCounts V W)
    (e : M ⊆ V) (e' : N ⊆ W) : (C.lift k).Panel N Ω Y where
  mem := k.sub p.mem
  guide _ hη := (p.guide _ hη).lift k
  captures _ hη := ((p.captures _ hη).lift (p.guide _ hη) e k).promote h e'
  covers := by rw [C.poset_lift]; exact p.covers
  positive m hm R hr hp := by
    obtain ⟨η, hη, hs⟩ := p.positive m hm R (k.borelPair_down C.ground hm C.arity hr)
      ((k.joint_iff C.ground hm C.arity).mp hp)
    rw [tuples_ext k.sub C.ground hm]
    exact ⟨η, hη, (k.positive_iff C.ground hm).mpr hs⟩

end PositiveCone

end TopologyByExample.Forcing
