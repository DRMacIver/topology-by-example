/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.CaptureWords.Letter

/-!
# Collecting pure answers into words

Each individual letter is old. Choosing a function on the countable
alphabet, and then a sequence of such functions along a sequence of
cuts, still yields an object of the ground model.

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

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- A choice indexed by an old countable set can be made in the larger
model and its graph pulled back to the ground model. -/
theorem old_selector (hn : FixedCounts M.carrier N)
    (ha : A ∈ M.carrier) (hc : IsCountableIn M.carrier A) (hd : D ∈ M.carrier)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable2 N P)
    (ht : ∀ a ∈ A, ∃ y ∈ D, P a y) :
    ∃ g ∈ M.carrier, ZFSet.IsFunc A D g ∧ ∀ a ∈ A, P a (apply g a) := by
  obtain ⟨g, hg, hf, he⟩ := exists_selector_of_definable (hn.sub ha) (hn.sub hd) hp ht
  exact ⟨_, hn.func ha (hn.up hc) hd hg hf, hf, he⟩

/-- Simultaneous readings of the letters at one cut. -/
def Phrase (J : C.Iter f j) (s T H E i F : ZFSet.{u}) :=
  ∀ a ∈ H, apply F a = letter J s T H E i a

/-- The readings are definable using the single pattern parameter. -/
theorem def_phrase (J : C.Iter f j) (hn : M.carrier ⊆ N) (hs : s ∈ N)
    (ht : T ∈ M.carrier) (hh : H ∈ M.carrier) (he : E ∈ M.carrier) :
    Definable2 N (Phrase J s T H E) := by
  have hH := hn hh
  unfold Phrase
  zfdef [def_letter J hn hs ht hh he, letter_mem J hn hs ht hh he, def_app, app_mem]

/-- The ambient set of ground words is independent of the lower cut. -/
def wordPool (C : Plan M.carrier) (T H : ZFSet.{u}) :=
  funsIn M.carrier H (powersetIn M.carrier (ZFSet.prod C.reservoir T))

/-- This ambient set is old. -/
theorem wordPool_mem (C : Plan M.carrier) (ht : T ∈ M.carrier) (hh : H ∈ M.carrier) :
    wordPool C T H ∈ M.carrier :=
  funsIn_mem hh (powersetIn_mem (prod_mem C.reservoir_mem ht))

/-- A ground word gives all the desired answers. -/
theorem phrase_exists (I : C.Iter f i) (J : C.Iter f j) (hi : i ⊆ j)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hn : FixedCounts M.carrier N) (hs : s ∈ N) (hp : C.Pattern i s)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hb : CaptureBorel.Below J X)
    (ha : Alphabet M.carrier Y H) (he : Names J.poset X m H E) :
    ∃ F ∈ wordPool C (tuples M.carrier X m) H,
      Phrase J s (tuples M.carrier X m) H E i F := by
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  have hv := prod_mem C.reservoir_mem ht
  have hi' := hn.sub I.mem
  have hd : Definable2 N fun a A ↦ A = letter J s (tuples M.carrier X m) H E i a := by
    zfdef [def_letter J hn.sub hs ht ha.mem he.mem]
  obtain ⟨F, hf, hf', hh⟩ := old_selector hn ha.mem (alphabet_countable ha)
    (powersetIn_mem hv) hd fun a ha' ↦
      ⟨_, (mem_powersetIn hv).mpr ⟨(letter_borel I J hi hc hp hx hm hb he ha').mem,
        ZFSet.sep_subset⟩, rfl⟩
  exact ⟨_, (mem_funsIn ha.mem (powersetIn_mem hv)).mpr ⟨hf, hf'⟩, hh⟩

/-- The projected letters still partition each column. -/
theorem Phrase.projects (B : C.Built R Z d f j) (I : C.Iter f i) (hi : i ⊆ j)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) (hp : C.Pattern i s)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hb : CaptureBorel.Below B.iter X)
    (ha : Alphabet M.carrier Y H) (he : Names B.iter.poset X m H E)
    (hf : F ∈ wordPool C (tuples M.carrier X m) H)
    (hw : Phrase B.iter s (tuples M.carrier X m) H E i F) :
    Projects I B.iter s X m H E F := by
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  have h : ∀ G, IsGeneric I.poset G → ∀ t ∈ tuples M.carrier X m, ∀ a ∈ H,
      Happens (apply F a) G t ↔ Answer B.iter i s (apply E a) G t := by
    intro G hg t ht' a ha'
    rw [hw _ ha']
    exact happens_letter I B.iter hi hc hp hg ht ht' ha' (he.borel _ ha').toCode
  refine ⟨⟨trans (wordPool_mem C ht ha.mem) hf, ?_, ?_⟩, h⟩
  · intro a ha'
    rw [hw _ ha']
    exact letter_borel I B.iter hi hc hp hx hm hb he ha'
  intro G hg t ht' n hn
  exact (existsUnique_congr fun y ↦ and_congr_right fun hy ↦ h G hg t ht' _ hy).mpr
    (answer_unique B I hi hc hx hm ha he hp hg ht' hn)

/-- Availability of the projection for every pattern in a suitable extension. -/
theorem projection (B : C.Built R Z d f j) (I : C.Iter f i) (hi : i ⊆ j)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hx : X ∈ M.carrier) (hb : CaptureBorel.Below B.iter X) :
    HasProjection I B.iter X := by
  intro N _ hn s hs hp m hm Y H ha E he
  obtain ⟨F, hf, hw⟩ := phrase_exists I B.iter hi hc hn hs hp hx hm hb ha he
  exact ⟨_, hw.projects B I hi hc hp hx hm hb ha he hf⟩


/-- The projected words on any ground sequence of cuts form a ground
sequence, even when the pattern itself is new. -/
theorem sequence (B : C.Built R Z d f j) (I : C.Iter f i)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) (h : Cuts M.carrier i j x)
    (hn : FixedCounts M.carrier N) (hs : s ∈ N) (hp : C.Pattern i s)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hb : CaptureBorel.Below B.iter X)
    (ha : Alphabet M.carrier Y H) (he : Names B.iter.poset X m H E) :
    ∃ W ∈ M.carrier, ∀ n, ∀ hn : n ∈ ZFSet.omega,
      Projects (B.iter.stage _ (h.inside n hn)) B.iter s X m H E (apply W n) := by
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  have hx' := hn.sub h.mem
  have hd : Definable2 N fun n F ↦
      Phrase B.iter s (tuples M.carrier X m) H E (apply x n) F := by
    zfdef [def_phrase B.iter hn.sub hs ht ha.mem he.mem, def_app, app_mem]
  have hpat : ∀ n ∈ ZFSet.omega, C.Pattern (apply x n) s :=
    fun _ hn' ↦ hp.tail I.mem (trans B.iter.mem (h.inside _ hn')) (h.lower hn')
  obtain ⟨W, hw, hf, h'⟩ := old_selector hn omega_mem isCountableIn_omega
    (wordPool_mem C ht ha.mem) hd fun n hₙ ↦
      phrase_exists (B.iter.stage _ (h.inside _ hₙ)) B.iter
        (B.iter.ord.isTransitive _ (h.inside _ hₙ)) hc hn hs (hpat _ hₙ) hx hm hb ha he
  refine ⟨_, hw, fun n hₙ ↦ ?_⟩
  exact (h' _ hₙ).projects B _ (B.iter.ord.isTransitive _ (h.inside _ hₙ)) hc
    (hpat _ hₙ) hx hm hb ha he (apply_mem_codomain hf hₙ)

end TopologyByExample.Forcing.CaptureWords
