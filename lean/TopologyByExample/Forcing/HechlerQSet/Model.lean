/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Separate
public import TopologyByExample.Forcing.SouslinExtension.Profile
public import TopologyByExample.Forcing.TightnessKept.Stems
import TopologyByExample.Forcing.HechlerQSet.Preserve
import TopologyByExample.Forcing.HechlerQSet.Slim
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.SouslinExtension.Models
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Ground
import all TopologyByExample.Forcing.HechlerSouslin.Model

/-!
# A `Q`-set with a small splitting number and a large bounding number

Iterate Hechler forcing and the posets which avoid the ideals given by subsets of a fixed set of
`ℵ₁` reals. In the final model that set of reals is a `Q`-set, `𝔰 = ℵ₁`, and `𝔟` and `cov(ℳ)` are
`ℵ₂`. All iterands are `σ`-centred, so a Souslin tree of the ground model survives. If ccc posets
with countable traces are also used, then the final model has no Souslin trees.

The existence of the iteration is stated together with a description of its iterands.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Avoid

open TransitiveModel Hechler

/-- The iteration, with or without the ccc posets with countable traces, whose final model has an
uncountable `Q`-set and `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`. The iterands are described by `Book.UsesStems`. -/
theorem exists_stems_extension (s : Prop) (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (hT : ExistsBinarySouslinTreeIn M.carrier) :
    ∃ B : Book M, B.UsesStems ∧ ∀ G (hG : IsGeneric (B.poset B.index_top) G),
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧ ExistsQSetIn (M.extend _ hG).carrier ∧
      (s ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨A, hA, hs⟩ := exists_eventuallySplits hCH
  obtain ⟨x, i, B, hB⟩ := exists_codes (N := M.carrier)
  obtain ⟨b, hb, hbf, hbook, hhit, hcof, hsep⟩ := exists_mixed_book M hGCH hCH
    (pureFormula_slimIf s) (empty_mem M.carrier) (fun T O h ↦ by
      obtain ⟨ξ, -, h⟩ := h.2.nonempty
      exact ZFSet.notMem_empty _ h) hB.B_mem
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  have hU : (⟨b, hb, hbf⟩ : Book M).UsesStems := fun β hβ K hK ↦ by
    have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hBK := hsub hB.B_mem
    rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩
    · exact .inl (h K hK).2.traces
    · exact .inr (.inl (h K hK))
    · have hS := fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀
        (genericSet_mem_genericExtension _ hK.toIsFilter)
      exact .inr (.inr ⟨_, small_mem hBK hS, fun φ hφ ψ hψ ↦ union_small hφ hψ, h K hK⟩)
  refine ⟨⟨b, hb, hbf⟩, hU, fun G hG ↦ ?_⟩
  let N := (M.extend P hG).carrier
  have hsN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hsplit := eventuallySplits_mixed M hb hbf hA hs (fun β hβ ↦ by
    have hF := apply_mem_codomain hbf hβ
    rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩
    · exact ⟨stageGood_of_always hb hbf hβ hF h, fun K hK ↦ .inl (h K hK).2.traces⟩
    · exact ⟨(h.stageGood M hb hbf hF).1, fun K hK ↦ .inr (.inl (h K hK))⟩
    · refine ⟨(h.stageGood M hb hbf hB.B_mem hF₀ hF).1, fun K hK ↦ .inr (.inr ?_)⟩
      have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact ⟨B, hsub hB.B_mem, _, fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀
        (genericSet_mem_genericExtension _ hK.toIsFilter), h K hK⟩) _ hκ G hG
  rw [← ccc_aleph1In_eq M P hccc hG] at hsplit
  obtain ⟨hBn, hC⟩ := HechlerSouslin.not_bounding_and_not_meagreCovering M hb hbf hA hs hcof hG
  have hnCH : ¬ CHIn N := fun h ↦ hBn (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn N (aleph2In N) (powersetIn N ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hnCH
  obtain ⟨h0, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  refine ⟨⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2, hsplit.splittingNumberEqAleph1In (hsN hA), hBn, hC,
    existsQSetIn M hb hbf hB (fun T R h ↦ h.2.refl) hsep hG,
    fun h ↦ not_existsBinarySouslinTreeIn hb hbf h hhit hG, fun h ↦ ?_⟩
  by_contra hns
  obtain ⟨T, hTM, hTS⟩ := hT
  refine h ⟨T, hsN hTM, fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
    (fun β hβ hg K hK ↦ ?_) hκ hG hTM hTS⟩
  have hF := apply_mem_codomain hbf hβ
  rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩
  · exact (hns (h K hK).1).elim
  · exact (h.stageGood M hb hbf hF).2 K hK
  · exact (h.stageGood M hb hbf hB.B_mem hF₀ hF).2 K hK

/-- **A `Q`-set with `𝔰 = ℵ₁ < 𝔟`.** For each truth value `s` there is a model of `𝔠 = 2^ℵ₁ = ℵ₂`
with an uncountable `Q`-set in which the splitting number is `ℵ₁`, neither the bounding number nor
the covering number of the meagre ideal is `ℵ₁`, and Souslin's hypothesis has truth value `s`. -/
theorem exists_ctm_qset (s : Prop) :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ExistsQSetIn N.carrier ∧
      (s ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨B, -, h⟩ := exists_stems_extension s M hGCH ⟨W, hW, hWT⟩
  obtain ⟨G, hG, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  exact ⟨_, h G hG⟩

end TopologyByExample.Forcing.Avoid
