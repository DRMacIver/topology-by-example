/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.TotallyProper
public import TopologyByExample.Forcing.MeasuredModel.Borel
public import TopologyByExample.Forcing.MeasuredModel.Ground
public import TopologyByExample.Forcing.MeasuredQSet.Splitting
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.MeasuredModel.Param
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.StemForcing.Laver.OneStep
import TopologyByExample.Forcing.SuppliedRates.Large
import TopologyByExample.Forcing.SuppliedRates.Splitting
import TopologyByExample.Forcing.TestSystems.TotallyProper
import TopologyByExample.Forcing.Universe.Partition

/-!
# An uncountable `Q`-set and Borel's conjecture with small splitting number

We alternate Laver forcing with the splitting posets with measured creatures, over a model of the
generalized continuum hypothesis. The splitting posets have two one-step properties: for the tests
with values of the ground model, and for all points and all sequences of lengths. If they have
these properties, then in the last model there is an uncountable `Q`-set, Borel's conjecture holds,
`𝔰 = cov(ℳ) = ℵ₁`, and `𝔟`, `𝔡` and `non(ℳ)` are larger than `ℵ₁`. We may keep the Souslin trees of
the first model or destroy all Souslin trees.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

namespace MeasuredModel

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess PointKept
open CreatureModel CreatureTower LaverAlternation ProperPreservation MeasuredQSet
open RowHitting BoundedQSet
open ProperIteration (iter_aleph1)
open CreatureQSet hiding Avoiding

/-- The splitting posets with the parameters `D` have the one-step property for the tests with
values of the ground model. -/
@[expose] def KeepsValues (M : CTM.{u}) (U : ZFSet.{u} → Set ℕ) (D : Params M.carrier) : Prop :=
  ∃ z₀ ∈ M.carrier, ∀ (N : CTM.{u}) (hMN : M.carrier ⊆ N.carrier),
    aleph1In N.carrier = aleph1In M.carrier → ∀ δ ∈ aleph1In M.carrier, ∀ l ∈ M.carrier,
      IsRegularCardinalIn N.carrier l → aleph1In N.carrier ∈ l →
        ∀ {d g : ZFSet.{u}} (hd : d ∈ N.carrier) (hg : g ∈ N.carrier),
          powersetIn N.carrier (powersetIn N.carrier (fullPoset D N.carrier hMN hd hg).P) ∈
            heredCardLtIn N.carrier l →
          OneStepR N (baseSystem M.carrier U δ) MeasuredQSet.rates (fullPoset D N.carrier hMN hd hg)
            (ZFSet.pair z₀ (heredCardLtIn N.carrier l))

/-- The splitting posets with the parameters `D` have the one-step property for all points and all
sequences of lengths. -/
@[expose] def KeepsPoints (M : CTM.{u}) (D : Params M.carrier) : Prop :=
  ∃ z₀ ∈ M.carrier, ∀ (N : CTM.{u}) (hMN : M.carrier ⊆ N.carrier),
    aleph1In N.carrier = aleph1In M.carrier → ∀ l ∈ M.carrier,
      IsRegularCardinalIn N.carrier l → aleph1In N.carrier ∈ l →
        ∀ {d g : ZFSet.{u}} (hd : d ∈ N.carrier) (hg : g ∈ N.carrier),
          powersetIn N.carrier (powersetIn N.carrier (fullPoset D N.carrier hMN hd hg).P) ∈
            heredCardLtIn N.carrier l →
          ∀ (k : ℕ → ℕ) (y : ℕ → Bool),
            (Ar (reals N.carrier) fun p : ℕ × ℕ ↦ k p.1 = p.2) →
            {i | y i = true} ∈ reals N.carrier →
              OneStepR N (pointSystem y) (PointKept.rates k) (fullPoset D N.carrier hMN hd hg)
                (ZFSet.pair z₀ (heredCardLtIn N.carrier l))

/-- The parameters of the splitting posets with measured creatures for the functions of the ground
model `M` which are given by the reals `U`. -/
structure IsMeasured (M : CTM.{u}) (U : ZFSet.{u} → Set ℕ) (D : Params M.carrier) : Prop where
  base : ∃ ι r, IsBase M.carrier ι r U
  labels : D.N = labels
  system : ∃ (r : ℕ → ℕ → ℕ → Prop) (h : ∀ j, Uniform (Num.P j) (MeasuredQSet.labels j) (patt j) j
    (r j)), D.r = r ∧ D.sys ≍ measuredSystem h
  thins : D.sys.Thins
  facts : TreeFacts D
  functions : D.x = functions M.carrier U

/-- The two one-step properties of the splitting posets with measured creatures. -/
structure SplittingKeeps : Prop where
  values : ∀ (M : CTM.{u}) (U : ZFSet.{u} → Set ℕ) (D : Params M.carrier), IsMeasured M U D →
    KeepsValues M U D
  points : ∀ (M : CTM.{u}) (U : ZFSet.{u} → Set ℕ) (D : Params M.carrier), IsMeasured M U D →
    KeepsPoints M D

/-- The parameter may be replaced by a parameter which gives it. -/
theorem oneStepR_mono {V : CTM.{u}} {T : TestSystem.{u}} {R z z' : ZFSet.{u}}
    {Q : ForcingPoset V.carrier} (h : OneStepR V T R Q z')
    (hz : ∀ θ N, Model V.carrier θ N → z ∈ N → z' ∈ N) : OneStepR V T R Q z :=
  fun h1 h2 h3 h4 h5 h6 h7 h8 ↦ h h1 h2 h3 h4 h5 h6 h7 (hz _ _ ⟨h1, h2, h3, h5⟩ h8)

attribute [local irreducible] OneStepR

theorem fst_mem {V : CTM.{u}} {a b c : ZFSet.{u}} (θ N : ZFSet.{u})
    (hm : Model V.carrier θ N) (h : ZFSet.pair (ZFSet.pair a b) c ∈ N) : ZFSet.pair a c ∈ N := by
  obtain ⟨h1, h2⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  exact elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
    (elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h1).1 h2

theorem snd_mem {V : CTM.{u}} {a b c : ZFSet.{u}} (θ N : ZFSet.{u})
    (hm : Model V.carrier θ N) (h : ZFSet.pair (ZFSet.pair a b) c ∈ N) : ZFSet.pair b c ∈ N := by
  obtain ⟨h1, h2⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  exact elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
    (elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h1).2 h2

variable {M : CTM.{u}} {F : SplittingPoset M} {S : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} {D : Params M.carrier}

theorem poset_eq
    (hF : F.E = fullDescribed D) {N : CTM.{u}} (hN : M.carrier ⊆ N.carrier) {d g : ZFSet.{u}}
    (hd : d ∈ N.carrier) (hg : g ∈ N.carrier) :
    F.E.poset N.carrier hN hd hg = fullPoset D N.carrier hN hd hg := by
  rw [hF]; rfl

/-- All iterands have the one-step property for the tests with values of the ground model. -/
theorem exists_values_step (hK : KeepsValues M U D) (hB : ∃ ι r, IsBase M.carrier ι r U)
    (hF : F.E = fullDescribed D) :
    ∃ z₀ ∈ M.carrier, ∀ (N : CTM.{u}) (hMN : M.carrier ⊆ N.carrier),
      aleph1In N.carrier = aleph1In M.carrier → ∀ δ ∈ aleph1In M.carrier, ∀ l ∈ M.carrier,
        IsRegularCardinalIn N.carrier l → aleph1In N.carrier ∈ l →
          ∀ Q, IsIterand F N hMN Q → powersetIn N.carrier (powersetIn N.carrier Q.P) ∈
            heredCardLtIn N.carrier l → OneStepR N (baseSystem M.carrier U δ) MeasuredQSet.rates Q
              (ZFSet.pair z₀ (heredCardLtIn N.carrier l)) := by
  obtain ⟨ι, r, hB⟩ := hB
  obtain ⟨zv, hzv, hv⟩ := hK
  obtain ⟨zl, hzl, hL⟩ := RandomKept.exists_oneStepR_laver_base hB
  refine ⟨ZFSet.pair zv zl, TransitiveModel.pair_mem hzv hzl,
    fun N hMN h1 δ hδ l hl hreg h1' Q hQ hp ↦ ?_⟩
  have hI := hB.isIn hδ
  have hI' : (baseSystem M.carrier U δ).IsIn N.carrier :=
    ⟨hMN hI.A, hMN hI.W, hMN hI.bad, hMN hI.B, hMN hI.U, hMN hI.hit, hMN hI.X, hMN hI.K⟩
  obtain ⟨hA, hB'⟩ := SuppliedRates.baseSystem_mem_hered hI'.A (hMN hl) hreg h1'
  rcases hQ with rfl | ⟨hd, hg, rfl⟩ | ⟨hT, hTS, rfl⟩ | rfl
  · exact oneStepR_mono (hL N hMN h1 δ hδ l hreg hp) snd_mem
  · rw [poset_eq hF hMN hd hg] at hp ⊢
    exact oneStepR_mono (hv N hMN h1 δ hδ l hl hreg h1' hd hg hp) fst_mem
  · exact SuppliedRates.oneStepR_pair_souslinTree hT hTS hI' (hMN hl) hreg h1' hA hB'
  · exact oneStepR_of_trivial (fun p hp ↦ ZFSet.mem_singleton.mp hp) hI' _

/-- All iterands have the one-step property for all points. -/
theorem exists_points_step (hK : KeepsPoints M D)
    (hF : F.E = fullDescribed D) :
    ∃ z₀ ∈ M.carrier, ∀ (N : CTM.{u}) (hMN : M.carrier ⊆ N.carrier),
      aleph1In N.carrier = aleph1In M.carrier → ∀ l ∈ M.carrier,
        IsRegularCardinalIn N.carrier l → aleph1In N.carrier ∈ l →
          ∀ Q, IsIterand F N hMN Q → IsProperIn N.carrier Q →
            powersetIn N.carrier (powersetIn N.carrier Q.P) ∈ heredCardLtIn N.carrier l →
              ∀ (k : ℕ → ℕ) (y : ℕ → Bool),
                (Ar (reals N.carrier) fun p : ℕ × ℕ ↦ k p.1 = p.2) →
                {i | y i = true} ∈ reals N.carrier →
                  OneStepR N (pointSystem y) (PointKept.rates k) Q
                    (ZFSet.pair z₀ (heredCardLtIn N.carrier l)) := by
  obtain ⟨zp, hzp, hp⟩ := hK
  refine ⟨ZFSet.pair zp PointKept.inclusions, TransitiveModel.pair_mem hzp
    PointKept.inclusions_mem, fun N hMN h1 l hl hreg h1' Q hQ hpr hpw k y hk hy ↦ ?_⟩
  rcases hQ with rfl | ⟨hd, hg, rfl⟩ | ⟨hT, hTS, rfl⟩ | rfl
  · exact oneStepR_point_pair hasLaverProperty_laver hpr hy (hMN hl) hreg h1'
  · rw [poset_eq hF hMN hd hg] at hpw ⊢
    exact oneStepR_mono (hp N hMN h1 l hl hreg h1' hd hg hpw k y hk hy) fst_mem
  · exact oneStepR_point_pair (hasLaverProperty_of_totallyProper
      (FarRelationRows.totallyProper_souslinTree hT hTS)) hpr hy (hMN hl) hreg h1'
  · exact oneStepR_point_pair (hasLaverProperty_of_totallyProper (totallyProper_onePoint _)) hpr hy
      (hMN hl) hreg h1'

/-- **The splitting number and Borel's conjecture after the alternation.** -/
theorem splitting_and_borel (hK : SplittingKeeps.{u}) (hCH : CHIn M.carrier)
    (hD : IsMeasured M U D)
    (hF : F.E = fullDescribed D) (hS : IsAlternation F S)
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) :
    SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧ BorelIn (M.extend _ hG).carrier := by
  have hprop := hS.allPic.proper
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  obtain ⟨l, hl, -, h1, -, hlarge⟩ :=
    SuppliedRates.exists_large_of_proper F hprop (empty_mem _)
  obtain ⟨z₁, hz₁, h₁⟩ := exists_values_step (hK.values M U D hD) hD.base hF
  obtain ⟨z₂, hz₂, h₂⟩ := exists_points_step (hK.points M U D hD) hF
  have h1K {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      {K : Set ZFSet.{u}} (hK : IsGeneric (P S hβ) K) :
      aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := iter_aleph1 hprop hβ hK
  obtain ⟨ι, r, hB⟩ := hD.base
  constructor
  · refine SuppliedRates.splittingNumberEqAleph1In_of_suppliedR hB
      (subset_genericExtension _ hG.one_mem) (h1K hκ hG)
      (SuppliedRates.suppliedR_base hB hprop hz₁ hl (fun β hβ G hG ↦ (hlarge β hβ G hG).1)
        (fun γ hγ K hK δ hδ ↦ ?_) hκ hG)
    obtain ⟨hreg, hpow⟩ := hlarge γ (ZFSet.mem_insert_of_mem _ hγ) K hK
    have hQ := hS.stage γ hγ K hK
    exact h₁ _ _ (h1K _ hK) δ hδ l hl hreg (h1K _ hK ▸ h1) _ hQ (hpow _ hQ)
  · refine borelIn_of_pointSteps hS hCH hz₂ hl (fun γ hγ _ K hK ↦ ?_) hG
    obtain ⟨hreg, hpow⟩ := hlarge γ (ZFSet.mem_insert_of_mem _ hγ) K hK
    have h1' : aleph1In (M.extend _ hK).carrier ∈ l := h1K _ hK ▸ h1
    have hQ := hS.stage γ hγ K hK
    exact ⟨hreg, h1', h₂ _ _ (h1K _ hK) l hl hreg h1' _ hQ (hprop γ hγ K hK) (hpow _ hQ)⟩

/-- Use the functions of a given base, so that any extra properties of the base are retained. -/
theorem IsBase.exists_measured {ι r : ZFSet.{u}} (hB : IsBase M.carrier ι r U) :
    ∃ (D : Params M.carrier) (F : SplittingPoset M), IsMeasured M U D ∧ F.E = fullDescribed D ∧
      F.x = functions M.carrier U ∧ F.s' = D.guardWidth ∧
      F.𝒲 = CreatureQSet.widths M.carrier ∧ F.𝓑 = CreatureQSet.Bound M.carrier := by
  obtain ⟨D, r', h, h1, h2, h3, h4, h5, h6, F, h𝒲, h𝓑, hx, hs, hF⟩ :=
    exists_measuredSplitting_of hB.isFamily hB.avoiding
  exact ⟨D, F, ⟨⟨ι, r, hB⟩, h2, ⟨r', h, h1, h3⟩, h4, h5, h6⟩, hF, hx, hs, h𝒲, h𝓑⟩

/-- There are splitting posets with measured creatures over each model of the continuum
hypothesis, using the standard widths and bound for localisation. -/
theorem exists_measured_with_bounds (hCH : CHIn M.carrier) : ∃ (U : ZFSet.{u} → Set ℕ)
    (D : Params M.carrier) (F : SplittingPoset M),
      IsMeasured M U D ∧ F.E = fullDescribed D ∧
        F.𝒲 = CreatureQSet.widths M.carrier ∧ F.𝓑 = CreatureQSet.Bound M.carrier := by
  obtain ⟨ι, r, U, hB⟩ := exists_isBase hCH
  obtain ⟨D, F, hD, hF, -, -, h𝒲, h𝓑⟩ := hB.exists_measured (M := M)
  exact ⟨U, D, F, hD, hF, h𝒲, h𝓑⟩

/-- There are splitting posets with measured creatures over each model of the continuum
hypothesis. -/
theorem exists_isMeasured (hCH : CHIn M.carrier) : ∃ (U : ZFSet.{u} → Set ℕ)
    (D : Params M.carrier) (F : SplittingPoset M),
      IsMeasured M U D ∧ F.E = fullDescribed D := by
  obtain ⟨U, D, F, hD, hF, -⟩ := exists_measured_with_bounds hCH
  exact ⟨U, D, F, hD, hF⟩

/-- If the splitting posets have the one-step properties, then there is a model with the invariants
of the last model of the alternation, with small splitting number, and with Borel's conjecture. The
argument says whether there are no Souslin trees. -/
theorem exists_ctm_measured (hK : SplittingKeeps.{u}) (sh : Bool) : ∃ N : CTM.{u}, LastModel N ∧
    SplittingNumberEqAleph1In N.carrier ∧ BorelIn N.carrier ∧
      (sh ↔ ¬ExistsBinarySouslinTreeIn N.carrier) := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨U, D, F, hD, hF⟩ := exists_isMeasured hCH
  obtain ⟨S, hS, hT⟩ : ∃ S, IsAlternation F S ∧ ∀ G
      (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
        (sh ↔ ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
    cases sh with
    | false =>
      obtain ⟨S, hS, hT⟩ := exists_alternation_souslin hGCH F
      refine ⟨S, hS, fun G hG ↦ ?_⟩
      have : ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
        ⟨W, subset_genericExtension _ hG.one_mem hW, hT W hW hWT G hG⟩
      simp [this]
    | true =>
      obtain ⟨S, hS, hT⟩ := exists_alternation_noSouslin hGCH F
      exact ⟨S, hS, fun G hG ↦ by simp [hT G hG]⟩
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M S (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨h1, h2⟩ := splitting_and_borel hK hCH hD hF hS hG
  exact ⟨_, hS.last G hG, h1, h2, hT G hG⟩

end MeasuredModel

/-- If the splitting posets with measured creatures have the one-step properties, then it is
consistent that `𝔰 = cov(ℳ) = ℵ₁ < 𝔟, 𝔡, non(ℳ)` with `2^ℵ₁ = 𝔠`, an uncountable `Q`-set and
Borel's conjecture. The argument says whether there are no Souslin trees. -/
theorem UniverseProfile.realised_measured_of (hK : MeasuredModel.SplittingKeeps.{u}) (sh : Bool) :
    (withQSet true true true false true true false sh).Realised.{u} := by
  obtain ⟨N, hN, hs, hB, hT⟩ := MeasuredModel.exists_ctm_measured hK sh
  obtain ⟨hQ, hcov, hb, hd, hn, hc, hp⟩ := hN
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_withQSet N ?_ hT hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov)
  constructor <;> simp [withQSet, withTree, *]

end TopologyByExample.Forcing
