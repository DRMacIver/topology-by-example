/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Steps
public import TopologyByExample.Forcing.OstaszewskiFull.Meets

/-!
# Full systems of neighbourhoods in models without Souslin trees

The full systems of neighbourhoods on `ω₁` are the systems with hits of infinite width. Let an
iterand be proper and keep full systems. The countable support iteration of length `ω₂` which
alternates it with the poset destroying Souslin trees, over a model of the diamond principle, gives
a model with a full system. The collapse of the power set of `ω₁` to `ω₂` keeps full systems.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration SubOstaszewski

namespace SubOstaszewski

/-- The poset `Q` keeps full systems of neighbourhoods. -/
@[expose] def KeepsFull (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ T ∈ N.carrier, IsDenseSystemIn N.carrier T → IsFullIn N.carrier T →
    ∀ H (hH : IsGeneric Q H), IsFullIn (N.extend Q hH).carrier T

/-- The model has a full system of neighbourhoods on `ω₁`. -/
@[expose] def ExistsFullSystemIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∃ T ∈ N, IsDenseSystemIn N T ∧ IsFullIn N T

theorem keepsHit_top {N : CTM.{u}} {Q : ForcingPoset N.carrier} :
    KeepsHit ⊤ N Q ↔ KeepsFull N Q := by
  simp only [KeepsHit, KeepsFull, isHitIn_top]

theorem existsHitSystemIn_top {N : Set ZFSet.{u}} [TransitiveModel N] :
    ExistsHitSystemIn ⊤ N ↔ ExistsFullSystemIn N := by
  simp only [ExistsHitSystemIn, ExistsFullSystemIn, isHitIn_top]

/-- A full system is a countably compact dense system. -/
theorem ExistsFullSystemIn.existsCompactDenseSystemIn {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : ExistsFullSystemIn N) : ExistsCompactDenseSystemIn N :=
  (existsHitSystemIn_top.mpr h).existsCompactDenseSystemIn le_top

open PartitionForcing in
/-- Finitely decisive posets keep full systems. -/
theorem keepsFull_of_finitelyDecisive {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : FinitelyDecisive N.carrier Q) : KeepsFull N Q :=
  fun _ hT h hf _ hH ↦ isFullIn_of_meetsDense (FinitelyDecisive.meeting hQ) hT h hf hH
    (proper_preserves_aleph1 N Q hQ.isProper hH)

/-- Countable proper posets keep full systems. -/
theorem keepsFull_of_countable {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hp : IsProperIn N.carrier Q) (hc : IsCountableIn N.carrier Q.P) : KeepsFull N Q :=
  keepsHit_top.mp (keepsHit_of_countable hp hc)

variable {M : CTM.{u}} {κ : ZFSet.{u}}

/-- The iterands which destroy all Souslin trees keep full systems. -/
theorem supplies_treePoset_keepsFull (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (TreePoset.iterSpec M hκ ho) KeepsFull :=
  (supplies_treePoset_keepsHit hκ ho).mono fun _ _ ↦ keepsHit_top.mp

/-- The Cohen iterands keep full systems. -/
theorem supplies_cohen_keepsFull (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (cohenSpec M hκ ho) KeepsFull :=
  (supplies_cohen_keepsHit hκ ho).mono fun _ _ ↦ keepsHit_top.mp

/-- **Alternating iterations with full systems.** If an iterand keeps full systems, then alternating
it with the poset destroying Souslin trees over a model of the diamond principle gives a model with
a full system. -/
theorem existsFullSystemIn_souslinFree {A : CSIterSpec M (aleph2In M.carrier)}
    (hD : DiamondIn M.carrier) (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hAf : Supplies A KeepsFull) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G) :
    ExistsFullSystemIn (M.extend _ hG).carrier :=
  existsHitSystemIn_top.mp (existsHitSystemIn_souslinFree le_top hD hA
    (hAf.mono fun _ _ ↦ keepsHit_top.mpr) hG)

end SubOstaszewski

/-- Extensions without new sequences of length `ω₁` keep full systems. -/
theorem NoNewAleph1Sequences.existsFullSystemIn {N N' : Set ZFSet.{u}} [TransitiveModel N]
    [TransitiveModel N'] (hN : NoNewAleph1Sequences N N') (h : ExistsFullSystemIn N) :
    ExistsFullSystemIn N' :=
  existsHitSystemIn_top.mp (hN.existsHitSystemIn le_top (existsHitSystemIn_top.mpr h))

/-- The last step keeps full systems if there are no Souslin trees before it. -/
theorem LastStep.existsFullSystemIn {W N : CTM.{u}} (h : LastStep W N)
    (hS : ¬ ExistsBinarySouslinTreeIn W.carrier) (hW : ExistsFullSystemIn W.carrier) :
    ExistsFullSystemIn N.carrier :=
  existsHitSystemIn_top.mp (h.existsHitSystemIn hS le_top (existsHitSystemIn_top.mpr hW))

end TopologyByExample.Forcing
