/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Localize.Words.Hypotheses
public import TopologyByExample.Forcing.Capture.Localize.Words.Safe

/-!
# Correcting a finite set of exceptions

A countable union of slaloms can preserve the width bound by
discarding finitely many letters from each slalom. For a fixed
pattern and tuple these exceptions are harmless. Enforce negative
answers by a matching condition and positive answers by shrinking
its prefix in the given filter, then use pure realization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureStart
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph countable_range)
open PartitionForcing

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- A prefix condition in the filter is a matching witness. -/
theorem follows_of_prefix (I : C.Iter f i) (J : C.Iter f j) (hi : i ⊆ j)
    (hg : IsGeneric I.poset G) (hp : p ∈ G) : Follows J i s G p := by
  have hv := I.mem_iff.mp (hg.subset hp)
  refine ⟨J.mem_iff.mpr (hv.mono hi), by rw [hv.cut_eq (fun _ h ↦ h)]; exact hp, ?_⟩
  intro z hz
  obtain ⟨ha, k, hk, a, rfl⟩ := mem_restrict.mp hz
  exact ((ZFSet.mem_sdiff.mp hk).2 (hv.bound (hv.dom_eq ▸ mem_dom.mpr ⟨_, ha⟩))).elim

/-- One condition in the filter witnesses all the positive answers
from a finite set. -/
theorem confirm_finite (hg : IsGeneric I.poset G)
    {A : Set ZFSet.{u}} (ha : A.Finite) (he : ∀ a ∈ A, Code I.poset T (apply F a)) :
    ∃ p ∈ G, ∀ a ∈ A, Happens (apply F a) G t → CaptureEvents.Forces I.poset (apply F a) p t := by
  induction A, ha using Set.Finite.induction_on with
  | empty => exact ⟨_, hg.one_mem, fun _ h ↦ h.elim⟩
  | @insert a A _ _ ih =>
    obtain ⟨p, hp, h⟩ := ih fun _ ha ↦ he _ (Set.mem_insert_of_mem _ ha)
    by_cases hh : Happens (apply F a) G t
    · obtain ⟨q, hq, hat⟩ := hh
      obtain ⟨u, hu, hup, huq⟩ := hg.directed hp hq
      refine ⟨_, hu, ?_⟩
      rintro b (rfl | hb) hv
      · exact ((he _ (Set.mem_insert _ _)).forces hat).mono huq
      exact (h _ hb hv).mono hup
    refine ⟨_, hp, ?_⟩
    rintro b (rfl | hb) hv
    · exact (hh hv).elim
    exact h _ hb hv

/-- A bound remains exact after dropping finitely many relevant letters. -/
theorem Exact.correct (B : LocalizationHypotheses J b X) (I : C.Iter f i)
    (hb : b ⊆ i) (hi : i ⊆ j) (hs : C.Pattern i s)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hh : H ∈ M.carrier)
    (he : Names J.poset X m H E) (hf : Projects I J s X m H E F)
    (hl : L ∈ M.carrier) (hd : ((D ∩ H) \ L).toSet.Finite)
    (h : Exact I J s (tuples M.carrier X m) H E F D) :
    Exact I J s (tuples M.carrier X m) H E F L := by
  intro t ht
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  obtain ⟨p, hp, hp', hpm, hsafe⟩ := h _ ht
  refine enforce B.mixing I hi B.sound hs hx hm hh he hf.names hl ht fun G hg ↦ ?_
  have hpg : Follows J i s G p := ⟨hp, by rw [hp']; exact hg.one_mem, hpm⟩
  have hsub : ∀ a ∈ ((D ∩ H) \ L).toSet, a ∈ H :=
    fun _ h ↦ (ZFSet.mem_inter.mp (ZFSet.mem_sdiff.mp h).1).2
  obtain ⟨u, hu, hu'⟩ := confirm_finite (t := t) hg hd
    (fun _ h ↦ (hf.names.borel _ (hsub _ h)).toCode)
  obtain ⟨q, hq, hqp, hqu⟩ := hpg.meet (follows_of_prefix I J hi hg hu) hi hg hs.fn
  let A := {a | a ∈ ((D ∩ H) \ L).toSet ∧ ¬ Happens (apply F a) G t}
  have ha : A.Finite := hd.subset fun _ ha ↦ ha.1
  obtain ⟨r, hr, hrq, hr'⟩ := reject_finite (B.answers I hb hi) hi hs hg hT ht hq ha
    (fun _ h ↦ (he.borel _ (hsub _ h.1)).toCode)
    (fun a h h' ↦ h.2 ((hf.iff _ hg _ ht _ (hsub _ h.1)).mpr h'))
  refine ⟨_, hr, fun a ha hn w hw hw' hat ↦ ?_⟩
  by_cases had : a ∈ D
  · have he' : a ∈ ((D ∩ H) \ L).toSet :=
      ZFSet.mem_sdiff.mpr ⟨ZFSet.mem_inter.mpr ⟨had, ha⟩, hn⟩
    have ho : Happens (apply F a) G t := by
      by_contra hne
      exact hr' _ ⟨he', hne⟩ _ hw hw' hat
    have hwu := J.cut_le I (hw'.trans (hrq.trans hqu))
    rw [(I.mem_iff.mp (hg.subset hu)).cut_eq (fun _ h ↦ h)] at hwu
    exact (hu' _ he' ho).mono hwu
  exact hsafe _ ha had _ hw (hw'.trans (hrq.trans hqp)) hat

end TopologyByExample.Forcing.CaptureWords
