/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Transfer.ChoiceTransfer
public import TopologyByExample.Forcing.Capture.Steps.Cone.Guide

/-!
# Lifting a guide on a positive cone

In an extension with the same countable subsets of old sets, the
forcing order on a cone is the lift of the old order. Old Borel
substitutions are still Borel. In particular a guide in the smaller
model still has Borel limits for all joint tests in the larger one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureStart CaptureFrame CaptureTraces CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X U m n f : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Old substitutions remain Borel after the change of model. -/
theorem CaptureFrame.Substitution.lift (h : Substitution V X m n f)
    (k : FixedCounts V W) (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    Substitution W X m n f := by
  refine ⟨k.sub h.mem, ?_, fun i hi j hj a ha ↦ (k.test_iff hx hn).mpr (h.read _ hi _ hj _ ha)⟩
  rw [tuples_ext k.sub hx hn, tuples_ext k.sub hx hm]
  exact h.func

/-- A relation passing the joint Borel tests in the larger model passes
them in the smaller one. -/
theorem CaptureStart.FixedCounts.borelPair_down (k : FixedCounts V W) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) (h : BorelPair W X m n R) :
    BorelPair V X m n R :=
  fun a ha f g hf hg ↦ (k.test_iff hx ha).mp
    (h a ha f g (hf.lift k hx hm ha) (hg.lift k hx hn ha))

/-- The two models have the same tuples and countable exceptional sets. -/
theorem CaptureStart.FixedCounts.joint_iff (k : FixedCounts V W) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    JointPositive W X m n R ↔ JointPositive V X m n R := by
  unfold JointPositive
  rw [k.countable_subsets hx, tuples_ext k.sub hx hm, tuples_ext k.sub hx hn]

/-- Forming a cone commutes with lifting a forcing order. -/
theorem ForcingPoset.below_of_lift {P : ForcingPoset V} {Q : ForcingPoset W}
    {p : ZFSet.{u}} {e : V ⊆ W} (he : Q = P.lift e) (hp : p ∈ P.P) (hq : p ∈ Q.P) :
    Q.below hq = (P.below hp).lift e := by
  subst Q
  rfl

namespace PositiveCone

variable {C : PositiveCone V X n}

/-- A cone with the same base in the larger model. -/
def lift (C : PositiveCone V X n) (k : FixedCounts V W) : PositiveCone W X n where
  ground := k.sub C.ground
  arity := C.arity
  base := C.base
  positive := by rw [k.positives_eq C.ground C.arity]; exact C.positive

/-- The cone with the old base has the lifted order. -/
theorem poset_lift (C : PositiveCone V X n) (k : FixedCounts V W) :
    (C.lift k).poset = C.poset.lift k.sub :=
  ForcingPoset.below_of_lift (k.positiveOrder_eq C.ground C.arity C.full (C.lift k).full)
    C.positive (C.lift k).positive

/-- A guide on a cone remains a guide in the larger model. -/
theorem Guide.lift (h : C.Guide U) (k : FixedCounts V W) : (C.lift k).Guide U := by
  refine ⟨k.sub h.mem, ?_, ?_, ?_⟩
  · rw [C.poset_lift k]
    exact ⟨h.filter.subset, h.filter.one_mem, h.filter.upward, h.filter.directed⟩
  · rw [k.borel_eq C.ground C.arity]
    exact h.decide
  intro m hm R hr
  exact (k.test_iff C.ground hm).mpr
    (h.limits m hm R (k.borelPair_down C.ground hm C.arity hr))

end PositiveCone

end TopologyByExample.Forcing
