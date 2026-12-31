/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Steps
public import TopologyByExample.Forcing.PartitionForcing.Avoid
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.PartitionPromise.SouslinFree
public import TopologyByExample.Forcing.ProperModels.LimitStages

/-!
# Cardinal characteristics with arbitrary totally proper odd stages

Choose two iterands for the even stages, one for limits and the other for
successors. A construction computes the cardinal characteristics for every
choice of totally proper odd stages, assuming the iteration has the usual
chain condition and preserves CH at proper initial segments.

Use the calculation with uniformisation at odd stages, or with markings
guided by a coherent tree. In either case one may retain a further fact
that passes to extensions with the same reals and first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MixedRows

open TransitiveModel ProperIteration ProperPreservation PartitionForcing
  PartitionForcing.Different RowHitting SubOstaszewski

variable {M : CTM.{u}} {A B F : CSIterSpec M (aleph2In M.carrier)}

/-- Every iterand is totally proper. -/
def TotalStages (F : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  Supplies F fun N Q ↦ TotallyProper N.carrier Q

variable {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} {γ : ZFSet.{u}}
  {K : Set ZFSet.{u}}

/-- A property common to the two companions and all totally proper orders
holds at every stage, including at limits. -/
theorem TotalStages.mixedTwo_stage (hF : TotalStages F) (hA : Supplies A Φ)
    (hB : Supplies B Φ) (h : ∀ N (Q : ForcingPoset N.carrier), TotallyProper N.carrier Q → Φ N Q)
    (hγ : γ ∈ aleph2In M.carrier)
    (hK : IsGeneric (csIterPoset M (alternate (limitMix A B) F) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (alternate (limitMix A B) F) hγ).eval hK) :=
  PartitionPromise.alternate_stage (supplies_limitMix hA hB) (Supplies.mono hF h) hγ hK

/-- When the same order is used at all even stages, check it only once. -/
theorem TotalStages.mixed_stage (hF : TotalStages F) (hA : Supplies A Φ)
    (h : ∀ N (Q : ForcingPoset N.carrier), TotallyProper N.carrier Q → Φ N Q)
    (hγ : γ ∈ aleph2In M.carrier)
    (hK : IsGeneric (csIterPoset M (alternate (limitMix A A) F) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (alternate (limitMix A A) F) hγ).eval hK) :=
  hF.mixedTwo_stage hA hA h hγ hK

/-- Stage hypotheses for the even part of the iteration. The hit systems are
used in the ladder application and the tree preservation in both applications. -/
structure Companions (A B : CSIterSpec M (aleph2In M.carrier)) (w : ℕ∞) : Prop where
  picLeft : Supplies A fun N Q ↦ IsPicIn N.carrier Q
  picRight : Supplies B fun N Q ↦ IsPicIn N.carrier Q
  real : Supplies A AddsReal
  treesLeft : Supplies A PreservesSouslin
  treesRight : Supplies B PreservesSouslin
  width : 1 ≤ w
  hitsLeft : Supplies A (KeepsHit w)
  hitsRight : Supplies B (KeepsHit w)

/-- One order suffices for both kinds of even stage. -/
theorem Companions.single {w : ℕ∞} (hp : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hr : Supplies A AddsReal) (ht : Supplies A PreservesSouslin)
    (hw : 1 ≤ w) (hk : Supplies A (KeepsHit w)) : Companions A A w :=
  ⟨hp, hp, hr, ht, ht, hw, hk, hk⟩

/-- The information needed at the last model of the iteration. In the two
cases with small dominating number and no closed partition we keep the
avoidance proof for the branch extension. -/
structure Result (W : CTM.{u}) (s b d c n B P : Bool) (J : CTM.{u} → Prop) : Prop where
  values : InvariantValues W.carrier s b d c n B P
  partition : P = false → d = true ∨ Avoiding W.carrier
  extra : ∀ N : CTM.{u}, SameReals W.carrier N.carrier → J N

/-- Realise a pattern from any ground model of CH, uniformly in the odd stages.
The choice of companions may depend on parameters of that model. -/
def Construction (s b d c n B P : Bool) (J : CTM.{u} → Prop := fun _ ↦ True) : Prop :=
  ∀ M : CTM.{u}, CHIn M.carrier →
    ∃ (A D : CSIterSpec M (aleph2In M.carrier)) (w : ℕ∞), Companions A D w ∧
    ∀ F, TotalStages F → CHStages (alternate (limitMix A D) F) →
    ∀ G, ∀ hG : IsGeneric (csIterPoset M (alternate (limitMix A D) F) (ZFSet.mem_insert _ _)) G,
      Result (M.extend _ hG) s b d c n B P J

end TopologyByExample.Forcing.MixedRows
