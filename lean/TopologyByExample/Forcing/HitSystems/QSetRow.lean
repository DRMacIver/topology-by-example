/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.HechlerQSet.Separate
public import TopologyByExample.Forcing.SouslinExtension.Profile
public import TopologyByExample.Forcing.HitSystems.StemIteration
import TopologyByExample.Forcing.HechlerQSet.Preserve
import TopologyByExample.Forcing.HechlerQSet.Slim
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.OstaszewskiFull.Ground
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Ground
import all TopologyByExample.Forcing.HechlerSouslin.Model
import all TopologyByExample.Forcing.JointProfiles.Continuum

/-!
# A countably compact dense system with a `Q`-set, a Souslin tree and `𝔰 = ℵ₁ < 𝔟`

Start from a model of `◇` and iterate Hechler forcing and the posets which avoid the ideals given by
subsets of a fixed set of `ℵ₁` reals. All iterands are `σ`-centred posets with stems, so a system of
neighbourhoods on `ω₁` which is hit by single points stays so. In the final model it is a countably
compact dense system.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile SubOstaszewski

namespace Avoid

open Hechler in
/-- The iteration of `σ`-centred posets with stems whose final model has an uncountable `Q`-set and
`𝔰 = ℵ₁ < 𝔟, cov(ℳ)`. -/
theorem exists_stemmed_extension (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (hT : ExistsBinarySouslinTreeIn M.carrier) :
    ∃ (B : Book M) (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G), B.IsStemmed ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧ ExistsQSetIn (M.extend _ hG).carrier ∧
      ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨A, hA, hs⟩ := exists_eventuallySplits hCH
  obtain ⟨x, i, B, hB⟩ := exists_codes (N := M.carrier)
  obtain ⟨b, hb, hbf, hbook, -, hcof, hsep⟩ := exists_mixed_book M hGCH hCH
    (pureFormula_slimIf False) (empty_mem M.carrier) (fun T O h ↦ by
      obtain ⟨ξ, -, h⟩ := h.2.nonempty
      exact ZFSet.notMem_empty _ h) hB.B_mem
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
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
  have hU : (⟨b, hb, hbf⟩ : Book M).IsStemmed := fun β hβ _ K hK ↦ by
    have hF := apply_mem_codomain hbf hβ
    have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩
    · exact (h K hK).1.elim
    · obtain ⟨e, he, hc⟩ := h K hK
      exact ⟨(h.stageGood M hb hbf hF).2 K hK, _, _, e, Hechler.IsCopy.isStemCopy he hc⟩
    · obtain ⟨e, he, hc⟩ := h K hK
      exact ⟨(h.stageGood M hb hbf hB.B_mem hF₀ hF).2 K hK, _, _, e,
        Avoid.IsCopy.isStemCopy (hsub hB.B_mem) (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier)
          hsub hF₀ (genericSet_mem_genericExtension _ hK.toIsFilter)) he hc⟩
  refine ⟨⟨b, hb, hbf⟩, G, hG, hU, ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2, hsplit.splittingNumberEqAleph1In (hsN hA), hBn, hC,
    existsQSetIn M hb hbf hB (fun T R h ↦ h.2.refl) hsep hG, ?_⟩
  obtain ⟨T, hTM, hTS⟩ := hT
  refine ⟨T, hsN hTM, fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
    (fun β hβ hg K hK ↦ ?_) hκ hG hTM hTS⟩
  have hF := apply_mem_codomain hbf hβ
  rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩
  · exact (h K hK).1.elim
  · exact (h.stageGood M hb hbf hF).2 K hK
  · exact (h.stageGood M hb hbf hB.B_mem hF₀ hF).2 K hK

end Avoid

/-- **A `Q`-set, a Souslin tree and a countably compact dense system with `𝔰 = ℵ₁ < 𝔟`.** In one
model `𝔰 = ℵ₁` and `𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and a Souslin tree,
`𝔠 = ℵ₂`, and there is a countably compact dense system of neighbourhoods on `ω₁`. -/
theorem realised_hechler_qset_tree_compactDenseSystem : ∃ N : CTM.{u},
    (withQSet true true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨B, G, hG, hU, hc, -, hs, hb, hcov, hQ, hT⟩ := Avoid.exists_stemmed_extension M hGCH
    (diamondIn_implies_existsBinarySouslinTreeIn hD)
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  obtain ⟨T, hTM, hTd, hTf⟩ := exists_fullSystem_of_diamondIn hD
  exact ⟨M.extend _ hG, (InvariantValues.of_large (iff_of_true rfl hs)
    (iff_of_true rfl hb) (iff_of_true rfl hcov) (iff_of_true rfl hn) hd
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)).holds_withQSet hc hQ
      (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs) (sh := false)
        (by simpa using hT), hc, (hU.existsHitSystemIn ⟨T, hTM, hTd,
        (isHitIn_top.mpr hTf).mono_width le_top⟩
      hG).existsCompactDenseSystemIn le_rfl⟩

assert_standard_axioms realised_hechler_qset_tree_compactDenseSystem

end TopologyByExample.Forcing
