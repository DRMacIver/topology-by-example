/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.TowerFamilyModels
public import TopologyByExample.Forcing.SouslinExtension.Models
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.CompactnessFails.WideHechler
public import TopologyByExample.Forcing.CompactnessFails.WideLevels
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Layer024
import TopologyByExample.Forcing.MillerModels.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.ConvergenceModels.TowerFamilyModels
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Large tower families with `𝔡 = non(ℳ) = ℵ₁` and a partition into `ℵ₁` closed sets

Iterate Hechler forcing with finite supports in `ω₁` steps over a model of `𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂`. The
reals added at the successor stages show that `𝔡` and `non(ℳ)` are `ℵ₁` and that the Cantor space
has a partition into `ℵ₁` closed sets. The tower families of the first model remain.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactnessFails

open TransitiveModel UniverseProfile TowerFamily

/-- A ccc extension by a poset of size `ℵ₂` keeps `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem continuum_of_ccc (M : CTM.{u}) (P : ForcingPoset M.carrier) (hP : HasCCC M.carrier P)
    (hs : HasInjectionIn M.carrier P.P (aleph2In M.carrier))
    (hc : ContinuumEqAleph2In M.carrier) (hp : PowerAleph1EqContinuumIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : ContinuumEqAleph2In (M.extend P hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend P hG).carrier := by
  have hpow := hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
    aleph2In_mem hp hc.2
  obtain ⟨h0, h1⟩ := ccc_aleph2_poset_pow1To2_of_pow1To2 M P hP hs hpow hG
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have h2 : HasInjectionIn (M.extend P hG).carrier (aleph2In (M.extend P hG).carrier)
      (powersetIn (M.extend P hG).carrier ZFSet.omega) := by
    rw [ccc_aleph2In_eq M P hP hG]
    exact hasInjectionIn_trans (hsub aleph2In_mem) (hsub (powersetIn_mem omega_mem))
      (powersetIn_mem omega_mem) (hc.1.in_larger_model hsub)
      (hasInjectionIn_of_subset (hsub (powersetIn_mem omega_mem)) fun x hx ↦ by
        obtain ⟨h, h'⟩ := (mem_powersetIn omega_mem).mp hx
        exact (mem_powersetIn omega_mem).mpr ⟨hsub h, h'⟩)
  exact ⟨⟨h2, h0⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem
    (powersetIn_mem omega_mem) h1 h2⟩

/-- **The short iteration of Hechler forcing.** Over a model of `𝔠 = 2^ℵ₁ = ℵ₂` there is a ccc
extension which is the union of `ω₁` levels, in which each level is dominated by a function and has
a Cohen real over it. Souslin trees of the first model remain Souslin trees. -/
theorem exists_short_hechler (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G)
      (V : ZFSet.{u} → Set ZFSet.{u}), HasCCC M.carrier P ∧
      HasInjectionIn M.carrier P.P (aleph2In M.carrier) ∧
      (∀ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W →
        IsBinarySouslinTreeIn (M.extend P hG).carrier W) ∧
      IsLevels M.carrier (M.extend P hG).carrier V ∧
      (∀ β ∈ aleph1In (M.extend P hG).carrier, ∃ h ∈ omegaFunsIn (M.extend P hG).carrier,
        ∀ f ∈ V β, ZFSet.IsFunc ZFSet.omega ZFSet.omega f → EventuallyLe f h) ∧
      (∀ β ∈ aleph1In (M.extend P hG).carrier, ∃ c ∈ cantorRealsIn (M.extend P hG).carrier,
        ∀ T ∈ V β, IsNowhereDenseTree T → ¬ InTreeBody c T) ∧
      (∀ β ∈ aleph1In (M.extend P hG).carrier, ∃ K : CTM.{u}, K.carrier = V β) ∧
      ∀ A ∈ M.carrier, ∃ S ∈ (M.extend P hG).carrier, ∀ β ∈ aleph1In (M.extend P hG).carrier,
        ∀ x, x ⊆ A → (ZFSet.pair β x ∈ S ↔ x ∈ V β) := by
  let I := Frame.short M.carrier
  have hL : I.L = aleph1In M.carrier := rfl
  have hLi := ZFSet.mem_insert I.L I.L
  have hpow := hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
    aleph2In_mem hp hc.2
  obtain ⟨book, hb, hbf, h⟩ := I.exists_hechler_book (omega_subset_alephNatIn 2)
    (hasInjectionIn_card_prod_self aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
    fun book hb hbf α hα hP K hK ↦ by
      have h := (ccc_aleph2_poset_pow1To2_of_pow1To2 M _ hP
        (Frame.hasInjectionIn_conds_short (ZFSet.mem_insert_of_mem _ hα)) hpow hK).1
      rwa [ccc_aleph2In_eq M _ hP hK] at h
  have hccc := h.ccc hLi
  obtain ⟨G, hG, -⟩ := exists_generic M (I.poset book hb hbf I.L hLi) (ForcingPoset.one_mem_P _)
  have hreal {β : ZFSet.{u}} (hβ : β ∈ I.L) :
      (∃ h ∈ omegaFunsIn (M.extend _ hG).carrier, ∀ f ∈ I.level G β,
        ZFSet.IsFunc ZFSet.omega ZFSet.omega f → EventuallyLe f h) ∧
      ∃ c ∈ cantorRealsIn (M.extend _ hG).carrier, ∀ T ∈ I.level G β, IsNowhereDenseTree T →
        ¬ InTreeBody c T := by
    have hs : insert β β ∈ I.L := (isLimitOrdinal_aleph1In (M := M.carrier)).2.2 β hβ
    have hsi := ZFSet.mem_insert_of_mem I.L hs
    have hβi := ZFSet.mem_insert_of_mem I.L hβ
    have hK := I.iter_generic_restrict hb hbf hLi hsi (I.stage_subset hsi) hG
    have hK' := I.iter_generic_restrict hb hbf hLi hβi (I.stage_subset hβi) hG
    have hr : I.res (I.res G (insert β β)) β = I.res G β := by
      ext p
      exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, I.conds_mono (trans I.L_mem hβ)
        (trans I.L_mem hs) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) h.2⟩, h.2⟩⟩
    have hK'' : IsGeneric (I.before hb hbf hβ) (I.res (I.res G (insert β β)) β) := hr ▸ hK'
    have hsub : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
      I.extend_subset hb hbf hLi hsi (I.stage_subset hsi) hK hG rfl
    have hlev : (M.extend _ hK'').carrier = I.level G β := by
      change genericExtension _ _ _ = genericExtension _ _ _
      rw [hr]
      rfl
    obtain ⟨⟨g, hg, h1⟩, c, hc, h2⟩ := h.exists_reals hβ hsi hK hK''
    obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
    obtain ⟨hcN, hcf⟩ := mem_cantorRealsIn.mp hc
    exact ⟨⟨g, mem_omegaFunsIn.mpr ⟨hsub hgN, hgf⟩, fun f hf hff ↦
      h1 f (mem_omegaFunsIn.mpr ⟨hlev ▸ hf, hff⟩)⟩, c, mem_cantorRealsIn.mpr ⟨hsub hcN, hcf⟩,
      fun T hT ↦ h2 T (hlev ▸ hT)⟩
  have h1 : aleph1In (M.extend _ hG).carrier = I.L := ccc_aleph1In_eq M _ hccc hG
  refine ⟨_, G, hG, I.level G, hccc, Frame.hasInjectionIn_conds_short hLi, fun W hW hWT ↦ ?_,
    I.isLevels hb hbf hL (fun α hα ↦ h.ccc hα) hG, ?_, ?_, ?_, ?_⟩
  · exact b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hW hWT
      (h.prod_ccc (b3SouslinTreePoset_hasCCC W hW hWT) hLi) hG
  · rw [h1]
    exact fun β hβ ↦ (hreal hβ).1
  · rw [h1]
    exact fun β hβ ↦ (hreal hβ).2
  · rw [h1]
    intro β hβ
    have hi := ZFSet.mem_insert_of_mem I.L hβ
    exact ⟨M.extend _ (I.iter_generic_restrict hb hbf hLi hi (I.stage_subset hi) hG), rfl⟩
  · rw [h1]
    exact fun A hA ↦ I.exists_level hb hbf hG hA

/-- `𝔡 = non(ℳ) = ℵ₁ < 𝔠`, with a partition of the Cantor space into `ℵ₁` closed sets,
`2^ℵ₁ = 𝔠 = ℵ₂`, a Souslin tree, no uncountable `Q`-set and a large tower family. -/
theorem realised_sacks_towerFamily :
    ∃ N : CTM.{u}, (withTree false true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨M, ⟨W, hW, hWT, hN⟩, hc, hp, hMA, hCH, -, -⟩ := exists_ctm_sigmaCentred_souslinPair.{u}
  obtain ⟨P, G, hG, V, hP, hs, hT, hV, hd, hr, -⟩ := exists_short_hechler M hc hp
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  obtain ⟨hc', hp'⟩ := continuum_of_ccc M P hP hs hc hp hG
  have hC := hV.closedPartitionIn hd
  have hd := hV.dominatingNumberEqAleph1In hd
  have hM := hV.meagreUniformityEqAleph1In hr
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have h0 := continuumEqAleph2In_implies_not_chIn hc'
  have h1 := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hM
  have h2 := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  obtain ⟨N, hMN, h⟩ := exists_treeStep_of_pair (M.extend P hG)
    (s := true) (b := false) (d := false) (c := false) (n := false) (B := false) (P := true)
    (by constructor <;> simp [withTree, *])
    (hN _ hsub (ccc_aleph1In_eq M P hP hG) (hT W hW hWT)) (by simp) (by simp)
  have hcN := hMN.lastStep.continuumEqAleph2In hc'
  exact ⟨N, h, hcN, ((keepsCardinals_of_ccc M P hP hG).trans hMN.keepsCardinals).largeTowerFamilyIn
    (towerNumberEqContinuumIn_of_martin hMA) hCH hcN.2⟩

end TopologyByExample.Forcing.CompactnessFails
