/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SmallSplitting.MartinCardinals
public import TopologyByExample.Forcing.ProperTreeAxiom.Souslin
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.CoherentTree.ProductChain
import TopologyByExample.Forcing.ConvergenceModels.LastStep
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.IndependentSplitting.Centring
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.SmallSplitting.MartinCardinals

/-!
# Pseudo-intersections of `ℵ₁` sets

Let `T` be a ccc poset. Martin's axiom at `ℵ₁` for the posets whose product with `T` is ccc implies
that `ℵ₁` sets of natural numbers have an infinite pseudo-intersection if all intersections of
finitely many of them are infinite. The proper forcing axiom for posets which keep a Souslin tree
implies this form of Martin's axiom for the tree.

* `MartinAxiomFor.exists_pseudointersection`.
* `ProperTreeAxiomIn.martinAxiomFor`.

The proof of the first statement is adapted from
`TopologyByExample.Forcing.Examples.MartinAxiomConsequences`, which was written by Gemini (Google's
AI model) working under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree

section Martin

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Martin's axiom at `ℵ₁` for the posets whose product with a ccc poset is ccc gives an infinite
pseudo-intersection for `ℵ₁` sets of natural numbers with infinite finite intersections. -/
theorem CoherentTree.MartinAxiomFor.exists_pseudointersection {T' : ForcingPoset M}
    (hT' : HasCCC M T') (hMA : MartinAxiomFor M T') {T : ZFSet.{u}} (hTM : T ∈ M)
    (hT : ZFSet.IsFunc (aleph1In M) (powersetIn M ZFSet.omega) T)
    (hfin : ∀ F : Set ZFSet.{u}, F.Finite → (∀ α ∈ F, α ∈ aleph1In M) → ∀ k ∈ ZFSet.omega,
      ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∀ α ∈ F, n ∈ apply T α) :
    ∃ S ∈ M, IsInfiniteSubOmega S ∧ ∀ α ∈ aleph1In M, AlmostSubset S (apply T α) := by
  let poset := mathiasTowerPoset M hTM hT
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hFMω := finSubsetsIn_mem (M := M) hW
  have hFM1 := finSubsetsIn_mem (M := M) hω1M
  have hSC : IsSigmaCentredIn M poset := (mathiasTowerPoset_isCentring hTM hT).isSigmaCentredIn
    rfl rfl
  have hPInj : HasInjectionIn M poset.P (aleph1In M) :=
    hasInjectionIn_trans poset.P_mem (prod_mem hω1M hω1M) hω1M
      (hasInjectionIn_prod_map hFMω hFM1 hω1M hω1M
        (hasInjectionIn_trans hFMω hW hω1M isCountableIn_finSubsetsIn_omega
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
        (hasInjectionIn_finSubsetsIn hω1M hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
          (hasInjectionIn_refl hω1M)))
      (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  obtain ⟨𝒟₁, h𝒟₁M, 𝒟₂, h𝒟₂M, hInj1, hInj2, hDα, hEk, hSpec1, hSpec2⟩ :=
    mathiasTower_dense_parts hTM hT
  have hdense : ∀ D ∈ 𝒟₁ ∪ 𝒟₂, poset.IsDense D := fun D hD p hp ↦ by
    obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    rcases ZFSet.mem_union.mp hD with hD | hD
    · obtain ⟨α, hα, h⟩ := hSpec1 D hD
      obtain ⟨hFM, hFs, hFf⟩ := (mem_finSubsetsIn hω1M).mp hF
      have hαM := trans hω1M hα
      have hF' : insert α F ∈ finSubsetsIn M (aleph1In M) := (mem_finSubsetsIn hω1M).mpr
        ⟨insert_mem hαM hFM, fun β hβ ↦ (ZFSet.mem_insert_iff.mp hβ).elim (fun h ↦ h ▸ hα)
          fun h ↦ hFs h, isFiniteIn_insert hαM hFM hFf⟩
      exact ⟨_, h _ (ZFSet.pair_mem_prod.mpr ⟨hs, hF'⟩) ⟨s, hs, _, hF', rfl,
        ZFSet.mem_insert _ _⟩, (mathiasTowerPoset_le_iff hTM hT hs hF' hs hF).mpr
          ⟨fun _ h ↦ h, fun β hβ ↦ ZFSet.mem_insert_of_mem _ hβ, fun _ h h' ↦ (h' h).elim⟩⟩
    · obtain ⟨k, hk, h⟩ := hSpec2 D hD
      obtain ⟨hsM, hss, hsf⟩ := (mem_finSubsetsIn hW).mp hs
      obtain ⟨-, hFs, hFf⟩ := (mem_finSubsetsIn hω1M).mp hF
      obtain ⟨n, hn, hkn, hnT⟩ := hfin {x | x ∈ F} (CohenSymmetry.finite_out hFf)
        (fun α hα ↦ hFs hα) k hk
      have hnM := trans hW hn
      have hs' : insert n s ∈ finSubsetsIn M ZFSet.omega := (mem_finSubsetsIn hW).mpr
        ⟨insert_mem hnM hsM, fun m hm ↦ (ZFSet.mem_insert_iff.mp hm).elim (fun h ↦ h ▸ hn)
          fun h ↦ hss h, isFiniteIn_insert hnM hsM hsf⟩
      exact ⟨_, h _ (ZFSet.pair_mem_prod.mpr ⟨hs', hF⟩) ⟨_, hs', F, hF, rfl, n,
        ZFSet.mem_insert _ _, hkn⟩, (mathiasTowerPoset_le_iff hTM hT hs' hF hs hF).mpr
          ⟨fun m hm ↦ ZFSet.mem_insert_of_mem _ hm, fun _ h ↦ h, fun m hm hm' α hα ↦
            (ZFSet.mem_insert_iff.mp hm).elim (fun h ↦ h ▸ hnT α hα) fun h ↦ (hm' h).elim⟩⟩
  obtain ⟨H, hHM, hHs, -, -, hHd, hHm⟩ :=
    hMA poset (b3_prod_hasCCC_of_sigmaCentred poset T' hSC hT') hPInj _
      (union_mem h𝒟₁M h𝒟₂M) (hasInjectionIn_union_aleph1 h𝒟₁M h𝒟₂M hInj1 hInj2) hdense
  let S := ZFSet.sep (fun n ↦ ∃ p ∈ H, ∃ s ∈ finSubsetsIn M ZFSet.omega,
      ∃ F ∈ finSubsetsIn M (aleph1In M), p = ZFSet.pair s F ∧ n ∈ s) ZFSet.omega
  refine ⟨S, sep_mem_of_definable (by zfdef) hW, ⟨ZFSet.sep_subset, fun k hk ↦ ?_⟩,
    fun α hα ↦ ?_⟩
  · obtain ⟨p, hpH, hpE⟩ := hHm _ (ZFSet.mem_union.mpr (.inr (hEk k hk)))
    obtain ⟨-, s, hs, F, hF, rfl, n, hns, hkn⟩ := ZFSet.mem_sep.mp hpE
    exact ⟨n, ZFSet.mem_sep.mpr ⟨((mem_finSubsetsIn hW).mp hs).2.1 hns, _, hpH, s, hs, F, hF, rfl,
      hns⟩, hkn⟩
  obtain ⟨p₀, hp₀, hD⟩ := hHm _ (ZFSet.mem_union.mpr (.inl (hDα α hα)))
  obtain ⟨-, s₀, hs₀, F₀, hF₀, rfl, hα₀⟩ := ZFSet.mem_sep.mp hD
  refine ⟨ZFSet.sUnion s₀, sUnion_finSubset_omega_mem hs₀, fun n hnS hn ↦ ?_⟩
  obtain ⟨-, p₁, hp₁, s₁, hs₁, F₁, hF₁, rfl, hns⟩ := ZFSet.mem_sep.mp hnS
  obtain ⟨p₂, hp₂, h₀, h₁⟩ := hHd _ hp₀ _ hp₁
  obtain ⟨s₂, hs₂, F₂, hF₂, rfl⟩ := ZFSet.mem_prod.mp (hHs hp₂)
  exact ((mathiasTowerPoset_le_iff hTM hT hs₂ hF₂ hs₀ hF₀).mp h₀).2.2 n
    (((mathiasTowerPoset_le_iff hTM hT hs₂ hF₂ hs₁ hF₁).mp h₁).1 hns)
    (fun h ↦ ZFSet.mem_irrefl _ (ZFSet.mem_sUnion.mpr ⟨n, h, hn⟩)) α hα₀

end Martin

/-- The proper forcing axiom for the posets which keep a Souslin tree implies Martin's axiom at `ℵ₁`
for the posets whose product with the tree is ccc. -/
theorem ProperTreeAxiomIn.martinAxiomFor {N : CTM.{u}} {W : ZFSet.{u}}
    (h : ProperTreeAxiomIn W N.carrier) :
    MartinAxiomFor N.carrier (b3SouslinTreePoset W h.1 h.2.1) := by
  have hT := b3SouslinTreePoset_hasCCC W h.1 h.2.1
  intro Q hQ _
  refine h.hasFiltersIn Q (isProperIn_of_hasCCC Q fun A hA ha ↦ ?_) fun H hH ↦
    b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree N Q h.1 h.2.1 hQ hH
  obtain ⟨G, hG, -⟩ := exists_generic N _ (b3SouslinTreePoset W h.1 h.2.1).one_mem_P
  exact isCountableIn_of_subset_model (N' := (N.extend _ hG).carrier)
    (subset_genericExtension _ hG.one_mem)
    (proper_preserves_aleph1 N _ (isProperIn_of_hasCCC _ hT) hG) hA
    (thinIn_of_prod_hasCCC hT hQ hG A (subset_genericExtension _ hG.one_mem hA) ha.1 ha.2)

end TopologyByExample.Forcing
