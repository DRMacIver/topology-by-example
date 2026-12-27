/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Borel.Limit
public import TopologyByExample.Forcing.Capture.Localize.Lists.Names
public import TopologyByExample.Forcing.Capture.Localize.Words.Hypotheses
public import TopologyByExample.Forcing.Capture.Localize.Words.Pure
public import TopologyByExample.Forcing.Capture.Localize.Words.Record

/-!
# Canonical names for individual letters

Reading a projected letter gives the regular open form of a Borel
name in the ground model. This identifies the name without making
any choices of representatives.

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

/-- The event for a projected letter at the lower cut. -/
def letter (J : C.Iter f j) (s T H E i a : ZFSet.{u}) :=
  ZFSet.sep (Read J s T H E i a) (ZFSet.prod C.reservoir T)

/-- The chosen pattern suffices to read all letters in the larger model. -/
theorem letter_mem (J : C.Iter f j) (hn : M.carrier ⊆ N) (hs : s ∈ N)
    (ht : T ∈ M.carrier) (hh : H ∈ M.carrier) (he : E ∈ M.carrier) :
    ∀ i ∈ N, ∀ a ∈ N, letter J s T H E i a ∈ N :=
  fun _ hi _ ha ↦ sep_mem_of_definable (by zfdef [def_read J hn hs ht hh he])
    (hn (prod_mem C.reservoir_mem ht))

/-- Uniformity in the cut and the letter. -/
theorem def_letter (J : C.Iter f j) (hn : M.carrier ⊆ N) (hs : s ∈ N)
    (ht : T ∈ M.carrier) (hh : H ∈ M.carrier) (he : E ∈ M.carrier) :
    Definable3 N fun F i a ↦ F = letter J s T H E i a := by
  refine CaptureVertices.definable_op₂ _ (letter_mem J hn hs ht hh he) ?_
  have hv := hn (prod_mem C.reservoir_mem ht)
  have h : Definable3 N fun z i a ↦ z ∈ ZFSet.prod C.reservoir T ∧ Read J s T H E i a z := by
    zfdef [def_read J hn hs ht hh he]
  exact h.of_iff fun _ _ ↦ ZFSet.mem_sep.symm

/-- The event is the set of all supported pairs at this cut. -/
theorem letter_iff (I : C.Iter f i) (J : C.Iter f j) (hi : i ⊆ j) (ha : a ∈ H) :
    z ∈ letter J s T H E i a ↔ ∃ p ∈ I.poset.P, ∃ t ∈ T,
      z = ZFSet.pair p t ∧ I.Supported s (event J T E i a) p t := by
  rw [letter, ZFSet.mem_sep, read_iff I J hi ha]
  refine and_iff_right_of_imp ?_
  rintro ⟨p, hp, t, ht, rfl, -⟩
  change p ∈ ZFSet.sep (fun p ↦ dom p ⊆ i) C.reservoir at hp
  exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hp).1, ht⟩

/-- The event has the required interpretation at each generic. -/
theorem happens_letter (I : C.Iter f i) (J : C.Iter f j) (hi : i ⊆ j)
    (hc : C.Sound f i) (hs : C.Pattern i s) (hg : IsGeneric I.poset G)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (ha : a ∈ H)
    (he : Code J.poset T (apply E a)) :
    Happens (letter J s T H E i a) G t ↔ Answer J i s (apply E a) G t := by
  rw [answer_iff he, ← I.seen_rho J hi hg hs hc hT ht (cylinder_code hT he).mem]
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨q, -, u, -, eq, hf⟩ := (letter_iff I J hi ha).mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
    exact ⟨_, hp, hf⟩
  rintro ⟨p, hp, hf⟩
  exact ⟨_, hp, (letter_iff I J hi ha).mpr ⟨p, hg.subset hp, t, ht, rfl, hf⟩⟩

/-- Every such individual letter is a Borel name already in the ground model. -/
theorem letter_borel (I : C.Iter f i) (J : C.Iter f j) (hi : i ⊆ j)
    (hc : C.Sound f i) (hs : C.Pattern i s)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hb : ProjectsBorel I J X)
    (he : Names J.poset X m H E) (ha : a ∈ H) :
    Borel I.poset X m (letter J s (tuples M.carrier X m) H E i a) := by
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  obtain ⟨D, hd, hv⟩ := hc.read_supported hx hm (hb _ hm _ (he.borel _ ha)) hs
  have eq : letter J s (tuples M.carrier X m) H E i a =
      ZFSet.pairSep (CaptureEvents.Forces I.poset D) I.poset.P (tuples M.carrier X m) := by
    ext z
    rw [letter_iff I J hi ha, ZFSet.mem_pairSep]
    exact exists_congr fun p ↦ and_congr_right fun hp ↦ exists_congr fun t ↦
      and_congr_right fun ht' ↦ and_congr_right fun _ ↦ hv _ ht' p hp
  rw [eq]
  have hD := hd.mem
  have ho : Code I.poset (tuples M.carrier X m)
      (ZFSet.pairSep (CaptureEvents.Forces I.poset D) I.poset.P (tuples M.carrier X m)) :=
    Code.of_pred ht (by zfdef [def_forces I.poset]) fun _ _ _ _ hl _ _ h ↦ h.mono hl
  refine CaptureBorel.borel_congr hx hm hd ho fun G hg t ht' ↦ ?_
  constructor
  · rintro ⟨p, hp, ha⟩
    exact ⟨_, hp, pair_mem_pairSep.mpr ⟨hg.subset hp, ht', hd.forces ha⟩⟩
  rintro ⟨p, hp, ha⟩
  exact (pair_mem_pairSep.mp ha).2.2.truth hD (trans ht ht') hg hp

end TopologyByExample.Forcing.CaptureWords
