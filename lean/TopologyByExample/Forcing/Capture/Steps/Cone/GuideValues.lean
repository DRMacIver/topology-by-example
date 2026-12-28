/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.Guide
public import TopologyByExample.Forcing.Boolean.TruthFilter
public import TopologyByExample.Forcing.Capture.Steps.Cone.Reading

/-!
# Guide limits and pure decisions

A guide decides finitely many Borel predicates on one of its members.
For an event read by a joint test, having a positive answer in the guide
is equivalent to being forced by one of its members. This identifies
the pure projection of a name with a Borel limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone.Guide

open TransitiveModel CaptureTraces CaptureStart CaptureVertices CaptureFrame CaptureEvents
open Capture.Trace (Large)
open Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m n U p t E : ZFSet.{u}}
  {C : PositiveCone V X n} {R : ZFSet.{u} → Prop}

/-- A Borel predicate holds throughout some guide member exactly when its
restriction to the cone is selected. -/
theorem large_iff (h : C.Guide U) (hr : Test V X n R) :
    Large U R ↔ ZFSet.sep R C.base ∈ U := by
  refine ⟨fun ⟨p, hp, hh⟩ ↦ ?_, fun hp ↦ ⟨_, hp, fun _ hz ↦ (ZFSet.mem_sep.mp hz).2⟩⟩
  have hp' := h.filter.subset hp
  have hs : p ⊆ ZFSet.sep R C.base := fun _ hz ↦ ZFSet.mem_sep.mpr ⟨C.sub hp' hz, hh _ hz⟩
  have ha := C.mem_iff.mpr ⟨hr.restrict C.ground C.arity_mem C.base_borel,
    positive_mono (C.pos hp') hs, ZFSet.sep_subset⟩
  exact h.filter.upward hp ha ((C.le_iff hp' ha).mpr hs)

/-- A guide chooses one of the two truth values of each Borel test. -/
theorem large_not (h : C.Guide U) (hr : Test V X n R) :
    Large U (fun z ↦ ¬ R z) ↔ ¬ Large U R := by
  constructor
  · rintro ⟨p, hp, hn⟩ ⟨q, hq, hy⟩
    obtain ⟨r, hr, hp', hq'⟩ := h.filter.directed hp hq
    obtain ⟨z, hz⟩ := C.sets.nonempty (h.filter.subset hr)
    exact hn _ (C.sets.subset hp' hz) (hy _ (C.sets.subset hq' hz))
  intro hn
  have hd := h.decide _ (hr.restrict C.ground C.arity_mem C.base_borel) ZFSet.sep_subset
  refine ⟨_, hd.resolve_left (mt (h.large_iff hr).mpr hn), fun z hz hh ↦ ?_⟩
  exact (ZFSet.mem_sdiff.mp hz).2 (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp hz).1, hh⟩)

/-- A condition in a guide can be refined in that guide to agree with
its limits on finitely many tests. -/
theorem finite_refine (h : C.Guide U) (hp : p ∈ U) {D : Set ZFSet.{u}} (hd : D.Finite)
    {T : ZFSet.{u} → ZFSet.{u} → Prop} (ht : ∀ a ∈ D, Test V X n (T a)) :
    ∃ q ∈ U, q ⊆ p ∧ ∀ a ∈ D, ∀ z ∈ q, T a z ↔ Large U (T a) := by
  induction D, hd using Set.Finite.induction_on with
  | empty => exact ⟨_, hp, fun _ h ↦ h, fun _ h ↦ h.elim⟩
  | @insert a D _ _ ih =>
    obtain ⟨q, hq, hqp, hh⟩ := ih (fun _ h ↦ ht _ (Set.mem_insert_of_mem _ h))
    have ha : ∃ r ∈ U, ∀ z ∈ r, T a z ↔ Large U (T a) := by
      by_cases hl : Large U (T a)
      · obtain ⟨r, hr, hv⟩ := hl
        exact ⟨_, hr, fun _ hz ↦ iff_of_true (hv _ hz) ⟨_, hr, hv⟩⟩
      obtain ⟨r, hr, hv⟩ := (h.large_not (ht a (Set.mem_insert _ _))).mpr hl
      exact ⟨_, hr, fun _ hz ↦ iff_of_false (hv _ hz) hl⟩
    obtain ⟨r, hr, hv⟩ := ha
    obtain ⟨s, hs, hsq, hsr⟩ := h.filter.directed hq hr
    refine ⟨_, hs, fun _ hz ↦ hqp (C.sets.subset hsq hz), fun b hb z hz ↦ ?_⟩
    rcases hb with rfl | hb
    · exact hv _ (C.sets.subset hsr hz)
    exact hh _ hb _ (C.sets.subset hsq hz)

variable {M : CTM.{u}} {C : PositiveCone M.carrier X n} {T : ZFSet.{u}}
  {P : C.poset.Generics → Prop}

/-- Some condition in the guide ensures the given assertion. -/
def Answers (_g : C.Guide U) (P : C.poset.Generics → Prop) :=
  ∃ p ∈ U, ∀ x : C.poset.Generics, p ∈ x.val → P x

theorem answers_event (g : C.Guide U) (he : Code C.poset T E) (ht : t ∈ M.carrier)
    (h : ∀ x : C.poset.Generics, Happens E x.val t ↔ P x) :
    (∃ p ∈ U, CaptureEvents.Forces C.poset E p t) ↔ g.Answers P := by
  refine exists_congr fun p ↦ and_congr_right fun _ ↦ (CaptureEvents.forces_iff he ht).trans ?_
  exact ⟨fun hh x hp ↦ (h x).mp (hh _ x.property hp),
    fun hh G hg hp ↦ (h ⟨G, hg⟩).mpr (hh _ hp)⟩

theorem answers_test (g : C.Guide U) (hr : Test M.carrier X n R)
    (h : ∀ x : C.poset.Generics, P x ↔ ∀ᶠ z in C.filter x.property, R z) :
    g.Answers P ↔ Large U R := by
  constructor
  · rintro ⟨p, hp, hf⟩
    by_contra hn
    obtain ⟨q, hq, hq'⟩ := (g.large_not hr).mpr hn
    obtain ⟨r, hu, hrp, hrq⟩ := g.filter.directed hp hq
    obtain ⟨G, hg, hrg⟩ := exists_generic M C.poset (g.filter.subset hu)
    have hh := (h ⟨G, hg⟩).mp (hf _ (hg.upward hrg (g.filter.subset hp) hrp))
    obtain ⟨z, hz, hv⟩ := ((C.sets.eventually_mem hg hrg).and hh).exists
    exact hq' _ (C.sets.subset hrq hz) hv
  rintro ⟨p, hp, hh⟩
  exact ⟨_, hp, fun x hpx ↦ (h x).mpr ((C.sets.eventually_mem x.property hpx).mono hh)⟩

variable {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The pure answer to an event is the guide limit of its reading. -/
theorem forces_iff (h : C.Guide U) (hm : m ∈ ZFSet.omega)
    (he : Code C.poset (tuples M.carrier X m) E) (hr : C.Reading m E R)
    (ht : t ∈ tuples M.carrier X m) :
    (∃ p ∈ U, CaptureEvents.Forces C.poset E p t) ↔ Large U (R t) := by
  have hv := trans (tuples_mem _ C.ground _ (trans omega_mem hm)) ht
  exact (h.answers_event he hv (fun _ ↦ Iff.rfl)).trans
    (h.answers_test (hr.joint.fibre C.ground hm C.arity ht) (fun x ↦ hr.reads _ ht _ x.property))

/-- The projected event is Borel in the parameter. -/
theorem projected (h : C.Guide U) (hm : m ∈ ZFSet.omega)
    (he : Code C.poset (tuples M.carrier X m) E) (hr : C.Reading m E R) :
    Test M.carrier X m fun t ↦ ∃ p ∈ U, CaptureEvents.Forces C.poset E p t :=
  (h.limits _ hm _ hr.joint).of_iff fun _ ht ↦ (h.forces_iff hm he hr ht).symm

end TopologyByExample.Forcing.PositiveCone.Guide
