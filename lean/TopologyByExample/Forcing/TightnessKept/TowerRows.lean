/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.TightnessKept.Stems
import all TopologyByExample.Forcing.JointProfiles.Continuum
import all TopologyByExample.Forcing.TowerQSet.Model

/-!
# Inseparable steps with a `Q`-set and `𝔱 = ℵ₁ < 𝔰, 𝔟`

Iterate Hechler forcing, the posets which avoid the ideals given by subsets of a fixed set of `ℵ₁`
reals, and Laver-Prikry forcing for ultrafilters chosen for a tower of the ground model, with or
without the ccc posets with countable traces. We state the existence of this iteration together with
a description of its iterands. All of them keep inseparable steps, so in the final model every
increasing `ω₁`-tower has inseparable steps.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

namespace Tower

open Hechler

/-- The iteration, with or without the ccc posets with countable traces, whose final model has an
uncountable `Q`-set and `𝔱 = ℵ₁ < 𝔰, 𝔟, cov(ℳ)`. The iterands are described by `Book.UsesStems`. -/
theorem exists_stems_extension (s : Prop) (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (hT : ExistsBinarySouslinTreeIn M.carrier) :
    ∃ (B : Book M) (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G), B.UsesStems ∧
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
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := (M.extend P hG).carrier
  have hsN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hstage := narrow_iteration M hb hbf hA hnar fun β hβ ↦ by
    have hF := apply_mem_codomain hbf hβ
    rcases hbook β hβ with h | h
    · exact ⟨Avoid.stageGood_of_always hb hbf hβ hF h, fun K hK ↦ .inl (h K hK).2.traces⟩
    refine ⟨?_, fun K hK ↦ .inr (robust_stage M hCH hb hbf hA hTA.increasing hB.B_mem hβ h hK)⟩
    rcases h with h | ⟨F₀, hF₀, h⟩ | h
    exacts [(h.stageGood M hb hbf hF).1, (h.stageGood M hb hbf hB.B_mem hF₀ hF).1,
      (h.stageGood M hb hbf hF).1]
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
  refine ⟨⟨b, hb, hbf⟩, G, hG, hU, ⟨h2, h0⟩,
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

/-- The profile of the final model together with inseparable steps. -/
private theorem realised (sh : Bool) : ∃ N : CTM.{u},
    (withQSet false true true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨B, G, hG, hU, hc, -, ht, hs, hb, hcov, hQ, hT⟩ :=
    exists_stems_extension (sh = true) M hGCH ⟨W, hW, hWT⟩
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  exact ⟨M.extend _ hG, (InvariantValues.of_large (iff_of_false Bool.false_ne_true hs)
    (iff_of_true rfl hb) (iff_of_true rfl hcov) (iff_of_true rfl hn) hd
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)).holds_withQSet hc hQ
      ht hT, hc,
    hU.inseparableStepsIn (gchIn_implies_chIn hGCH) hG⟩

end Tower

/-- **A `Q`-set and a Souslin tree with `𝔱 = ℵ₁ < 𝔰, 𝔟` and inseparable steps.** In one model
`𝔱 = ℵ₁` and `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and a Souslin tree,
`𝔠 = ℵ₂`, and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_tower_qset_tree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet false true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier :=
  Tower.realised false

/-- **A `Q`-set without Souslin trees with `𝔱 = ℵ₁ < 𝔰, 𝔟` and inseparable steps.** In one model
`𝔱 = ℵ₁` and `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and no Souslin trees,
`𝔠 = ℵ₂`, and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_tower_qset_noTree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet false true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier :=
  Tower.realised true

assert_standard_axioms realised_tower_qset_tree_inseparableSteps
assert_standard_axioms realised_tower_qset_noTree_inseparableSteps

end TopologyByExample.Forcing
