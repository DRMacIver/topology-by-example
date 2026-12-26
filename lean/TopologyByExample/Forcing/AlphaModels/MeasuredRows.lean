/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.HittingIn
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.LaverAlternation.Souslin
import TopologyByExample.Forcing.AlphaModels.MeasuredAlternation
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.PowerCollapse.Sequences
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints

/-!
# Borel's conjecture with large `2^ℵ₁` and without small hitting subfamilies

Countable support iterations of Laver forcing and splitting posets with measured creatures give
models of Borel's conjecture with `𝔠 = ℵ₂` in which some `ω`-hitting family has no hitting
subfamily of size `ℵ₁`. Over a ground model with `2^ℵ₁ > ℵ₂` there is no uncountable `Q`-set in the
last model. The Souslin trees of the ground model are preserved. If the poset destroying Souslin
trees is used as well, then Souslin's hypothesis holds, and after a collapse also `2^ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionTight UniverseProfile ProperIteration ProperPreservation
open CreatureModel MeasuredModel Filter PartitionForcing.Different
open CreatureQSet hiding Avoiding

/-- For each family of `ℵ₁` sets there is a function below `b` whose graph is almost disjoint from
all thin sets of the family. -/
private def EscapesThin (b : ℕ → ℕ) (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ D ∈ V, D ⊆ powersetIn V ZFSet.omega → HasInjectionIn V D (aleph1In V) →
    ∃ z : ℕ → ℕ, {k | z k.unpair.1 = k.unpair.2} ∈ reals V ∧ (∀ n, z n < b n) ∧
      ∀ S : Set ℕ, natSet S ∈ D → IsThin b S → ∀ᶠ n in atTop, Nat.pair n (z n) ∉ S

/-- Posets avoiding thin sets, used arbitrarily late, give functions which escape thin sets. -/
private theorem escapesThin_of_cofinally {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
    {G : Set ZFSet.{u}} (hCH : CHIn M.carrier) (hAll : AllPic S)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {b : ℕ → ℕ}
    (h : Cofinally S (AvoidsThin b)) : EscapesThin b (M.extend _ hG).carrier := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  intro D hD hDω hD1
  obtain ⟨N, Q, hQ, hN, H, hH, hle⟩ := hAll.exists_catch hCH hG h hω
    (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)) hD
    (fun X hX ↦ ((mem_powersetIn omega_mem).mp (hDω hX)).2) hD1
  obtain ⟨z, hz, hzb, hzS⟩ := hQ H hH
  exact ⟨z, hle hz, hzb, fun S hS ↦ hzS S (hN _ hS)⟩

/-- The last step of the construction keeps the property that `ℵ₁` thin sets can be escaped. -/
private theorem escapesThin_of_lastStep {W N : CTM.{u}} (h : LastStep W N) {b : ℕ → ℕ}
    (hW : EscapesThin b W.carrier) : EscapesThin b N.carrier := by
  have hw : ZFSet.omega.{u} ∈ W.carrier := omega_mem
  cases h with
  | refl => exact hW
  | @souslinTree S hS hT G hG =>
    have hsub := subset_genericExtension (b3SouslinTreePoset S hS hT) hG.one_mem
    intro D hD hDω hD1
    obtain ⟨C, hC, hC1, hCω, hDC⟩ := ccc_exists_ground_cover W _
      (b3SouslinTreePoset_hasCCC S hS hT) hG hD (powersetIn_mem hw) (fun x hx ↦ by
        obtain ⟨hxN, hxw⟩ := (mem_powersetIn omega_mem).mp (hDω hx)
        exact (mem_powersetIn hw).mpr
          ⟨souslinTree_subset_mem W hS hT hG hxN hw isCountableIn_omega hxw, hxw⟩) hD1
    obtain ⟨z, hz, hzb, hzC⟩ := hW C hC hCω hC1
    exact ⟨z, hsub hz, hzb, fun T hT ↦ hzC T (hDC hT)⟩
  | collapse hG =>
    have h := collapseAleph2_noNewAleph1Sequences W (powersetIn_mem aleph1In_mem) hG
    intro D hD hDω hD1
    rw [h.powersetIn_omega_eq] at hDω
    obtain ⟨hDW, hD1'⟩ := h.small_mem hD (powersetIn_mem omega_mem) hDω hD1
    obtain ⟨z, hz, hzb, hzD⟩ := hW D hDW hDω hD1'
    exact ⟨z, h.subset hz, hzb, hzD⟩

/-- The splitting posets with measured creatures, with their parameters. -/
private theorem exists_parameters {M : CTM.{u}} (hCH : CHIn M.carrier) :
    ∃ (U : ZFSet.{u} → Set ℕ) (D : Params M.carrier) (F : SplittingPoset M) (s : ZFSet.{u})
      (hs : PartitionForcing.Width M.carrier Num.s' s), IsMeasured M U D ∧ F.𝒲 = widths M.carrier ∧
        F.𝓑 = CreatureQSet.Bound M.carrier ∧ F.E = fullDescribed D hs := by
  obtain ⟨ι, r, U, hB⟩ := MeasuredModel.exists_isBase hCH
  obtain ⟨D, r', h, h1, h2, h3, h4, h5, h6, F, h𝒲, h𝓑, -, s, hs, hF⟩ :=
    MeasuredQSet.exists_measuredSplitting_of hB.isFamily hB.avoiding
  exact ⟨U, D, F, s, hs, ⟨⟨ι, r, hB⟩, h2, ⟨r', h, h1, h3⟩, h4, h5, h6⟩, h𝒲, h𝓑, hF⟩

namespace UniverseProfile

/-- **Borel's conjecture with a Souslin tree and `2^ℵ₁ > 𝔠 = ℵ₂`, with the profile**, and without
small hitting subfamilies. -/
theorem realised_laver_power_not_hitting : ∃ N : CTM.{u},
    (withTree true true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ SmallHittingSubfamiliesIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  obtain ⟨U, D, F, s, hs, hD, h𝒲, h𝓑, hF⟩ := exists_parameters hCH
  have hS := isMixed_alternate F (C := laverIterSpec M)
    (supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver) (supplies_laver.mono fun _ _ h ↦ .inl h)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M _ (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hc, hv⟩ := hS.invariantValues hCH hD hF hG
  obtain ⟨W, hW, hWT, -⟩ := diamondIn_exists_souslinPair_code hM.diamond
  have hL : Supplies (laverIterSpec M) PreservesSouslin :=
    supplies_laver.mono fun N _ h ↦ h ▸ LaverAlternation.preservesSouslin_laver N
  have hT := PartitionForcing.Different.souslin_iteration_of_step hS.allPic.proper
    (fun γ hγ K hK H hH hTK ↦ PartitionPromise.alternate_stage (supplies_limitMix hL
      (F.E.supplies_spec (empty_mem M.carrier) fun N hN _ _ hd hg ↦ F.souslin N hN hd hg)) hL
      hγ hK H hH W (subset_genericExtension _ hK.one_mem hW) hTK) hW hWT _
    (ZFSet.mem_insert _ _) G hG
  exact ⟨_, holds_of_power (hv.cell_withTree true hc (iff_of_true rfl
      (hS.allPic.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl))))
        ⟨W, subset_genericExtension _ hG.one_mem hW, hT⟩, hc,
    hS.allPic.not_smallHittingSubfamiliesIn hCH hG (ar_labels D)
      (hS.cofinally_avoidsThin h𝒲 h𝓑 hF)⟩

/-- **Borel's conjecture with Souslin's hypothesis and `𝔠 = ℵ₂`, with the profile**, and without
small hitting subfamilies. The argument says whether `2^ℵ₁ > 𝔠`. -/
theorem realised_noSouslin_laver_not_hitting (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ SmallHittingSubfamiliesIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  obtain ⟨U, D, F, s, hs, hD, h𝒲, h𝓑, hF⟩ := exists_parameters hCH
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hS := isMixed_alternate F (supplies_treePoset_isPicIn hκ ho)
    ((supplies_treePoset_totallyProper hκ ho).mono fun _ _ h ↦ .inr h)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M _ (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hc, hv⟩ := hS.invariantValues hCH hD hF hG
  have hT := hS.allPic.not_existsBinarySouslinTreeIn hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := (supplies_treePoset_destroys hκ ho).cofinally_right α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ h hβ K hK
      (iter_aleph1 hS.allPic.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩
  obtain ⟨N, hN, hh⟩ := exists_withoutTree_of_power power _ (hv.cell_withoutTree true hc
    (iff_of_true rfl (hS.allPic.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)))) hT hc
  have hE := escapesThin_of_lastStep hN (escapesThin_of_cofinally hCH hS.allPic hG
    (hS.cofinally_avoidsThin h𝒲 h𝓑 hF))
  have hsub : M.carrier ⊆ N.carrier :=
    (subset_genericExtension _ hG.one_mem).trans hN.sameReals.subset
  exact ⟨N, hh, hN.continuumEqAleph2In hc,
    not_smallHittingSubfamiliesIn_of_avoiding (hsub (ar_labels D)) hE⟩

assert_standard_axioms realised_laver_power_not_hitting
assert_standard_axioms realised_noSouslin_laver_not_hitting

end UniverseProfile

end TopologyByExample.Forcing
