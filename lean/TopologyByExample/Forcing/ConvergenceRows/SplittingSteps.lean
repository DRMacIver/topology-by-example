/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.TightnessKept.Iterate
import TopologyByExample.Forcing.ConvergenceRows.CompatibleIteration
import TopologyByExample.Forcing.CanjarQSet.Model
import TopologyByExample.Forcing.JointProfiles.Continuum
import TopologyByExample.Forcing.TightnessKept.NarrowRows
import TopologyByExample.Forcing.CanjarIteration.Cardinals
import TopologyByExample.Forcing.CanjarQSet.Ground
import TopologyByExample.Forcing.CanjarQSet.Iteration
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.TightnessKept.QSets
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Inseparable steps with a `Q`-set, small `𝔟` and large splitting number

Consider the finite support iteration over a model of `GCH` which makes the reals of the model a
`Q`-set and also uses posets of finite sets with side conditions in ultrafilters that keep a family
of functions unbounded, with or without all Souslin trees. Each iterand is linked, is locally
compatible or is a Souslin tree. So in the final model every increasing `ω₁`-tower has inseparable
steps, while `𝔟 = ℵ₁` and `𝔰 > ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

namespace CanjarQSet

open CanjarIteration

/-- The iteration over a model `M₀` of the generalised continuum hypothesis. If the parameter `s` is
false, then it preserves the Souslin trees of `M₀`; if it is true, then the last model has no
Souslin trees. All iterands keep inseparable steps. -/
private theorem exists_steps_model (s : Prop) (M₀ : CTM.{u}) (hGCH₀ : GCHIn M₀.carrier) :
    ∃ N : CTM.{u}, M₀.carrier ⊆ N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier ∧
      ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ ¬ SplittingNumberEqAleph1In N.carrier ∧
      (s → ¬ ExistsBinarySouslinTreeIn N.carrier) ∧
      (¬ s → ∀ T ∈ M₀.carrier, IsBinarySouslinTreeIn M₀.carrier T →
        IsBinarySouslinTreeIn N.carrier T) := by
  obtain ⟨M, d, hS, hTree₀⟩ := exists_cohenStart M₀ hGCH₀
  have hsub₀ := hS.sub
  have hd := hS.data
  have hW := hS.index
  have hI := hS.questions_mem
  have hFc := hS.isCountableIn_questions
  have h1 := aleph1In_mem (M := M.carrier)
  obtain ⟨j, hj, hJ⟩ := hS.join
  obtain ⟨A, hA, hAu, hinc, hdown, hmono, T, hT, hTf, hAT⟩ := exists_labelled_family
    (gchIn_implies_chIn hS.gch) hd hW (fun x hx ↦ by
      rw [hS.points] at hx
      exact isFunction_of_isFunc (mem_cantorRealsIn.mp hx).2) hS.escapes hS.isCountableIn_finite
  obtain ⟨B, hRet, hB, hBl⟩ := exists_compatible_iteration hsub₀ hS.gch hd hW hS.labels hS.finite
    hI s hA hinc hdown hmono
  have hr := hS.ready hI hRet
  -- the family stays unbounded at each stage, so that the stages are as desired
  have hunb := unbounded_extend (B := B) hd hW hj hJ hr.zero_finite hFc hA hinc
    (fun β hβ K hK ↦ by
      rcases hB β hβ with h | h
      · obtain ⟨c, hc, e, he, -, h⟩ := h K hK
        exact h.elim (fun h ↦ .inl ⟨c, hc, e, he, h.1⟩) fun h ↦ .inr (.inl (hW ▸ h.2))
      · exact .inr (.inr fun hu ↦ ((h K hK).1 hu).keep)) hAu
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨hc, -⟩ := hr.cardinals hS.gch hG
  have hKeeps : B.KeepsSteps d.questions := by
    intro β hβ _ K hK
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hFK := hS.isCountableIn_finite.in_larger_model hMK
    rcases hB β hβ with h | h
    · obtain ⟨c, hc, e, he, -, h⟩ := h K hK
      refine h.elim (fun h ↦ .inl ?_) fun h ↦ .inr (.inr (hW ▸ h.2))
      obtain ⟨J, hJ, V, hV, hJc, hL⟩ := h.1.exists_locallyCompatible (hd.mono hMK) hc he hFK
      exact ⟨J, hJ, V, hV, hJc, hW ▸ hL⟩
    · obtain ⟨V, hV, hL⟩ := (h K hK).2
      exact .inl ⟨_, prod_mem (hMK hd.F) (hMK hd.F), V, hV,
        isCountableIn_prod (hMK hd.F) (hMK hd.F) hFK hFK, hL⟩
  refine ⟨M.extend _ hG, hsub₀.trans hMN, hc,
    hKeeps.inseparableStepsIn hI (omega_injects_labelled hd.F hr.zero_finite)
      (gchIn_implies_chIn hS.gch) hG,
    hS.existsQSetIn hr hG, hr.not_meagreCoveringEqAleph1In hG,
    boundingNumberEqAleph1In hMN h1N
      ((hunb _ B.index_top G hG).unbounded hS.zero_label hS.zero_finite) hT hTf hAT,
    not_splitting (Q := {∅})
      (A := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
        (fun γ hγ ↦ ?_) hG,
    fun hs ↦ hr.not_existsBinarySouslinTreeIn hs hFc hG, fun hs T hT hST ↦ ?_⟩
  · obtain ⟨α, hα, hγα, h⟩ := hBl γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (h K hK (hunb _ (B.index_lt hα) K hK)).stage⟩
  · refine fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
      (fun β hβ hg K hK ↦ ?_) B.index_top hG (hsub₀ hT) (hTree₀ T hT hST)
    rcases hB β hβ with h | h
    · obtain ⟨c, hc, e, he, -, h⟩ := h K hK
      obtain ⟨hL, hC⟩ := h.resolve_right fun h ↦ hs h.1
      have hcf := hL.colour
      rw [hW] at hcf hC
      exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc hcf hC
    · exact ((h K hK).1 (hunb _ (B.index_lt hβ) K hK)).stage.isSigmaCentredIn rfl rfl

/-- The profile of a model with an uncountable `Q`-set in which `𝔟 = ℵ₁` and `𝔰, cov(ℳ) > ℵ₁`. -/
private theorem holds_largeSplitting {N : CTM.{u}} {sh : Bool}
    (hc : ContinuumEqAleph2In N.carrier) (hQ : ExistsQSetIn N.carrier)
    (hcov : ¬ MeagreCoveringEqAleph1In N.carrier) (hb : BoundingNumberEqAleph1In N.carrier)
    (hs : ¬ SplittingNumberEqAleph1In N.carrier)
    (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) :
    (withQSet false false true true true false false sh).Holds N.carrier :=
  (InvariantValues.of_large (iff_of_false Bool.false_ne_true hs)
    (iff_of_false Bool.false_ne_true (not_not_intro hb)) (iff_of_true rfl hcov)
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs))
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)).holds_withQSet hc hQ
      (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb) hT

end CanjarQSet

/-- **A `Q`-set and a Souslin tree with `𝔟 = ℵ₁ < 𝔰` and inseparable steps.** In one model `𝔟 = ℵ₁`
and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and a Souslin tree, `𝔠 = ℵ₂`, and
increasing `ω₁`-towers have inseparable steps. -/
theorem realised_qset_largeSplitting_tree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet false false true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier := by
  obtain ⟨M₀, hGCH, T, hT, hST, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨N, hsub, hc, hI, hQ, hcov, hb, hs, -, h⟩ := CanjarQSet.exists_steps_model False M₀ hGCH
  refine ⟨N, CanjarQSet.holds_largeSplitting hc hQ hcov hb hs (iff_of_false Bool.false_ne_true
    (not_not_intro ⟨T, hsub hT, h id T hT hST⟩)), hc, hI⟩

/-- **A `Q`-set without Souslin trees with `𝔟 = ℵ₁ < 𝔰` and inseparable steps.** In one model
`𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and no Souslin trees,
`𝔠 = ℵ₂`, and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_qset_largeSplitting_noTree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet false false true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier := by
  obtain ⟨M₀, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨N, -, hc, hI, hQ, hcov, hb, hs, h, -⟩ := CanjarQSet.exists_steps_model True M₀ hGCH
  exact ⟨N, CanjarQSet.holds_largeSplitting hc hQ hcov hb hs (iff_of_true rfl (h trivial)), hc, hI⟩

assert_standard_axioms realised_qset_largeSplitting_tree_inseparableSteps
assert_standard_axioms realised_qset_largeSplitting_noTree_inseparableSteps

end TopologyByExample.Forcing
