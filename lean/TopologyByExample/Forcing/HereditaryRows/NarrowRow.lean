/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.Principle
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.HereditaryRows.StageFilters
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.RandomTreeIteration.Reals
import TopologyByExample.Forcing.RandomTreeIteration.Runs
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.Universe.Partition

/-!
# Small bounding number, large covering number, and free or bounded sets

Start from a model of the generalised continuum hypothesis and iterate with finite supports in `ω₂`
steps. The stages use all Souslin trees, the posets of finite free sets of all thin relations on
`ω₁`, and the poset of sequences that avoid narrow sets. In the last model there is no Souslin tree,
`cov(ℳ)` and `non(ℳ)` are larger than `ℵ₁`, and for each relation on `ω₁` there is an uncountable
set which is free or all of whose finite subsets have upper bounds. All stages keep the long
constant runs of a sequence of reals, hence `𝔟 = 𝔰 = ℵ₁`, and there is no uncountable `Q`-set.

* `exists_smallBounding_noTree_freeOrBounded`: the profile together with the statement on free or
  bounded sets and `𝔠 = ℵ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel Hechler Narrow

/-- The iteration of Souslin trees, posets of finite free sets, and posets of sequences that avoid
narrow sets. -/
private theorem exists_iteration (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    ∃ (L : ZFSet.{u}) (B : Book M), B.UsesAll questions L ∧
      (∀ α ∈ aleph2In M.carrier, B.Good α) ∧ B.Kept questions ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
        ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
          ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨J, hJ, hJi⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
  have hL : levels J ∈ M.carrier := by
    refine pairSep_mem (((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and ((PureDelta0.ball 2
      (PureDelta0.mem_dom 0 1)).and (PureDelta0.ball_dom 0 (PureDelta0.mem 0 3))))).toDefinable2
        (M := M.carrier) [rndBinSeqs, J] ?_).of_iff fun _ _ ↦ Iff.rfl) omega_mem omega_mem
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨rndBinSeqs_mem, hJ⟩
  obtain ⟨B, hB, hBl⟩ := Book.exists_companion_book M hGCH questions_mem hL
  refine ⟨_, B, hBl, fun α hα ↦ ?_, Book.kept_of_companions hL questions_mem
    isCountableIn_questions hB, fun G hG ↦ ?_⟩
  · obtain ⟨F, -, h⟩ := hB α hα
    exact h.good hL
  · obtain ⟨F, hF, he⟩ := Book.exists_listed_empty M
    refine not_meagreUniformity_and_not_meagreCovering hJ hJi hL (fun γ hγ ↦ ?_) hG
    obtain ⟨α, hα, hγα, h⟩ := hBl F hF γ hγ
    refine ⟨α, hα, hγα, fun K hK ↦ ?_⟩
    have := h K hK
    rw [he] at this
    have := this.exists_narrow
    rwa [B.aleph1_stage (B.index_lt hα) hK] at this

/-- There is a model of Souslin's hypothesis without uncountable `Q`-sets in which `𝔟 = 𝔰 = ℵ₁`,
`non(ℳ), cov(ℳ) > ℵ₁` and `2^ℵ₀ = 2^ℵ₁ = ℵ₂`, and in which each relation on `ω₁` has an uncountable
free or bounded set. -/
private theorem exists_ctm_noSouslin_noQSet_freeOrBounded :
    ∃ N : CTM.{u}, ¬ ExistsBinarySouslinTreeIn N.carrier ∧ ¬ ExistsQSetIn N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ SplittingNumberEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
        FreeOrBoundedIn N.carrier := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨L, B, hall, hgood, hkept, hmeagre⟩ := exists_iteration M hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  obtain ⟨hnon, hcov⟩ := hmeagre G hG
  obtain ⟨hb, hs, hQ⟩ := B.small_of_catches hCH hG fun γ hγ hK r hr E hEm hE hs h ↦
    Book.catches_extend_kept questions_mem isCountableIn_questions hkept hE
      (B.index_lt hγ) hK hr hEm hs h _ (isOrdinal_aleph2In.isTransitive _ hγ) B.index_top G hG rfl
  obtain ⟨hc, hp⟩ := B.cardinals_of_not_meagreCovering hGCH hG hcov
  exact ⟨_, B.not_existsBinarySouslinTreeIn hall hgood questions_mem isCountableIn_questions hG, hQ,
    hb, hs, hnon, hcov, hc, hp, B.freeOrBoundedIn hall hgood hG⟩

/-- **Small bounding and splitting numbers, large covering number, no Souslin tree and no
uncountable `Q`-set, with free or bounded sets.** The numbers `𝔰` and `𝔟` are `ℵ₁`, the numbers `𝔡`,
`cov(ℳ)` and `non(ℳ)` are greater, `𝔠 = 2^ℵ₁ = ℵ₂`, and for each relation on `ω₁` there is an
uncountable set which is free or all of whose finite subsets have upper bounds. -/
theorem exists_smallBounding_noTree_freeOrBounded :
    ∃ N : CTM.{u}, (withoutTree false true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier := by
  obtain ⟨M, hST, hQ, hb, hs, hn, hcov, hc, hp, hF⟩ :=
    exists_ctm_noSouslin_noQSet_freeOrBounded.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd : ¬ DominatingNumberEqAleph1In M.carrier := fun h ↦ hcov
    (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In h)
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hcell : (withoutTree false true false true true true false false).Cell M.carrier := by
    constructor <;> simp [withoutTree, withTree, *]
  exact ⟨M, holds_of_cell hcell (by simp [withoutTree, hST]) (by simp [withoutTree, withTree, hQ])
    (tower hQ) rfl rfl, hc, hF⟩

end TopologyByExample.Forcing.UniverseProfile
