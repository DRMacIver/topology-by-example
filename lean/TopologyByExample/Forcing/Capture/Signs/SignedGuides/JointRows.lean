/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.JointVariable
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.JointAssembly

/-!
# Finite feasibility of the packed requirements

Every kind of row can be adjoined to any feasible request. Starting
with the empty conjunction and adjoining one row at a time gives
feasibility of all finite intersections in the packed scheme.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open Filter TransitiveModel Capture.Trace Germ Walsh Program
open Diagram (Tracked Name Field Near Matches)
open Levels (Numeric Valid Moving Wanted)

variable {V : Set ZFSet.{u}}
  {S X B L W Y Z U k f v u e t q d n C b : ZFSet.{u}} {N : Device.{u}}
  {σ : Name.{u} → Prop}

open Classical in
theorem sign_eq : signs Z v t = fun i ↦ decide (seq v t i ∈ Z) :=
  funext fun _ ↦ Bool.eq_iff_iff.mpr (by rw [signs_true, decide_eq_true_iff])

/-- Adjoin one evaluation requirement, including its hypotheses. -/
theorem Adds.numeric (D : Frame V S X B) (ho : JointOps S B L) (hn : N.Correct q)
    (hw : W ∈ L) (hy : W ⊆ Y) (hv : v ∈ L) (hb : Basis S B W v)
    (he : e ∈ L) (ht : t ∈ S) (hd : d ∈ ZFSet.omega) (hn' : n ∈ ZFSet.omega) :
    Adds S B L Y U Z σ (Numeric N q U Z v e d n t) := by
  by_cases hh : Valid N q U e t d
  · obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn'
    let G : Field.{u} := (seq v t, fun z ↦ series e (ZFSet.pair t z))
    have hg : Light S B L W U d G := by
      refine ⟨Reads.track ⟨v, hv, hb, rfl, e, he, fun _ _ ↦ rfl⟩ D ho ht, ?_, ?_⟩
      · obtain ⟨A, ha, hh⟩ := hh.1
        exact ⟨A, ha, fun _ hz ↦ (hn.bounded ..).mp (hh _ hz)⟩
      intro m
      obtain ⟨A, ha, hh⟩ := hh.2 _ (zfNat_mem_omega m)
      exact ⟨A, ha, fun _ hz ↦ (hn.faint ..).mp (hh _ hz)⟩
    refine (Adds.field (n := n) D ho hw hy hg).mono fun z _ h _ ↦ ?_
    rw [hn.pass, sign_eq]
    exact h
  exact Adds.top.mono fun _ _ _ h ↦ (hh h).elim

variable [TransitiveModel V] (p : JointStation V S X B U k)

/-- Adjoin one sign requirement, using its support list when applicable. -/
theorem Adds.literal (ho : JointOps S B L) (hZ : Z ∈ B)
    (hw : W ∈ L) (hy : W ⊆ Y) (hv : v ∈ L) (hb : Basis S B W v)
    (hf : f ∈ L) (ha : f ∈ arraysOn S B S) (hu : u ∈ S) :
    Adds S B L Y U Z (p.prefers Z)
      (Literal S (arraysOn S B S) p.E p.Q p.s p.w p.c k Z v f u) := by
  obtain ⟨ht, hx⟩ := p.frame.alg.projections hu
  by_cases hs : Supported S v (unpack u).1 f (unpack u).2
  · by_cases hm : Moving S p.Q f (unpack u).2
    · have hh : Moves S B L W U (atLetter f (unpack u).2) :=
        ⟨Names.pair p.frame ho hf ha hx hv hb ht (supported_iff.mp hs),
          p.escape ho hf ha hx hm⟩
      exact (Adds.name p ho (p.compatible Z) hw hy hh).mono fun _ _ h _ _ ↦
        h.trans (p.prefers_iff hZ ha hx)
    exact Adds.top.mono fun _ _ _ _ h ↦ (hm h).elim
  exact Adds.top.mono fun _ _ _ h ↦ (hs h).elim

/-- Each row in the new test preserves feasibility. -/
theorem rows (ho : JointOps S B L) (hn : N.Correct q) (hZ : Z ∈ B)
    (hc : C ⊆ L) (hr : C ⊆ realized S B U) :
    Rows N S B L (arraysOn S B S) C p.s p.w q k Y Z U p.E p.Q p.c
      (Adds S B L Y U Z (p.prefers Z)) := by
  refine ⟨Adds.top, fun _ _ h ↦ h.mono, ?_, ?_, ?_⟩
  · intro g hg t ht
    exact Adds.prior p.frame.alg.toDomain ho p.letters
      (Prior.track ⟨g, hc hg, fun _ _ ↦ Iff.rfl⟩ p.frame.alg.toDomain ho ht)
      ((ZFSet.mem_sep.mp (hr hg)).2 _ ht)
  · exact fun _ hw _ hy _ hv hb _ hf ha _ hu ↦ Adds.literal p ho hZ hw hy hv hb hf ha hu
  exact fun _ hw _ hy _ hv hb _ he _ hd _ hn' _ ht ↦
    Adds.numeric p.frame ho hn hw hy hv hb he ht hd hn'

/-- Feasibility of a finite intersection of the rows. -/
theorem Adds.finite (a : Domain S) (ho : JointOps S B L) (p : LetterFilter U S)
    (hω : ZFSet.omega ⊆ Y) (h : ∀ u ∈ S, Adds S B L Y U Z σ (row b u))
    {I : Set ZFSet.{u}} (hi : I.Finite) (hs : ∀ u ∈ I, u ∈ S) :
    Feasible S B L Y U Z σ fun z ↦ ∀ u ∈ I, row b u z := by
  induction I, hi using Set.Finite.induction_on with
  | empty => simpa using Feasible.top (Z := Z) (σ := σ) a ho p hω
  | @insert u I _ _ ih =>
    simp only [Set.forall_mem_insert] at hs ⊢
    exact (h _ hs.1 _ (ih hs.2)).mono fun _ _ hh ↦ hh.symm

end TopologyByExample.Forcing.CaptureSmall.JointCheck
