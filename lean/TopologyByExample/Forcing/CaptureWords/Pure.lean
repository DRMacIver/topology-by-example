/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWords.Cylinder

/-!
# Pure answers with a fixed pattern

At a prefix generic, truth at the chosen pattern amounts to a
matching condition forcing the answer in the longer iteration.
Finite families of such witnesses can be combined, without losing
the match or the prefix.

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

/-- A condition following the given pattern above a filter. -/
structure Follows (J : C.Iter f j) (i s : ZFSet.{u}) (G : Set ZFSet.{u})
    (p : ZFSet.{u}) : Prop where
  /-- A condition at the upper cut. -/
  mem : p ∈ J.poset.P
  /-- Its restriction belongs to the filter. -/
  cut : restrict p i ∈ G
  /-- Its tail has the specified guide. -/
  match_guide : Matches i j s p

/-- Matching witnesses can be intersected. -/
theorem Follows.meet (hp : Follows J i s G p) (hq : Follows J i s G q)
    (hi : i ⊆ j) (hg : IsGeneric I.poset G) (hs : IsFunction s) :
    ∃ r, Follows J i s G r ∧ J.poset.Le r p ∧ J.poset.Le r q := by
  obtain ⟨r, hrp, hrq, hrg, hr⟩ := J.meet_generic I hi hg (J.mem_iff.mp hp.mem)
    (J.mem_iff.mp hq.mem) hp.cut hq.cut
    (fun k a b h h' ↦ hs.2 k a b (hp.match_guide h) (hq.match_guide h'))
  refine ⟨_, ⟨hrp.mem_left, hrg, ?_⟩, hrp, hrq⟩
  rw [Matches, hr]
  exact fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hp.match_guide h) (fun h ↦ hq.match_guide h)

/-- The empty condition always follows the pattern. -/
theorem follows_empty (J : C.Iter f j) (hg : IsGeneric I.poset G) :
    Follows J i s G ∅ := by
  refine ⟨J.poset.one_mem_P, ?_, ?_⟩
  · rw [(C.empty_valid i).cut_eq (fun _ h ↦ h)]
    exact hg.one_mem
  rw [Matches, guide_empty]
  exact fun _ hz ↦ False.elim (ZFSet.notMem_empty _ (mem_restrict.mp hz).1)

/-- A pure answer to one parameterised event. -/
def Answer (J : C.Iter f j) (i s E : ZFSet.{u}) (G : Set ZFSet.{u}) (t : ZFSet.{u}) :=
  ∃ p, Follows J i s G p ∧ CaptureEvents.Forces J.poset E p t

/-- The cylinder formulation of a pure answer. -/
theorem answer_iff (he : Code J.poset T E) :
    Answer J i s E G t ↔ J.Witness i G s (cylinder J T E) t := by
  constructor
  · rintro ⟨p, hp, hf⟩
    exact ⟨p, hp.mem, hp.cut, hp.match_guide, (supported_cylinder he).mpr hf⟩
  rintro ⟨p, hp, hg, hm, hf⟩
  exact ⟨p, ⟨hp, hg, hm⟩, (supported_cylinder he).mp hf⟩

/-- Answering negatively means that a matching refutation exists. -/
theorem reject (B : C.Built R Z d f j) (I : C.Iter f i) (hi : i ⊆ j)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hs : C.Pattern i s) (hg : IsGeneric I.poset G)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (he : Code B.iter.poset T E)
    (hn : ¬ Answer B.iter i s E G t) :
    ∃ p, Follows B.iter i s G p ∧ Refutes B.iter.poset E p t := by
  have hh := cylinder_code hT he
  obtain ⟨p, hp, hp', hm, b, hb, -, hr⟩ := (B.answers I hi hc).of_not hs hg hT ht hh
    (fun h ↦ hn ((answer_iff he).mpr h))
  refine ⟨p, ⟨hp, hp', hm⟩, fun q hq hl ha ↦ ?_⟩
  exact refutes_of_complement hh hr _ (ZFSet.pair_mem_prod.mpr ⟨hq, hb⟩)
    (prodPoset_le_iff.mpr ⟨hl, .refl hb⟩) ((at_cylinder he hb).mpr ha)

/-- Any finite list of negative answers can be enforced simultaneously
below a given matching condition. -/
theorem reject_finite (B : C.Built R Z d f j) (I : C.Iter f i) (hi : i ⊆ j)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hs : C.Pattern i s) (hg : IsGeneric I.poset G)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hp : Follows B.iter i s G p)
    {A : Set ZFSet.{u}} (ha : A.Finite)
    (he : ∀ a ∈ A, Code B.iter.poset T (apply E a))
    (hn : ∀ a ∈ A, ¬ Answer B.iter i s (apply E a) G t) :
    ∃ q, Follows B.iter i s G q ∧ B.iter.poset.Le q p ∧
      ∀ a ∈ A, Refutes B.iter.poset (apply E a) q t := by
  induction A, ha using Set.Finite.induction_on with
  | empty => exact ⟨_, hp, .refl hp.mem, fun _ h ↦ h.elim⟩
  | @insert a A _ _ ih =>
    obtain ⟨r, hr, hrp, h⟩ := ih (fun _ ha ↦ he _ (Set.mem_insert_of_mem _ ha))
      (fun _ ha ↦ hn _ (Set.mem_insert_of_mem _ ha))
    obtain ⟨q, hq, hq'⟩ := reject B I hi hc hs hg hT ht (he a (Set.mem_insert _ _))
      (hn a (Set.mem_insert _ _))
    obtain ⟨u, hu, hur, huq⟩ := hr.meet hq hi hg hs.fn
    refine ⟨_, hu, hur.trans hrp, ?_⟩
    rintro b (rfl | hb)
    · exact hq'.mono huq
    exact (h _ hb).mono hur

end TopologyByExample.Forcing.CaptureWords
