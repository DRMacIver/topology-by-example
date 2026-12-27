/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.OneStepSlalom
public import TopologyByExample.Forcing.ProperPreservation.Covering.Iterate
public import TopologyByExample.Forcing.ProperPreservation.Localize

/-!
# The Laver property is preserved by countable support iterations

Consider a countable support iteration of proper posets, each of which adds only functions which,
when their values lie in given finite sets of the preceding model, are captured by slaloms of
that model. Then for all stages `d ⊆ β` the extension at stage `β` has the Laver property over
the extension at stage `d`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing

/-- Every extension by the poset has the Laver property over the model. -/
@[expose] def HasLaverProperty {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) :
    Prop :=
  ∀ H, IsGeneric Q H → Localizes V V (genericExtension V Q.P H)

/-- Finitely decisive posets have the Laver property. -/
theorem hasLaverProperty_of_finitelyDecisive {V : Set ZFSet.{u}} [TransitiveModel V]
    {Q : ForcingPoset V} (h : FinitelyDecisive V Q) : HasLaverProperty Q :=
  fun _ hH c γ hc hg h1 X hX _ _ _ _ f hf hff _ ↦ h.slalom hH c γ hc hg h1 X hX f hf hff

/-- The Laver property says that functions below relations with finite sections are caught by
slaloms of all widths. -/
theorem catches_finite {M V W : Set ZFSet.{u}} [TransitiveModel M] :
    Covering.Catches (Covering.allWidths M) (fun F ↦ ∀ n, (slice F n).Finite) V W ↔
      Localizes M V W :=
  Covering.catches_ofWidths.trans ⟨fun h c γ hc hg h1 ↦ h c γ hc hg h1 trivial,
    fun h c γ hc hg h1 _ ↦ h c γ hc hg h1⟩

/-- The Laver property of the extension at stage `k` over the extension at the earlier
stage `d`. -/
@[expose] def LaverBetween {M : CTM.{u}} {κ : ZFSet.{u}} (S : CSIterSpec M κ) {d k : ZFSet.{u}}
    (hd : d ∈ insert κ κ) (hk : k ∈ insert κ κ) (hdk : d ⊆ k) : Prop :=
  ∀ K (hK : IsGeneric (P S hk) K), Localizes M.carrier
    (M.extend _ (csIter_generic_restrict S hd hk hdk hK)).carrier (M.extend _ hK).carrier

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}

/-- **The Laver property in iterations.** In a proper countable support iteration whose iterands
have the Laver property, the extension at any stage has the Laver property over the extension at
any earlier stage. -/
theorem laver_iteration (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      HasLaverProperty ((csIterStageQ M S hγ).eval hK)) :
    ∀ β (hβ : β ∈ insert κ κ) d (hd : d ∈ insert κ κ) (hdb : d ⊆ β),
      LaverBetween S hd hβ hdb :=
  fun β hβ d hd hdb G hG ↦ catches_finite.mp <| Covering.between_iteration hprop β hβ d hd
    (Covering.finiteBound _) (fun γ hγ _ K hK H hH ↦ catches_finite.mpr
      ((hS γ hγ K hK H hH).of_subset (subset_genericExtension _ hK.one_mem))) hdb G hG

end TopologyByExample.Forcing.ProperPreservation
