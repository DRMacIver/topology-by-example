/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BorelConjecture
public import TopologyByExample.Forcing.CreatureTower.Spec
public import TopologyByExample.Forcing.Principles.Coding
public import TopologyByExample.Forcing.Mathias.CoidealLaver
public import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A P-point for families of size ℵ₁ together with Borel’s conjecture

Alternate the Mathias forcing that prolongs the tower with Laver forcing.
Any family of at most ℵ₁ subsets of ℕ already appears at a stage, so the
generic set of a later tower stage is split by none of them. The Laver property
of both iterands and the cofinal Laver stages give Borel’s conjecture.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BorelPPoint

open TransitiveModel

open CreatureTower Mathias PPointLimit ProperIteration ProperPreservation SelectionPrinciples

/-- An almost directed family of infinite sets with a single unsplit member
for every family of at most ℵ₁ tests. -/
def BaseIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ T ∈ V, ZFSet.omega ∈ T ∧ (∀ x ∈ T, IsInfiniteSubOmega x) ∧
    (∀ x ∈ T, ∀ y ∈ T, ∃ z ∈ T, AlmostSubset z x ∧ AlmostSubset z y) ∧
    ∀ C ∈ V, (∀ s ∈ C, s ⊆ ZFSet.omega) → HasInjectionIn V C (aleph1In V) →
      ∃ x ∈ T, ∀ s ∈ C, ¬ (IsInfiniteSubOmega (x ∩ s) ∧ IsInfiniteSubOmega (x \ s))

/-- The assertion is given by a single sentence of set theory. -/
theorem base_sentence : HasSentence BaseIn.{0} :=
  HasSentence.of_uniform (by unfold BaseIn; uform_auto)

/-- The tower in the final model simultaneously reaps each small family. -/
theorem base_of_tower {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
    {E : ZFSet.{u}} (hs : SelectiveSteps S E E)
    (hcof : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ E)
    (ha : AllPic S) (hc : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hg : IsGeneric (P S (ZFSet.mem_insert _ _)) G) :
    BaseIn (M.extend _ hg).carrier := by
  have sel (i) (hi : i ∈ aleph2In M.carrier) (he : i ∈ E) (_ : i ∈ aleph2In M.carrier) :=
    hs.selective i hi he
  have ht := directed_tower hs.toUsesSteps sel hg
  refine ⟨_, ht.mem, ht.top, ht.inf, ht.dir, fun C hC hsub hi ↦ ?_⟩
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨α, hα, hstage⟩ := (ha.chStages hc).exists_stage_family hg hw
    (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1)) hC hsub hi
  obtain ⟨β, hβ, hle, he⟩ := hcof α hα
  refine ⟨_, (mem_tower_iff hs.toUsesSteps hg sel).mpr (.inr ⟨β, hβ, he, rfl⟩),
    fun s hsc ↦ ?_⟩
  obtain ⟨H, hH, -, -, heq⟩ := exists_coord_ordinary hs.toUsesSteps hg hβ he hβ
    (hs.selective β hβ he)
  rw [heq]
  exact towerSet_unsplit hH (trans (hstage β hβ hle) hsc)

/-- The joint hypothesis for taking ultrafilter limits. -/
def Hypothesis : Prop := BorelConjecture ∧ BaseIn (Set.univ : Set ZFSet.{0})

/-- In one alternating iteration both the ultrafilter base and Borel’s conjecture hold. -/
def consistent : ConsistentWithZFC Hypothesis := by
  apply Classical.choice
  obtain ⟨M, hc⟩ := exists_ctm_ch_constructible.{0}
  have he := evens_mem (V := M.carrier) aleph2In_mem
  let S := alternate (towerSpec M he) (laverIterSpec M)
  have hp : Supplies (laverIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver
  have ha : AllPic S := allPic_alternate (supplies_towerSpec_isPicIn he) hp
  have hl : AllLaver S :=
    allLaver_alternate (supplies_towerSpec he fun _ _ h ↦ hasLaverProperty_coidealPoset h)
      supplies_laver_hasLaverProperty
  have hs := (usesSteps_towerSpec he (hp.mono fun _ _ h ↦ IsPicIn.proper h)).of_spaced
    spaced_evens
  let Q := P S (ZFSet.mem_insert _ _)
  obtain ⟨G, hg, -⟩ := exists_generic M Q Q.one_mem_P
  have hb : (M.extend _ hg).Witnesses BorelConjecture :=
    CTM.Witnesses.of_sentence BorelIn.exists_sentence
      (BorelIn.univ_iff.trans borelSequences_iff_borelConjecture)
      (hl.borelIn ha hc supplies_laver_addsAvoiding.cofinally_right hg)
  exact (hb.and (CTM.Witnesses.of_sentence base_sentence Iff.rfl
    (base_of_tower hs (fun _ h ↦ (exists_even_odd h).1) ha hc hg))).consistent

end TopologyByExample.Forcing.BorelPPoint
