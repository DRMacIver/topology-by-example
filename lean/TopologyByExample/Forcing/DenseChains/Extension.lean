/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DenseChains.Tasks
public import TopologyByExample.Forcing.Extension.Decisions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Meeting dense families after small forcing which adds no reals

There is one task for each condition and each possible index. In the actual generic
filter a hit below a given infinite set can never be impossible. Indeed there is a hit
in the extension, the hit itself is a ground real, and a condition in the filter forces
that decision. Genericity therefore supplies a hit on the ground chain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DenseChain

open TransitiveModel

/-- A small forcing adding no reals preserves the existence of chains meeting dense
families when the ground tower number and continuum are both `ℵ₂`. -/
theorem principleIn_extend (M : CTM.{u}) (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (ht : TowerNumberEqContinuumIn M.carrier)
    (hc : ContinuumEqAleph2In M.carrier) (hp : HasInjectionIn M.carrier P.P (aleph2In M.carrier))
    (hr : powersetIn (M.extend P hG).carrier ZFSet.omega = powersetIn M.carrier ZFSet.omega) :
    PrincipleIn (M.extend P hG).carrier := by
  intro D hD hd
  let R := powersetIn M.carrier ZFSet.omega
  have hR : R ∈ M.carrier := powersetIn_mem omega_mem
  obtain ⟨E, hE, hm, he⟩ := exists_decisions M P hG hD (prod_mem hR hR)
  obtain ⟨C, hC, hch, htask⟩ := chain_for_tasks P ht hc hp hE
  have hs : C ⊆ R :=
    fun B hB ↦ (mem_powersetIn omega_mem).mpr ⟨trans hC hB, (hch.1 B hB).1⟩
  rw [hr] at hd ⊢
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  refine ⟨C, (mem_powersetIn (hsub hR)).mpr ⟨hsub hC, hs⟩, hch, fun i hi ↦ ?_⟩
  have hiM := trans hR hi
  obtain ⟨q, hq, B, hB, hqB⟩ := hG.meets_of_refinements
    (F := fun q ↦ ∃ B ∈ C, ZFSet.pair q (ZFSet.pair i B) ∈ E) (by zfdef) (by
      intro p hpg
      obtain ⟨A, hA, h⟩ := htask p (hG.subset hpg) i hi
      rcases h with ⟨q, hq, hqp, h⟩ | hn
      · exact ⟨q, hq, hqp, A, hA, h⟩
      obtain ⟨B, hB, hb, hba, hit⟩ := hd i hi A (hs hA) (hch.1 A hA)
      obtain ⟨q, hq, hmem⟩ := (he _ (ZFSet.pair_mem_prod.mpr ⟨hi, hB⟩)).mp hit
      obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hpg hq
      exact (hn B hB hb hba r (hG.subset hr) hrp (hm _ _ _ hrq hmem)).elim)
  exact ⟨B, hB, (he _ (ZFSet.pair_mem_prod.mpr ⟨hi, hs hB⟩)).mpr ⟨q, hq, hqB⟩⟩

end TopologyByExample.Forcing.DenseChain
