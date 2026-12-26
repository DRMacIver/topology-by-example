/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.ReadingArray
public import TopologyByExample.Forcing.Boolean.TruthFilter
public import TopologyByExample.Forcing.Capture.Steps.Cone.Filter
public import TopologyByExample.Forcing.Capture.Frame.Events.Global
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Algebra
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Stored
public import TopologyByExample.Forcing.Capture.Frame.Configurations.TupleTests

/-!
# Reading one element on a positive cone

For a name in an arbitrary old alphabet of configurations, choose countably
many conditions deciding its value. Their labelled tests read the name on
every generic filter. The description by dense refinements only quantifies
over internal sets and so can be used for simultaneous choice of readings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureEvents CaptureTraces CaptureFrame CaptureSmall
open CaptureSmall.Germ CaptureVertices Filter

variable {M : CTM.{u}} {X S n D T E p f : ZFSet.{u}}

/-- A graph of a single element admits a countable predense family of conditions
each in a unique column of the graph. -/
theorem CaptureEvents.Code.deciding {P : ForcingPoset M.carrier}
    (he : Code P T E) (ht : T ∈ M.carrier) (hc : HasCCC M.carrier P)
    {v : P.Generics → ZFSet.{u}} (hv : ∀ x : P.Generics, ∀ t, Happens E x.val t ↔ v x = t) :
    ∃ D ∈ M.carrier, D ⊆ P.P ∧ IsCountableIn M.carrier D ∧
      (∀ p ∈ D, ∃ y ∈ T, ∀ u, At E p u ↔ u = y) ∧
      ∀ G, IsGeneric P G → ∃ p ∈ D, p ∈ G := by
  have hE := he.mem
  have hd : Definable1 M.carrier fun p ↦ ∃ y ∈ T, At E p y := by unfold At; zfdef
  have hr (G) (hg : IsGeneric P G) : ∃ p ∈ G, ∃ y ∈ T, At E p y := by
    obtain ⟨p, hp, hh⟩ := (hv ⟨G, hg⟩ _).mpr rfl
    exact ⟨p, hp, _, (he.parts hh).2, hh⟩
  obtain ⟨D, hD, hs, hc, ha, hb⟩ := pieces hc hd
    (fun _ _ h ⟨y, hy, hh⟩ ↦ ⟨y, hy, he.down h hh⟩) hr
  refine ⟨D, hD, hs, hc, ?_, hb⟩
  intro p hp
  obtain ⟨y, hy, hh⟩ := ha p hp
  obtain ⟨G, hg, hp'⟩ := exists_generic M P (hs hp)
  have heq := (hv ⟨G, hg⟩ y).mp ⟨p, hp', hh⟩
  exact ⟨y, hy, fun u ↦ ⟨fun hu ↦ ((hv ⟨G, hg⟩ u).mp ⟨p, hp', hu⟩).symm.trans heq,
    fun e ↦ e ▸ hh⟩⟩

namespace PositiveCone

variable {C : PositiveCone M.carrier X n} {v : C.poset.Generics → ZFSet.{u}}

private theorem readsAt_eventually (he : Code C.poset T E) (ht : T ∈ M.carrier)
    (hv : ∀ x : C.poset.Generics, ∀ t, Happens E x.val t ↔ v x = t)
    (hd : D ∈ M.carrier) (hs : D ⊆ C.poset.P) (hc : IsCountableIn M.carrier D)
    (hu : ∀ p ∈ D, ∃ y ∈ T, ∀ u, At E p u ↔ u = y)
    (x : C.poset.Generics) (hp : p ∈ D) (hp' : p ∈ x.val) :
    At E p (v x) ∧ ∀ᶠ z in C.filter x.property, ReadsAt D T E p z := by
  have ha (q) (hq : q ∈ D) (hq' : q ∈ x.val) : At E q (v x) := by
    obtain ⟨y, -, hy⟩ := hu q hq
    exact (hy _).mpr ((hv x y).mp ⟨q, hq', (hy y).mpr rfl⟩)
  have hap := ha p hp hp'
  have hE := he.mem
  have ht' := trans ht (he.parts hap).2
  have hr : Definable2 M.carrier fun q z ↦ z ∈ q → At E q (v x) := by unfold At; zfdef
  have hb (q) (hq : q ∈ D) : Test M.carrier X n fun z ↦ z ∈ q → At E q (v x) :=
    (Test.of_borel C.ground C.arity_mem (C.borel_of_mem (hs hq))).imp
      (Test.const C.ground C.arity_mem _) C.ground C.arity_mem
  have hall : ∀ᶠ z in C.filter x.property, ∀ q ∈ D, z ∈ q → At E q (v x) := by
    refine (C.eventually_all x.property hd hc hr hb).mpr fun q hq ↦ ?_
    by_cases h : q ∈ x.val
    · exact Eventually.of_forall fun _ _ ↦ ha q hq h
    have hn := (C.eventually_not x.property
      (Test.of_borel C.ground C.arity_mem (C.borel_of_mem (hs hq)))).mpr
        (mt (C.sets.eventually_mem_iff x.property (hs hq)).mp h)
    exact hn.mono fun _ hz hh ↦ (hz hh).elim
  refine ⟨hap, ((C.sets.eventually_mem x.property hp').and hall).mono ?_⟩
  exact fun z hz ↦ ⟨hz.1, fun ⟨q, hq, hqz, hn⟩ ↦ hn
    ⟨_, (he.parts hap).2, hap, hz.2 q hq hqz⟩⟩

/-- A total array reading the element, simultaneously on every generic filter. -/
theorem read_element (C : PositiveCone M.carrier X n) (h : Base M.carrier X S)
    (hsec : Sections M.carrier X) (hc : TraceCCC M.carrier X) (hCH : CHIn M.carrier)
    (ht : T ∈ M.carrier) (hs : T ⊆ S) (he : Code C.poset T E)
    {v : C.poset.Generics → ZFSet.{u}}
    (hv : ∀ x : C.poset.Generics, ∀ t, Happens E x.val t ↔ v x = t) :
    ∃ f ∈ arraysOn S (tests M.carrier X S) S, (∀ z ∈ S, atLetter f ∅ z ∈ T) ∧
      ∀ x : C.poset.Generics, ∀ᶠ z in C.filter x.property, atLetter f ∅ z = v x := by
  obtain ⟨D, hd, hp, hcnt, hu, hdense⟩ := he.deciding ht (C.ccc hc) hv
  have hb : D ⊆ tests M.carrier X S := fun _ hh ↦
    h.tuple_borel hsec C.arity (C.borel_of_mem (hp hh))
  obtain ⟨G, hg, -⟩ := exists_generic M C.poset C.poset.one_mem_P
  obtain ⟨p, hp', -⟩ := hdense G hg
  obtain ⟨t, ht', -⟩ := hu p hp'
  obtain ⟨f, hf, hh⟩ := reading_array (h.stored hCH) (h.algebra hsec) hd hcnt hb ht he.mem
    hs ht' hu
  have hrow := hh ∅ (h.algebra hsec).empty
  refine ⟨f, hf, fun z hz ↦ (hrow z hz).1, fun x ↦ ?_⟩
  obtain ⟨p, hp', hpg⟩ := hdense x.val x.property
  obtain ⟨ha, hr⟩ := readsAt_eventually he ht hv hd hp hcnt hu x hp' hpg
  exact ((C.eventually_tuple x.property).and hr).mono fun z hz ↦
    (hrow z (h.tuples_sub C.arity hz.1)).2 _ hp' hz.2 _ ha

end PositiveCone

end TopologyByExample.Forcing
