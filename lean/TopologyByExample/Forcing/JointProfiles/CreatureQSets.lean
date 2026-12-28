/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Alternate
public import TopologyByExample.Forcing.JointProfiles.QSets
public import TopologyByExample.Forcing.MeasuredModel.Rows
public import TopologyByExample.Forcing.RandomGuess.LastModel
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.CreatureTower.Model
import TopologyByExample.Forcing.FSRandom.Bounding
import TopologyByExample.Forcing.FiniteNorm.Instance
import TopologyByExample.Forcing.MeasuredModel.Final
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.RandomGuess.Model
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Uncountable `Q`-sets with small covering number and their profiles

The iterations which code the subsets of an uncountable set of reals by splitting posets give models
with an uncountable `Q`-set and `cov(ℳ) = ℵ₁`. The theorems give the ground model, the splitting
posets or coding posets, the bookkeeping, the iterands used at the stages without a task, the
generic filter and the profile together.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {b k : ZFSet.{u}}

/-! ### The iterands at the stages without a task -/

section Fillers

variable {A R S : CSIterSpec M (aleph2In M.carrier)}

/-- If the iterands of `R` are used at the stages with the empty set as value, then they are used at
arbitrarily late stages. -/
theorem UsesAtEmpty.cofinally (h : UsesAtEmpty b S R) (hB : IsBookkeeping M b)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hR : Supplies R Φ) : Cofinally S Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hβb⟩ := hB.2 ∅ small_empty α hα
  exact ⟨β, hβ, hαβ, fun hβ K hK ↦ (h β hβ hβb).stage hR hβ hK⟩

/-- **Iterations with or without Souslin trees.** Suppose that the iterands of `R` can be used at
the stages without a task, also together with Souslin trees, and that no iterand destroys a Souslin
tree. Then there is a generic extension with a Souslin tree, and there is one without Souslin trees
if the trees are used as iterands. In both cases the iterands of `R` are used at the stages with the
empty set as value, and the iterands at the stages without a task have each property shared by the
trees and the iterands of `R`. The argument `sh` chooses between the two iterations. -/
theorem exists_filler {P : CSIterSpec M (aleph2In M.carrier) → Prop}
    (hM : IsGround M.carrier false) (hb : b ∈ M.carrier) (hB : IsBookkeeping M b) (hR : P R)
    (hRt : ∀ k (hk : k ∈ M.carrier), P (withTrees hb hk R))
    (hAll : ∀ T, P T → AllPic (mix A T (tasks_mem hb)))
    (hs : ∀ T, P T → (csIterPoset M (mix A T (tasks_mem hb)) (ZFSet.mem_insert _ _)).P ⊆
      PartitionForcing.Small M.carrier)
    (hS : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M (mix A R (tasks_mem hb)) (ZFSet.mem_insert_of_mem _ hγ)) K),
      PreservesSouslin (M.extend _ hK) ((csIterStageQ M (mix A R (tasks_mem hb)) hγ).eval hK))
    (sh : Bool) :
    ∃ T, P T ∧ UsesAtEmpty b (mix A T (tasks_mem hb)) R ∧
      (∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop, Supplies R Φ →
        (∀ k (hk : k ∈ M.carrier), Supplies (treeSpec M hk hb) Φ) → Supplies T Φ) ∧
      ∃ G, ∃ hG : IsGeneric (csIterPoset M (mix A T (tasks_mem hb)) (ZFSet.mem_insert _ _)) G,
        (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
  cases sh
  · obtain ⟨G, hG, -⟩ := exists_generic M
      (csIterPoset M (mix A R (tasks_mem hb)) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
    exact ⟨R, hR, fun _ ↦ sameStage_tasks hb hB, fun _ h _ ↦ h, G, hG,
      iff_of_false Bool.false_ne_true (not_not_intro (existsSouslinTree_of_stages hM (hAll R hR)
        hS hG))⟩
  · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
    have hT := hRt k hk
    obtain ⟨G, hG, -⟩ := exists_generic M
      (csIterPoset M (mix A (withTrees hb hk R) (tasks_mem hb)) (ZFSet.mem_insert _ _))
      (ForcingPoset.one_mem_P _)
    exact ⟨_, hT, fun _ hβ h ↦ (sameStage_tasks hb hB hβ h).trans
        (sameStage_withTrees hb hk hB hβ h), fun _ h h' ↦ supplies_withTrees hb hk (h' k hk) h, G,
      hG, iff_of_true rfl (not_existsBinarySouslinTreeIn_of_trees hb hk hkf (hAll _ hT) hM.ch
        (hs _ hT) (usesTrees_mix hb hk (isFunction_of_isFunc hB.1)) hB.1 hB.2 hG)⟩

end Fillers

/-! ### Splitting posets -/

section Splitting

variable {F : SplittingPoset M} (hb : b ∈ M.carrier) (hk : k ∈ M.carrier)
  {R : CSIterSpec M (aleph2In M.carrier)}

/-- The iterands of `R` are used at arbitrarily late stages. -/
theorem cofinally_withSplitting {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies R Φ) (hB : IsBookkeeping M b) : Cofinally (F.withSplitting hb R) Φ :=
  UsesAtEmpty.cofinally (fun _ ↦ sameStage_withSplitting hb hB) hB h

/-- There are no Souslin trees after adding Souslin trees at the stages with a tree. -/
theorem no_souslinTree_withTrees {G : Set ZFSet.{u}}
    (hT : F.IsLocalizing (withTrees hb hk R))
    (hkf : IsInjection (digits M.carrier) (aleph1In M.carrier) k) (hCH : CHIn M.carrier)
    (hB : IsBookkeeping M b)
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb (withTrees hb hk R))
      (ZFSet.mem_insert _ _)) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  not_existsBinarySouslinTreeIn_of_trees hb hk hkf (hT.allPic hb) hCH (hT.small_conditions hb hCH)
    (usesTrees_mix hb hk (isFunction_of_isFunc hB.1)) hB.1 hB.2 hG

/-- The iterands of the iteration with splitting posets preserve Souslin trees. -/
private theorem preservesSouslin_withSplitting (hS : Supplies R PreservesSouslin) {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (F.withSplitting hb R) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    PreservesSouslin (M.extend _ hK) ((csIterStageQ M (F.withSplitting hb R) hγ).eval hK) :=
  F.withSplitting_stage hb (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.souslin N hN hd hg) hS hγ hK

/-- A Souslin tree of the ground model remains if the iterands of `R` preserve Souslin trees. -/
theorem existsSouslinTree_withSplitting {G : Set ZFSet.{u}} (hM : IsGround M.carrier false)
    (hT : F.IsLocalizing R) (hS : Supplies R PreservesSouslin)
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb R) (ZFSet.mem_insert _ _)) G) :
    ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  existsSouslinTree_of_stages hM (hT.allPic hb)
    (fun _ hγ _ hK ↦ preservesSouslin_withSplitting hb hS hγ hK) hG

/-- **Splitting posets together with other iterands, and with or without Souslin trees.** The
iterands of `R` are used at the stages with the empty set as value. -/
theorem CreatureModel.SplittingPoset.exists_filler (F : SplittingPoset M)
    (hM : IsGround M.carrier false) (hB : IsBookkeeping M b)
    {P : CSIterSpec M (aleph2In M.carrier) → Prop} (hP : ∀ T, P T → F.IsLocalizing T) (hR : P R)
    (hRt : ∀ k (hk : k ∈ M.carrier), P (withTrees hb hk R)) (hS : Supplies R PreservesSouslin)
    (sh : Bool) :
    ∃ T, P T ∧ UsesAtEmpty b (F.withSplitting hb T) R ∧
      ∃ G, ∃ hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G,
        (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :=
  let ⟨T, hT, h, _, h'⟩ := Forcing.exists_filler (A := F.E.spec hb) hM hb hB hR hRt
    (fun T hT ↦ (hP T hT).allPic hb) (fun T hT ↦ (hP T hT).small_conditions hb hM.ch)
    (fun _ hγ _ hK ↦ preservesSouslin_withSplitting hb hS hγ hK) sh
  ⟨T, hT, h, h'⟩

variable {T : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}} {sh : Bool}

/-- **The profile with partners of the splitting posets.** If unbounded functions are added at
arbitrarily late stages, then `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)` in the last model, which has an
uncountable `Q`-set. -/
theorem CreatureModel.SplittingPoset.IsPartner.holds (hT : F.IsPartner T)
    (hGCH : GCHIn M.carrier) (hB : IsBookkeeping M b)
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G)
    (hu : Cofinally (F.withSplitting hb T) AddsUnbounded)
    (hs : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
    ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false true false true false false sh).Holds (M.extend _ hG).carrier := by
  have hd := (hT.allPic hb).not_dominating (gchIn_implies_chIn hGCH) hG hu
  obtain ⟨hQ, hcov, hn, hbd, hs', hc, hp⟩ := hT.last_model hb hGCH hB.1 hB.2 hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨hc, holds_withQSet ?_ hs hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd)⟩
  constructor <;> simp [withQSet, withTree, *]

/-- **The profile with companions of the splitting posets.** If unsplit sets are added at
arbitrarily late stages, then `𝔟 = cov(ℳ) = ℵ₁ < 𝔰` in the last model, which has an uncountable
`Q`-set. -/
theorem FiniteNorm.IsCompanion.holds (hT : FiniteNorm.IsCompanion F T)
    (hGCH : GCHIn M.carrier) (hB : IsBookkeeping M b)
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G)
    (hu : Cofinally (F.withSplitting hb T) FiniteNorm.AddsUnsplit)
    (hs : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
    ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet false false true false true false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨hQ, hcov, hbd, hs', hc, hp⟩ := hT.last_model hb hGCH hB.1 hB.2 hu hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs'
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs'
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨hc, holds_withQSet ?_ hs hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd)⟩
  constructor <;> simp [withQSet, withTree, *]

end Splitting

/-! ### Coding posets -/

namespace RandomGuess.CodingGround

variable (D : CodingGround M) (hb : b ∈ M.carrier) {R T : CSIterSpec M (aleph2In M.carrier)}

/-- **Coding posets together with other iterands, and with or without Souslin trees.** The iterands
of `R` are used at the stages with the empty set as value, and the iterands at the stages without a
task have each property shared by the trees and the iterands of `R`. -/
theorem exists_filler (hM : Forcing.IsGround M.carrier false) (hB : IsBookkeeping M b)
    (hR : D.Companion R) (hS : Supplies R PreservesSouslin) (sh : Bool) :
    ∃ T, D.Companion T ∧ UsesAtEmpty b (D.spec hb T) R ∧
      (∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop, Supplies R Φ →
        (∀ k (hk : k ∈ M.carrier), Supplies (treeSpec M hk hb) Φ) → Supplies T Φ) ∧
      ∃ G, ∃ hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G,
        (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
  refine Forcing.exists_filler hM hb hB hR (fun _ hk ↦ companion_withTrees hb hk hR)
    (fun _ hT ↦ hT.allPic D.ground hb) (fun _ hT ↦ hT.small_conditions D.ground hb hM.ch)
    (fun γ hγ K hK ↦ ?_) sh
  have hc := catching hb hR (ZFSet.mem_insert_of_mem _ hγ) hK
  by_cases hs : γ ∈ tasks M b
  · obtain ⟨hN, Y, hY, he⟩ := mix_of_mem _ (supplies_code D.ground hb) hγ hs hK
    exact (congrArg (PreservesSouslin _) he).mpr (preservesSouslin_codePoset D.ground hN hY hc)
  · exact mix_of_notMem _ hS hγ hs hK

variable {D} {G : Set ZFSet.{u}} {sh : Bool}

/-- **The profile with companions of the coding posets.** If unbounded functions are added at
arbitrarily late stages, then `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡` in the last model, which has an
uncountable `Q`-set. -/
theorem holds (hT : D.Companion T) (hGCH : GCHIn M.carrier) (hB : IsBookkeeping M b)
    (hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G)
    (hu : Cofinally (D.spec hb T) AddsUnbounded)
    (hs : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
    ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false true false false false false sh).Holds (M.extend _ hG).carrier := by
  have hd := (hT.allPic D.ground hb).not_dominating (gchIn_implies_chIn hGCH) hG hu
  obtain ⟨hQ, hcov, hn, hbd, hs', hc, hp⟩ := last_model hb hT hGCH hB.1 hB.2 hG
    fun h ↦ hd (chIn_implies_dominatingNumberEqAleph1In h)
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨hc, holds_withQSet ?_ hs hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd)⟩
  constructor <;> simp [withQSet, withTree, *]

end RandomGuess.CodingGround

/-! ### The models -/

theorem supplies_miller_preservesSouslin : Supplies (millerIterSpec M) PreservesSouslin :=
  supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N

variable (sh : Bool)

/-- **An uncountable `Q`-set with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`, with the profile.** The model
is an iteration of splitting posets, of Miller forcing and of Souslin trees. All iterands localize
functions for the widths and the bounds of the parameters. The argument says whether there are no
Souslin trees. -/
theorem exists_qSet_splitting :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ F.𝒲 = widths M.carrier ∧
      F.𝓑 = CreatureQSet.Bound M.carrier ∧
      F.IsPartner T ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false true false true false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨D⟩ := exists_params hM.ch
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨b, hb, hB⟩ := PartitionForcing.exists_book (hM.gch rfl)
  obtain ⟨T, hT, h, G, hG, hs⟩ := F.exists_filler hb hM hB (fun _ h ↦ h.toIsLocalizing)
    (isPartner_miller F) (fun _ hk ↦ isPartner_trees F hb hk) supplies_miller_preservesSouslin sh
  exact ⟨M, F, b, hb, T, G, hG, hM, hB, h𝒲, h𝓑, hT,
    hT.holds hb (hM.gch rfl) hB hG (h.cofinally hB supplies_miller_addsUnbounded) hs⟩

/-- **An uncountable `Q`-set with `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with the profile.** The model is an
iteration of splitting posets, of iterands which add unsplit reals and of Souslin trees. All
iterands localize functions for the widths and the bounds of the parameters. The argument says
whether there are no Souslin trees. -/
theorem exists_qSet_unsplit :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ F.𝒲 = widths M.carrier ∧
      F.𝓑 = CreatureQSet.Bound M.carrier ∧
      F.IsLocalizing T ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet false false true false true false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨D⟩ := exists_params hM.ch
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨U⟩ : Nonempty (FiniteNorm.UnsplitIteration M F.𝒲 F.𝓑) :=
    h𝒲 ▸ h𝓑 ▸ FiniteNorm.nonempty_unsplitIteration M
  obtain ⟨b, hb, hB⟩ := PartitionForcing.exists_book (hM.gch rfl)
  obtain ⟨T, hT, h, G, hG, hs⟩ := F.exists_filler hb hM hB (fun _ h ↦ h.toIsLocalizing)
    (FiniteNorm.isCompanion_unsplit U) (fun _ hk ↦ FiniteNorm.isCompanion_trees U hb hk)
    (U.supplies.mono fun _ _ h ↦ h.souslin) sh
  exact ⟨M, F, b, hb, T, G, hG, hM, hB, h𝒲, h𝓑, hT.toIsLocalizing,
    hT.holds hb (hM.gch rfl) hB hG (h.cofinally hB (U.supplies.mono fun _ _ h ↦ h.unsplit)) hs⟩

/-! ### Splitting posets along a tower -/

/-- **Splitting posets along a tower, with the profile.** For all posets which split graphs along a
tower there is an iteration of these posets, of the prolongation of a tower, of Miller forcing and
of Souslin trees such that the last model has an uncountable `Q`-set, Borel's conjecture holds and
`cov(ℳ) = ℵ₁ < 𝔰, 𝔟, non(ℳ)`. The argument `sh` says whether there are no Souslin trees. -/
theorem CreatureTower.SplittingAlong.exists_holds {D : Params M.carrier}
    (F : CreatureTower.SplittingAlong D) (hM : IsGround M.carrier false) :
    ∃ (b : ZFSet.{u}) (hb : b ∈ M.carrier) (T : CSIterSpec M (aleph2In M.carrier))
      (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (F.iter hb T) (ZFSet.mem_insert _ _)) G),
      IsBookkeeping M b ∧ CreatureTower.SplittingAlong.IsPartner T ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet false true true false true true false sh).Holds (M.extend _ hG).carrier := by
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hbs, hbe⟩ := CreatureTower.exists_oddBook_empty (hM.gch rfl)
  have hB : IsBookkeeping M b := ⟨hbf, fun x hx α hα ↦
    let ⟨β, hβ, hαβ, _, h⟩ := hbs x hx α hα
    ⟨β, hβ, hαβ, h⟩⟩
  have hA := CreatureTower.isEvenPart_towerSpec (M := M)
  obtain ⟨T, hT, htree⟩ : ∃ T, CreatureTower.SplittingAlong.IsPartner T ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (F.iter hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
    cases sh
    · have hT := CreatureTower.SplittingAlong.isPartner_miller (M := M)
      obtain ⟨W, hW, hWT⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
      exact ⟨_, hT, fun G hG ↦ iff_of_false Bool.false_ne_true (not_not_intro
        ⟨W, subset_genericExtension _ hG.one_mem hW, hA.preserves_souslin hb hT
          supplies_miller_preservesSouslin hG hW hWT⟩)⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hT := CreatureTower.SplittingAlong.isPartner_trees hb hk
      exact ⟨_, hT, fun G hG ↦ iff_of_true rfl (not_existsBinarySouslinTreeIn_of_trees hb hk hkf
        (hA.allPic hb hT) hCH (hA.small_conditions hb hT hCH)
        (F.usesTrees_iter hb hk (isFunction_of_isFunc hbf) hbe) hB.1 hB.2 hG)⟩
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (F.iter hb T) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hBo, hcov, hn, hbd, hs, hc, hp⟩ := hA.last_model hb hT (hM.gch rfl) hbf hbs hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨b, hb, T, G, hG, hB, hT, hc, holds_withQSet ?_ (htree G hG) hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov)⟩
  constructor <;> simp [withQSet, withTree, CreatureTower.SplittingAlong.iter, *]

/-- **An uncountable `Q`-set with Borel's conjecture and `cov(ℳ) = ℵ₁ < 𝔰, 𝔟, non(ℳ)`, with the
profile.** The model is an iteration of splitting posets along a tower, of Miller forcing and of
Souslin trees. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_borel :
    ∃ (M : CTM.{u}) (D : Params M.carrier) (F : CreatureTower.SplittingAlong D) (b : ZFSet.{u})
      (hb : b ∈ M.carrier) (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (F.iter hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ CreatureTower.SplittingAlong.IsPartner T ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet false true true false true true false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨D, ⟨F⟩⟩ := UniverseProfile.exists_splittingAlong M (hM.gch rfl)
  obtain ⟨b, hb, T, G, hG, hB, hT, h⟩ := F.exists_holds sh hM
  exact ⟨M, D, F, b, hb, T, G, hG, hM, hB, hT, h⟩

/-! ### Coding posets which preserve random guesses -/

/-- **An uncountable `Q`-set with `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with the profile.** The model
is an iteration of coding posets, of Miller forcing and of Souslin trees. The argument says whether
there are no Souslin trees. -/
theorem exists_qSet_coding :
    ∃ (M : CTM.{u}) (D : RandomGuess.CodingGround M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ D.Companion T ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false true false false false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨D⟩ := UniverseProfile.exists_codingGround M (hM.gch rfl)
  obtain ⟨b, hb, hB⟩ := PartitionForcing.exists_book (hM.gch rfl)
  obtain ⟨T, hT, h, -, G, hG, hs⟩ := D.exists_filler hb hM hB (RandomGuess.companion_miller D)
    supplies_miller_preservesSouslin sh
  exact ⟨M, D, b, hb, T, G, hG, hM, hB, hT, RandomGuess.CodingGround.holds hb hT (hM.gch rfl) hB hG
    (h.cofinally hB supplies_miller_addsUnbounded) hs⟩

/-! ### Measured creatures -/

/-- **Splitting posets together with Laver forcing, and with or without Souslin trees.** Laver
forcing is used at the stages with the empty set as value. -/
theorem CreatureModel.SplittingPoset.exists_alternation (F : SplittingPoset M)
    (hM : IsGround M.carrier false) (hb : b ∈ M.carrier) (hB : IsBookkeeping M b) :
    ∃ T, F.IsLocalizing T ∧ LaverAlternation.IsAlternation F (F.withSplitting hb T) ∧
      UsesAtEmpty b (F.withSplitting hb T) (laverIterSpec M) ∧ ∀ G
        (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
          (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
  cases sh
  · obtain ⟨W, hW, hWT⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
    obtain ⟨hS, hT⟩ := LaverAlternation.isAlternation_laver (hM.gch rfl) F hb hB
    exact ⟨_, LaverAlternation.isLocalizing_laver F, hS, fun _ ↦ sameStage_withSplitting hb hB,
      fun G hG ↦ iff_of_false Bool.false_ne_true (not_not_intro
        ⟨W, subset_genericExtension _ hG.one_mem hW, hT W hW hWT G hG⟩)⟩
  · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
    obtain ⟨hS, hT⟩ := LaverAlternation.isAlternation_laverTrees (hM.gch rfl) F hb hk hkf hB
    exact ⟨_, LaverAlternation.isLocalizing_laverTrees F hb hk, hS, fun _ hβ h ↦
      (sameStage_withSplitting hb hB hβ h).trans (sameStage_withTrees hb hk hB hβ h),
      fun G hG ↦ iff_of_true rfl (hT G hG)⟩

variable {sh} in
/-- **The profile with measured creatures and Laver forcing.** In the last model
`𝔰 = cov(ℳ) = ℵ₁ < 𝔟, 𝔡, non(ℳ)`, Borel's conjecture holds and there is an uncountable `Q`-set. -/
theorem LaverAlternation.IsAlternation.holds {F : SplittingPoset M}
    {S : CSIterSpec M (aleph2In M.carrier)} (hS : LaverAlternation.IsAlternation F S)
    (hCH : CHIn M.carrier) {U : ZFSet.{u} → Set ℕ} {D : Params M.carrier}
    (hD : MeasuredModel.IsMeasured M U D) {s : ZFSet.{u}} {hs : Width M.carrier Num.s' s}
    (hF : F.E = fullDescribed D hs) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
    ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true true true false true true false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨hs, hBo⟩ := MeasuredModel.splitting_and_borel UniverseProfile.splittingKeeps hCH hD hF
    hS hG
  obtain ⟨hQ, hcov, hb, hd, hn, hc, hp⟩ := hS.last G hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨hc, holds_withQSet ?_ hT hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov)⟩
  constructor <;> simp [withQSet, withTree, *]

/-- **An uncountable `Q`-set with Borel's conjecture and `𝔰 = cov(ℳ) = ℵ₁ < 𝔟, 𝔡, non(ℳ)`, with the
profile.** The model is an iteration of splitting posets with measured creatures, of Laver forcing
and of Souslin trees. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_measured :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (S : CSIterSpec M (aleph2In M.carrier))
      (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ LaverAlternation.IsAlternation F S ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true true true false true true false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨U, D, F, s, hs, hD, hF⟩ := MeasuredModel.exists_isMeasured hM.ch
  obtain ⟨b, hb, hB⟩ := PartitionForcing.exists_book (hM.gch rfl)
  obtain ⟨T, -, hS, -, hT⟩ := F.exists_alternation sh hM hb hB
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M _ (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  exact ⟨M, F, _, G, hG, hM, hS, hS.holds hM.ch hD hF hG (hT G hG)⟩

end TopologyByExample.Forcing
