/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerPrepare
public import TopologyByExample.Spaces.MartinPowerProjection
public import TopologyByExample.Spaces.MartinPowerSimultaneous
public import TopologyByExample.Theorems.Connectedness
public import Mathlib.Topology.Separation.Regular

/-!
# Countable dense homogeneity of powers under Martin's axiom

The factor need not be metrizable. It suffices to arrange the
binary tests into levels locally constant along a movable set
containing any prescribed countable set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower Cardinal SetTheory

variable {X J I : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] {S : Tests X J}

/-- Countable dense homogeneity of powers under Martin's axiom for σ-centred orders. -/
theorem cdh {κ : Cardinal} (h : S.Schedulable) (hκ : ℵ₀ ≤ κ)
    (hi : #I ≤ κ) (hc : #I ≤ 𝔠) (hma : MartinsAxiomSigmaCentred κ) :
    CountableDenseHomogeneousSpace (I → X) := by
  constructor
  intro D E hD hd hE he
  obtain ⟨A, ha, hs⟩ := distinguish (D ∪ E) (hD.union hE)
  let f : (I → X) ≃ₜ Total (A → X) (↥(Aᶜ : Set I)) X := split A
  have : Countable D := hD.to_subtype
  have : Countable E := hE.to_subtype
  have : Countable A := ha.to_subtype
  have dense (Z : Set (I → X)) (hz : Dense Z) : DenseRange (fun a : Z ↦ f a) :=
    f.surjective.denseRange.comp hz.denseRange_subtypeVal f.continuous
  have inj (Z : Set (I → X)) (hz : Z ⊆ D ∪ E) :
      Injective (fun a : Z ↦ (f a).1) :=
    fun _ _ h ↦ Subtype.ext (hs (hz (Subtype.property _)) (hz (Subtype.property _)) h)
  obtain ⟨P, hp, hp'⟩ := prepare h (dense D hd) (dense E he)
    (inj D subset_union_left) (inj E subset_union_right)
  have : TotallyDisconnectedSpace X :=
    totallyDisconnectedSpace_of_injective S.continuous S.injective
  have hm : #(↥(Aᶜ : Set I)) ≤ #I := mk_subtype_le _
  obtain ⟨g, hg⟩ := P.simultaneous hκ (hm.trans hi) (hm.trans hc) hma
  rw [hp, hp'] at hg
  exact transport f D E g hg

/-- The version for the ordinary axiom at a fixed infinite cardinal. -/
theorem cdh_ma {κ : Cardinal} (h : S.Schedulable) (hκ : ℵ₀ ≤ κ)
    (hi : #I ≤ κ) (hc : #I ≤ 𝔠) (hma : MartinsAxiomKappa κ) :
    CountableDenseHomogeneousSpace (I → X) :=
  cdh h hκ hi hc fun P _ _ hP ↦ hma P (isSigmaCentred_ccc hP)

/-- Full MA for σ-centred orders gives the strict continuum threshold. -/
theorem below_continuum (h : S.Schedulable)
    (hi : #I < 𝔠) (hma : MartinsAxiomSigmaCentredFull) :
    CountableDenseHomogeneousSpace (I → X) :=
  cdh h (le_max_left _ _) (le_max_right _ _) hi.le
    (hma _ (max_lt aleph0_lt_continuum hi))

end TopologyByExample.MartinPower
