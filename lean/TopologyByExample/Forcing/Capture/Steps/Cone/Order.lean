/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.SetOrder
public import TopologyByExample.Forcing.Capture.Frame.Start.Positive

/-!
# Forcing below a positive Borel set of tuples

Conditions are positive Borel subsets of a fixed base, ordered by inclusion.
The induced filter is on old tuples. It makes sense for every arity,
including zero, without choosing a tuple common to all its members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureStart CaptureVertices Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X n p q : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The data specifying a positive cone in a finite power. -/
structure PositiveCone (V : Set ZFSet.{u}) [TransitiveModel V] (X n : ZFSet.{u}) where
  /-- The set of vertices in the ground model. -/
  ground : X ∈ V
  /-- The arity of a tuple. -/
  arity : n ∈ ZFSet.omega
  /-- The base of the cone. -/
  base : ZFSet.{u}
  /-- The base is a positive Borel set. -/
  positive : base ∈ positives V X n

namespace PositiveCone

variable (C : PositiveCone V X n)

include C in
theorem arity_mem : n ∈ V := trans omega_mem C.arity

include C in
theorem domain_mem : tuples V X n ∈ V := tuples_mem _ C.ground _ C.arity_mem

theorem base_borel : C.base ∈ borel V X n := (mem_positives.mp C.positive).1

theorem base_subset : C.base ⊆ tuples V X n := borel_sub C.ground C.arity_mem C.base_borel

include C in
theorem full : Positive V X n (tuples V X n) :=
  positive_mono (mem_positives.mp C.positive).2 C.base_subset

/-- The forcing used at a positive-cone step. -/
def poset : ForcingPoset V :=
  (positiveOrder C.ground C.arity_mem C.full).below C.positive

theorem mem_iff : p ∈ C.poset.P ↔ p ∈ borel V X n ∧ Positive V X n p ∧ p ⊆ C.base := by
  refine (ForcingPoset.mem_below (P := positiveOrder C.ground C.arity_mem C.full)
    C.positive).trans ?_
  change ZFSet.pair p C.base ∈ ZFSet.pairSep _ _ _ ↔ _
  rw [Filling.pair_mem_pairSep, and_iff_right C.positive, mem_positives, and_assoc]

theorem le_iff (hp : p ∈ C.poset.P) (hq : q ∈ C.poset.P) :
    C.poset.Le p q ↔ p ⊆ q := by
  have hp' := (ForcingPoset.mem_below _).mp hp
  have hq' := (ForcingPoset.mem_below _).mp hq
  refine (ForcingPoset.below_le (P := positiveOrder C.ground C.arity_mem C.full)
    C.positive).trans ((and_iff_left hq').trans ?_)
  change ZFSet.pair p q ∈ ZFSet.pairSep _ _ _ ↔ _
  refine Filling.pair_mem_pairSep.trans ?_
  exact (and_iff_right hp'.mem_left).trans (and_iff_right hq'.mem_left)

theorem compat_iff (hp : p ∈ C.poset.P) (hq : q ∈ C.poset.P) :
    C.poset.Compat p q ↔ Positive V X n (p ∩ q) := by
  have hp' := (ForcingPoset.mem_below _).mp hp
  have hq' := (ForcingPoset.mem_below _).mp hq
  exact (ForcingPoset.below_compat _ hp' hq').trans (positiveOrder_compat hp'.mem_left hq'.mem_left)

theorem ccc (hc : TraceCCC V X) : HasCCC V C.poset :=
  (positiveOrder_ccc C.ground C.arity C.full hc).below C.positive

theorem borel_of_mem (hp : p ∈ C.poset.P) : p ∈ borel V X n := (C.mem_iff.mp hp).1

theorem pos (hp : p ∈ C.poset.P) : Positive V X n p := (C.mem_iff.mp hp).2.1

theorem sub (hp : p ∈ C.poset.P) : p ⊆ C.base := (C.mem_iff.mp hp).2.2

theorem tuple (hp : p ∈ C.poset.P) : p ⊆ tuples V X n := fun _ h ↦ C.base_subset (C.sub hp h)

theorem sets : C.poset.SetOrder where
  le_iff _ _ := C.le_iff
  nonempty _ hp := by
    obtain ⟨t, _, _, _, h⟩ := C.pos hp ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
    exact ⟨t, h⟩

theorem refine_iff (hp : p ∈ C.poset.P) (hq : q ∈ borel V X n) (hs : q ⊆ p) :
    C.poset.Le q p ↔ Positive V X n q := by
  refine ⟨fun h ↦ C.pos h.mem_left, fun h ↦ ?_⟩
  have hq' := C.mem_iff.mpr ⟨hq, h, fun _ he ↦ C.sub hp (hs he)⟩
  exact (C.le_iff hq' hp).mpr hs

/-- The generic filter on the old tuples, with ordinary filter operations. -/
abbrev filter (hg : IsGeneric C.poset G) : Filter ZFSet.{u} := C.sets.filter hg

theorem eventually_base (hg : IsGeneric C.poset G) : ∀ᶠ z in C.filter hg, z ∈ C.base :=
  C.sets.eventually_mem hg hg.one_mem

theorem eventually_tuple (hg : IsGeneric C.poset G) :
    ∀ᶠ z in C.filter hg, z ∈ tuples V X n :=
  (C.eventually_base hg).mono fun _ h ↦ C.base_subset h

end PositiveCone

end TopologyByExample.Forcing
