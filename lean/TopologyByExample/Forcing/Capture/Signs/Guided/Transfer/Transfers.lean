/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Answers
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Boolean
public import TopologyByExample.Forcing.Capture.Iteration.Pure.PatternElements
public import TopologyByExample.Forcing.Capture.Iteration.Pure.PatternTruth

/-!
# Transfer of an event along a fixed assignment

The two events may be different, as in a numerical bound before and
after projection. It suffices that each matching witness at the upper
cut implies the lower event on the actual prefix. This assertion
composes, and a failure at one cut gives a matching failure farther up.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CaptureEvents CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k f s E F H T t : ZFSet.{u}} {G : Set ZFSet.{u}}
  {I : C.Iter f i} {J : C.Iter f j} {K : C.Iter f k}

/-- An implication valid on all augmented generics also holds at supported truth. -/
theorem Iter.Seen.imp (he : I.Seen s E G t) (ht : t ∈ M.carrier)
    (hE : Code I.augmented T E) (hF : Code I.augmented T F)
    (h : ∀ H, IsGeneric I.augmented H → Happens E H t → Happens F H t) :
    I.Seen s F G t := by
  obtain ⟨p, hp, hf⟩ := he
  exact ⟨p, hp, hf.imp ht hE hF h⟩

/-- Conjunction for either size of the guide alphabet. -/
theorem Iter.seen_meet (I : C.Iter f i) (hg : IsGeneric I.poset G)
    (hs : C.Pattern i s) (hc : C.Sound f i) (ht : t ∈ M.carrier)
    (he : Code I.augmented T E) (hf : Code I.augmented T F) :
    I.Seen s (E ∩ F) G t ↔ I.Seen s E G t ∧ I.Seen s F G t := by
  rw [I.seen_joint hg hs hc ht (he.inter hf), I.seen_joint hg hs hc ht he,
    I.seen_joint hg hs hc ht hf]
  exact happens_inter he hf (joint_filter hg.toIsFilter (hs.follows_filter I.mem))

/-- Two matching witnesses can be combined while retaining the assignment. -/
theorem Iter.Witness.inter (he : J.Witness i G s E t) (hf : J.Witness i G s F t)
    (h : i ⊆ j) (hg : IsGeneric I.poset G) (hs : C.Pattern i s) (hc : C.Sound f i)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code J.augmented T E)
    (hF : Code J.augmented T F) : J.Witness i G s (E ∩ F) t := by
  have hp := I.rho_code J hT hE.mem
  have hq := I.rho_code J hT hF.mem
  have hv := (I.seen_meet hg hs hc (trans hT ht) hp hq).mpr
    ⟨(I.seen_rho J h hg hs hc hT ht hE.mem).mpr he,
      (I.seen_rho J h hg hs hc hT ht hF.mem).mpr hf⟩
  refine (I.seen_rho J h hg hs hc hT ht (hE.inter hF).mem).mp
    (hv.imp (trans hT ht) (hp.inter hq) (I.rho_code J hT (hE.inter hF).mem) ?_)
  intro L hL hu
  exact (I.rho_and J h hL hT ht hE hT ht hF hT ht (hE.inter hF)
    (fun _ hg ↦ happens_inter hE hF hg.toIsFilter)).mpr
    ((happens_inter hp hq hL.toIsFilter).mp hu)

/-- On every prefix generic the upper event with a matching witness implies
the lower event. The two codes are read at the same assignment. -/
def Transfers (I : C.Iter f i) (J : C.Iter f j) (s E F t : ZFSet.{u}) :=
  ∀ G, IsGeneric I.poset G → J.Witness i G s F t → I.Seen s E G t

namespace Transfers

theorem refl (I : C.Iter f i) : Transfers I I s E E t :=
  fun _ hg ↦ (I.witness_self hg).mp

/-- The intermediate bound can be used as an input to an earlier segment. -/
theorem comp (h : Transfers I J s E F t) (h' : Transfers J K s F H t)
    (hij : i ⊆ j) (hjk : j ⊆ k) (hs : C.Pattern j s) (hc : C.Sound f j)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hf : Code J.augmented T F) (hh : H ∈ M.carrier) :
    Transfers I K s E H t := by
  intro G hg hw
  refine h G hg ((I.witness_iterate J K hij hjk hs.fn hT ht hh hw).of_seen
    hs hc (trans hT ht) hf ?_)
  exact fun _ hL hu ↦ h' _ hL ((J.seen_rho K hjk hL hs hc hT ht hh).mp hu)

/-- Failure of a transferred event has a matching witness at the upper cut. -/
theorem failure (h : Transfers I J s E F t) (ha : Answers I J) (hs : C.Pattern i s)
    (hg : IsGeneric I.poset G) (hT : T ∈ M.carrier) (ht : t ∈ T)
    (hf : Code J.augmented T F) (hn : ¬ I.Seen s E G t) :
    J.Witness i G s (opposite J.augmented T F) t :=
  ha.of_not hs hg hT ht hf (fun w ↦ hn (h G hg w))

end Transfers

end TopologyByExample.Forcing.CaptureIteration.Plan
