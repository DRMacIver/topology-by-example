/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Extension.Decisions
public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Cardinals.Powerset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The power set of a ground model set in an extension

The power set of a set `A` of the ground model in the extension by `P` injects into the power set of
`P × A` in the ground model. If the size of `P` is at most the infinite cardinal `κ`, then the power
set of `κ` in the extension injects into its power set in the ground model.

This file was written by Gemini (Google's AI model), Antigravity (Google's AI model), Codex
(OpenAI's AI model) and Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- For every set `A ∈ M`, `𝒫^{M[G]}(A)` injects inside `M[G]` into `𝒫^M(poset.P × A)`. -/
theorem forcing_powersetIn_bound (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {A : ZFSet.{u}} (hAM : A ∈ M.carrier) :
    let MG := (M.extend poset hG).carrier
    HasInjectionIn MG (TransitiveModel.powersetIn MG A)
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A)) := by
  intro N
  have hMN : M.carrier ⊆ N := subset_genericExtension poset hG.one_mem
  have hP := poset.P_mem
  have hPA := prod_mem hP hAM
  have hg : genericSet poset G ∈ N := genericSet_mem_genericExtension poset hG.toIsFilter
  have hAN := hMN hAM
  -- each subset `Y` of `A` is given by the pairs `(p, z)` such that `p` decides `z ∈ Y`
  refine hasInjectionIn_of_selector (M := N) (powersetIn_mem hAN) (hMN (powersetIn_mem hPA))
    (P := fun Y E ↦ ∀ z ∈ A, z ∈ Y ↔ ∃ p ∈ genericSet poset G, ZFSet.pair p z ∈ E) (by zfdef)
    (fun Y hY ↦ ?_) fun X hX Y hY E _ h h' ↦ ?_
  · obtain ⟨E, hE, -, h⟩ := exists_decisions M poset hG ((mem_powersetIn hAN).mp hY).1 hAM
    refine ⟨E ∩ ZFSet.prod poset.P A, (mem_powersetIn hPA).mpr
      ⟨inter_mem hE hPA, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩, fun z hz ↦
        (h z hz).trans (exists_congr fun p ↦ ?_)⟩
    rw [mem_genericSet hG.subset, ZFSet.mem_inter, ZFSet.pair_mem_prod]
    exact and_congr_right fun hp ↦ ⟨fun h ↦ ⟨h, hG.subset hp, hz⟩, fun h ↦ h.1⟩
  · have hX := ((mem_powersetIn hAN).mp hX).2
    have hY := ((mem_powersetIn hAN).mp hY).2
    ext z
    exact ⟨fun hz ↦ (h' z (hX hz)).mpr ((h z (hX hz)).mp hz),
      fun hz ↦ (h z (hY hz)).mpr ((h' z (hY hz)).mp hz)⟩

/-- A forcing of size at most the infinite cardinal κ bounds the power set
of κ in the extension by the old power set of κ. -/
theorem forcing_powersetIn_bound_of_small (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκ : IsCardinalIn M.carrier κ) (hωκ : ZFSet.omega ⊆ κ)
    (hP : HasInjectionIn M.carrier P.P κ) :
    let N := (M.extend P hG).carrier
    HasInjectionIn N (TransitiveModel.powersetIn N κ)
      (TransitiveModel.powersetIn M.carrier κ) := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hprod := TransitiveModel.prod_mem P.P_mem hκM
  have hprodκ := hasInjectionIn_prod_of_bounds hκM hκ hωκ P.P_mem hκM hP
    (hasInjectionIn_refl hκM)
  have hBound := hasInjectionIn_powersetIn_of_hasInjectionIn hprod hκM hprodκ
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN hκM))
    (hMN (TransitiveModel.powersetIn_mem hprod)) (hMN (TransitiveModel.powersetIn_mem hκM))
    (forcing_powersetIn_bound M P hG hκM) (hBound.mono hMN)

/-- `ForcesMem poset q (check poset.one (ZFSet.pair x y)) τ` is definable in `M`. -/
theorem definable3_forcesCheckPairMem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    Definable3 M (fun q x y => ForcesMem poset q (check poset.one (ZFSet.pair x y)) τ) := by
  have h1 := poset.one_mem
  zfdef [definable3_forcesMem poset]

end TopologyByExample.Forcing
