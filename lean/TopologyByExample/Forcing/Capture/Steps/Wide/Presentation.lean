/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Suffix

/-!
# Reading a prefix in an earlier model

The data needed in the earlier model are the vertex set, the set of
conditions and the order relation. This gives both stability for pure
decisions and the trace chain condition in the presence of the disjoint
suffix, once it is known for ordinary prefix generics.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A poset belongs to a smaller model as soon as the underlying set and
the order relation belong to that model. -/
theorem ForcingPoset.exists_lift_of_mem {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] (P : ForcingPoset W) (h : V ⊆ W)
    (hp : P.P ∈ V) (hl : P.le ∈ V) : ∃ Q : ForcingPoset V, P = Q.lift h :=
  ⟨⟨P.P, P.le, P.one, hp, hl, trans hp P.one_mem_P, P.one_mem_P, P.le_subset, P.le_refl,
    P.le_trans, P.le_one⟩, rfl⟩

namespace CaptureWide

open CaptureIteration CaptureIteration.Plan CaptureTraces CaptureProjection

variable {M : CTM.{u}} {C : Plan M.carrier true} {i f X : ZFSet.{u}} {I : C.Iter f i}

/-- The preparation and the chain condition give stability for arbitrary assignments. -/
theorem Safe.stable (h : Safe I) : I.Stable :=
  fun _ hh ↦ ⟨h.prepared.fixed hh, fun _ ha hs hh' ↦ h.stays hh _ ha ⟨hs, hh'⟩⟩

/-- The wide soundness condition can be checked prefix by prefix. -/
theorem sound_of_safe (h : Safe I) (hp : ∀ j, ∀ hj : j ∈ i, Safe (I.stage _ hj)) :
    C.Sound f i := by
  unfold Plan.Sound
  rw [ite_eq_left rfl]
  intro j J hj
  rcases J.ord.eq_or_mem_of_subset I.ord hj with rfl | hji
  · exact h.stable
  exact (hp _ hji).stable

/-- A closed presentation of the prefix containing the vertex set. -/
def Presentation (I : C.Iter f i) (X : ZFSet.{u}) : Prop :=
  ∃ N : CTM.{u}, ClosedOver N M ∧ X ∈ N.carrier ∧ I.poset.P ∈ N.carrier ∧
    I.poset.le ∈ N.carrier ∧
    ∀ H, ∀ hh : IsGeneric (C.sys.tail I.mem) H, ClosedOver N (M.extend _ hh)

namespace Presentation

/-- Membership in the prepared model. -/
theorem vertices (h : Presentation I X) : X ∈ M.carrier := by
  obtain ⟨_, hn, hx, -⟩ := h
  exact hn.fixed.sub hx

/-- Forget the vertex set. -/
theorem prepared (h : Presentation I X) : Prepared I := by
  obtain ⟨N, hn, _, hp, hl, ht⟩ := h
  obtain ⟨Q, he⟩ := I.poset.exists_lift_of_mem hn.fixed.sub hp hl
  exact ⟨N, hn, Q, he, ht⟩

/-- The disjoint suffix preserves trace ccc in the prefix extension. -/
theorem traceStable (h : Presentation I X) (hc : HasCCC M.carrier I.poset)
    (ht : ∀ G, ∀ hg : IsGeneric I.poset G, TraceCCC (M.extend _ hg).carrier X) :
    TraceStable I X := by
  obtain ⟨N, hn, hx, hp, hl, hs⟩ := h
  obtain ⟨Q, he⟩ := I.poset.exists_lift_of_mem hn.fixed.sub hp hl
  exact traceStable_of_closed hn Q he hs hc hx ht

end Presentation

end CaptureWide

end TopologyByExample.Forcing
