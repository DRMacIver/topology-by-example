/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.FixedChanges
public import TopologyByExample.Forcing.Capture.Iteration.Pure.PatternTruth

/-!
# Interpreting changes without a joint generic

The old recurrence at a fixed assignment is a recurrence of supported
truth values for the prefix orders. An increment is possible precisely
when some prefix generic sees the output but does not yet see the layer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureRecurrence

variable {M : CTM.{u}} {C : Plan M.carrier true} {G : Set ZFSet.{u}}
  {i δ f X m n H x s α t : ZFSet.{u}} {K : C.Iter f δ} {c : Cuts M.carrier i δ x}
  {R : Step M.carrier}

/-- An assignment valid at the first cut is valid at every later cut. -/
theorem cut_pattern (K : C.Iter f δ) (c : Cuts M.carrier i δ x) (hs : C.Pattern i s)
    (hn : n ∈ ZFSet.omega) : C.Pattern (apply x n) s :=
  hs.tail (c.first ▸ trans K.mem (c.inside _ (zfNat_mem_omega 0)))
    (trans K.mem (c.inside _ hn)) (c.lower hn)

/-- One stage is closed at a given tuple and assignment if the next application
of the operator gives no new answers to any prefix generic. -/
def ClosedAt (K : C.Iter f δ) (c : Cuts M.carrier i δ x) (X m : ZFSet.{u})
    (R : Step M.carrier) (H s α t : ZFSet.{u}) : Prop :=
  ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ G, IsGeneric (K.stage _ (c.inside n hn)).poset G →
    (K.stage _ (c.inside n hn)).Seen s (R.out (apply H α) n) G t →
    (K.stage _ (c.inside n hn)).Seen s
      ((orders K c).layer (tuples M.carrier X m) (apply H α) n) G t

namespace Regular

variable (h : Regular (orders K c) X m R H)
include h

/-- At one fixed assignment the literal union defining a layer is still a union. -/
theorem seen_layer (hc : C.Sound f δ) (hs : C.Pattern i s)
    (hn : n ∈ ZFSet.omega) (hα : α ∈ aleph1In M.carrier) (ht : t ∈ tuples M.carrier X m)
    (hg : IsGeneric (K.stage _ (c.inside n hn)).poset G) :
    (K.stage _ (c.inside n hn)).Seen s
      ((orders K c).layer (tuples M.carrier X m) (apply H α) n) G t ↔
    ∃ β ∈ α, (K.stage _ (c.inside n hn)).Seen s (R.out (apply H β) n) G t := by
  have I := K.stage _ (c.inside n hn)
  have hp := cut_pattern K c hs hn
  have hc' := hc.cut (K.ord.isTransitive _ (c.inside _ hn))
  have ht' := trans h.params ht
  rw [I.seen_joint hg hp hc' ht' (h.good hα n hn).toCode, h.interpret hα hn]
  exact exists_congr fun _ ↦ and_congr_right fun hβ ↦
    (I.seen_joint hg hp hc' ht' (h.output (smaller hα hβ) hn).toCode).symm

/-- At a given cut and tuple, changes are witnessed by a prefix generic. -/
theorem change_seen (hc : C.Sound f δ) (hs : C.Pattern i s)
    (hn : n ∈ ZFSet.omega) (hα : α ∈ aleph1In M.carrier) (ht : t ∈ tuples M.carrier X m) :
    ChangeAt K c X m R H s n α t ↔ ∃ G, IsGeneric (K.stage _ (c.inside n hn)).poset G ∧
      (K.stage _ (c.inside n hn)).Seen s (R.out (apply H α) n) G t ∧
      ¬ (K.stage _ (c.inside n hn)).Seen s
        ((orders K c).layer (tuples M.carrier X m) (apply H α) n) G t := by
  have I := K.stage _ (c.inside n hn)
  have hp := cut_pattern K c hs hn
  have hc' := hc.cut (K.ord.isTransitive _ (c.inside _ hn))
  have ht' := trans h.params ht
  have hE := (h.good hα n hn).toCode
  have eq (G) (hg : IsGeneric I.poset G) :
      Happens (increment (orders K c) (tuples M.carrier X m) R H α n)
        (joint G (C.follows (apply x n) s)) t ↔
      I.Seen s (R.out (apply H α) n) G t ∧
      ¬ I.Seen s ((orders K c).layer (tuples M.carrier X m) (apply H α) n) G t := by
    rw [← I.seen_joint hg hp hc' ht' (h.borel_increment hα hn).toCode, increment,
      (orders K c).difference_eq hn]
    exact (I.seen_inter hg hp hc' ht' (h.output hα hn).toCode
      (opposite_code _ h.params hE.mem)).trans
        (and_congr Iff.rfl (I.seen_opposite hg hp hc' h.params ht hE))
  rw [h.changeAt_iff hn hα]
  constructor
  · rintro ⟨p, hp, ha⟩
    obtain ⟨G, hg, hpg⟩ := exists_generic M I.poset hp
    exact ⟨G, hg, (eq _ hg).mp ((happens_portion hg.toIsFilter ht).mp ⟨_, hpg, ha⟩)⟩
  rintro ⟨G, hg, h⟩
  obtain ⟨p, hp, ha⟩ := (happens_portion hg.toIsFilter ht).mpr ((eq _ hg).mpr h)
  exact ⟨_, hg.subset hp, ha⟩

/-- Closure along the assignment is equivalent to the absence of changes. -/
theorem closed_iff (hc : C.Sound f δ) (hs : C.Pattern i s)
    (hα : α ∈ aleph1In M.carrier) (ht : t ∈ tuples M.carrier X m) :
    ClosedAt K c X m R H s α t ↔ ¬ ActiveAt K c X m R H s α t := by
  constructor
  · rintro hclosed ⟨n, hn, hch⟩
    obtain ⟨G, hg, hout, hnot⟩ := (h.change_seen hc hs hn hα ht).mp hch
    exact hnot (hclosed _ hn _ hg hout)
  intro hn n hn' G hg hout
  by_contra hnot
  exact hn ⟨_, hn', (h.change_seen hc hs hn' hα ht).mpr ⟨_, hg, hout, hnot⟩⟩

end Regular

end TopologyByExample.Forcing.CaptureProjection
