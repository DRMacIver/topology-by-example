/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.TraceQuiet.Start
public import TopologyByExample.Forcing.NoNewReals.Induct

/-!
# No new countable subsets in the mixed vertical iteration

Extend the singleton trace to the desired condition. A common
lower bound of the resulting trace meets all dense sets of a
model containing the given parameters, whence the no-new-sequences
criterion applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open NoNewReals (Tower)
open NoNewReals.Tower (seg mem_seg)

variable {Λ : Layout M}

open CaptureStages

/-- From any given starting condition obtain the trace in the endpoint
model together with one of its lower bounds. -/
theorem Law.bound {hi : i ∈ Λ.δ} (hl : Law Λ X hi)
    (hg : IsGeneric (Λ.hor hi) G) (h : Bundle Λ X θ θ' K n)
    (h0 : ∅ ∈ K) (hik : i ∈ K) (hp : p ∈ (Λ.order hg).P) (hk : p ∈ Λ.view hg K) :
    ∃ f, Trace (Λ.order hg) (Λ.view hg K) f ∧ p ∈ f ∧ ∃ r, r ∈ bounds (Λ.order hg) f := by
  have ho := ZFSet.isOrdinal_empty.mem_of_subset_of_mem Λ.ord (ZFSet.empty_subset i) hi
  have hs := ZFSet.empty_subset i
  have hj := (Λ.cut ho hi hs).generic hg
  have ht := h.initial hj h0 i
  have hc := between (Λ.old_live hg ho hs) (Λ.live hg) ho hi hs
  have he : Λ.old hg ho hs = start (Λ.world hg).carrier :=
    record_inj ((Λ.old_live hg ho hs).code.symm.trans (Λ.at_zero (Λ.empty hg)).code)
  obtain ⟨q, hq, hred⟩ := hc.reduce _ hp
  have hq' : q ∈ ({∅} : ZFSet.{u}) := by rw [he] at hq; exact hq
  obtain ⟨f, hf⟩ := hl _ hg _ _ _ _ h hik _ ho hs h0 _ ht p hp hk
    ⟨_, hq', mem_shadow.mpr ⟨hq, hred⟩⟩
  refine ⟨_, hf.trace, hf.start, hf.projects.positive ?_⟩
  rw [Λ.old_eq hg ho hs]
  exact ht.positive

/-- Uniform extension yields master conditions bounding an entire trace. -/
theorem masters_of_law (hx : Λ.Context X) {hi : i ∈ Λ.δ} (hl : Law Λ X hi)
    (hg : IsGeneric (Λ.hor hi) G) : NoNewReals.HasMasters (Λ.order hg) := by
  intro p hp l hv
  obtain ⟨θ, θ', K, n, h, h0, hik, hh⟩ := choose_bundle hx hg (p :: l) (by
    intro x hx'
    rcases List.mem_cons.mp hx' with rfl | h
    exacts [trans (Λ.order hg).P_mem hp, hv x h])
  obtain ⟨f, hf, hpf, r, hr⟩ := hl.bound hg h h0 hik hp (hh p (by simp))
  have hb := (mem_bounds.mp hr).2
  refine ⟨_, _, h.lift_model hg hik, fun x hx ↦ hh x (List.mem_cons_of_mem _ hx),
    r, hb p hpf, fun D hd hs hd' ↦ ?_⟩
  obtain ⟨u, hu, huf⟩ := hf.meets _ hd hs hd'
  exact ⟨_, hu, hb u huf⟩

/-- The vertical order at this cut adds no countable subsets of old sets. -/
theorem quiet_of_law (hx : Λ.Context X) {hi : i ∈ Λ.δ} (hl : Law Λ X hi)
    (hg : IsGeneric (Λ.hor hi) G) : CaptureMarks.Quiet (Λ.order hg) :=
  fun _ hj ↦ ⟨subset_genericExtension _ hj.one_mem, (masters_of_law hx hl hg).noNew _ hj⟩

end TopologyByExample.Forcing.CaptureNoNew
