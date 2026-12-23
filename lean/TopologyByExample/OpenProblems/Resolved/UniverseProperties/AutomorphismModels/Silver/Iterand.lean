/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.OstaszewskiFull.Linked
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsPrinciple
public import TopologyByExample.Forcing.TrivialGluing.Linked
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.ThreeIterands
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.Collapse
import TopologyByExample.Forcing.TrivialInPowerRows.Ground

/-!
# Trivial automorphisms with one more iterand

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, iterate Silver forcing and Cohen forcing
with countable supports, each at a reaching set of limit stages, and use a further iterand `B` at
the other even stages. At the odd stages use either Cohen forcing or the poset which destroys the
Souslin trees. If `B` keeps escaping pairs, then each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows in the last model. If `B` also preserves
Souslin trees, then there are such models with and without Souslin trees. The other values are those
which `B` gives, and the collapse of the power set of `ω₁` gives models of `2^ℵ₁ = 𝔠`.

* `sigmaLinkedIn_of_isSigmaCentredIn`: `σ`-centred posets are `σ`-linked.
* `exists_noTree_of_iterand`, `exists_tree_of_iterand`: the models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel ProperIteration ProperPreservation PartitionPromise PartitionForcing.Different
open TrivialGluing Silver RowHitting

/-- A `σ`-centred poset is `σ`-linked. -/
theorem sigmaLinkedIn_of_isSigmaCentredIn {V : Set ZFSet.{u}} [TransitiveModel V]
    {Q : ForcingPoset V} (h : IsSigmaCentredIn V Q) : SigmaLinkedIn V Q := by
  obtain ⟨F, hF, ⟨f, hf, hff, hfi⟩, hFc, hFQ⟩ := h
  have hP := Q.P_mem
  let L := ZFSet.pairSep (fun p n ↦ ∃ C ∈ F, p ∈ C ∧ ZFSet.pair C n ∈ f) Q.P ZFSet.omega
  have hm {p n : ZFSet.{u}} : ZFSet.pair p n ∈ L ↔
      p ∈ Q.P ∧ n ∈ ZFSet.omega ∧ ∃ C ∈ F, p ∈ C ∧ ZFSet.pair C n ∈ f :=
    Filling.pair_mem_pairSep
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

/-- What an iterand `B` gives in the last model of the iteration of Silver forcing, Cohen forcing
and `B`, if the iterand `C` at the odd stages preserves rows. -/
@[expose] def GivesValues (B : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (s b d c n Bo P : Bool) : Prop :=
  ∀ (M : CTM.{u}) (T : ZFSet.{u}) (hT : T ∈ M.carrier) (C : CSIterSpec M (aleph2In M.carrier)),
    CHIn M.carrier → (letI := M.model
      Reaching M.carrier T) →
    AllPic (silverMix (cohenSpec M aleph2In_mem isOrdinal_aleph2In) (B M) C hT) →
    Supplies C (fun N Q ↦ RowPreserving N.carrier Q) →
    ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M (silverMix
        (cohenSpec M aleph2In_mem isOrdinal_aleph2In) (B M) C hT) (ZFSet.mem_insert _ _)) G),
      InvariantValues (M.extend _ hG).carrier s b d c n Bo P

variable {B : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier)} {s b d c n Bo P : Bool}

/-- **Trivial automorphisms without Souslin trees.** Let the iterands of `B` satisfy the isomorphism
condition, keep escaping pairs and add reals. Then there is a model of `𝔠 = ℵ₂` with the values that
`B` gives, with either value of `2^ℵ₁ > 𝔠`, without Souslin trees and without uncountable `Q`-sets,
in which each automorphism of the subsets of `ω` modulo finite sets is induced by a relation with
finite rows. -/
theorem exists_noTree_of_iterand (hv : GivesValues B s b d c n Bo P)
    (hB : ∀ M, Supplies (B M) fun N Q ↦ IsPicIn N.carrier Q)
    (hBk : ∀ M, Supplies (B M) fun N Q ↦ KeepsEscape N.carrier Q)
    (hBa : ∀ M, Supplies (B M) AddsReal) (power : Bool) :
    ∃ N : CTM.{u}, (UniverseProfile.withoutTree power s b d c n Bo P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  suffices h : ∃ N : CTM.{u}, (UniverseProfile.withoutTree true s b d c n Bo P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier by
    cases power
    · obtain ⟨W, h, hc, ha⟩ := h
      exact exists_collapse_automorphismsInduced W rfl h hc ha
    · exact h
  obtain ⟨M, hM, T, hT, h1, h2⟩ := exists_isGround_split.{u}
  have hCH := hM.ch
  let A := cohenSpec M aleph2In_mem isOrdinal_aleph2In
  let D := limitMix (mix A (silverSpec M) hT) (B M)
  have hA := supplies_cohen_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hAr := supplies_cohen_rowPreserving M aleph2In_mem isOrdinal_aleph2In
  have hR := supplies_treePoset_isPicIn (M := M) aleph2In_mem isOrdinal_aleph2In
  have hRr := supplies_treePoset_rowPreserving (M := M) aleph2In_mem isOrdinal_aleph2In
  have hD : Supplies D fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_limitMix (supplies_mix hT hA supplies_silver_isPicIn) (hB M)
  have hDa : Supplies D AddsReal :=
    supplies_limitMix (supplies_mix hT (supplies_cohen_addsReal M _ _)
      (supplies_silver_addsSplitting.mono fun _ _ h ↦ h.addsReal)) (hBa M)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree D) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hc, hp, hS, hQ⟩ := souslinFree_spec hCH (hM.large rfl) hD hDa hG
  exact ⟨M.extend _ hG, UniverseProfile.holds_withoutTree
    ((hv M T hT _ hCH h1 (allPic_alternate hD hR) hRr G hG).cell_withoutTree true hc
      (iff_of_true rfl hp)) hS hQ, hc,
    automorphismsInducedIn_silverMix hCH hT h1 h2 hA (hAr.mono fun _ _ h ↦ h.keepsEscape)
      (supplies_cohen_separable M _ _) (hB M) (hBk M) hR
      (hRr.mono fun _ _ h ↦ h.keepsEscape) hG⟩

/-- **Trivial automorphisms with a Souslin tree.** Let the iterands of `B` satisfy the isomorphism
condition, keep escaping pairs and preserve Souslin trees. Then there is a model of `𝔠 = ℵ₂` with
the values that `B` gives, with either value of `2^ℵ₁ > 𝔠`, with a Souslin tree and without
uncountable `Q`-sets, in which each automorphism of the subsets of `ω` modulo finite sets is induced
by a relation with finite rows. -/
theorem exists_tree_of_iterand (hv : GivesValues B s b d c n Bo P)
    (hB : ∀ M, Supplies (B M) fun N Q ↦ IsPicIn N.carrier Q)
    (hBk : ∀ M, Supplies (B M) fun N Q ↦ KeepsEscape N.carrier Q)
    (hBs : ∀ M, Supplies (B M) PreservesSouslin) (power : Bool) :
    ∃ N : CTM.{u}, (UniverseProfile.withTree power s b d c n Bo P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  suffices h : ∃ N : CTM.{u}, (UniverseProfile.withTree true s b d c n Bo P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier by
    cases power
    · obtain ⟨W, h, hc, ha⟩ := h
      exact exists_collapse_automorphismsInduced W rfl h hc ha
    · exact h
  obtain ⟨M, hM, T, hT, h1, h2⟩ := exists_isGround_split.{u}
  have hCH := hM.ch
  let A := cohenSpec M aleph2In_mem isOrdinal_aleph2In
  let D := limitMix (mix A (silverSpec M) hT) (B M)
  have hA := supplies_cohen_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hAr := supplies_cohen_rowPreserving M aleph2In_mem isOrdinal_aleph2In
  have hAs := supplies_cohen_preservesSouslin M aleph2In_mem isOrdinal_aleph2In
  have hD : Supplies D fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_limitMix (supplies_mix hT hA supplies_silver_isPicIn) (hB M)
  have hDs : Supplies D PreservesSouslin :=
    supplies_limitMix (supplies_mix hT hAs supplies_silver_preservesSouslin) (hBs M)
  have hAll : AllPic (alternate D A) := allPic_alternate hD hA
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (alternate D A) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hCH hG
    (cofinally_silverMix_left hT h1 (supplies_cohen_addsReal M _ _))
  have hp := hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)
  obtain ⟨W, hWM, hW⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hS := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    alternate_stage hDs hAs hγ hK H hH W (subset_genericExtension _ hK.one_mem hWM))
      hWM hW _ (ZFSet.mem_insert _ _) G hG
  exact ⟨M.extend _ hG, UniverseProfile.holds_of_power
    ((hv M T hT _ hCH h1 hAll hAr G hG).cell_withTree true hc (iff_of_true rfl hp))
    ⟨W, subset_genericExtension _ hG.one_mem hWM, hS⟩, hc,
    automorphismsInducedIn_silverMix hCH hT h1 h2 hA (hAr.mono fun _ _ h ↦ h.keepsEscape)
      (supplies_cohen_separable M _ _) (hB M) (hBk M) hA
      (hAr.mono fun _ _ h ↦ h.keepsEscape) hG⟩

end TopologyByExample.Forcing.TrivialInPowerRows
