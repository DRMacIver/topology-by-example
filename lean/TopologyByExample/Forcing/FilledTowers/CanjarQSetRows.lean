/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
import TopologyByExample.Forcing.CanjarIteration.Cardinals
import TopologyByExample.Forcing.CanjarQSet.Ground
import TopologyByExample.Forcing.CanjarQSet.Model
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FilledTowers.CanjarBook
import TopologyByExample.Forcing.FilledTowers.Keep
import TopologyByExample.Forcing.FilledTowers.Unbounded
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# An uncountable `Q`-set, a large splitting number and a nontrivial automorphism

Start from a model of the generalised continuum hypothesis, add `ℵ₁` Cohen reals, and iterate with
finite supports in `ω₂` steps. The iteration uses tower forcings at the stages which are not
successors. At the other stages it uses all posets of size `ℵ₁` with a linked colouring, the posets
given by ultrafilters that keep a family of functions unbounded with labels and, if desired, all
Souslin trees. In the last model the reals of the first model form an uncountable `Q`-set, the
family shows that `𝔟 = ℵ₁`, and `𝔰` and `cov(ℳ)` are larger than `ℵ₁`. Hence `𝔡` and `non(ℳ)` are
also larger than `ℵ₁`. Some automorphism of the subsets of `ω` modulo finite sets is not given by a
self-map of `ω`.

If no Souslin trees are used, then the free stages are `σ`-centred, and a Souslin tree of the first
model is preserved.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile CanjarIteration CanjarQSet

/-- The iteration over a model `M₀` of the generalised continuum hypothesis. If the parameter `s` is
false, then it preserves the Souslin trees of `M₀`; if it is true, then the last model has no
Souslin trees. -/
private theorem exists_canjar_automorphism_model (s : Prop) (M₀ : CTM.{u})
    (hGCH₀ : GCHIn M₀.carrier) :
    ∃ N : CTM.{u}, M₀.carrier ⊆ N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ ¬ SplittingNumberEqAleph1In N.carrier ∧
      NontrivialAutomorphismIn N.carrier ∧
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
  obtain ⟨D, hDT, ok, hD⟩ := MixedTower.exists_code (gchIn_implies_chIn hS.gch)
    MixedTower.limitStages_mem MixedTower.limitStages_subset
      (fun _ ↦ MixedTower.exists_limitStage_above) fun _ ↦ MixedTower.exists_prev
  obtain ⟨B, ht, hB, hRet, hBl⟩ := MixedTower.exists_nice_canjar_book hsub₀ hS.gch ok hDT hd hW
    hS.labels hS.finite hI s hA hinc hdown hmono
  have hr := hS.ready hI hRet
  -- the family stays unbounded at each stage, so that the stages are as desired
  have hunb := MixedTower.unbounded_extend ok hD ht hd hW hj hJ hr.zero_finite
    (fun _ ↦ hS.exists_bound) (fun y _ _ hk ↦ hS.sdiff_mem hk y) hFc hA hinc
    (fun k _ ↦ MixedTower.spined_starts hdown) (fun β hβ hβT K hK ↦ by
      rcases hB β hβ hβT with h | h
      · obtain ⟨c, hc, e, he, -, h⟩ := h K hK
        exact h.elim (fun h ↦ .inl ⟨c, hc, e, he, h.1⟩) fun h ↦ .inr (.inl (hW ▸ h.2))
      · exact .inr (.inr fun hu ↦ (h K hK hu).keep)) hAu
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨hc, hp⟩ := hr.cardinals hS.gch hG
  refine ⟨M.extend _ hG, hsub₀.trans hMN, hc, hp, hS.existsQSetIn hr hG,
    hr.not_meagreCoveringEqAleph1In hG,
    boundingNumberEqAleph1In hMN h1N
      ((hunb _ B.index_top G hG).unbounded hS.zero_label hS.zero_finite) hT hTf hAT,
    not_splitting (Q := {∅})
      (A := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
        (fun γ hγ ↦ ?_) hG, MixedTower.nontrivialAutomorphismIn hG hDT ok hD ht,
    fun hs ↦ hr.not_existsBinarySouslinTreeIn hs hFc hG, fun hs T hT hST ↦ ?_⟩
  · obtain ⟨α, hα, hγα, h⟩ := hBl γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (h K hK (hunb _ (B.index_lt hα) K hK)).stage⟩
  · refine MixedTower.keeps_souslin ok ht
      (fun β hβ hβT hg K hK ↦ ?_) B.index_top (hsub₀ hT) (hTree₀ T hT hST) hG
    rcases hB β hβ hβT with h | h
    · obtain ⟨c, hc, e, he, -, h⟩ := h K hK
      obtain ⟨hL, hC⟩ := h.resolve_right fun h ↦ hs h.1
      have hcf := hL.colour
      rw [hW] at hcf hC
      exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc hcf hC
    · exact (h K hK (hunb _ (B.index_lt hβ) K hK)).stage.isSigmaCentredIn rfl rfl

/-- **Cell 3 with an uncountable `Q`-set.** Some countable transitive model of `𝔠 = ℵ₂` has this
profile and a nontrivial automorphism of the subsets of `ω` modulo finite sets. The argument says
whether there are no Souslin trees. -/
theorem exists_nontrivialAutomorphism_qset_largeSplitting (sh : Bool) : ∃ N : CTM.{u},
    (withQSet false false true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M₀, hGCH, T, hT, hST, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨N, hsub, hc, hp, hQ, hcov, hb, hs, ha, h1, h2⟩ :=
    exists_canjar_automorphism_model (sh = true) M₀ hGCH
  have hT : sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier :=
    ⟨h1, fun h ↦ by_contra fun h' ↦ h ⟨T, hsub hT, h2 h' T hT hST⟩⟩
  refine ⟨N, holds_withQSet ?_ hT hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb), hc, ha⟩
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withQSet, withTree, *]

assert_standard_axioms exists_nontrivialAutomorphism_qset_largeSplitting

end TopologyByExample.Forcing
