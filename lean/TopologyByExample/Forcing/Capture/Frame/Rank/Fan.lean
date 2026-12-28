/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Generated
public import TopologyByExample.Forcing.Capture.Frame.Rank.Stop
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.FanOrder.Join
public import TopologyByExample.Forcing.FanOrder.Prune

/-!
# Pure truth at a stem

The pure truth value of an event is the least set of stems containing
the stems of conditions witnessing it and closed under taking limits
along the fans. The proof prunes a tree to stay out of any such closed
set. One may start with any intermediate set between the witnessing
stems and the pure truth set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRank

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {t A B α β : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}
open CaptureFan
open Capture.Trace (Large)
open CreatureQSet (snoc_mem_model)

variable {G : System V} {T H s q p k : ZFSet.{u}}
  {E : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The event is dense below a condition with this stem. -/
def Value (G : System V) (E : ZFSet.{u} → ZFSet.{u} → Prop) (s t : ZFSet.{u}) : Prop :=
  G.Pure E G.poset.one s t

/-- Pure truth is definable from the event. -/
theorem def_value (G : System V) (hd : Definable2 V E) : Definable2 V (Value G E) := by
  have hm := trans G.poset.P_mem G.poset.one_mem_P
  unfold Value
  zfdef [G.definable_pure hd]

/-- The step in the approximation of pure truth, starting with `R`. -/
def Add (G : System V) (R : ZFSet.{u} → ZFSet.{u} → Prop) (A s t : ZFSet.{u}) : Prop :=
  R s t ∨ Large (G.fan s) fun k ↦ ZFSet.pair (snoc s k) t ∈ A

/-- The step is definable. -/
theorem def_add (G : System V) (hr : Definable2 V R) : Definable3 V (Add G R) := by
  unfold Add Large
  zfdef [hr, G.defn, G.mem, definable_snoc, snoc_mem_model]

/-- Each tuple is treated separately. -/
theorem pointwise_add (G : System V) (T : ZFSet.{u}) :
    Pointwise V (finSeqs ZFSet.omega) T (Add G R) := by
  intro A _ B _ t _ h s hs hh
  rcases hh with hr | ⟨a, ha, hk⟩
  · exact .inl hr
  · exact .inr ⟨a, ha, fun k he ↦ h _ (snoc_mem_finSeqs hs
      (sub_omega (G.ultra _ hs) ha he)) (hk _ he)⟩

/-- The approximation never includes a false pure value. -/
theorem sound (h : Chain V (finSeqs ZFSet.omega) T (Add G R) H) (hd : Definable2 V E)
    (hr : ∀ s ∈ finSeqs ZFSet.omega, ∀ t ∈ T, R s t → Value G E s t)
    (hα : α ∈ aleph1In V) (hs : s ∈ finSeqs ZFSet.omega) (ht : t ∈ T)
    (ha : ZFSet.pair s t ∈ apply H α) : Value G E s t := by
  revert hα hs ha
  induction α using ZFSet.inductionOn generalizing s with
  | h α ih =>
    intro hα hs ha
    obtain ⟨β, hβ, hr' | ⟨A, hA, hh⟩⟩ := (h.iff _ hα _ hs _ ht).mp ha
    · exact hr _ hs _ ht hr'
    refine System.join G.poset.one_mem_P hs hd (trans h.params ht) hA fun k hk ↦ ?_
    exact ih _ hβ (smaller hα hβ) (snoc_mem_finSeqs hs (sub_omega (G.ultra _ hs) hA hk))
      (hh _ hk)

/-- A stem omitted from a closed approximation has a large set of omitted children. -/
theorem omitted (ha : A ∈ V) (ht : t ∈ V) (hs : s ∈ finSeqs ZFSet.omega)
    (hc : Add G R A s t → ZFSet.pair s t ∈ A) (hh : ZFSet.pair s t ∉ A) :
    ∃ B ∈ G.fan s, ∀ k ∈ B, ZFSet.pair (snoc s k) t ∉ A := by
  let B := ZFSet.sep (fun k ↦ ZFSet.pair (snoc s k) t ∈ A) ZFSet.omega
  have hsv := trans (finSeqs_mem_of_mem (omega_mem (M := V))) hs
  have hb : B ∈ V := sep_mem_of_definable (by zfdef [definable_snoc, snoc_mem_model]) omega_mem
  rcases (G.ultra _ hs).ultra B ((mem_powersetIn omega_mem).mpr ⟨hb, ZFSet.sep_subset⟩)
    with hB | hB
  · exact (hh (hc (.inr ⟨_, hB, fun _ hk ↦ (ZFSet.mem_sep.mp hk).2⟩))).elim
  exact ⟨_, hB, fun _ hk h ↦ (ZFSet.mem_sdiff.mp hk).2
    (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp hk).1, h⟩)⟩

/-- Every closed approximation containing all witnessing stems contains the pure values. -/
theorem complete (ha : A ∈ V) (ht : t ∈ V)
    (hc : ∀ s ∈ finSeqs ZFSet.omega, Add G R A s t → ZFSet.pair s t ∈ A)
    (hr : ∀ p ∈ G.poset.P, ∀ s, G.Stem p s → E p t → R s t)
    (hv : Value G E s t) : ZFSet.pair s t ∈ A := by
  obtain ⟨p, hp, _, hs, he⟩ := hv
  let Bad u := ZFSet.pair u t ∉ A
  have hd : Definable2 V fun u k ↦ Bad u → Bad (snoc u k) := by
    unfold Bad
    zfdef [definable_snoc, snoc_mem_model]
  obtain ⟨q, hq, hqs, hg⟩ := hs.prune hp hd fun u hu _ ↦ by
    have hu' := (G.mem_poset.mp hp).1.2.1 hu
    by_cases h : Bad u
    · obtain ⟨B, hb, h⟩ := omitted ha ht hu' (hc _ hu') h
      exact ⟨_, hb, fun _ hk _ _ ↦ h _ hk⟩
    exact ⟨_, (G.ultra _ hu').top, fun _ _ _ hh ↦ (h hh).elim⟩
  obtain ⟨r, hrv, hrq, h'⟩ := he _ hq.mem_left hq
  obtain ⟨v, hv⟩ := (G.mem_poset.mp hrv).2
  by_contra h
  have hb : Bad v := hqs.induct hq.mem_left (show Bad s from h)
    (fun _ hu hs hu' _ hk he ↦ hg _ hu hs _ hk he hu')
    ((G.le_iff.mp hrq).2.2 hv.1) (hv.mono hrq hqs)
  exact hb (hc _ ((G.mem_poset.mp hrv).1.2.1 hv.1) (.inl (hr _ hrv _ hv h')))

end TopologyByExample.Forcing.CaptureRank
