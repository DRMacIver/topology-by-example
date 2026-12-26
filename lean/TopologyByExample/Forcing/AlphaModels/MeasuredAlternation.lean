/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.CreatureBranch
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.MeasuredModel.Rows
public import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.CreatureQSet.Params
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.LaverAlternation.Iteration
import TopologyByExample.Forcing.MeasuredModel.Final
import TopologyByExample.Forcing.SuppliedRates.Large
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.MeasuredModel.Param
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SuppliedRates.Splitting
import TopologyByExample.Forcing.SuppliedRates.TotallyProper

/-!
# Laver forcing, posets with measured creatures and totally proper posets

We consider countable support iterations of length `ω₂` over a model of the continuum hypothesis
whose iterands are Laver forcing, the splitting posets with measured creatures, Souslin trees and
arbitrary totally proper posets. If the first two kinds are used arbitrarily late, then
`𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, `𝔠 = ℵ₂`, Borel's conjecture holds, and `ℵ₁` thin sets are always avoided by
the branch of some tree of creatures. No bookkeeping is needed, so `2^ℵ₁` may be large.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess PointKept
open CreatureModel CreatureTower LaverAlternation ProperPreservation MeasuredQSet
open RowHitting BoundedQSet ProperIteration
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {F : SplittingPoset M} {S : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} {D : Params M.carrier}

attribute [local irreducible] OneStepR

/-- An iteration of length `ω₂` of Laver forcing, splitting posets and totally proper posets, in
which Laver forcing and the splitting posets are used arbitrarily late. -/
structure IsMixed (F : SplittingPoset M) (S : CSIterSpec M (aleph2In M.carrier)) : Prop where
  allPic : AllPic S
  stage : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      IsIterand F (M.extend _ hK) (subset_genericExtension _ hK.one_mem)
        ((csIterStageQ M S hγ).eval hK) ∨
      TotallyProper (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK)
  laver : Cofinally S fun N Q ↦ Q = laverPoset N.carrier
  split : Cofinally S fun N Q ↦ ∃ (hN : M.carrier ⊆ N.carrier) (d g : ZFSet.{u})
    (hd : d ∈ N.carrier) (hg : g ∈ N.carrier), Q = F.E.poset N.carrier hN hd hg

/-- **A large regular cardinal** which stays regular at all stages, such that at all stages the
second power sets of all possible iterands of the alternation belong to `H(l)`. -/
private theorem exists_large (hprop : CSIterAllProper M S) (F : SplittingPoset M) :
    ∃ l ∈ M.carrier, aleph1In M.carrier ∈ l ∧
      ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) G
        (hG : IsGeneric (csIterPoset M S hβ) G), IsRegularCardinalIn (M.extend _ hG).carrier l ∧
          ∀ Q, IsIterand F (M.extend _ hG) (subset_genericExtension _ hG.one_mem) Q →
            powersetIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier Q.P) ∈
              heredCardLtIn (M.extend _ hG).carrier l := by
  have hA : SuppliedRates.base F ∈ M.carrier := union_mem
    (union_mem (finSeqs_mem_of_mem omega_mem) F.E.X_mem)
    (prod_mem aleph1In_mem (trans omega_mem (zfNat_mem_omega 2)))
  obtain ⟨l, hl, hr, h1, -, h⟩ := SuppliedRates.exists_large_power S hA (empty_mem _)
  refine ⟨l, hl, h1, fun β hβ G hG ↦ ⟨(h β hβ G hG).1, fun Q hQ ↦ ?_⟩⟩
  have hω₁ := ProperIteration.iter_aleph1 hprop hβ hG
  obtain ⟨h2, h3⟩ := h β hβ G hG
  have hAG : SuppliedRates.base F ∈ (M.extend _ hG).carrier :=
    subset_genericExtension _ hG.one_mem hA
  have hlG : l ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem hl
  have hpA := powersetIn_mem hAG
  have hQ1 := Q.P_mem
  have hQ2 := powersetIn_mem hQ1
  refine subset_mem_heredCardLtIn_of_mem hlG h2.1 (powersetIn_mem hQ2) h3 fun Y hY ↦ ?_
  obtain ⟨hY, hYs⟩ := (mem_powersetIn hQ2).mp hY
  refine (mem_powersetIn (powersetIn_mem hpA)).mpr ⟨hY, fun X hX ↦ ?_⟩
  obtain ⟨hX, hXs⟩ := (mem_powersetIn hQ1).mp (hYs hX)
  exact (mem_powersetIn hpA).mpr ⟨hX, fun p hp ↦ (mem_powersetIn hAG).mpr
    ⟨trans hQ1 (hXs hp), SuppliedRates.subset_base hω₁ hQ (hXs hp)⟩⟩

/-- **The splitting number and Borel's conjecture after the iteration.** -/
theorem IsMixed.splitting_and_borel (hS : IsMixed F S) (hCH : CHIn M.carrier)
    (hD : IsMeasured M U D) {s : ZFSet.{u}} {hs : Width M.carrier Num.s' s}
    (hF : F.E = fullDescribed D hs)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧ BorelIn (M.extend _ hG).carrier := by
  have hK := UniverseProfile.splittingKeeps.{u}
  have hprop := hS.allPic.proper
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  obtain ⟨l, hl, h1, hlarge⟩ := exists_large hprop F
  obtain ⟨z₁, hz₁, h₁⟩ := exists_values_step (hK.values M U D hD) hD.base hF
  obtain ⟨z₂, hz₂, h₂⟩ := exists_points_step (hK.points M U D hD) hF
  have h1K {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M S hβ) K) :
      aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ProperIteration.iter_aleph1 hprop hβ hK
  obtain ⟨ι, r, hB⟩ := hD.base
  constructor
  · refine SuppliedRates.splittingNumberEqAleph1In_of_suppliedR hB
      (subset_genericExtension _ hG.one_mem) (h1K hκ hG)
      (SuppliedRates.suppliedR_base hB hprop hz₁ hl (fun β hβ G hG ↦ (hlarge β hβ G hG).1)
        (fun γ hγ K hK δ hδ ↦ ?_) hκ hG)
    obtain ⟨hreg, hpow⟩ := hlarge γ (ZFSet.mem_insert_of_mem _ hγ) K hK
    have hMN := subset_genericExtension (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ))
      hK.one_mem
    have h1' : aleph1In (M.extend _ hK).carrier ∈ l := h1K _ hK ▸ h1
    rcases hS.stage γ hγ K hK with hQ | hQ
    · exact h₁ _ _ (h1K _ hK) δ hδ l hl hreg h1' _ hQ (hpow _ hQ)
    · have hI := hB.isIn hδ
      have hI' : (baseSystem M.carrier U δ).IsIn (M.extend _ hK).carrier :=
        ⟨hMN hI.A, hMN hI.W, hMN hI.bad, hMN hI.B, hMN hI.U, hMN hI.hit, hMN hI.X, hMN hI.K⟩
      obtain ⟨hA, hB'⟩ := SuppliedRates.baseSystem_mem_hered hI'.A (hMN hl) hreg h1'
      exact SuppliedRates.oneStepR_pair_of_totallyProper hQ hI' (hMN hl) hreg h1' hA hB'
  · refine borelIn_of_laverStages hS.allPic (fun α hα ↦ ?_) hCH
      (TransitiveModel.pair_mem hz₂ PointKept.inclusions_mem) hl (fun γ hγ _ K hK ↦ ?_) hG
    · obtain ⟨β, hβ, hαβ, h⟩ := hS.laver α hα
      exact ⟨β, hβ, hαβ, h hβ⟩
    · obtain ⟨hreg, hpow⟩ := hlarge γ (ZFSet.mem_insert_of_mem _ hγ) K hK
      have h1' : aleph1In (M.extend _ hK).carrier ∈ l := h1K _ hK ▸ h1
      refine ⟨hreg, h1', fun k y hk hy ↦ ?_⟩
      rcases hS.stage γ hγ K hK with hQ | hQ
      · exact oneStepR_mono (h₂ _ _ (h1K _ hK) l hl hreg h1' _ hQ (hprop γ hγ K hK) (hpow _ hQ)
          k y hk hy) fst_mem
      · exact oneStepR_point_pair (hasLaverProperty_of_totallyProper hQ) (hprop γ hγ K hK) hy
          (subset_genericExtension _ hK.one_mem hl) hreg h1'

/-- All iterands localize functions. -/
private theorem IsMixed.localizes (hS : IsMixed F S) {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K) {H : Set ZFSet.{u}}
    (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H) :
    LocalizesIn F.𝒲 F.𝓑 (M.extend _ hK).carrier ((M.extend _ hK).extend _ hH).carrier := by
  have hsub := subset_genericExtension (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ))
    hK.one_mem
  have h := hS.stage γ hγ K hK
  revert hH
  generalize (csIterStageQ M S hγ).eval hK = Q at h
  intro hH
  have key (h : TotallyProper (M.extend _ hK).carrier Q) :
      LocalizesIn F.𝒲 F.𝓑 (M.extend _ hK).carrier ((M.extend _ hK).extend _ hH).carrier :=
    localizesIn_of_slalom (V := (M.extend _ hK).carrier) hsub (slalom_of_totallyProper h hH) _ _
  rcases h with (rfl | ⟨hd, hg, rfl⟩ | ⟨hT, hTS, rfl⟩ | rfl) | h
  · exact ((hasLaverProperty_laver H hH).of_subset hsub).localizesIn _ _
  · exact F.localizes _ hsub hd hg H hH
  · exact key (PartitionQSet.totallyProper_souslinTree hT hTS)
  · exact key (totallyProper_one _)
  · exact key h

/-- The family of functions avoids small slaloms at all stages. -/
theorem IsMixed.valid (hS : IsMixed F S) (h𝒲 : F.𝒲 = widths M.carrier)
    (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier)
    {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hβ) G) :
    D.Valid (M.extend _ hG).carrier := by
  have hprop := hS.allPic.proper
  have h1 := ProperIteration.iter_aleph1 hprop hβ hG
  have hL := localizesIn_iteration F.bound_width F.bound_pow ⟨_, F.bound_P⟩ hprop
    (fun γ hγ K hK H hH ↦ hS.localizes hγ hK hH)
    (ZFSet.mem_insert_of_mem _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)) hβ hG
  rw [h𝒲, h𝓑] at hL
  obtain ⟨s, hs⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s'
  obtain ⟨π, hπ⟩ := (CreatureQSet.bound_P (M := M.carrier)).1
  exact ⟨h1, D.avoiding.extend D.family hπ (fun _ h ↦ h)
    (subset_genericExtension _ hG.one_mem) h1 hL (fun _ hb ↦ hb.pow)
    CreatureQSet.bound_P hs grows_s'
    (fun n ↦ (Nat.le_add_left 1 n).trans (Num.lt_s' n)) wide_s' hs fun n ↦ (Num.s'_mul n).le⟩

/-- Posets avoiding thin sets are used arbitrarily late. -/
theorem IsMixed.cofinally_avoidsThin (hS : IsMixed F S) (h𝒲 : F.𝒲 = widths M.carrier)
    (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier) {s : ZFSet.{u}} {hs : Width M.carrier Num.s' s}
    (hF : F.E = fullDescribed D hs) : Cofinally S (AvoidsThin D.N) := by
  intro α hα
  obtain ⟨β, hβ, hαβ, h⟩ := hS.split α hα
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  obtain ⟨hN, d, g, hd, hg, h⟩ := h hβ K hK
  rw [h, poset_eq hF hN hd hg]
  exact fullPoset_avoidsThin D _ hN hd hg (hS.valid h𝒲 h𝓑 _ hK)

/-- The invariants of the last model. -/
theorem IsMixed.invariantValues (hS : IsMixed F S) (hCH : CHIn M.carrier)
    (hD : IsMeasured M U D) {s : ZFSet.{u}} {hs : Width M.carrier Num.s' s}
    (hF : F.E = fullDescribed D hs)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      InvariantValues (M.extend _ hG).carrier true true true false true true false := by
  obtain ⟨hs, hB⟩ := hS.splitting_and_borel hCH hD hF hG
  have hb : ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier :=
    hS.allPic.not_bounding hCH hG fun α hα ↦ by
      obtain ⟨β, hβ, hαβ, h⟩ := hS.laver α hα
      exact ⟨β, hβ, hαβ, fun hβ K hK ↦ h hβ K hK ▸ addsDominating_laver⟩
  exact ⟨⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
    fun h ↦ hb (chIn_implies_boundingNumberEqAleph1In h), hS.allPic.continuum_le hCH hG⟩,
    .of_laver hs hb hB⟩

/-- **Alternating iterations.** Laver forcing at limit stages, the splitting posets at the other
even stages, and iterands which are Laver forcing or totally proper at the odd stages. The splitting
posets are used for sets of indices which do not matter. -/
theorem isMixed_alternate (F : SplittingPoset M) {C : CSIterSpec M (aleph2In M.carrier)}
    (hCp : Supplies C fun N Q ↦ IsPicIn N.carrier Q)
    (hC : Supplies C fun N Q ↦ Q = laverPoset N.carrier ∨ TotallyProper N.carrier Q) :
    IsMixed F (alternate (limitMix (laverIterSpec M) (F.E.spec (empty_mem M.carrier))) C) := by
  have hE : Supplies (F.E.spec (empty_mem M.carrier)) fun N Q ↦
      ∃ (hN : M.carrier ⊆ N.carrier) (d g : ZFSet.{u}) (hd : d ∈ N.carrier) (hg : g ∈ N.carrier),
        Q = F.E.poset N.carrier hN hd hg :=
    F.E.supplies_spec _ fun N hN _ _ hd hg ↦ ⟨hN, _, _, hd, hg, rfl⟩
  refine ⟨allPic_alternate (supplies_limitMix (supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver)
      (F.E.supplies_spec _ fun N hN _ _ hd hg ↦ F.isPicIn N hN hd hg)) hCp, fun γ hγ K hK ↦ ?_,
    supplies_laver.cofinally_limit, hE.cofinally_nonlimit⟩
  exact PartitionPromise.alternate_stage (Φ := fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier,
      IsIterand F N hN Q ∨ TotallyProper N.carrier Q)
    (supplies_limitMix (supplies_laver.mono fun _ _ h _ ↦ .inl (.laver h))
      (hE.mono fun _ _ ⟨_, _, _, hd, hg, h⟩ _ ↦ .inl (.split hd hg h)))
    (hC.mono fun _ _ h _ ↦ h.imp .laver id) hγ hK (subset_genericExtension _ hK.one_mem)

end TopologyByExample.Forcing.MeasuredModel
