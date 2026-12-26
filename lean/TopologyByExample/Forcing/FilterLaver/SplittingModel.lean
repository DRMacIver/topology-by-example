/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.DiamondStat
public import TopologyByExample.Forcing.HechlerQSet.Preserve
public import TopologyByExample.Forcing.HechlerQSet.Separate
public import TopologyByExample.Forcing.SouslinExtension.Profile
public import TopologyByExample.Forcing.TightnessKept.Stems
public import TopologyByExample.Forcing.FilterLaver.Internal
public import TopologyByExample.Forcing.FilterLaver.Poset
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.HechlerQSet.Slim
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.FilterLaver.Filled
import TopologyByExample.Forcing.FilterLaver.Step
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Ground
import all TopologyByExample.Forcing.HechlerIteration.Preserve
import all TopologyByExample.Forcing.HechlerSouslin.Model

/-!
# Filled sequential families with a small splitting number and a `Q`-set

Start with a model of GCH and the diamond principle for stationary systems. Iterate Hechler
forcing, the posets which avoid the ideals given by subsets of a fixed set of `ℵ₁` reals, and the
filter-Laver posets of the sequential families. An eventually splitting sequence of the ground model
survives. In the final model every sequential family of `ℵ₁` sets of natural numbers has an infinite
pseudo-intersection, there is an uncountable `Q`-set, `𝔰 = ℵ₁`, and `𝔟` and `cov(ℳ)` are greater
than `ℵ₁`. All these iterands are `σ`-centred, so a Souslin tree of the ground model survives. If
ccc posets with countable traces are also used, then the final model has no Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterLaver

open TransitiveModel Hechler

/-- An eventually splitting sequence of the ground model remains eventually splitting at every
stage of a finite support iteration of copies of Hechler forcing, posets which avoid an ideal,
filter-Laver posets of sequential families, and ccc posets with countable traces. -/
theorem eventuallySplits_iteration (M : CTM.{u}) {book A : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hA : A ∈ M.carrier) (h0 : EventuallySplits M.carrier A (aleph1In M.carrier))
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) ∧
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
        CountableTraces (aleph1In M.carrier)
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)) ∨
        (∃ e ∈ (M.extend _ hK).carrier, Hechler.IsCopy (M.extend _ hK).carrier
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
          (aleph1In M.carrier) e) ∨
        (∃ X ∈ (M.extend _ hK).carrier, ∃ S ∈ (M.extend _ hK).carrier,
          ∃ e ∈ (M.extend _ hK).carrier, Avoid.IsCopy (Avoid.small (M.extend _ hK).carrier X S)
            (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
            (aleph1In M.carrier) e) ∨
        ∃ v ∈ (M.extend _ hK).carrier,
          IsSequentialIn (M.extend _ hK).carrier (aleph1In M.carrier) v ∧
          ∃ e ∈ (M.extend _ hK).carrier,
            Avoid.IsCopy (null (M.extend _ hK).carrier (aleph1In M.carrier) v)
              (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
              (aleph1In M.carrier) e)
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  induction α using ZFSet.inductionOn generalizing G with
  | h α ih =>
    refine limit M hb hbf hA h0 hα (fun β hβα hδ K hK ↦ ?_) hG
    have hβ := FSCond.stage_sub hα hβα
    have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
    have hL := fsIter_generic_restrict hb hbf hδ hβ' (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK
    have hO := subset_genericExtension (FSBook.before M hb hbf hβ) hL.one_mem
      (aleph1In_mem (M := M.carrier))
    rcases (hbook β hβ).2 _ hL with ht | ⟨e, he, hc⟩ | ⟨X, hX, S, hS, e, he, hc⟩ |
      ⟨v, hv, hs, e, he, hc⟩
    · exact eventuallySplits_of_countableTraces M (B := ⟨book, hb, hbf⟩) hA hβ (hbook β hβ).1
        hK hL ht (ih β hβα hβ' _ hL)
    · exact step M hb hbf hA hβ hδ (hbook β hβ).1 hK hL he hc (ih β hβα hβ' _ hL)
    · exact Avoid.step_of_test_sets M hb hbf hA hβ hδ (hbook β hβ).1 hK hL rfl (fun _ ↦ hc.refl)
        (fun _ ↦ hc.le_zero) (fun _ hn _ hnm hpm hnp _ hex ↦ Avoid.exists_test_sets hc hX hS hO he
          hn hnm hpm hnp ZFSet.sep_subset hex) (ih β hβα hβ' _ hL)
    · exact Avoid.step_of_test_sets M hb hbf hA hβ hδ (hbook β hβ).1 hK hL rfl (fun _ ↦ hc.refl)
        (fun _ ↦ hc.le_zero) (fun _ hn _ hnm hpm hnp _ hex ↦ exists_test_sets hc hs hO hv
          ⟨∅, omega_subset_aleph1In ZFSet.omega_zero⟩ hO he hn hnm hpm hnp ZFSet.sep_subset hex)
        (ih β hβα hβ' _ hL)

/-- The iteration, with or without the ccc posets with countable traces, whose final model fills all
sequential families and has an uncountable `Q`-set and `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`. The iterands are
described by `Book.UsesStems`. -/
theorem exists_filled_splitting_extension (s : Prop) (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (hD : DiamondStatIn M.carrier) (hT : ExistsBinarySouslinTreeIn M.carrier) :
    ∃ (B : Book M) (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G), B.UsesStems ∧
      SequentialFamiliesFilledIn (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧ ExistsQSetIn (M.extend _ hG).carrier ∧
      (s ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨A, hA, hs⟩ := exists_eventuallySplits hCH
  obtain ⟨x, i, B, hB⟩ := Avoid.exists_codes (N := M.carrier)
  obtain ⟨Λ, hΛ, hspec⟩ := Hechler.exists_property.{u}
  obtain ⟨b, hb, hbf, hbook', hhit, hcof, -, hsep, hstat⟩ := exists_filter_book M hGCH hD
    (Avoid.pureFormula_slimIf s) (empty_mem M.carrier) (fun T R h ↦ h.2.refl) hB.B_mem hΛ
    Hechler.FS_mem fun N _ hCH ↦
      let ⟨R, hR, hRs, h⟩ := Hechler.exists_isCopy hCH
      ⟨R, hR, hRs, (hspec _ _ _).mpr h⟩
  have hbook (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) :
      FSBook.Always M hb hbf (Avoid.SlimIf s) ∅ (apply b α) hα ∨
        Hechler.AlwaysCopy M hb hbf (apply b α) hα ∨
        (∃ F₀ ∈ fsNicePreorders M.carrier, Avoid.AlwaysCopy M hb hbf B F₀ (apply b α) hα) ∨
        ∃ F₀ ∈ fsNicePreorders M.carrier, AlwaysFits M hb hbf F₀ (apply b α) hα := by
    rcases hbook' α hα with h | h | h | h | h
    exacts [.inl h, .inr (.inl h), .inr (.inr (.inl h)),
      .inr (.inl fun K hK ↦ (hspec _ _ _).mp (h K hK)), .inr (.inr (.inr h))]
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := (M.extend P hG).carrier
  have hsN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hsplit := eventuallySplits_iteration M hb hbf hA hs (fun β hβ ↦ by
    have hF := apply_mem_codomain hbf hβ
    rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩ | ⟨F₀, hF₀, h⟩
    · exact ⟨Avoid.stageGood_of_always hb hbf hβ hF h, fun K hK ↦ .inl (h K hK).2.traces⟩
    · exact ⟨(h.stageGood M hb hbf hF).1, fun K hK ↦ .inr (.inl (h K hK))⟩
    · refine ⟨(h.stageGood M hb hbf hB.B_mem hF₀ hF).1, fun K hK ↦ .inr (.inr (.inl ?_))⟩
      have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact ⟨B, hsub hB.B_mem, _, fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀
        (genericSet_mem_genericExtension _ hK.toIsFilter), h K hK⟩
    · refine ⟨(h.stageGood M hb hbf hF₀ hF).1, fun K hK ↦ ?_⟩
      have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      rcases h K hK with ⟨hs, h⟩ | ⟨-, h⟩
      · exact .inr (.inr (.inr ⟨_, fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀
          (genericSet_mem_genericExtension _ hK.toIsFilter), hs, h⟩))
      · exact .inr (.inl h)) _ hκ G hG
  rw [← ccc_aleph1In_eq M P hccc hG] at hsplit
  obtain ⟨hBn, hC⟩ := HechlerSouslin.not_bounding_and_not_meagreCovering M hb hbf hA hs hcof hG
  have hnCH : ¬ CHIn N := fun h ↦ hBn (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn N (aleph2In N) (powersetIn N ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hnCH
  obtain ⟨h0, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  have hU : (⟨b, hb, hbf⟩ : Book M).UsesStems := fun β hβ K hK ↦ by
    have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hBK := hsub hB.B_mem
    rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩ | ⟨F₀, hF₀, h⟩
    · exact .inl (h K hK).2.traces
    · exact .inr (.inl (h K hK))
    · have hS := fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀
        (genericSet_mem_genericExtension _ hK.toIsFilter)
      exact .inr (.inr ⟨_, Avoid.small_mem hBK hS, fun φ hφ ψ hψ ↦ Avoid.union_small hφ hψ,
        h K hK⟩)
    · have hS := fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀
        (genericSet_mem_genericExtension _ hK.toIsFilter)
      rcases h K hK with ⟨hs, h⟩ | ⟨-, h⟩
      · exact .inr (.inr ⟨_, null_mem (hsub aleph1In_mem) hS,
          fun φ hφ ψ hψ ↦ union_null hs hφ hψ, h⟩)
      · exact .inr (.inl h)
  refine ⟨⟨b, hb, hbf⟩, G, hG, hU, sequentialFamiliesFilledIn hGCH ⟨b, hb, hbf⟩ hstat hG, ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2, hsplit.splittingNumberEqAleph1In (hsN hA), hBn, hC,
    Avoid.existsQSetIn M hb hbf hB (fun T R h ↦ h.2.refl) hsep hG,
    fun h ↦ Avoid.not_existsBinarySouslinTreeIn hb hbf h hhit hG, fun h ↦ ?_⟩
  by_contra hns
  obtain ⟨T, hTM, hTS⟩ := hT
  refine h ⟨T, hsN hTM, fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
    (fun β hβ hg K hK ↦ ?_) hκ hG hTM hTS⟩
  have hF := apply_mem_codomain hbf hβ
  rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩ | ⟨F₀, hF₀, h⟩
  · exact (hns (h K hK).1).elim
  · exact (h.stageGood M hb hbf hF).2 K hK
  · exact (h.stageGood M hb hbf hB.B_mem hF₀ hF).2 K hK
  · exact (h.stageGood M hb hbf hF₀ hF).2 K hK

/-- **Filled sequential families with a `Q`-set and `𝔰 = ℵ₁ < 𝔟`.** For each truth value `s` there
is a model of `𝔠 = 2^ℵ₁ = ℵ₂` with an uncountable `Q`-set in which all sequential families of `ℵ₁`
sets of natural numbers have infinite pseudo-intersections, the splitting number is `ℵ₁`, neither
the bounding number nor the covering number of the meagre ideal is `ℵ₁`, and Souslin's hypothesis
has truth value `s`. -/
theorem exists_ctm_filled_splitting_qset (s : Prop) :
    ∃ N : CTM.{u}, SequentialFamiliesFilledIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ SplittingNumberEqAleph1In N.carrier ∧
      ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ExistsQSetIn N.carrier ∧
      (s ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨B, G, hG, -, h⟩ := exists_filled_splitting_extension s M hGCH
    (diamondStatIn_of_satisfies_axL hL) (diamondIn_implies_existsBinarySouslinTreeIn hD)
  exact ⟨_, h⟩

end TopologyByExample.Forcing.FilterLaver
