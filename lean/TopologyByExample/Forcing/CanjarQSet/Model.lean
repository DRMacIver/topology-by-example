/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Stage
public import TopologyByExample.Forcing.QSetIteration.Start
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CanjarQSet.Ground
import TopologyByExample.Forcing.CanjarQSet.Iteration
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.CanjarIteration.Cardinals
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.SouslinExtension.Models

/-!
# An uncountable `Q`-set with small `𝔟` and a large splitting number

Start from a model of the generalised continuum hypothesis, add `ℵ₁` Cohen reals, and iterate with
finite supports in `ω₂` steps. The iteration uses all posets of size `ℵ₁` with a linked colouring,
the posets given by ultrafilters that keep a family of functions unbounded with labels and, if
desired, all Souslin trees. In the last model the reals of the first model form an uncountable
`Q`-set, the family shows that `𝔟 = ℵ₁`, and `𝔰` and `cov(ℳ)` are larger than `ℵ₁`. Hence `𝔡` and
`non(ℳ)` are also larger than `ℵ₁`.

If no Souslin trees are used, then all the posets are `σ`-centred, and a Souslin tree of the first
model is preserved.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

namespace CanjarQSet

open TransitiveModel CanjarIteration UniverseProfile

/-- If stages occur at arbitrarily late steps, then the splitting number is not `ℵ₁`. -/
theorem not_splitting {M : CTM.{u}} {B : Book M} {Q A : ZFSet.{u}}
    (hB : ∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
      ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
        Stage (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega Q A (B.rel hα K))
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  rintro ⟨F, hF, hFs, hFi, hFu⟩
  obtain ⟨γ, hγ, hFγ⟩ := fsIter_aleph1_subset_stage M B.mem B.func hw
    (hasInjectionIn_of_subset hw omega_subset_aleph1In) hG hF
    (fun A hA ↦ (mem_powersetIn (hsub hw)).mpr ⟨TransitiveModel.trans hF hA, (hFs A hA).1⟩) hFi
  obtain ⟨α, hα, hγα, h⟩ := hB γ hγ
  have hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α) :=
    Book.res_generic B.index_top (B.index_lt hα) (isOrdinal_aleph2In.isTransitive _ hα) hG
  have hKγ : IsGeneric (B.poset (B.index_lt hγ)) (B.res G γ) :=
    Book.res_generic B.index_top (B.index_lt hγ) (isOrdinal_aleph2In.isTransitive _ hγ) hG
  obtain ⟨hgood, -⟩ := stageGood M B.mem B.func hα h
  obtain ⟨H, hH, hHO, -, -, hdir, hgen⟩ :=
    fsIter_stage_generic_filter M B.mem B.func hα hgood hG
  have hsubK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hR := fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsubK
    (apply_mem_codomain B.func hα) (genericSet_mem_genericExtension _ hK.toIsFilter)
  have hNK : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    Book.extend_mono B.index_top (B.index_lt hα) (isOrdinal_aleph2In.isTransitive _ hα) hG hK
  obtain ⟨x, hx, hxi, h⟩ := exists_unsplit (h _ hK) (hsubK aleph1In_mem) hR hNK
    ⟨hH, hHO, hdir, hgen⟩
  obtain ⟨A, hA, h1, h2⟩ := hFu x hx hxi
  refine h A ?_ (hFs A hA).1 h1 h2
  exact Book.stage_mono (B.index_lt hα) (B.index_lt hγ)
    ((isOrdinal_aleph2In.mem hα).isTransitive _ hγα) hK hKγ (hFγ A hA)

/-- **The iteration.** The model `M` is an extension of `M₀` by `ℵ₁` Cohen reals, with the data `d`
of the corresponding escaping sequence. In the last model `𝔟 = ℵ₁ < 𝔰`. If the parameter `s` is
false, then the iteration preserves all Souslin trees; if it is true, then all of them are used. -/
theorem exists_book {M₀ M : CTM.{u}} {d : EscapeData.{u}} (h : CohenStart M₀ M d) (s : Prop) :
    ∃ B : Book M, B.Ready d d.questions s ∧ ∀ G (hG : IsGeneric (B.poset B.index_top) G),
      BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      (¬ s → ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
        IsBinarySouslinTreeIn (M.extend _ hG).carrier T) := by
  have hd := h.data
  have hW := h.index
  have h1 := aleph1In_mem (M := M.carrier)
  obtain ⟨j, hj, hJ⟩ := h.join
  obtain ⟨A, hA, hAu, hinc, hdown, hmono, T, hT, hTf, hAT⟩ := exists_labelled_family
    (gchIn_implies_chIn h.gch) hd hW (fun x hx ↦ by
      rw [h.points] at hx
      exact isFunction_of_isFunc (mem_cantorRealsIn.mp hx).2) h.escapes h.isCountableIn_finite
  obtain ⟨B, hRet, hB, hBl⟩ := exists_iteration h.sub h.gch hd hW h.labels h.finite
    h.questions_mem s hA hinc hdown hmono
  -- the family stays unbounded at each stage, so that the stages are as desired
  have hunb := unbounded_extend (B := B) hd hW hj hJ h.zero_finite h.isCountableIn_questions hA hinc
    (fun β hβ K hK ↦ by
      rcases hB β hβ with h | h
      · obtain ⟨c, hc, e, he, -, h⟩ := h K hK
        exact h.elim (fun h ↦ .inl ⟨c, hc, e, he, h.1⟩) fun h ↦ .inr (.inl (hW ▸ h.2))
      · exact .inr (.inr fun hu ↦ (h K hK hu).keep)) hAu
  refine ⟨B, h.ready h.questions_mem hRet, fun G hG ↦ ⟨boundingNumberEqAleph1In
    (subset_genericExtension _ hG.one_mem)
      (ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG)
      ((hunb _ B.index_top G hG).unbounded h.zero_label h.zero_finite) hT hTf hAT,
    not_splitting (Q := {∅})
      (A := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
        (fun γ hγ ↦ ?_) hG, fun hs T hT hST ↦ ?_⟩⟩
  · obtain ⟨α, hα, hγα, h⟩ := hBl γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (h K hK (hunb _ (B.index_lt hα) K hK)).stage⟩
  · refine fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
      (fun β hβ hg K hK ↦ ?_) B.index_top hG hT hST
    rcases hB β hβ with h | h
    · obtain ⟨c, hc, e, he, -, h⟩ := h K hK
      obtain ⟨hL, hC⟩ := h.resolve_right fun h ↦ hs h.1
      have hcf := hL.colour
      rw [hW] at hcf hC
      exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc hcf hC
    · exact (h K hK (hunb _ (B.index_lt hβ) K hK)).stage.isSigmaCentredIn rfl rfl

/-- There is a model with an uncountable `Q`-set in which `𝔟 = ℵ₁`, `𝔰, cov(ℳ) > ℵ₁` and
`2^ℵ₀ = 2^ℵ₁ = ℵ₂`. The argument says whether there are no Souslin trees. -/
theorem exists_ctm_qset_largeSplitting (sh : Prop) : ∃ N : CTM.{u},
    ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
    ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
    BoundingNumberEqAleph1In N.carrier ∧ ¬ SplittingNumberEqAleph1In N.carrier ∧
    (sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) := by
  obtain ⟨M₀, hGCH, T, hT, hST, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨M, d, h, hTree⟩ := exists_cohenStart M₀ hGCH
  obtain ⟨B, hr, hB⟩ := exists_book h sh
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  obtain ⟨hc, hp⟩ := hr.cardinals h.gch hG
  obtain ⟨hb, hs, hK⟩ := hB G hG
  exact ⟨_, hc, hp, h.existsQSetIn hr hG, hr.not_meagreCoveringEqAleph1In hG, hb, hs,
    fun hs ↦ hr.not_existsBinarySouslinTreeIn hs h.isCountableIn_questions hG,
    fun h' ↦ by_contra fun hs ↦ h' ⟨T, subset_genericExtension _ hG.one_mem (h.sub hT),
      hK hs T (h.sub hT) (hTree T hT hST)⟩⟩

end CanjarQSet

open UniverseProfile

/-- `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠` and an uncountable `Q`-set. The
argument says whether there are no Souslin trees. -/
theorem UniverseProfile.realised_qset_largeSplitting (sh : Bool) :
    (withQSet false false true true true false false sh).Realised.{u} := by
  obtain ⟨N, hc, hp, hQ, hcov, hb, hs, hT⟩ := CanjarQSet.exists_ctm_qset_largeSplitting.{u} sh
  refine realised_withQSet N ?_ hT hQ (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb)
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withQSet, withTree, *]

/-- `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and a Souslin tree. -/
theorem UniverseProfile.realised_qset_largeSplitting_tree :
    (withQSet false false true true true false false false).Realised.{u} :=
  realised_qset_largeSplitting false

/-- `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and no Souslin
trees. -/
theorem UniverseProfile.realised_qset_largeSplitting_noTree :
    (withQSet false false true true true false false true).Realised.{u} :=
  realised_qset_largeSplitting true

end TopologyByExample.Forcing
