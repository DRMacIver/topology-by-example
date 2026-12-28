/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Augment
public import TopologyByExample.Forcing.Model.Elements

/-!
# Pure truth along a segment of the iteration

A condition at an earlier cut carries a pattern for its remaining
coordinates. It witnesses pure truth when a forcing pair at the later
cut uses that pattern throughout the intervening coordinates and is
already met on the earlier prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j f p q a b u w t T E : ZFSet.{u}}

open CaptureEvents CapturePatterns

/-- The witnessing condition and remaining pattern for pure truth. -/
def CanMatch (C : Plan V wide) (f i j E p t : ZFSet.{u}) : Prop :=
  ∃ u ∈ C.pool i, ∃ w ∈ C.tails i, p = ZFSet.pair u w ∧
  ∃ a ∈ C.pool j, ∃ b ∈ C.tails j, C.AugForces f j E (ZFSet.pair a b) t ∧
    ZFSet.pair u (restrict a i) ∈ C.rel f i ∧ b ⊆ w ∧ restrict (guide a C.indices) (j \ i) ⊆ w

/-- The matching predicate is uniformly definable in both cuts. -/
theorem canMatch_def (C : Plan V wide) (hf : f ∈ V) : Def5 V (C.CanMatch f) := by
  unfold CanMatch
  bookdef [C.pool_def, C.pool_internal, C.tails_def, C.tails_internal, C.rel_def, C.rel_internal,
    C.augForces_def hf, guideOn_def C.indices_mem, guideOn_internal C.indices_mem,
    diff_def (V := V), diff_internal (V := V)]

/-- Project a relation from cut `j` to cut `i` by pure truth. -/
def rho (C : Plan V wide) (f i j T E : ZFSet.{u}) :=
  ZFSet.pairSep (C.CanMatch f i j E) (C.augmentedP i) T

/-- Pure truth gives a relation in the model. -/
theorem rho_mem (C : Plan V wide) (hf : f ∈ V) (hi : i ∈ V) (hj : j ∈ V) (hT : T ∈ V) (hE : E ∈ V) :
    C.rho f i j T E ∈ V := by
  refine pairSep_mem ?_ (C.augmentedP_internal _ hi) hT
  bookdef [C.canMatch_def hf]

/-- Pure truth is definable as a function of both cuts, the domain and the event. -/
theorem rho_def (C : Plan V wide) (hf : f ∈ V) :
    Def5 V (fun A i j T E ↦ A = C.rho f i j T E) := by
  have h : Def5 V (fun A i j T E ↦ ∀ z ∈ V, z ∈ A ↔ ∃ p ∈ C.augmentedP i, ∃ t ∈ T,
      z = ZFSet.pair p t ∧ C.CanMatch f i j E p t) := by
    bookdef [C.augmentedP_def, C.augmentedP_internal, C.canMatch_def hf]
  unfold Def5 at h ⊢
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = C.rho f (ρ 1) (ρ 2) (ρ 3) (ρ 4)
  rw [eq_iff_forall_mem (hρ 0) (C.rho_mem hf (hρ 1) (hρ 2) (hρ 3) (hρ 4))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_pairSep.symm

namespace Iter

variable (I : C.Iter f i) (J : C.Iter f j)
include I J

/-- Membership in the projected event for a given condition. -/
theorem at_rho (hp : ZFSet.pair u w ∈ I.augmented.P) (ht : t ∈ T) :
    At (C.rho f i j T E) (ZFSet.pair u w) t ↔ ∃ a ∈ J.poset.P, ∃ b ∈ (C.sys.tail J.mem).P,
      CaptureEvents.Forces J.augmented E (ZFSet.pair a b) t ∧
      I.poset.Le u (restrict a i) ∧ b ⊆ w ∧ restrict (guide a C.indices) (j \ i) ⊆ w := by
  rw [At, rho, pair_mem_pairSep,
and_iff_right (show ZFSet.pair u w ∈ C.augmentedP i from hp), and_iff_right ht]
  constructor
  · rintro ⟨u', -, w', -, he, a, ha, b, hb, hf, hle, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨a, ha, b, hb, J.augForces_iff.mp hf, hle, h⟩
  rintro ⟨a, ha, b, hb, hf, hle, h⟩
  obtain ⟨hu, hw⟩ := ZFSet.pair_mem_prod.mp hp
  exact ⟨_, hu, _, hw, rfl, a, ha, b, hb, J.augForces_iff.mpr hf, hle, h⟩

/-- The projected event is open. -/
theorem rho_code (hT : T ∈ V) (hE : E ∈ V) : Code I.augmented T (C.rho f i j T E) := by
  refine ⟨C.rho_mem I.book I.mem J.mem hT hE, Filling.pairSep_subset, ?_⟩
  intro p q t h ha
  have ht := (pair_mem_pairSep.mp ha).2.1
  obtain ⟨u, -, w, -, rfl⟩ := ZFSet.mem_prod.mp h.mem_right
  obtain ⟨u', -, w', -, rfl⟩ := ZFSet.mem_prod.mp h.mem_left
  obtain ⟨a, ha, b, hb, hf, hl, hs, hg⟩ := (I.at_rho J h.mem_right ht).mp ha
  obtain ⟨hu, hw⟩ := prodPoset_le_iff.mp h
  have hw' := (System.le_iff.mp hw).2.2
  exact (I.at_rho J h.mem_left ht).mpr ⟨a, ha, b, hb, hf, hu.trans hl,
    fun _ h ↦ hw' (hs h), fun _ h ↦ hw' (hg h)⟩

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
