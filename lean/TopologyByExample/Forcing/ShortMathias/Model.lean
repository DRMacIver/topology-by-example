/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ShortMathias.Book
public import TopologyByExample.Forcing.ShortMathias.Tower
public import TopologyByExample.Forcing.CompactnessFails.ShortHechler
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Layer024
import TopologyByExample.Forcing.MillerModels.Models
import TopologyByExample.Forcing.UltrafilterTower.PPointTower
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.ConvergenceModels.TowerFamilyModels
import all TopologyByExample.Forcing.Universe.Realised

/-!
# A large tower family together with an ultrafilter tower

Start with a model of `𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂` with a Souslin pair. The short alternating iteration
keeps the pair and the large tower family. The Hechler stages give `𝔡 = non(ℳ) = ℵ₁` and the
other stages give an ultrafilter tower. Both properties persist in the final tree extension.

The proof adapts the short Hechler iteration of
`TopologyByExample.Forcing.CompactnessFails.ShortHechler`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ShortMathias

open TransitiveModel UniverseProfile TowerFamily CompactnessFails

private theorem short_mixed (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G)
      (V : ZFSet.{u} → Set ZFSet.{u}), HasCCC M.carrier P ∧
      HasInjectionIn M.carrier P.P (aleph2In M.carrier) ∧
      (∀ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W →
        IsBinarySouslinTreeIn (M.extend P hG).carrier W) ∧
      IsLevels M.carrier (M.extend P hG).carrier V ∧
      ∀ β ∈ aleph1In (M.extend P hG).carrier, Frame.AddsReals (V β) (M.extend P hG).carrier β := by
  let I := Frame.short M.carrier
  have hL : I.L = aleph1In M.carrier := rfl
  have hLi := ZFSet.mem_insert I.L I.L
  have hpow := hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
    aleph2In_mem hp hc.2
  obtain ⟨book, hb, hbf, h⟩ := I.exists_hechler_mathias_book (omega_subset_alephNatIn 2)
    (hasInjectionIn_card_prod_self aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
    fun book hb hbf α hα hP K hK ↦ by
      have h := (ccc_aleph2_poset_pow1To2_of_pow1To2 M _ hP
        (Frame.hasInjectionIn_conds_short (ZFSet.mem_insert_of_mem _ hα)) hpow hK).1
      rwa [ccc_aleph2In_eq M _ hP hK] at h
  have hall (α) (hα : α ∈ insert I.L I.L) :=
    I.ccc hb hbf α hα fun β hβ _ ↦ (h β hβ).2.1 _
  have hccc := hall _ hLi
  obtain ⟨G, hG, -⟩ := exists_generic M (I.poset book hb hbf I.L hLi) (ForcingPoset.one_mem_P _)
  have h1 : aleph1In (M.extend _ hG).carrier = I.L := ccc_aleph1In_eq M _ hccc hG
  refine ⟨_, G, hG, I.level G, hccc, Frame.hasInjectionIn_conds_short hLi, fun W hW hWT ↦ ?_,
    I.isLevels hb hbf hL hall hG, ?_⟩
  · exact b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hW hWT
      (I.prod_ccc hb hbf _ (b3SouslinTreePoset_hasCCC W hW hWT) _ hLi
        fun β hβ _ ↦ (h β hβ).2.1 _) hG
  rw [h1]
  intro β hβ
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
  have hadd := h.exists_reals hβ hsi hK hK''
  rw [← hlev]
  constructor
  · intro hl
    obtain ⟨⟨g, hg, h1⟩, c, hc, h2⟩ := hadd.1 hl
    obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
    obtain ⟨hcN, hcf⟩ := mem_cantorRealsIn.mp hc
    exact ⟨⟨g, mem_omegaFunsIn.mpr ⟨hsub hgN, hgf⟩, h1⟩, c,
      mem_cantorRealsIn.mpr ⟨hsub hcN, hcf⟩, h2⟩
  · intro hn
    obtain ⟨Y, hY, hu⟩ := hadd.2 hn
    exact ⟨Y, hsub hY, hu⟩

private theorem cofinal {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    {V : ZFSet.{u} → Set ZFSet.{u}} (hV : IsLevels M N V)
    (h : ∀ β ∈ aleph1In N, Frame.AddsReals (V β) N β) :
    (∀ β ∈ aleph1In N, ∃ g ∈ omegaFunsIn N, ∀ f ∈ V β,
      ZFSet.IsFunc ZFSet.omega ZFSet.omega f → EventuallyLe f g) ∧
    (∀ β ∈ aleph1In N, ∃ c ∈ cantorRealsIn N, ∀ T ∈ V β,
      IsNowhereDenseTree T → ¬ InTreeBody c T) ∧ UltrafilterTowerIn N := by
  have above (β) (hβ : β ∈ aleph1In N) :
      ∃ γ ∈ aleph1In N, β ∈ γ ∧ Frame.LimitStage γ := by
    obtain ⟨γ, hγ, hβγ⟩ := (isClubIn_limitPoints aleph1In_mem (fun _ h ↦ h)
      not_isCountableIn_aleph1In).2.2.1 β hβ
    obtain ⟨hγ, hl, -⟩ := ZFSet.mem_sep.mp hγ
    exact ⟨γ, hγ, hβγ, fun ξ hξ ↦ ⟨_, hl.2.2 ξ hξ, ZFSet.mem_insert _ _⟩⟩
  refine ⟨fun β hβ ↦ ?_, fun β hβ ↦ ?_, ultrafilterTowerIn_of_levels hV fun β hβ ↦ ?_⟩
  · obtain ⟨γ, hγ, hβγ, hl⟩ := above _ hβ
    obtain ⟨g, hg, hd⟩ := ((h γ hγ).1 hl).1
    exact ⟨_, hg, fun f hf ↦ hd f (hV.mono _ hγ _ hβγ hf)⟩
  · obtain ⟨γ, hγ, hβγ, hl⟩ := above _ hβ
    obtain ⟨c, hc, hr⟩ := ((h γ hγ).1 hl).2
    exact ⟨_, hc, fun T hT ↦ hr T (hV.mono _ hγ _ hβγ hT)⟩
  · have hs := isLimitOrdinal_aleph1In.2.2 _ hβ
    obtain ⟨Y, hY, hi, hu⟩ := (h _ hs).2 fun hl ↦ by
      obtain ⟨η, hη, hβη⟩ := hl _ (ZFSet.mem_insert _ _)
      rcases ZFSet.mem_insert_iff.mp hη with rfl | hη
      · exact ZFSet.mem_irrefl _ hβη
      · exact ZFSet.mem_asymm hβη hη
    exact ⟨_, hY, hi, fun X hX ↦ hu X (hV.mono _ hs _ (ZFSet.mem_insert _ _) hX)⟩

/-- A model with a Souslin tree and a closed partition, `𝔡 = non(ℳ) = ℵ₁`,
`𝔠 = 2^ℵ₁ = ℵ₂`, a large tower family and a free ultrafilter generated by an ω₁-tower. -/
theorem realised_sacks_towerFamily_ultrafilterTower :
    ∃ N : CTM.{u}, (withTree false true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier ∧
        UltrafilterTowerIn N.carrier := by
  obtain ⟨M, ⟨W, hW, hWT, hN⟩, hc, hp, hMA, hCH, -, -⟩ := exists_ctm_sigmaCentred_souslinPair.{u}
  obtain ⟨P, G, hG, V, hP, hs, hT, hV, h⟩ := short_mixed M hc hp
  obtain ⟨hd, hr, hu⟩ := cofinal hV h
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
  obtain ⟨N, hMN, hrow⟩ := exists_treeStep_of_pair (M.extend P hG)
    (s := true) (b := false) (d := false) (c := false) (n := false) (B := false) (P := true)
    (by constructor <;> simp [withTree, *])
    (hN _ hsub (ccc_aleph1In_eq M P hP hG) (hT W hW hWT)) (by simp) (by simp)
  have hcN := hMN.lastStep.continuumEqAleph2In hc'
  have hk := (keepsCardinals_of_ccc M P hP hG).trans hMN.keepsCardinals
  exact ⟨N, hrow, hcN, hk.largeTowerFamilyIn (towerNumberEqContinuumIn_of_martin hMA) hCH hcN.2,
    hMN.lastStep.sameReals.ultrafilterTowerIn hu⟩

end TopologyByExample.Forcing.ShortMathias

assert_standard_axioms
  TopologyByExample.Forcing.ShortMathias.realised_sacks_towerFamily_ultrafilterTower
