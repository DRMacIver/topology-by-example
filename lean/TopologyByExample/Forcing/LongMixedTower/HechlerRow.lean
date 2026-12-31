/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.ShortHechler
public import TopologyByExample.Forcing.LongMixedTower.WideStages
import TopologyByExample.Forcing.HechlerIteration.Preserve
import TopologyByExample.Forcing.LongMixedTower.CohenSplitting
import TopologyByExample.Forcing.Universe.Partition

/-!
# Large tower families with `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`

Add `ω₁` Cohen reals to a model of `𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂` and then iterate Hechler forcing with finite
supports in `ω₂` steps. The Cohen reals form an eventually splitting sequence, which the iteration
keeps. The bounding number and the covering number of the meagre ideal are `ℵ₂`. The tower families
of the first model remain.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

/-- **The iteration of Hechler forcing keeps the splitting number small.** An eventually splitting
sequence of the first model remains eventually splitting. -/
theorem FSFrame.IsHechlerBook.eventuallySplits {M : CTM.{u}} {I : FSFrame M.carrier}
    {book : ZFSet.{u}} {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}
    (h : I.IsHechlerBook hb hbf) {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (h0 : EventuallySplits M.carrier A (aleph1In M.carrier))
    {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf α hα) G) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  refine I.eventuallySplits (fun _ hγ ↦ h.ccc hγ) hA h0 (fun β hβ _ K hK C hC hN ↦ ?_) hα hG
  obtain ⟨e, he, hc⟩ := (h β hβ).2.2 _ hK
  exact hc.robust (subset_genericExtension _ hK.one_mem I.W_mem) he nameValue_subset hC hN

namespace LongMixedTower

open UniverseProfile TowerFamily CompactnessFails

/-- Adding `ℵ₁` Cohen reals gives an eventually splitting sequence and preserves both the
cardinal arithmetic and all binary Souslin trees. -/
theorem exists_splitting_extension (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧
      ContinuumEqAleph2In (M.extend P hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend P hG).carrier ∧
      (∃ A ∈ (M.extend P hG).carrier,
        EventuallySplits (M.extend P hG).carrier A (aleph1In (M.extend P hG).carrier)) ∧
      ∀ S ∈ M.carrier, IsBinarySouslinTreeIn M.carrier S →
        IsBinarySouslinTreeIn (M.extend P hG).carrier S := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let P := cohenPoset M.carrier (aleph1In M.carrier) h1
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC h1
  have hs : HasInjectionIn M.carrier P.P (aleph2In M.carrier) :=
    hasInjectionIn_trans P.P_mem h1 aleph2In_mem (hasInjectionIn_cohenPoset_card h1
      isCardinalIn_aleph1In omega_subset_aleph1In) (hasInjectionIn_of_subset h1
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))
  obtain ⟨hcG, hpG⟩ := continuum_of_ccc M P hccc hs hc hp hG
  obtain ⟨A, hA, hAs⟩ := SplittingCompacta.cohenPoset_exists_eventuallySplits M hG
  have e1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  exact ⟨P, G, hG, hccc, hcG, hpG, ⟨A, hA, e1.symm ▸ hAs⟩,
    fun _ ↦ cohenPoset_preserves_binarySouslinTree M h1 hG⟩

/-- A model of `𝔠 = 2^ℵ₁ = ℵ₂` with an eventually splitting sequence, which is a ccc extension of a
model of `𝔱 = 𝔠 = ℵ₂`, with a Souslin tree which has the pair property in all extensions with the
same `ℵ₁` in which it is a Souslin tree. -/
theorem exists_splitting_ground : ∃ M₀ M : CTM.{u}, KeepsCardinals M₀ M ∧
    TowerNumberEqContinuumIn M₀.carrier ∧ ¬ CHIn M₀.carrier ∧
    ContinuumEqAleph2In M.carrier ∧ PowerAleph1EqContinuumIn M.carrier ∧
    (∃ A ∈ M.carrier, EventuallySplits M.carrier A (aleph1In M.carrier)) ∧
    ∃ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W ∧
      ∀ (K : Set ZFSet.{u}) [TransitiveModel K], M.carrier ⊆ K →
        aleph1In K = aleph1In M.carrier → IsBinarySouslinTreeIn K W → SouslinPairIn K := by
  obtain ⟨M, ⟨W, hW, hWT, hN⟩, hc, hp, hMA, hCH, -, -⟩ := exists_ctm_sigmaCentred_souslinPair.{u}
  obtain ⟨P, G, hG, hccc, hcG, hpG, hAs, hTree⟩ := exists_splitting_extension M hc hp
  have e1 := ccc_aleph1In_eq M P hccc hG
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  exact ⟨M, M.extend P hG, keepsCardinals_of_ccc M _ hccc hG,
    towerNumberEqContinuumIn_of_martin hMA, hCH, hcG, hpG, hAs,
    W, hsub hW, hTree W hW hWT,
    fun K _ hK h1 hT ↦ hN K (hsub.trans hK) (h1.trans e1) hT⟩

/-- **The long iteration of Hechler forcing.** Over a model of `𝔠 = 2^ℵ₁ = ℵ₂` with an eventually
splitting sequence there is a ccc extension with `𝔠 = 2^ℵ₁ = ℵ₂` and `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`. Souslin
trees of the first model remain Souslin trees. -/
theorem exists_long_hechler (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hs : EventuallySplits M.carrier A (aleph1In M.carrier)) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧
      (∀ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W →
        IsBinarySouslinTreeIn (M.extend P hG).carrier W) ∧
      ContinuumEqAleph2In (M.extend P hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend P hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend P hG).carrier := by
  let I := FSFrame.wide M.carrier
  have hLi := ZFSet.mem_insert I.L I.L
  have hpow := hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
    aleph2In_mem hp hc.2
  obtain ⟨book, hb, hbf, h⟩ := I.exists_hechler_book (omega_subset_alephNatIn 2)
    (hasInjectionIn_card_prod_self aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
    fun book hb hbf α hα hP K hK ↦ by
      have h := (ccc_aleph2_poset_pow1To2_of_pow1To2 M _ hP
        (FSFrame.hasInjectionIn_conds_wide (ZFSet.mem_insert_of_mem _ hα)) hpow hK).1
      rwa [ccc_aleph2In_eq M _ hP hK] at h
  have hccc := h.ccc hLi
  obtain ⟨G, hG, -⟩ := exists_generic M (I.poset book hb hbf I.L hLi) (ForcingPoset.one_mem_P _)
  obtain ⟨hcG, hpG⟩ := continuum_of_ccc M _ hccc (FSFrame.hasInjectionIn_conds_wide hLi) hc hp hG
  obtain ⟨hB, hC⟩ := FSFrame.not_bounding_and_not_meagreCovering rfl hccc (fun α hα ↦ by
    have hα' := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2 α hα
    exact ⟨_, hα', ZFSet.mem_insert _ _, (h _ hα').1, (h _ hα').2.2⟩) hG
  have hS := h.eventuallySplits hA hs hLi hG
  rw [← ccc_aleph1In_eq M _ hccc hG] at hS
  exact ⟨_, G, hG, hccc, fun W hW hWT ↦
    prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hW hWT
      (h.prod_ccc (souslinTreePoset_hasCCC W hW hWT) hLi) hG, hcG, hpG,
    hS.splittingNumberEqAleph1In (subset_genericExtension _ hG.one_mem hA), hB, hC⟩

/-- `𝔰 = ℵ₁ < 𝔟, cov(ℳ), non(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, a Souslin tree, no uncountable `Q`-set and
a large tower family. -/
theorem realised_hechler_towerFamily :
    ∃ N : CTM.{u}, (withTree false true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨M₀, M, hM, ht, hCH, hc, hp, ⟨A, hA, hs⟩, W, hW, hWT, hN⟩ := exists_splitting_ground.{u}
  obtain ⟨P, G, hG, hP, hT, hc', hp', hs', hb, hC⟩ := exists_long_hechler M hc hp hA hs
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have h0 := continuumEqAleph2In_implies_not_chIn hc'
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hC
  have hP' := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  obtain ⟨N, hMN, h⟩ := exists_treeStep_of_pair (M.extend P hG)
    (s := true) (b := true) (d := true) (c := true) (n := true) (B := false) (P := false)
    (by constructor <;> simp [withTree, *])
    (hN _ hsub (ccc_aleph1In_eq M P hP hG) (hT W hW hWT)) (by simp) (by simp)
  have hcN := hMN.lastStep.continuumEqAleph2In hc'
  exact ⟨N, h, hcN, ((hM.trans (keepsCardinals_of_ccc M P hP hG)).trans
    hMN.keepsCardinals).largeTowerFamilyIn ht hCH hcN.2⟩

end LongMixedTower

end TopologyByExample.Forcing
