/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Borel
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Read
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Support

/-!
# Supported truth at a fixed assignment

Along a sound iteration supported truth can be evaluated on the product
of the two filters even when they are not jointly generic. Implications
true at all prefix generics then transfer to matching witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.Iter

open TransitiveModel CaptureEvents CapturePatterns

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {wide : Bool}
  {i j f s T E F t : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Direct interpretation on the product of the prefix filter and the assignments
contained in the given pattern. -/
theorem seen_joint {C : Plan V wide} (I : C.Iter f i) (hg : IsGeneric I.poset G)
    (hs : C.Pattern i s) (hc : C.Sound f i) (ht : t ∈ V) (he : Code I.augmented T E) :
    I.Seen s E G t ↔ Happens E (joint G (C.follows i s)) t := by
  constructor
  · intro h
    obtain ⟨p, hp, w, hw, hws, ha⟩ := h.direct hg hs hc ht he.mem
    exact ⟨_, mem_joint.mpr ⟨hp, hw, hws⟩, ha⟩
  rintro ⟨_, ⟨p, hp, w, ⟨hw, hws⟩, rfl⟩, ha⟩
  exact ⟨_, hp, _, hw, hws, he.forces ha⟩

/-- Finite intersections of tests at a fixed assignment. -/
theorem seen_inter {C : Plan V true} (I : C.Iter f i) (hg : IsGeneric I.poset G)
    (hs : C.Pattern i s) (hc : C.Sound f i) (ht : t ∈ V)
    (he : Code I.augmented T E) (hf : Code I.augmented T F) :
    I.Seen s (E ∩ F) G t ↔ I.Seen s E G t ∧ I.Seen s F G t := by
  rw [I.seen_joint hg hs hc ht (he.inter hf), I.seen_joint hg hs hc ht he,
    I.seen_joint hg hs hc ht hf]
  exact happens_inter he hf (joint_filter hg.toIsFilter (hs.generic rfl I.mem).toIsFilter)

/-- At a fixed pattern, an implication of interpretations at every prefix generic
transfers witnesses without changing the witnessing condition. -/
theorem Witness.of_seen {C : Plan M.carrier wide} {J : C.Iter f j}
    (h : J.Witness i G s E t) (hs : C.Pattern j s) (hc : C.Sound f j)
    (ht : t ∈ M.carrier) (hf : Code J.augmented T F)
    (hi : ∀ H, IsGeneric J.poset H → J.Seen s E H t → J.Seen s F H t) :
    J.Witness i G s F t := by
  obtain ⟨p, hp, hg, hm, he⟩ := h
  exact ⟨p, hp, hg, hm, (J.supported_iff hp hs hc ht hf).mpr
    fun _ hH hpg ↦ hi _ hH ⟨_, hpg, he⟩⟩

end TopologyByExample.Forcing.CaptureIteration.Plan.Iter
