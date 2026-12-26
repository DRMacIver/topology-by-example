/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentNormality.Internal
public import TopologyByExample.Forcing.MillerModels.Models
public import TopologyByExample.Forcing.PartitionForcing.NoPartition
public import TopologyByExample.Forcing.SplittingCompacta.TreeModels
public import TopologyByExample.Forcing.TreeNormality.UnpredictableModel
import TopologyByExample.Forcing.CoherentNormality.SeparationModel
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.SouslinExtension.Borel
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.SouslinExtension.QSet
import TopologyByExample.Forcing.Universe.Partition
import all TopologyByExample.Forcing.SplittingCompacta.TreeModels
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Extensions by a Souslin tree and their profiles

`TreeExtension W N` says that `N` is the extension of `W` by a branch of a Souslin tree of `W`.
Every such extension satisfies the separation principle and the unpredictability principle, whatever
the model `W` is. The other theorems give extensions of this kind which have the profile determined
by the invariants of `W`: if `W` has two Souslin trees whose product is ccc, and if `W` is the last
model of an iteration which preserves Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration PartitionForcing SplittingCompacta UniverseProfile
  CoherentNormality

/-- The model `N` is the extension of `W` by a branch of a Souslin tree of `W`. -/
inductive TreeExtension (W : CTM.{u}) : CTM.{u} → Prop
  | mk {S : ZFSet.{u}} (hS : S ∈ W.carrier) (hT : IsBinarySouslinTreeIn W.carrier S)
      {G : Set ZFSet.{u}} (hG : IsGeneric (b3SouslinTreePoset S hS hT) G) :
      TreeExtension W (W.extend _ hG)

namespace TreeExtension

variable {W N : CTM.{u}}

/-- An extension by a Souslin tree is one of the possible last steps. -/
theorem treeStep (h : TreeExtension W N) : TreeStep W N := by
  cases h with
  | mk hS hT hG => exact .souslinTree hS hT hG

/-- **Separation.** The separation principle holds after forcing with a Souslin tree. -/
theorem separationPrincipleIn (h : TreeExtension W N) : SeparationPrincipleIn N.carrier := by
  cases h with
  | mk hS hT hG => exact separationPrincipleIn_extend hS hT hG

/-- **Unpredictability.** The unpredictability principle holds after forcing with a Souslin tree. -/
theorem unpredictabilityPrincipleIn (h : TreeExtension W N) :
    UnpredictabilityPrincipleIn N.carrier := by
  cases h with
  | mk hS hT hG => exact unpredictabilityPrincipleIn_extend hS hT hG

/-- An extension by a Souslin tree preserves `𝔠 = ℵ₂`. -/
theorem continuumEqAleph2In (h : TreeExtension W N) (hc : ContinuumEqAleph2In W.carrier) :
    ContinuumEqAleph2In N.carrier :=
  h.treeStep.lastStep.continuumEqAleph2In hc

/-- An extension by a Souslin tree preserves bounded localisation. -/
theorem boundedLocalizationIn (h : TreeExtension W N) (hW : BoundedLocalizationIn W.carrier) :
    BoundedLocalizationIn N.carrier :=
  h.treeStep.lastStep.boundedLocalizationIn hW

/-- An extension by a Souslin tree preserves the slalom property. -/
theorem slalomPropertyIn (h : TreeExtension W N) (hW : SlalomPropertyIn W.carrier) :
    SlalomPropertyIn N.carrier :=
  h.treeStep.lastStep.slalomPropertyIn hW

/-- If point-countable families of closed sets omit points in `W`, then Cantor space has no
partition into `ℵ₁` closed sets in the extension. -/
theorem not_closedPartitionIn (h : TreeExtension W N) (ha : Avoiding W.carrier) :
    ¬ ClosedPartitionIn N.carrier := by
  cases h with
  | mk hS hT hG => exact ha.not_closedPartitionIn W hS hT hG

end TreeExtension

/-- Forcing with one of two Souslin trees whose product is ccc removes the uncountable
`Q`-sets, and changes none of the other properties of the profile. -/
private theorem removesQSets_extend (W : CTM.{u}) {S T : ZFSet.{u}} (hS : S ∈ W.carrier)
    (hT : T ∈ W.carrier) (hSS : IsBinarySouslinTreeIn W.carrier S)
    (hTT : IsBinarySouslinTreeIn W.carrier T)
    (hc : HasCCC W.carrier (b3ProdPoset (b3SouslinTreePoset S hS hSS)
      (b3SouslinTreePoset T hT hTT)))
    {G : Set ZFSet.{u}} (hG : IsGeneric (b3SouslinTreePoset S hS hSS) G) :
    RemovesQSets W.carrier (W.extend _ hG).carrier where
  ch := souslinTree_chIn_iff W hS hSS hG
  power := souslinTree_powerAleph1EqContinuumIn_iff W hS hSS hG
  splitting := souslinTree_splittingNumberEqAleph1In_iff W hS hSS hG
  tower := souslinTree_towerNumberEqAleph1In W hS hSS hG
  bounding := souslinTree_boundingNumberEqAleph1In_iff W hS hSS hG
  dominating := souslinTree_dominatingNumberEqAleph1In_iff W hS hSS hG
  covering := souslinTree_meagreCoveringEqAleph1In_iff W hS hSS hG
  uniformity := souslinTree_meagreUniformityEqAleph1In_iff W hS hSS hG
  noQSet := souslinTree_not_existsQSetIn W hS hSS hG
  not_borel := fun h h' ↦ h (borelIn_of_souslinTree W hS hSS hG h')
  borel := fun hb h ↦ souslinTree_borelIn W hS hSS hG h hb
  souslin := ⟨T, subset_genericExtension _ hG.one_mem hT,
    b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree W _ hT hTT hc hG⟩
  partition := souslinTree_closedPartitionIn W hS hSS hG

namespace UniverseProfile

variable {power s b d c n B P : Bool}

/-- The profile of an extension by a Souslin tree. -/
private theorem holds_of_treeExtension {W N : CTM.{u}} (hWN : TreeExtension W N)
    (hN : RemovesQSets W.carrier N.carrier) (h : (withTree power s b d c n B P).Cell W.carrier)
    (hB : B = true → b = true) (hP : P = false → d = true ∨ Avoiding W.carrier) :
    (withTree power s b d c n B P).Holds N.carrier := by
  refine (h.removesQSets hN hB fun hv ↦ ?_).holds hN.souslin hN.noQSet
    (tower hN.noQSet) rfl rfl rfl rfl
  obtain hd | ha := hP hv
  · exact not_closedPartitionIn_of_not_dominatingNumberEqAleph1In fun h' ↦
      h.largeDominating.mp hd (hN.dominating.mp h')
  · exact hWN.not_closedPartitionIn ha

/-- A model with a pair of Souslin trees whose product is ccc has an extension by a Souslin tree
with the profile of its cell. -/
theorem exists_treeExtension_of_pair (W : CTM.{u})
    (h : (withTree power s b d c n B P).Cell W.carrier) (hT : SouslinPairIn W.carrier)
    (hB : B = true → b = true) (hP : P = false → d = true ∨ Avoiding W.carrier) :
    ∃ N, TreeExtension W N ∧ (withTree power s b d c n B P).Holds N.carrier := by
  obtain ⟨S, T, hS, hT, hSS, hTT, hc⟩ := hT
  obtain ⟨G, hG, -⟩ := exists_generic W (b3SouslinTreePoset S hS hSS) (ForcingPoset.one_mem_P _)
  exact ⟨_, .mk hS hSS hG,
    holds_of_treeExtension (.mk hS hSS hG) (removesQSets_extend W hS hT hSS hTT hc hG) h hB hP⟩

/-- If a model splits with supports over a model with two Souslin trees whose product is ccc, it has
an extension by a Souslin tree with the profile of its cell and splitting reals with
supports. -/
theorem exists_treeExtension_of_pairOver {M : Set ZFSet.{u}} [TransitiveModel M] (W : CTM.{u})
    (h : (withTree power s b d c n B P).Cell W.carrier) (hT : PairOver M W.carrier)
    (hMW : M ⊆ W.carrier) (h1 : aleph1In W.carrier = aleph1In M)
    (hs : SplittingOver M W.carrier) (hB : B = true → b = true)
    (hP : P = false → d = true ∨ Avoiding W.carrier) :
    ∃ N, TreeExtension W N ∧ (withTree power s b d c n B P).Holds N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨S, hSM, T, hSc, hS, hT, hSS, hTT, hc⟩ := hT
  obtain ⟨G, hG, -⟩ := exists_generic W (b3SouslinTreePoset S hS hSS) (ForcingPoset.one_mem_P _)
  exact ⟨_, .mk hS hSS hG,
    holds_of_treeExtension (.mk hS hSS hG) (removesQSets_extend W hS hT hSS hTT hc hG) h hB hP,
    hs.souslinTree W hMW h1 hSM hSc hS hSS hG⟩

end UniverseProfile

/-- Let `W` be the last model of an iteration over a ground model which preserves Souslin trees and
satisfies `𝔠 = ℵ₂`. Then an extension of `W` by a Souslin tree has the profile given by the
invariants of `W`. -/
theorem exists_treeExtension_of_iteration {power s b d c n B P : Bool} {M : CTM.{u}}
    (hM : IsGround M.carrier power) {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S)
    (hSt : power = false → ∀ γ P L, S.stageB γ P L = laverNiceB M.carrier P L)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hT : ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
      IsBinarySouslinTreeIn (M.extend _ hG).carrier T)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier)
    (hv : InvariantValues (M.extend _ hG).carrier s b d c n B P)
    (hB : B = true → b = true) (hP : P = false → d = true ∨ Avoiding (M.extend _ hG).carrier) :
    ∃ N, TreeExtension (M.extend _ hG) N ∧ (withTree power s b d c n B P).Holds N.carrier := by
  obtain ⟨W, hW, hWT, hN⟩ := diamondIn_exists_souslinPair_code hM.diamond
  refine exists_treeExtension_of_pair _ (hv.cell_withTree power hc ?_)
    (hN _ (subset_genericExtension _ hG.one_mem)
      (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG) (hT W hW hWT)) hB hP
  cases power
  · obtain ⟨h1, -, -⟩ := csIter_cardinal_upper_bounds _ (hAll.aleph2CC hM.ch) (hSt rfl)
      (hAll.isProper_stage (ZFSet.mem_insert _ _)) (hM.gch rfl) hG
    have hp : PowerAleph1EqContinuumIn (M.extend _ hG).carrier :=
      hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
        h1 hc.1
    exact iff_of_false Bool.false_ne_true (not_not_intro hp)
  · exact iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hM.ch hG (hM.large rfl))

end TopologyByExample.Forcing
