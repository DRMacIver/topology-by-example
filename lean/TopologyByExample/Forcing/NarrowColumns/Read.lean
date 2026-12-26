/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongMixedTower.WideQSet
public import TopologyByExample.Forcing.SmallSplitting.Initial
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Forcing.Layer032
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Recognising the subsets of ω₁ of an intermediate extension

Use a single ground-model set of nice names for all stages, evaluated on
conditions in the final generic whose domains are contained in the given stage.
This makes membership in the intermediate power set definable in the final model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Frame

open TransitiveModel

variable {M : CTM.{u}} (I : Frame M.carrier) {book α β : ZFSet.{u}}
  (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
  {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)

/-- A subset of `ω₁` read by a nice name from the first `α` coordinates. -/
@[expose] def StageRead (g α x : ZFSet.{u}) : Prop :=
  x ⊆ aleph1In M.carrier ∧
    ∃ F ∈ funsIn M.carrier (aleph1In M.carrier) (powersetIn M.carrier (I.conds I.L)),
      ∀ i ∈ aleph1In M.carrier, i ∈ x ↔
        ∃ A ∈ powersetIn M.carrier (I.conds I.L), ZFSet.pair i A ∈ F ∧
          ∃ p ∈ A, p ∈ g ∧ dom p ⊆ α

theorem definable_stageRead :
    Definable2 (M.extend _ hG).carrier
      (I.StageRead (genericSet (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)) := by
  let W := (M.extend _ hG).carrier
  have hMW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have h1 := aleph1In_mem (M := M.carrier)
  have hp := powersetIn_mem (I.conds_mem I.L_mem)
  have h1W := hMW h1
  have hpW := hMW hp
  have hFW := hMW (funsIn_mem h1 hp)
  have hg : genericSet (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G ∈ W :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hdom : Definable2 W (fun p α ↦ dom p ⊆ α) :=
    (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).toDefinablePred
  unfold StageRead
  zfdef [hdom]

theorem stageRead_iff (hα : α ∈ I.L) (x : ZFSet.{u}) :
    I.StageRead (genericSet (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) α x ↔
      x ∈ powersetIn (M.extend _ (I.isGeneric_stage hb hbf hα hG)).carrier
        (aleph1In M.carrier) := by
  let hK := I.isGeneric_stage hb hbf hα hG
  let N := M.extend _ hK
  let B := powersetIn M.carrier (I.conds I.L)
  have h1 := aleph1In_mem (M := M.carrier)
  have hB := powersetIn_mem (I.conds_mem I.L_mem)
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension _ hK.one_mem
  have hd {p : ZFSet.{u}} := I.mem_conds_iff (p := p) (trans I.L_mem hα) I.L_mem
    (I.L_ord.isTransitive _ hα)
  have hres (p : ZFSet.{u}) :
      p ∈ genericSet (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G ∧ dom p ⊆ α ↔
        p ∈ genericSet (I.before hb hbf hα) (I.res G α) := by
    rw [mem_genericSet hG.subset, mem_genericSet hK.subset]
    exact ⟨fun h ↦ ⟨h.1, hd.mpr ⟨hG.subset h.1, h.2⟩⟩, fun h ↦ ⟨h.1, (hd.mp h.2).2⟩⟩
  rw [mem_powersetIn (hMN h1)]
  constructor
  · rintro ⟨hxs, F, hF, h⟩
    have hFN := hMN ((mem_funsIn h1 hB).mp hF).1
    have hBN : B ∈ N.carrier := hMN hB
    have hg : genericSet (I.before hb hbf hα) (I.res G α) ∈ N.carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    let R i := ∃ A ∈ B, ZFSet.pair i A ∈ F ∧
      ∃ p ∈ A, p ∈ genericSet (I.before hb hbf hα) (I.res G α)
    have hR : Definable1 N.carrier R := by unfold R; zfdef
    refine ⟨Eq.mpr (congrArg (· ∈ N.carrier) (?_ : x = _))
      (sep_mem_of_definable hR (hMN h1)), hxs⟩
    ext i
    rw [ZFSet.mem_sep]
    constructor
    · intro hi
      obtain ⟨A, hA, hIA, p, hp, hpg⟩ := (h i (hxs hi)).mp hi
      exact ⟨hxs hi, A, hA, hIA, p, hp, (hres _).mp hpg⟩
    · rintro ⟨hi, A, hA, hIA, p, hp, hpg⟩
      exact (h i hi).mpr ⟨A, hA, hIA, p, hp, (hres _).mpr hpg⟩
  · rintro ⟨⟨τ, hτ, hn, rfl⟩, hxs⟩
    obtain ⟨F, hF, -, hFτ⟩ := ccc_nice_antichain_map M (I.before hb hbf hα) h1 hτ hn
    obtain ⟨hFM, hFf⟩ := (mem_funsIn h1 (antichainsIn_mem _)).mp hF
    have hAB : antichainsIn M.carrier (I.before hb hbf hα) ⊆ B := by
      intro A hA
      obtain ⟨hAM, hAs, -⟩ := (mem_antichainsIn _).mp hA
      exact (mem_powersetIn (I.conds_mem I.L_mem)).mpr
        ⟨hAM, fun p hp ↦ (hd.mp (hAs hp)).1⟩
    refine ⟨hxs, F, (mem_funsIn h1 hB).mpr ⟨hFM, fun z hz ↦ ?_, hFf.2⟩, fun i hi ↦ ?_⟩
    · obtain ⟨i, hi, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hAB hA⟩
    · have hfun := isFunction_of_isFunc hFf
      rw [hFτ i hi _ hK]
      constructor
      · rintro ⟨p, hp, hpg⟩
        exact ⟨_, hAB (apply_mem_codomain hFf hi),
          pair_apply_mem hfun ((dom_eq_of_isFunc hFf).symm ▸ hi),
          p, hp, (hres p).mpr ((mem_genericSet hK.subset).mpr hpg)⟩
      · rintro ⟨A, -, hIA, p, hp, hpg⟩
        rw [← apply_eq_of_mem hfun hIA] at hp
        exact ⟨p, hp, (mem_genericSet hK.subset).mp ((hres p).mp hpg)⟩

/-- Only the ground-model power bound at `ℵ₁` is needed to count codes at
an intermediate stage. -/
theorem stage_power_le_aleph2 {I : Frame M.carrier} (hW : I.W = aleph1In M.carrier)
    (hL : I.L = aleph3In M.carrier)
    (hg : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier))
    (hα : α ∈ I.L) {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}
    (hc : HasCCC M.carrier (I.before hb hbf hα)) {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.before hb hbf hα) K) :
    HasInjectionIn (M.extend _ hK).carrier
      (powersetIn (M.extend _ hK).carrier (aleph1In M.carrier)) (aleph2In M.carrier) := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hp := powersetIn_mem h1
  have hb := prod_mem h1 h1
  refine aleph2CC_powerset_aleph1_bound M _ (fun A hA ha ↦ ?_) hK h2
    isCardinalIn_aleph2In (omega_subset_alephNatIn 2) (conds_le_aleph2 hW hL hα) ?_
  · exact hasInjectionIn_trans hA omega_mem h1 (hc A hA ha)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  · exact hasInjectionIn_trans (funsIn_mem h1 h2) (funsIn_mem h1 hp) h2
      (hasInjectionIn_funsIn_of_codomain h1 h2 hp (hasInjectionIn_cardSuccIn_powersetIn h1))
      (hasInjectionIn_trans (funsIn_mem h1 hp) (powersetIn_mem hb) h2
        (hasInjectionIn_funsIn_powersetIn h1 h1)
        (hasInjectionIn_trans (powersetIn_mem hb) hp h2
          (hasInjectionIn_powersetIn_of_hasInjectionIn hb h1
            (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)) hg))

end TopologyByExample.Forcing.Frame
