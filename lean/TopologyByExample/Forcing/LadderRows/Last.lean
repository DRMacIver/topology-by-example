/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Principle
public import TopologyByExample.Forcing.LadderRows.Supplies
public import TopologyByExample.Forcing.LadderRows.OffIteration
public import TopologyByExample.Forcing.PartitionPromise.Avoid
public import TopologyByExample.Forcing.ProperIteration.Continuum
public import TopologyByExample.Forcing.ProperIteration.Souslin
public import TopologyByExample.Forcing.ProperModels.LimitStages
public import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.LadderRows.Stationary
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Ladder uniformisation in the last model

Consider a countable support iteration of length `ω₂` of proper posets with the `ℵ₂`-chain
condition, in which the poset uniformising a ladder system of the ground model with a stationary
set of indices occurs at arbitrarily late stages. A colouring of the last model belongs to the model
of a stage, and so it is uniformised at a later stage. Since the set of indices remains stationary,
the last model satisfies ladder uniformisation.

We also show that the poset uniformising a ladder system can be mixed into the iterations with the
isomorphism condition: the iteration satisfies the isomorphism condition at the heights in a
stationary set disjoint from the set of indices.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel ProperIteration RowHitting

variable {M : CTM.{u}} {E L h T : ZFSet.{u}}

/-- The poset `Q` uniformises all colourings of its ground model `N` in each of its extensions. -/
def UniformisesStep (E L : ZFSet.{u}) (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ f ∈ N.carrier, Colour (aleph1In N.carrier) f → ∀ H (hH : IsGeneric Q H),
    ∃ u ∈ (N.extend Q hH).carrier, ZFSet.IsFunc (aleph1In N.carrier) ZFSet.omega u ∧
      Agrees E L f u

/-- The iterand uniformises all colourings of the preceding extension if this has the same `ω₁` as
the ground model. -/
theorem System.supplies_uniformisesStep (S : System M.carrier E L) {κ : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) : Supplies (S.spec hκ ho) fun N Q ↦
      aleph1In N.carrier = aleph1In M.carrier → UniformisesStep E L N Q :=
  S.supplies hκ ho fun N hMN h1 f hf hfc H hH ↦ by
    have := N.model
    revert H
    rw [← h1]
    exact fun H hH ↦ (S.up hMN h1).exists_agrees hf hfc hH

variable {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **The last model uniformises all colourings.** -/
theorem uniformises_last (hAll : CHStages spec) (hU : Cofinally spec fun N Q ↦
      aleph1In N.carrier = aleph1In M.carrier → UniformisesStep E L N Q)
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G) :
    Uniformises (M.extend _ hG).carrier E L := by
  intro f hf hfc
  have h1 := iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  rw [h1] at hfc ⊢
  have hw : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsq := hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In
    (omega_subset_alephNatIn (M := M.carrier) 1)
  have hsm {a : ZFSet.{u}} (ha : a ∈ M.carrier)
      (hi : HasInjectionIn M.carrier a (aleph1In M.carrier)) :
      HasInjectionIn M.carrier (ZFSet.prod a ZFSet.omega) (aleph1In M.carrier) :=
    hasInjectionIn_trans (prod_mem ha hω) (prod_mem hw hw) hw (hasInjectionIn_prod_map ha hω hw hw
      hi (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1))) hsq
  obtain ⟨α, hα, hαf⟩ := exists_stage_of_subset hAll.aleph2CC hG (prod_mem (prod_mem hw hω) hω)
    (hsm (prod_mem hw hω) (hsm hw (hasInjectionIn_refl hw))) hf fun z hz ↦ by
      obtain ⟨d, hd, n, hn, k, hk, rfl⟩ := hfc.sub z hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hn⟩, hk⟩
  obtain ⟨β, hβ, hαβ, hu⟩ := hU α hα
  obtain ⟨H, hH, hsub⟩ := exists_step hG hβ
  have h2 := iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) (generic_upTo hG hβ)
  obtain ⟨u, hu, huf, ha⟩ := hu hβ _ (generic_upTo hG hβ) h2 f (hαf β hβ hαβ) (h2.symm ▸ hfc) H hH
  exact ⟨u, hsub hu, h2 ▸ huf, ha⟩

/-- **Ladder uniformisation in the last model** of an iteration in which the poset uniformising a
ladder system occurs at arbitrarily late stages. -/
theorem ladderUniformisationIn_last (hAll : CHStages spec) (hU : Cofinally spec fun N Q ↦
      aleph1In N.carrier = aleph1In M.carrier → UniformisesStep E L N Q)
    (hE : E ∈ M.carrier) (hh : h ∈ M.carrier) (hS : IsStationaryIn M.carrier E)
    (hL : Codes E L h) (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G) :
    LadderUniformisationIn (M.extend _ hG).carrier :=
  have hs := subset_genericExtension _ hG.one_mem
  (uniformises_last hAll hU hG).ladderUniformisationIn (hs hE) (hs hh)
    (hS.extend hE (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG) hL

/-! ### The mixed iterations -/

variable {A B C : CSIterSpec M (aleph2In M.carrier)}

/-- The property of the iterands which we need: properness and the isomorphism condition at the
heights in `T`. -/
def PicStep (M : CTM.{u}) (T : ZFSet.{u}) (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  IsProperIn N.carrier Q ∧ IsPicOff N.carrier (aleph1In M.carrier \ T) ∅ Q

/-- Iterands with the full isomorphism condition have the property. -/
theorem picStep_of_isPicIn (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (T : ZFSet.{u}) :
    Supplies A (PicStep M T) := hA.mono fun _ _ h ↦ ⟨h.proper, h.off _ _⟩

/-- The iterand uniformising a ladder system has the property for sets of heights disjoint from the
set of indices. -/
theorem System.supplies_picStep (S : System M.carrier E L) (hκ : aleph2In M.carrier ∈ M.carrier)
    (ho : ZFSet.IsOrdinal (aleph2In M.carrier)) (hT : ∀ δ ∈ T, δ ∉ E) :
    Supplies (S.spec hκ ho) (PicStep M T) :=
  (((S.supplies_totallyProper hκ ho).mono fun _ _ h ↦ h.isProperIn).and
    (S.supplies_isPicOff hκ ho hT ∅)).mono fun _ _ h ↦ h

/-- An alternating iteration of iterands with the property. -/
theorem picAt_alternate (hA : Supplies A (PicStep M T)) (hB : Supplies B (PicStep M T))
    (hTM : T ∈ M.carrier) (hTs : IsStationaryIn M.carrier T) : PicAt (alternate A B) T ∅ := by
  have h γ (hγ : γ ∈ aleph2In M.carrier) G
      (hG : IsGeneric (csIterPoset M (alternate A B) (ZFSet.mem_insert_of_mem _ hγ)) G) :
      PicStep M T (M.extend _ hG) ((csIterStageQ M (alternate A B) hγ).eval hG) := by
    by_cases he : γ ∈ evens (aleph2In M.carrier)
    exacts [mix_of_mem _ hA hγ he hG, mix_of_notMem _ hB hγ he hG]
  exact ⟨fun γ hγ G hG ↦ (h γ hγ G hG).1, hTM, hTs, empty_mem _, fun γ hγ G hG ↦ (h γ hγ G hG).2⟩

/-- The iteration with the iterand of `A` at limit stages, the poset uniformising a ladder system at
the other even stages, and the poset destroying Souslin trees at odd stages. -/
noncomputable abbrev System.mixed (S : System M.carrier E L)
    (A : CSIterSpec M (aleph2In M.carrier)) : CSIterSpec M (aleph2In M.carrier) :=
  souslinFree (limitMix A (S.spec A.κ_mem A.κ_ord))

/-- The mixed iteration is proper, has the `ℵ₂`-chain condition and preserves CH before the last
stage. -/
theorem System.mixed_tame (S : System M.carrier E L) (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hTM : T ∈ M.carrier)
    (hTs : IsStationaryIn M.carrier T) (hT : ∀ δ ∈ T, δ ∉ E) : CHStages (S.mixed A) :=
  (picAt_alternate (supplies_limitMix (picStep_of_isPicIn hA T) (S.supplies_picStep _ _ hT))
    (picStep_of_isPicIn (supplies_treePoset_isPicIn _ _) T) hTM hTs).chStages hCH

end TopologyByExample.Forcing.LadderPoset
