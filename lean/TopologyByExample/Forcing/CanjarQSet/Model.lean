/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Stage
public import TopologyByExample.Forcing.CanjarQSet.Book
public import TopologyByExample.Forcing.QSetIteration.Start
public import TopologyByExample.Forcing.TightnessKept.Iterate
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.CanjarQSet.Ground
import TopologyByExample.Forcing.CanjarQSet.Iteration
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.MartinAxiom.CentredColours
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
`non(ℳ)` are also larger than `ℵ₁`. Each iterand is linked, is locally compatible or is a Souslin
tree, so that every increasing `ω₁`-tower has inseparable steps.

If no Souslin trees are used, then all the posets are `σ`-centred, and a Souslin tree of the first
model is preserved.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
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

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} {A I : ZFSet.{u}} {B : Book M} {s : Prop}

/-- An extension by `ℵ₁` Cohen reals satisfying CH has an increasing family
unbounded with labels and bounded pointwise by the corresponding functions. -/
theorem exists_input_of_ch (h : CohenExtension M₀ M d) (hCH : CHIn M.carrier) :
    ∃ A, Input M₀ M d A ∧
    LabelledUnbounded M.carrier (aleph1In M.carrier) A d.Z d.F ∧
    ∃ T ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (omegaFunsIn M.carrier) T ∧ ∀ ξ n v,
      ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
        ξ ∈ aleph1In M.carrier ∧ v ∈ apply (apply T ξ) n := by
  obtain ⟨A, hA, hu, hinc, hdown, hmono, hT⟩ := exists_labelled_family hCH
    h.data h.index (fun x hx ↦ by
      rw [h.points] at hx
      exact isFunction_of_isFunc (mem_cantorRealsIn.mp hx).2) h.escapes h.isCountableIn_finite
  exact ⟨A, ⟨h.sub, h.data, h.index, h.labels, h.finite, hA, hinc, hdown, hmono⟩, hu, hT⟩

/-- An extension by `ℵ₁` Cohen reals has an increasing family which is unbounded with labels and
consists of the sets below `ℵ₁` functions. -/
theorem exists_input (h : CohenStart M₀ M d) : ∃ A, Input M₀ M d A ∧
    LabelledUnbounded M.carrier (aleph1In M.carrier) A d.Z d.F ∧
    ∃ T ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (omegaFunsIn M.carrier) T ∧ ∀ ξ n v,
      ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
        ξ ∈ aleph1In M.carrier ∧ v ∈ apply (apply T ξ) n :=
  exists_input_of_ch h.toCohenExtension (gchIn_implies_chIn h.gch)

/-- Each stage of the iteration has a linked colouring, adds no new reals or keeps the family
unbounded with labels. -/
theorem cases_of_nice_or_compatibleAt (hW : d.W = aleph1In M.carrier) {β : ZFSet.{u}}
    {hβ : β ∈ aleph2In M.carrier}
    (h : (∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      Nice d (finSubsetsIn M.carrier (aleph1In M.carrier)) I s (M.extend _ hK).carrier
        (B.rel hβ K)) ∨ CompatibleAt B d A hβ) (K : Set ZFSet.{u})
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :
    (∃ c ∈ (M.extend _ hK).carrier, ∃ e ∈ (M.extend _ hK).carrier, Linked d (B.rel hβ K) c e) ∨
      Settles (M.extend _ hK).carrier (aleph1In M.carrier) I (B.rel hβ K) ∨
      (LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F →
        Keep (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F (B.rel hβ K)) := by
  rcases h with h | h
  · obtain ⟨c, hc, e, he, -, h⟩ := h K hK
    exact h.elim (fun h ↦ .inl ⟨c, hc, e, he, h.1⟩) fun h ↦ .inr (.inl (hW ▸ h.2))
  · exact .inr (.inr fun hu ↦ ((h K hK).1 hu).keep)

/-- If the iteration uses no Souslin trees and the family is unbounded with labels at a stage, then
the poset used there is `σ`-centred. -/
theorem isSigmaCentredIn_of_nice_or_compatibleAt (hW : d.W = aleph1In M.carrier) (hs : ¬ s)
    {β : ZFSet.{u}} {hβ : β ∈ aleph2In M.carrier}
    (h : (∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      Nice d (finSubsetsIn M.carrier (aleph1In M.carrier)) I s (M.extend _ hK).carrier
        (B.rel hβ K)) ∨ CompatibleAt B d A hβ) (K : Set ZFSet.{u})
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K)
    (hu : LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F)
    (P : ForcingPoset (M.extend _ hK).carrier) (hP : P.P = aleph1In M.carrier)
    (hR : P.le = B.rel hβ K) : IsSigmaCentredIn (M.extend _ hK).carrier P := by
  rcases h with h | h
  · obtain ⟨c, hc, e, he, -, h⟩ := h K hK
    obtain ⟨hL, hC⟩ := h.resolve_right fun h ↦ hs h.1
    have hcf := hL.colour
    rw [hW, ← hP] at hcf
    rw [hW, ← hP, ← hR] at hC
    exact isSigmaCentredIn_of_colours (M := M.carrier) _ (hP ▸ aleph1In_mem) hc hcf hC
  · exact ((h K hK).1 hu).stage.isSigmaCentredIn hP hR

/-- If the family stays unbounded with labels at all stages and labelled stages occur at arbitrarily
late steps, then `𝔟 = ℵ₁ < 𝔰` in the last model. -/
theorem bounding_and_not_splitting (h : CohenExtension M₀ M d) {T : ZFSet.{u}} (hT : T ∈ M.carrier)
    (hTf : ZFSet.IsFunc (aleph1In M.carrier) (omegaFunsIn M.carrier) T)
    (hAT : ∀ ξ n v, ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ξ ∈ aleph1In M.carrier ∧ v ∈ apply (apply T ξ) n)
    (hunb : ∀ α, ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A d.Z d.F)
    (hB : ∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier,
      γ ∈ α ∧ CompatibleAt B d A hα)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  refine ⟨boundingNumberEqAleph1In (subset_genericExtension _ hG.one_mem)
      (ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG)
      ((hunb _ B.index_top G hG).unbounded h.zero_label h.zero_finite) hT hTf hAT,
    not_splitting (Q := {∅})
      (A := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
        (fun γ hγ ↦ ?_) hG⟩
  obtain ⟨α, hα, hγα, h⟩ := hB γ hγ
  exact ⟨α, hα, hγα, fun K hK ↦ ((h K hK).1 (hunb _ (B.index_lt hα) K hK)).stage⟩

/-- **The iteration.** The model `M` is an extension of `M₀` by `ℵ₁` Cohen reals, with the data `d`
of the corresponding escaping sequence. In the last model `𝔟 = ℵ₁ < 𝔰`, and increasing
`ω₁`-towers have inseparable steps. If the parameter `s` is false, then the iteration preserves all
Souslin trees; if it is true, then all of them are used. -/
theorem exists_book_inseparableSteps (h : CohenStart M₀ M d) (s : Prop) :
    ∃ B : Book M, B.Ready d d.questions s ∧ ∀ G (hG : IsGeneric (B.poset B.index_top) G),
      InseparableStepsIn (M.extend _ hG).carrier ∧
      BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      (¬ s → ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
        IsBinarySouslinTreeIn (M.extend _ hG).carrier T) := by
  have hd := h.data
  have hW := h.index
  obtain ⟨j, hj, hJ⟩ := h.join
  obtain ⟨A, hA, hAu, T, hT, hTf, hAT⟩ := exists_input h
  obtain ⟨B, hRet, hB, hBl⟩ := hA.exists_iteration h.gch h.questions_mem s
  -- the family stays unbounded at each stage, so that the stages are as desired
  have hunb := unbounded_extend (B := B) hd hW hj hJ h.zero_finite h.isCountableIn_questions hA.mem
    hA.inc (fun β hβ ↦ cases_of_nice_or_compatibleAt hW (hB β hβ)) hAu
  have hKeeps : B.KeepsSteps d.questions := by
    intro β hβ _ K hK
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hFK := h.isCountableIn_finite.in_larger_model hMK
    rcases hB β hβ with h | h
    · obtain ⟨c, hc, e, he, -, h⟩ := h K hK
      refine h.elim (fun h ↦ .inl ?_) fun h ↦ .inr (.inr (hW ▸ h.2))
      obtain ⟨J, hJ, V, hV, hJc, hL⟩ := h.1.exists_locallyCompatible (hd.mono hMK) hc he hFK
      exact ⟨J, hJ, V, hV, hJc, hW ▸ hL⟩
    · obtain ⟨V, hV, hL⟩ := (h K hK).2
      exact .inl ⟨_, prod_mem (hMK hd.F) (hMK hd.F), V, hV,
        isCountableIn_prod (hMK hd.F) (hMK hd.F) hFK hFK, hL⟩
  refine ⟨B, h.ready h.questions_mem hRet, fun G hG ↦ ?_⟩
  obtain ⟨hb, hs⟩ := bounding_and_not_splitting h.toCohenExtension hT hTf hAT hunb hBl hG
  exact ⟨hKeeps.inseparableStepsIn h.questions_mem (omega_injects_labelled hd.F h.zero_finite)
    (gchIn_implies_chIn h.gch) hG, hb, hs, fun hs T hT hST ↦
      fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func (fun β hβ _ K hK ↦
        isSigmaCentredIn_of_nice_or_compatibleAt hW hs (hB β hβ) K hK (hunb _ (B.index_lt hβ) K hK)
          _ rfl rfl) B.index_top hG hT hST⟩

/-- The iteration, without the statement on inseparable steps. -/
theorem exists_book (h : CohenStart M₀ M d) (s : Prop) :
    ∃ B : Book M, B.Ready d d.questions s ∧ ∀ G (hG : IsGeneric (B.poset B.index_top) G),
      BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      (¬ s → ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
        IsBinarySouslinTreeIn (M.extend _ hG).carrier T) := by
  obtain ⟨B, hr, hB⟩ := exists_book_inseparableSteps h s
  exact ⟨B, hr, fun G hG ↦ (hB G hG).2⟩

/-- There is a model with an uncountable `Q`-set in which `𝔟 = ℵ₁`, `𝔰, cov(ℳ) > ℵ₁`,
`2^ℵ₀ = 2^ℵ₁ = ℵ₂` and increasing `ω₁`-towers have inseparable steps. The argument says whether
there are no Souslin trees. -/
theorem exists_ctm_qset_largeSplitting_inseparableSteps (sh : Prop) : ∃ N : CTM.{u},
    InseparableStepsIn N.carrier ∧
    ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
    ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
    BoundingNumberEqAleph1In N.carrier ∧ ¬ SplittingNumberEqAleph1In N.carrier ∧
    (sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) := by
  obtain ⟨M₀, hGCH, T, hT, hST, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨M, d, h, hTree⟩ := exists_cohenStart M₀ hGCH
  obtain ⟨B, hr, hB⟩ := exists_book_inseparableSteps h sh
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  obtain ⟨hc, hp⟩ := hr.cardinals h.gch hG
  obtain ⟨hi, hb, hs, hK⟩ := hB G hG
  exact ⟨_, hi, hc, hp, h.existsQSetIn hr hG, hr.not_meagreCoveringEqAleph1In hG, hb, hs,
    fun hs ↦ hr.not_existsBinarySouslinTreeIn hs h.isCountableIn_questions hG,
    fun h' ↦ by_contra fun hs ↦ h' ⟨T, subset_genericExtension _ hG.one_mem (h.sub hT),
      hK hs T (h.sub hT) (hTree T hT hST)⟩⟩

/-- There is a model with an uncountable `Q`-set in which `𝔟 = ℵ₁`, `𝔰, cov(ℳ) > ℵ₁` and
`2^ℵ₀ = 2^ℵ₁ = ℵ₂`. The argument says whether there are no Souslin trees. -/
theorem exists_ctm_qset_largeSplitting (sh : Prop) : ∃ N : CTM.{u},
    ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
    ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
    BoundingNumberEqAleph1In N.carrier ∧ ¬ SplittingNumberEqAleph1In N.carrier ∧
    (sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) := by
  obtain ⟨N, -, h⟩ := exists_ctm_qset_largeSplitting_inseparableSteps.{u} sh
  exact ⟨N, h⟩

/-- The profile of a model with an uncountable `Q`-set in which `𝔟 = ℵ₁` and `𝔰, cov(ℳ) > ℵ₁`. -/
theorem holds_largeSplitting {N : CTM.{u}} {sh : Bool}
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

open UniverseProfile

/-- `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠` and an uncountable `Q`-set. The
argument says whether there are no Souslin trees. -/
theorem UniverseProfile.realised_qset_largeSplitting (sh : Bool) :
    (withQSet false false true true true false false sh).Realised.{u} := by
  obtain ⟨N, hc, -, hQ, hcov, hb, hs, hT⟩ := CanjarQSet.exists_ctm_qset_largeSplitting.{u} sh
  exact ⟨N, CanjarQSet.holds_largeSplitting hc hQ hcov hb hs hT⟩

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
