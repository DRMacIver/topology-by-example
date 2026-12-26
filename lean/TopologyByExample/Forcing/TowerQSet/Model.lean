/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Separate
public import TopologyByExample.Forcing.SouslinExtension.Profile
public import TopologyByExample.Forcing.TightnessKept.Stems
import TopologyByExample.Forcing.HechlerQSet.Slim
import TopologyByExample.Forcing.HechlerQSet.Step
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.TowerQSet.Splitting
import TopologyByExample.Forcing.TowerQSet.Step
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerSouslin.Model

/-!
# A `Q`-set with a small tower number and a large splitting number

Iterate Hechler forcing, the posets which avoid the ideals given by subsets of a fixed set of `ℵ₁`
reals, and the Laver-Prikry posets of ultrafilters chosen for a tower of the ground model. The tower
remains a tower, so `𝔱 = ℵ₁` in the final model. The fixed set of reals becomes a `Q`-set, and `𝔰`,
`𝔟` and `cov(ℳ)` are greater than `ℵ₁`. All these iterands are `σ`-centred, so a Souslin tree of the
ground model survives. If ccc posets with countable traces are also used, then the final model has
no Souslin trees.

The existence of the iteration is stated together with a description of its iterands.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel Hechler

/-- Each iterand other than those with countable traces is robust when the sequence is narrow. -/
private theorem robust_stage (M : CTM.{u}) (hCH : CHIn M.carrier) {book A B α : ZFSet.{u}}
    (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hA : A ∈ M.carrier) (hAi : Increasing A (aleph1In M.carrier)) (hB : B ∈ M.carrier)
    (hα : α ∈ aleph2In M.carrier) (h : Hechler.AlwaysCopy M hb hbf (apply book α) hα ∨
      (∃ F₀ ∈ fsNicePreorders M.carrier, Avoid.AlwaysCopy M hb hbf B F₀ (apply book α) hα) ∨
      AlwaysPrikry M hb hbf A (apply book α) hα)
    {K : Set ZFSet.{u}} (hK : IsGeneric (FSBook.before M hb hbf hα) K)
    (hN : Narrow (M.extend _ hK).carrier A (aleph1In M.carrier)) :
    Robust (M.extend _ hK).carrier A (aleph1In M.carrier) (fsEvalRel M.carrier (apply book α)
      (genericSet (FSBook.before M hb hbf hα) K)) := by
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα)) hK
  have hO := hsub (aleph1In_mem (M := M.carrier))
  have hRO : fsEvalRel M.carrier (apply book α) (genericSet (FSBook.before M hb hbf hα) K) ⊆
    ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := ZFSet.sep_subset
  rcases h with h | ⟨F₀, hF₀, h⟩ | h
  · obtain ⟨e, he, hc⟩ := h K hK
    rw [← h1] at hN hc hRO hO ⊢
    exact hN.robust_of_test (hsub hA) fun Neg hn Pos hnm hpm hnp ξ₀ hex ↦
      exists_test_sets hc hO he hn hnm hpm hnp hRO hex
  · obtain ⟨e, he, hc⟩ := h K hK
    have hS := fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀
      (genericSet_mem_genericExtension _ hK.toIsFilter)
    rw [← h1] at hN hc hRO hO ⊢
    exact hN.robust_of_test (hsub hA) fun Neg hn Pos hnm hpm hnp ξ₀ hex ↦
      Avoid.exists_test_sets hc (hsub hB) hS hO he hn hnm hpm hnp hRO hex
  · obtain ⟨U, hU, hg, e, he, hc⟩ := h.exists_good M hb hbf hCH hA hK hN
    rw [← h1] at hN hc hRO hAi hg ⊢
    exact robust_dual hc hU hg he (hsub hA) hN hAi hRO

/-- The iteration, with or without the ccc posets with countable traces, whose final model has an
uncountable `Q`-set and `𝔱 = ℵ₁ < 𝔰, 𝔟, cov(ℳ)`. The iterands are described by `Book.UsesStems`. -/
theorem exists_stems_extension (s : Prop) (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (hT : ExistsBinarySouslinTreeIn M.carrier) :
    ∃ B : Book M, B.UsesStems ∧ ∀ G (hG : IsGeneric (B.poset B.index_top) G),
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
      TowerNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧ ExistsQSetIn (M.extend _ hG).carrier ∧
      (s ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨A₀, hA₀, hs₀⟩ := exists_eventuallySplits hCH
  obtain ⟨T, hT₀, hTt⟩ := chIn_implies_towerNumberEqAleph1In hCH
  obtain ⟨A, hA, hTA, hnar⟩ := exists_narrow hT₀ hTt
  obtain ⟨x, i, B, hB⟩ := Avoid.exists_codes (N := M.carrier)
  obtain ⟨b, hb, hbf, hbook, hhit, hcof, hcofP, hsep⟩ := exists_tower_book M hGCH hCH
    (Avoid.pureFormula_slimIf s) (empty_mem M.carrier) (fun T R h ↦ h.2.refl) hA hB.B_mem
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  have hstage := narrow_iteration M hb hbf hA hnar fun β hβ ↦ by
    have hF := apply_mem_codomain hbf hβ
    rcases hbook β hβ with h | h
    · exact ⟨Avoid.stageGood_of_always hb hbf hβ hF h, fun K hK ↦ .inl (h K hK).2.traces⟩
    refine ⟨?_, fun K hK ↦ .inr (robust_stage M hCH hb hbf hA hTA.increasing hB.B_mem hβ h hK)⟩
    rcases h with h | ⟨F₀, hF₀, h⟩ | h
    exacts [(h.stageGood M hb hbf hF).1, (h.stageGood M hb hbf hB.B_mem hF₀ hF).1,
      (h.stageGood M hb hbf hF).1]
  have hU : (⟨b, hb, hbf⟩ : Book M).UsesStems := fun β hβ K hK ↦ by
    have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hBK := hsub hB.B_mem
    rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩ | h
    · exact .inl (h K hK).2.traces
    · exact .inr (.inl (h K hK))
    · have hS := fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀
        (genericSet_mem_genericExtension _ hK.toIsFilter)
      exact .inr (.inr ⟨_, Avoid.small_mem hBK hS, fun φ hφ ψ hψ ↦ Avoid.union_small hφ hψ,
        h K hK⟩)
    · obtain ⟨U, hU, hg, h⟩ := h.exists_good M hb hbf hCH hA hK (hstage β _ K hK)
      exact .inr (.inr ⟨_, dual_mem hU, fun φ hφ ψ hψ ↦ union_dual hg.directed hφ hψ, h⟩)
  refine ⟨⟨b, hb, hbf⟩, hU, fun G hG ↦ ?_⟩
  let N := (M.extend P hG).carrier
  have hsN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have ht := (hstage _ hκ G hG).towerNumberEqAleph1In hsN (ccc_aleph1In_eq M P hccc hG) hT₀ hTt hTA
  obtain ⟨hBn, hC⟩ :=
    HechlerSouslin.not_bounding_and_not_meagreCovering M hb hbf hA₀ hs₀ hcof hG
  have hS := not_splittingNumberEqAleph1In M hCH hb hbf hA (fun α hα K hK ↦ hstage α _ K hK)
    hcofP hG
  have hnCH : ¬ CHIn N := fun h ↦ hBn (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn N (aleph2In N) (powersetIn N ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hnCH
  obtain ⟨h0, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  refine ⟨⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2, ht, hS, hBn, hC,
    Avoid.existsQSetIn M hb hbf hB (fun T R h ↦ h.2.refl) hsep hG,
    fun h ↦ Avoid.not_existsBinarySouslinTreeIn hb hbf h hhit hG, fun h ↦ ?_⟩
  by_contra hns
  obtain ⟨T, hTM, hTS⟩ := hT
  refine h ⟨T, hsN hTM, fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
    (fun β hβ hg K hK ↦ ?_) hκ hG hTM hTS⟩
  have hF := apply_mem_codomain hbf hβ
  rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩ | h
  · exact (hns (h K hK).1).elim
  · exact (h.stageGood M hb hbf hF).2 K hK
  · exact (h.stageGood M hb hbf hB.B_mem hF₀ hF).2 K hK
  · exact (h.stageGood M hb hbf hF).2 K hK

/-- **A `Q`-set with `𝔱 = ℵ₁ < 𝔰, 𝔟`.** For each truth value `s` there is a model of `𝔠 = 2^ℵ₁ = ℵ₂`
with an uncountable `Q`-set in which the tower number is `ℵ₁`, none of the splitting number, the
bounding number and the covering number of the meagre ideal is `ℵ₁`, and Souslin's hypothesis has
truth value `s`. -/
theorem exists_ctm_qset (s : Prop) :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      TowerNumberEqAleph1In N.carrier ∧ ¬ SplittingNumberEqAleph1In N.carrier ∧
      ¬ BoundingNumberEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ExistsQSetIn N.carrier ∧ (s ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨B, -, h⟩ := exists_stems_extension s M hGCH ⟨W, hW, hWT⟩
  obtain ⟨G, hG, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  exact ⟨_, h G hG⟩

end TopologyByExample.Forcing.Tower
