/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Silver.ThreeIterands
public import TopologyByExample.Forcing.JointProfiles.Power
public import TopologyByExample.Forcing.OstaszewskiFull.Linked
public import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
public import TopologyByExample.Forcing.SplittingTrees.ModelFusion
public import TopologyByExample.Forcing.TrivialGluing.RandomSpec
import TopologyByExample.Forcing.AutomorphismModels.Silver.Collapse
import TopologyByExample.Forcing.BranchingTower.RandomReal
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.SplittingTrees.Branch
import TopologyByExample.Forcing.SplittingTrees.Preserving
import TopologyByExample.Forcing.TrivialInPowerRows.Ground

/-!
# Trivial automorphisms with two iterands besides Silver forcing

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, iterate with countable supports Silver
forcing and an iterand `A`, each at a reaching set of limit stages, and an iterand `B` at the other
even stages. At the odd stages use either `A` or the poset which destroys the Souslin trees. Let `A`
catch partial functions, as Cohen forcing, random forcing and the forcing with splitting trees do.
If both iterands keep escaping pairs, then each automorphism of the subsets of `ω` modulo finite
sets is induced by a relation with finite rows in the last model. If they also preserve Souslin
trees, then there are such models with and without Souslin trees. The other values are those which
the iteration gives, and the collapse of the power set of `ω₁` gives models of `2^ℵ₁ = 𝔠`.

* `sigmaLinkedIn_of_isSigmaCentredIn`: `σ`-centred posets are `σ`-linked.
* `IsCatcher`: the conditions on `A`, with the three examples `isCatcher_cohen`,
  `isCatcher_random` and `isCatcher_split`.
* `GivesValues`: the values of the cardinal invariants in the last model.
* `exists_noTree_of_iterand`, `exists_tree_of_iterand`: the models.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel ProperIteration ProperPreservation PartitionPromise PartitionForcing.Different
open TrivialGluing Silver RowHitting SplittingTrees BranchingTower

/-- A `σ`-centred poset is `σ`-linked. -/
theorem sigmaLinkedIn_of_isSigmaCentredIn {V : Set ZFSet.{u}} [TransitiveModel V]
    {Q : ForcingPoset V} (h : IsSigmaCentredIn V Q) : SigmaLinkedIn V Q := by
  obtain ⟨F, hF, ⟨f, hf, hff, hfi⟩, hFc, hFQ⟩ := h
  have hP := Q.P_mem
  let L := ZFSet.pairSep (fun p n ↦ ∃ C ∈ F, p ∈ C ∧ ZFSet.pair C n ∈ f) Q.P ZFSet.omega
  have hm {p n : ZFSet.{u}} : ZFSet.pair p n ∈ L ↔
      p ∈ Q.P ∧ n ∈ ZFSet.omega ∧ ∃ C ∈ F, p ∈ C ∧ ZFSet.pair C n ∈ f :=
    pair_mem_pairSep
  refine ⟨L, pairSep_mem (by zfdef) hP omega_mem, fun p hp ↦ ?_, fun n _ p hp q hq hpn hqn ↦ ?_⟩
  · obtain ⟨C, hC, hpC⟩ := hFQ p hp
    obtain ⟨n, hn, -⟩ := hff.2 C hC
    exact ⟨n, (ZFSet.pair_mem_prod.mp (hff.1 hn)).2,
      hm.mpr ⟨hp, (ZFSet.pair_mem_prod.mp (hff.1 hn)).2, C, hC, hpC, hn⟩⟩
  · obtain ⟨-, hn, C, hC, hpC, hCn⟩ := hm.mp hpn
    obtain ⟨-, -, D, hD, hqD, hDn⟩ := hm.mp hqn
    obtain rfl := hfi C hC D hD n hn hCn hDn
    have hpV := trans hP hp
    have hqV := trans hP hq
    have h0 := empty_mem V
    obtain ⟨r, hr, h⟩ := (hFc C hC).2 (insert p (insert q ∅))
      (insert_mem hpV (insert_mem hqV h0)) (fun x hx ↦ by
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
        · exact hpC
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
        · exact hqD
        · exact (ZFSet.notMem_empty _ hx).elim)
      (isFiniteIn_insert hpV (insert_mem hqV h0) (isFiniteIn_insert hqV h0 isFiniteIn_empty))
    exact ⟨r, hr, h p (ZFSet.mem_insert _ _),
      h q (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))⟩

/-- An iterand of length `ω₂` over each model. -/
abbrev Iterands := ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier)

/-- Cohen forcing. -/
noncomputable abbrev cohens : Iterands.{u} :=
  fun M ↦ cohenSpec M aleph2In_mem isOrdinal_aleph2In

/-- The posets which destroy the Souslin trees. -/
noncomputable abbrev treePosets : Iterands.{u} :=
  fun M ↦ TreePoset.iterSpec M aleph2In_mem isOrdinal_aleph2In

/-- The conditions on the iterand which alternates with Silver forcing at the limit stages. -/
structure IsCatcher (A : Iterands.{u}) : Prop where
  /-- It satisfies the isomorphism condition. -/
  isPicIn : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q
  /-- It keeps escaping pairs. -/
  keepsEscape : ∀ M, Supplies (A M) fun N Q ↦ KeepsEscape N.carrier Q
  /-- It catches partial functions. -/
  catching : ∀ M, Supplies (A M) Catching
  /-- It adds reals. -/
  addsReal : ∀ M, Supplies (A M) AddsReal
  /-- It preserves Souslin trees. -/
  preservesSouslin : ∀ M, Supplies (A M) PreservesSouslin

theorem isCatcher_cohen : IsCatcher cohens.{u} where
  isPicIn M := supplies_cohen_isPicIn M _ _
  keepsEscape M := (supplies_cohen_rowPreserving M _ _).mono fun _ _ h ↦ h.keepsEscape
  catching M := supplies_cohen_catching M _ _
  addsReal M := supplies_cohen_addsReal M _ _
  preservesSouslin M := supplies_cohen_preservesSouslin M _ _

theorem isCatcher_random : IsCatcher randomSpec.{u} where
  isPicIn := supplies_random_isPicIn
  keepsEscape := supplies_random_keepsEscape
  catching M := (supplies_random_separable M).mono fun _ _ h ↦ h.catching
  addsReal M := (supplies_random_makesMeagre M).mono fun _ _ ↦ addsReal_of_makesMeagre
  preservesSouslin := supplies_random_preservesSouslin

theorem isCatcher_split : IsCatcher splitSpec.{u} where
  isPicIn _ := supplies_split_isPicIn
  keepsEscape _ := supplies_split_rowPreserving.mono fun _ _ h ↦ h.keepsEscape
  catching _ := supplies_split_catching
  addsReal _ := supplies_split_addsReal
  preservesSouslin _ := supplies_split_preservesSouslin

/-- Conclusions available at the end of every run of the Silver iteration. -/
@[expose] def Gives (A B C : Iterands.{u}) (R : CTM.{u} → Prop) : Prop :=
  ∀ (M : CTM.{u}) (T : ZFSet.{u}) (hT : T ∈ M.carrier), CHIn M.carrier → (letI := M.model
      Reaching M.carrier T) → AllPic (silverMix (A M) (B M) (C M) hT) →
    ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M (silverMix (A M) (B M) (C M) hT)
      (ZFSet.mem_insert _ _)) G), R (M.extend _ hG)

/-- The values of the seven varying invariants in the last model. -/
abbrev GivesValues (A B C : Iterands.{u}) (s b d c n Bo P : Bool) : Prop :=
  Gives A B C fun W ↦ InvariantValues W.carrier s b d c n Bo P

/-- Record extra conclusions for each choice of the final power coordinate. -/
abbrev GivesValuesWith (A B C : Iterands.{u}) (s b d c n Bo P : Bool)
    (X : Bool → CTM.{u} → Prop) : Prop :=
  Gives A B C fun W ↦ InvariantValues W.carrier s b d c n Bo P ∧ AfterPower W X

variable {A B : Iterands.{u}} {s b d c n Bo P : Bool} {X : Bool → CTM.{u} → Prop}

private theorem finish {W : CTM.{u}} {v : UniverseProfile} (h : v.Holds W.carrier)
    (hp : v.largePower = true) (hc : ContinuumEqAleph2In W.carrier)
    (ha : AutomorphismsInducedIn W.carrier) (hx : AfterPower W X) (power : Bool) :
    ∃ N : CTM.{u}, ({v with largePower := power} : UniverseProfile).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧ X power N :=
  h.choosePowerWith (X := fun p N ↦ AutomorphismsInducedIn N.carrier ∧ X p N) hp hc power
    fun step c ↦ ⟨automorphismsInducedIn_afterPower ha step c, hx step c⟩

/-- Carry additional conclusions through the no-tree construction. -/
theorem exists_noTree_of_iterand_with (hA : IsCatcher A)
    (hv : GivesValuesWith A B treePosets s b d c n Bo P X)
    (hB : ∀ M, Supplies (B M) fun N Q ↦ IsPicIn N.carrier Q)
    (hBk : ∀ M, Supplies (B M) fun N Q ↦ KeepsEscape N.carrier Q)
    (hBa : ∀ M, Supplies (B M) AddsReal) (power : Bool) :
    ∃ N : CTM.{u}, (UniverseProfile.withoutTree power s b d c n Bo P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧ X power N := by
  obtain ⟨M, hM, T, hT, h1, h2⟩ := exists_isGround_split.{u}
  have hCH := hM.ch
  let D := limitMix (mix (A M) (silverSpec M) hT) (B M)
  have hR := supplies_treePoset_isPicIn (M := M) aleph2In_mem isOrdinal_aleph2In
  have hRr := supplies_treePoset_rowPreserving (M := M) aleph2In_mem isOrdinal_aleph2In
  have hD : Supplies D fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_limitMix (supplies_mix hT (hA.isPicIn M) supplies_silver_isPicIn) (hB M)
  have hDa : Supplies D AddsReal :=
    supplies_limitMix (supplies_mix hT (hA.addsReal M)
      (supplies_silver_addsSplitting.mono fun _ _ h ↦ h.addsReal)) (hBa M)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree D) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hc, hp, hS, hQ⟩ := souslinFree_spec hCH (hM.large rfl) hD hDa hG
  obtain ⟨hv₁, hx⟩ := hv M T hT hCH h1 (allPic_alternate hD hR) G hG
  exact finish (UniverseProfile.holds_withoutTree
    (hv₁.cell_withoutTree true hc (iff_of_true rfl hp)) hS hQ) rfl hc
    (automorphismsInducedIn_silverMix hCH hT h1 h2 (hA.isPicIn M) (hA.keepsEscape M)
      (hA.catching M) (hB M) (hBk M) hR (hRr.mono fun _ _ h ↦ h.keepsEscape) hG) hx power

/-- **Trivial automorphisms without Souslin trees.** Let the iterands of `B` satisfy the isomorphism
condition, keep escaping pairs and add reals. Then there is a model of `𝔠 = ℵ₂` with the values that
the iteration gives, with either value of `2^ℵ₁ > 𝔠`, without Souslin trees and without uncountable
`Q`-sets, in which each automorphism of the subsets of `ω` modulo finite sets is induced by a
relation with finite rows. -/
theorem exists_noTree_of_iterand (hA : IsCatcher A) (hv : GivesValues A B treePosets s b d c n Bo P)
    (hB : ∀ M, Supplies (B M) fun N Q ↦ IsPicIn N.carrier Q)
    (hBk : ∀ M, Supplies (B M) fun N Q ↦ KeepsEscape N.carrier Q)
    (hBa : ∀ M, Supplies (B M) AddsReal) (power : Bool) :
    ∃ N : CTM.{u}, (UniverseProfile.withoutTree power s b d c n Bo P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  obtain ⟨N, h, hc, ha, -⟩ := exists_noTree_of_iterand_with (X := fun _ _ ↦ True) hA
    (fun M T hT hCH ht hAll G hG ↦ ⟨hv M T hT hCH ht hAll G hG, fun _ _ ↦ trivial⟩)
    hB hBk hBa power
  exact ⟨N, h, hc, ha⟩

/-- Carry additional conclusions through the construction preserving a Souslin tree. -/
theorem exists_tree_of_iterand_with (hA : IsCatcher A)
    (hv : GivesValuesWith A B A s b d c n Bo P X)
    (hB : ∀ M, Supplies (B M) fun N Q ↦ IsPicIn N.carrier Q)
    (hBk : ∀ M, Supplies (B M) fun N Q ↦ KeepsEscape N.carrier Q)
    (hBs : ∀ M, Supplies (B M) PreservesSouslin) (power : Bool) :
    ∃ N : CTM.{u}, (UniverseProfile.withTree power s b d c n Bo P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧ X power N := by
  obtain ⟨M, hM, T, hT, h1, h2⟩ := exists_isGround_split.{u}
  have hCH := hM.ch
  have hAs := hA.preservesSouslin M
  have hAll : AllPic (silverMix (A M) (B M) (A M) hT) := allPic_alternate
    (supplies_limitMix (supplies_mix hT (hA.isPicIn M) supplies_silver_isPicIn) (hB M))
    (hA.isPicIn M)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (silverMix (A M) (B M) (A M) hT)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hCH hG (cofinally_silverMix_left hT h1 (hA.addsReal M))
  have hp := hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)
  obtain ⟨W, hWM, hW⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hS := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    silverMix_stage hT hAs supplies_silver_preservesSouslin (hBs M) hAs hγ hK H hH W
      (subset_genericExtension _ hK.one_mem hWM)) hWM hW _ (ZFSet.mem_insert _ _) G hG
  obtain ⟨hv₁, hx⟩ := hv M T hT hCH h1 hAll G hG
  exact finish (UniverseProfile.holds_of_power
    (hv₁.cell_withTree true hc (iff_of_true rfl hp))
    ⟨W, subset_genericExtension _ hG.one_mem hWM, hS⟩) rfl hc
    (automorphismsInducedIn_silverMix hCH hT h1 h2 (hA.isPicIn M) (hA.keepsEscape M)
      (hA.catching M) (hB M) (hBk M) (hA.isPicIn M) (hA.keepsEscape M) hG) hx power

/-- **Trivial automorphisms with a Souslin tree.** Let the iterands of `B` satisfy the isomorphism
condition, keep escaping pairs and preserve Souslin trees. Then there is a model of `𝔠 = ℵ₂` with
the values that the iteration gives, with either value of `2^ℵ₁ > 𝔠`, with a Souslin tree and
without uncountable `Q`-sets, in which each automorphism of the subsets of `ω` modulo finite sets is
induced by a relation with finite rows. -/
theorem exists_tree_of_iterand (hA : IsCatcher A) (hv : GivesValues A B A s b d c n Bo P)
    (hB : ∀ M, Supplies (B M) fun N Q ↦ IsPicIn N.carrier Q)
    (hBk : ∀ M, Supplies (B M) fun N Q ↦ KeepsEscape N.carrier Q)
    (hBs : ∀ M, Supplies (B M) PreservesSouslin) (power : Bool) :
    ∃ N : CTM.{u}, (UniverseProfile.withTree power s b d c n Bo P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  obtain ⟨N, h, hc, ha, -⟩ := exists_tree_of_iterand_with (X := fun _ _ ↦ True) hA
    (fun M T hT hCH ht hAll G hG ↦ ⟨hv M T hT hCH ht hAll G hG, fun _ _ ↦ trivial⟩)
    hB hBk hBs power
  exact ⟨N, h, hc, ha⟩

end TopologyByExample.Forcing.TrivialInPowerRows
