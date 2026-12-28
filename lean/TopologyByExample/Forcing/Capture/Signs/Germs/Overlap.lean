/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Borel
public import TopologyByExample.Forcing.Capture.Iteration.Pure.EventFilter
public import TopologyByExample.Forcing.Capture.Signs.Germs.Rule

/-!
# The Boolean meaning of the graph tests

For an element name, overlap with an arbitrary open relation is precisely
the assertion that the value of the name belongs to the relation.
Projection tests eventual membership without having to choose a single
ground value for this name.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i j f δ Y E A B t : ZFSet.{u}} {K : C.Iter f δ}
  (L : LabelPlan K o Y E)
  {I : C.Iter f i} {J : C.Iter f j} {a : Variable Y J}

/-- The entry on a principal germ can be detected by projection of a single column. -/
theorem eventually_constant (ho : o ⊆ i) (h : i ⊆ j) (hj : j ⊆ δ)
    (ha : a.Realizes A) (x : I.augmented.Generics) (ht : t ∈ apply Y j) :
    (∀ᶠ y in germFilter (L.hom I J ho h hj) x, a.eval y = t) ↔
      Happens (C.rho f i j (apply Y j) A) x.val t :=
  (eventually_congr (.of_forall fun y ↦ (ha.iff y _).symm)).trans
    ((L.answers I J ho h hj).eventually_happens h x (L.alphabet J) ht ha.code)

/-- An open relation and a graph have a common true column on the pure event
where the name belongs to the relation. -/
theorem eventually_overlap (ho : o ⊆ i) (h : i ⊆ j) (hj : j ⊆ δ)
    (ha : a.Realizes A) (hb : Code J.augmented (apply Y j) B) (x : I.augmented.Generics) :
    (∀ᶠ y in germFilter (L.hom I J ho h hj) x, Happens B y.val (a.eval y)) ↔
      Happens (C.rho f i j {∅} (presence (A ∩ B))) x.val ∅ := by
  refine Iff.trans ?_ ((L.answers I J ho h hj).eventually_happens h x
    (singleton_mem (empty_mem _)) (ZFSet.mem_singleton.mpr rfl) (ha.code.inter hb).presence)
  refine eventually_congr (.of_forall fun y ↦ ?_)
  rw [happens_presence]
  constructor
  · exact fun h ↦ ⟨_, (happens_inter ha.code hb y.property.toIsFilter).mpr
      ⟨(ha.iff y _).mpr rfl, h⟩⟩
  rintro ⟨t, ht⟩
  obtain ⟨ha', hb'⟩ := (happens_inter ha.code hb y.property.toIsFilter).mp ht
  rw [(ha.iff y _).mp ha']
  exact hb'

/-- At a point the direct rule always gives the intended one-step projection. -/
theorem single_value {J : C.Iter f (insert i i)} {a : Variable Y J}
    (ho : o ⊆ i) (hj : insert i i ⊆ δ) (ha : a.Realizes A)
    (x : J.prev.augmented.Generics) {p : ZFSet.{u}} (hp : p ∈ x.val)
    (hs : L.Single i (insert i i) A p t) :
    ((L.one J ho hj).label a).eval x = t := by
  obtain ⟨-, U, -, V, -, huv, he, hv⟩ := hs
  obtain ⟨b, hb, h⟩ := (L.table J ho hj).sound U V huv
  exact ((L.one J ho hj).label_congr ((L.agree_iff ha hb).mp he) x).trans
    ((h.iff x t).mp ⟨_, hp, hv⟩)

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
