/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.DiamondStat
public import TopologyByExample.Forcing.SouslinExtension.Profile
public import TopologyByExample.Forcing.TightnessKept.Stems
public import TopologyByExample.Forcing.TowerQSet.Narrow
public import TopologyByExample.Forcing.FilterLaver.Book
public import TopologyByExample.Forcing.FilterLaver.Internal
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.HechlerQSet.Slim
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.TowerQSet.Splitting
import TopologyByExample.Forcing.FilterLaver.Filled
import TopologyByExample.Forcing.FilterLaver.Step
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerSouslin.Model
import all TopologyByExample.Forcing.TowerQSet.Model

/-!
# Filled sequential families with a small tower number and a `Q`-set

Start with a model of GCH and the diamond principle for stationary systems. Iterate Hechler
forcing, the posets which avoid the ideals given by subsets of a fixed set of `ℵ₁` reals, the
Laver-Prikry posets of ultrafilters chosen for a tower of the ground model, and the filter-Laver
posets of the sequential families. The tower remains a tower. In the final model every sequential
family of `ℵ₁` sets of natural numbers has an infinite pseudo-intersection, there is an uncountable
`Q`-set, `𝔱 = ℵ₁`, and `𝔰`, `𝔟` and `cov(ℳ)` are greater than `ℵ₁`. All these iterands are
`σ`-centred, so a Souslin tree of the ground model survives. If ccc posets with countable traces are
also used, then the final model has no Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterLaver

open TransitiveModel Hechler Tower

/-- An iterand that fits a family is robust when the sequence is narrow. -/
theorem AlwaysFits.robust {M : CTM.{u}} {book A F₀ F α : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    {hα : α ∈ aleph2In M.carrier} (h : AlwaysFits M hb hbf F₀ F hα) (hA : A ∈ M.carrier)
    (hF₀ : F₀ ∈ fsNicePreorders M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (FSBook.before M hb hbf hα) K)
    (hN : Narrow (M.extend _ hK).carrier A (aleph1In M.carrier)) :
    Robust (M.extend _ hK).carrier A (aleph1In M.carrier) (fsEvalRel M.carrier F
      (genericSet (FSBook.before M hb hbf hα) K)) := by
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα)) hK
  have hO := hsub (aleph1In_mem (M := M.carrier))
  have hRO : fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K) ⊆
    ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := ZFSet.sep_subset
  have hS := fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hc := h K hK
  rw [← h1] at hN hc hRO hO h0 ⊢
  rcases hc with ⟨hs, e, he, hc⟩ | ⟨-, e, he, hc⟩
  · exact robust_null hc hs hO hS ⟨_, h0⟩ he (hsub hA) hN hRO
  · exact hN.robust_of_test (hsub hA) fun Neg hn Pos hnm hpm hnp ξ₀ hex ↦
      Hechler.exists_test_sets hc hO he hn hnm hpm hnp hRO hex

/-- The iteration, with or without the ccc posets with countable traces, whose final model fills all
sequential families and has an uncountable `Q`-set and `𝔱 = ℵ₁ < 𝔰, 𝔟, cov(ℳ)`. The iterands are
described by `Book.UsesStems`. -/
theorem exists_filled_extension (s : Prop) (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (hD : DiamondStatIn M.carrier) (hT : ExistsBinarySouslinTreeIn M.carrier) :
    ∃ (B : Book M) (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G), B.UsesStems ∧
      SequentialFamiliesFilledIn (M.extend _ hG).carrier ∧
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
  obtain ⟨Λ, hΛ, hspec⟩ := Tower.exists_property.{u}
  obtain ⟨b, hb, hbf, hbook', hhit, hcof, hcofP', hsep, hstat⟩ := exists_filter_book M hGCH hD
    (Avoid.pureFormula_slimIf s) (empty_mem M.carrier) (fun T R h ↦ h.2.refl) hB.B_mem hΛ
    (pair_mem Hechler.FS_mem hA) fun N _ hCH ↦
      let ⟨R, hR, hRs, h⟩ := exists_prikry hCH A
      ⟨R, hR, hRs, (hspec _ _ _ _).mpr h⟩
  have hbook (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) :
      FSBook.Always M hb hbf (Avoid.SlimIf s) ∅ (apply b α) hα ∨
        Hechler.AlwaysCopy M hb hbf (apply b α) hα ∨
        (∃ F₀ ∈ fsNicePreorders M.carrier, Avoid.AlwaysCopy M hb hbf B F₀ (apply b α) hα) ∨
        AlwaysPrikry M hb hbf A (apply b α) hα ∨
        ∃ F₀ ∈ fsNicePreorders M.carrier, AlwaysFits M hb hbf F₀ (apply b α) hα :=
    (hbook' α hα).imp_right (Or.imp_right (Or.imp_right (Or.imp_left
      fun h K hK ↦ (hspec _ _ _ _).mp (h K hK))))
  have hcofP (α₀ : ZFSet.{u}) (hα₀ : α₀ ∈ aleph2In M.carrier) :
      ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        AlwaysPrikry M hb hbf A (apply b α) hα :=
    let ⟨α, hα, h1, h⟩ := hcofP' α₀ hα₀
    ⟨α, hα, h1, fun K hK ↦ (hspec _ _ _ _).mp (h K hK)⟩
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
    rcases h with h | h | h | ⟨F₀, hF₀, h⟩
    · exact ⟨(h.stageGood M hb hbf hF).1, fun K hK ↦ .inr (robust_stage M hCH hb hbf hA
        hTA.increasing hB.B_mem hβ (.inl h) hK)⟩
    · obtain ⟨F₀, hF₀, h'⟩ := id h
      exact ⟨(h'.stageGood M hb hbf hB.B_mem hF₀ hF).1, fun K hK ↦ .inr (robust_stage M hCH hb hbf
        hA hTA.increasing hB.B_mem hβ (.inr (.inl h)) hK)⟩
    · exact ⟨(AlwaysPrikry.stageGood M hb hbf hF h).1, fun K hK ↦ .inr (robust_stage M hCH hb hbf
        hA hTA.increasing hB.B_mem hβ (.inr (.inr h)) hK)⟩
    · exact ⟨(h.stageGood M hb hbf hF₀ hF).1, fun K hK ↦ .inr (h.robust hb hbf hA hF₀ hK)⟩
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
    rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩ | h | ⟨F₀, hF₀, h⟩
    · exact .inl (h K hK).2.traces
    · exact .inr (.inl (h K hK))
    · have hS := fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀
        (genericSet_mem_genericExtension _ hK.toIsFilter)
      exact .inr (.inr ⟨_, Avoid.small_mem hBK hS, fun φ hφ ψ hψ ↦ Avoid.union_small hφ hψ,
        h K hK⟩)
    · obtain ⟨U, hU, hg, h⟩ := AlwaysPrikry.exists_good M hb hbf hCH h hA hK (hstage β _ K hK)
      exact .inr (.inr ⟨_, dual_mem hU, fun φ hφ ψ hψ ↦ union_dual hg.directed hφ hψ, h⟩)
    · have hS := fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀
        (genericSet_mem_genericExtension _ hK.toIsFilter)
      rcases h K hK with ⟨hs, h⟩ | ⟨-, h⟩
      · exact .inr (.inr ⟨_, null_mem (hsub aleph1In_mem) hS,
          fun φ hφ ψ hψ ↦ union_null hs hφ hψ, h⟩)
      · exact .inr (.inl h)
  refine ⟨⟨b, hb, hbf⟩, G, hG, hU, sequentialFamiliesFilledIn hGCH ⟨b, hb, hbf⟩ hstat hG, ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2, ht, hS, hBn, hC,
    Avoid.existsQSetIn M hb hbf hB (fun T R h ↦ h.2.refl) hsep hG,
    fun h ↦ Avoid.not_existsBinarySouslinTreeIn hb hbf h hhit hG, fun h ↦ ?_⟩
  by_contra hns
  obtain ⟨T, hTM, hTS⟩ := hT
  refine h ⟨T, hsN hTM, fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
    (fun β hβ hg K hK ↦ ?_) hκ hG hTM hTS⟩
  have hF := apply_mem_codomain hbf hβ
  rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩ | h | ⟨F₀, hF₀, h⟩
  · exact (hns (h K hK).1).elim
  · exact (h.stageGood M hb hbf hF).2 K hK
  · exact (h.stageGood M hb hbf hB.B_mem hF₀ hF).2 K hK
  · exact (AlwaysPrikry.stageGood M hb hbf hF h).2 K hK
  · exact (h.stageGood M hb hbf hF₀ hF).2 K hK

/-- **Filled sequential families with a `Q`-set and `𝔱 = ℵ₁ < 𝔰, 𝔟`.** For each truth value `s`
there is a model of `𝔠 = 2^ℵ₁ = ℵ₂` with an uncountable `Q`-set in which all sequential families of
`ℵ₁` sets of natural numbers have infinite pseudo-intersections, the tower number is `ℵ₁`, none of
the splitting number, the bounding number and the covering number of the meagre ideal is `ℵ₁`, and
Souslin's hypothesis has truth value `s`. -/
theorem exists_ctm_filled_tower_qset (s : Prop) :
    ∃ N : CTM.{u}, SequentialFamiliesFilledIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ TowerNumberEqAleph1In N.carrier ∧
      ¬ SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ExistsQSetIn N.carrier ∧
      (s ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨B, G, hG, -, h⟩ := exists_filled_extension s M hGCH (diamondStatIn_of_satisfies_axL hL)
    (diamondIn_implies_existsBinarySouslinTreeIn hD)
  exact ⟨_, h⟩

end TopologyByExample.Forcing.FilterLaver
