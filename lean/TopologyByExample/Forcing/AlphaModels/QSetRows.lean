/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.HittingIn
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.AlphaModels.FairGround
import TopologyByExample.Forcing.HechlerQSet.Model
import TopologyByExample.Forcing.HechlerQSet.Separate
import TopologyByExample.Forcing.HechlerQSet.Slim
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.AlphaModels.SummableReals
import TopologyByExample.Forcing.AlphaModels.FairMixed
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerSouslin.Model
import all TopologyByExample.Forcing.Universe.Realised

/-!
# An uncountable `Q`-set, a small splitting number and no small hitting subfamilies

Iterate the poset of strings and the posets which avoid the ideals given by subsets of a fixed set
of `ℵ₁` reals. In the final model that set of reals is a `Q`-set, `𝔰 = ℵ₁`, `𝔟` and `cov(ℳ)` are
`ℵ₂`, and some `ω`-hitting family has no hitting subfamily of size `ℵ₁`. All iterands are
`σ`-centred, so a Souslin tree of the ground model survives. If ccc posets with countable traces are
also used, then the final model has no Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel SummableLaver Avoid Hechler

/-- For each truth value `s` there is a model of `𝔠 = 2^ℵ₁ = ℵ₂` with an uncountable `Q`-set and
without small hitting subfamilies in which `𝔰 = ℵ₁`, neither `𝔟` nor `cov(ℳ)` is `ℵ₁`, and Souslin's
hypothesis has truth value `s`. -/
theorem exists_ctm_qset_not_hitting (s : Prop) :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ExistsQSetIn N.carrier ∧
      (s ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) ∧
      ¬ SmallHittingSubfamiliesIn N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨X, hX, Y, hY, hfX, hfY, hc⟩ := exists_fair hCH
  obtain ⟨x, i, B, hB⟩ := exists_codes (N := M.carrier)
  obtain ⟨b, hb, hbf, hbook, hhit, hcof, hsep⟩ := exists_real_book summablePoset M hGCH hCH
    (pureFormula_slimIf s) (empty_mem M.carrier) (fun T O h ↦ by
      obtain ⟨ξ, -, h⟩ := h.2.nonempty
      exact ZFSet.notMem_empty _ h) hB.B_mem
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := (M.extend P hG).carrier
  have hsN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hfair {Z : ZFSet.{u}} (hZ : Z ∈ M.carrier) (h0 : Fair M.carrier Z (aleph1In M.carrier)) :
      Fair N Z (aleph1In M.carrier) :=
    fair_mixed M hb hbf hZ hB.B_mem h0 (fun β hβ ↦ by
      have hF := apply_mem_codomain hbf hβ
      rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩
      · exact ⟨stageGood_of_always hb hbf hβ hF h, fun K hK ↦ .inr (.inr (h K hK).2.traces)⟩
      · exact ⟨(h.stageGood _ M hb hbf hF).1, fun K hK ↦ .inl (h K hK)⟩
      · refine ⟨(h.stageGood M hb hbf hB.B_mem hF₀ hF).1, fun K hK ↦ .inr (.inl ?_)⟩
        have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
        exact ⟨_, fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀
          (genericSet_mem_genericExtension _ hK.toIsFilter), h K hK⟩) _ hκ G hG
  have h1 := hfair hX hfX
  have h2 := hfair hY hfY
  rw [← ccc_aleph1In_eq M P hccc hG] at h1 h2 hc
  have hsplit := h1.eventuallySplits (hsN hX) h2 (hsN hY) hc
  obtain ⟨hBn, hC, hE⟩ := not_bounding_not_meagreCovering_escapes_of_cofinal M hb hbf hcof hG
  have hnCH : ¬ CHIn N := fun h ↦ hBn (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn N (aleph2In N) (powersetIn N ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hnCH
  obtain ⟨h0, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  refine ⟨M.extend P hG, ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2, hsplit.splittingNumberEqAleph1In (hsN hX), hBn, hC,
    existsQSetIn M hb hbf hB (fun T R h ↦ h.2.refl) hsep hG,
    ⟨fun h ↦ not_existsBinarySouslinTreeIn hb hbf h hhit hG, fun h ↦ ?_⟩,
    hE.not_smallHittingSubfamiliesIn⟩
  by_contra hns
  refine h ⟨W, hsN hW, fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
    (fun β hβ hg K hK ↦ ?_) hκ hG hW hWT⟩
  have hF := apply_mem_codomain hbf hβ
  rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩
  · exact (hns (h K hK).1).elim
  · exact (h.stageGood _ M hb hbf hF).2 K hK
  · exact (h.stageGood M hb hbf hB.B_mem hF₀ hF).2 K hK

namespace UniverseProfile

/-- The profiles `realised_hechler_qset`, with `𝔠 = ℵ₂` and without small hitting subfamilies. -/
theorem realised_hechler_qset_not_hitting (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true true true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ SmallHittingSubfamiliesIn N.carrier := by
  obtain ⟨N, h, hp, hs, hb, hc, hQ, hT, hH⟩ := exists_ctm_qset_not_hitting.{u} (sh = true)
  have h0 := continuumEqAleph2In_implies_not_chIn h
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨N, holds_of_cell ?_ hT (by simp [withQSet, hQ])
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs) rfl rfl, h, hH⟩
  constructor <;> simp [withQSet, withTree, *]

assert_standard_axioms realised_hechler_qset_not_hitting

end UniverseProfile

end TopologyByExample.Forcing
