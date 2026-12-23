/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.HereditaryRows.Principle
import TopologyByExample.Forcing.HereditaryRows.StageFilters
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.RandomTreeIteration.Reals
import TopologyByExample.Forcing.RandomTreeIteration.Runs
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.TightnessKept.Stems
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.RandomTreeIteration.Model
import all TopologyByExample.Forcing.SouslinFree.Model
import all TopologyByExample.Forcing.Universe.Realised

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
  refine ⟨_, B, hBl, fun α hα ↦ ?_, Book.kept_of_companions hCH hL questions_mem
    isCountableIn_questions hB, fun G hG ↦ ?_⟩
  · obtain ⟨F, -, h⟩ := hB α hα
    exact h.good hCH hL
  · obtain ⟨F, hF, he⟩ := Book.exists_listed_empty M
    refine not_meagreUniformity_and_not_meagreCovering hCH hJ hJi hL (fun γ hγ ↦ ?_) hG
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
  have hW := aleph1In_mem (M := M.carrier)
  have hI := rndBinSeqs_mem (M := M.carrier)
  have hIc := isCountableIn_rndBinSeqs (M := M.carrier)
  have hBq : rndBinSeqs.{u} ⊆ questions := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have hpq : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ⊆ questions :=
    fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  obtain ⟨L, B, hall, hgood, hkept, hmeagre⟩ := exists_iteration M hGCH
  let P := B.poset B.index_top
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hnon, hcov⟩ := hmeagre G hG
  let N := M.extend P hG
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  -- Every earlier stage is a submodel in which the continuum hypothesis holds.
  have hstage {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
      IsGeneric (B.poset (B.index_lt hγ)) (B.res G γ) :=
    Book.res_generic B.index_top (B.index_lt hγ) (isOrdinal_aleph2In.isTransitive _ hγ) hG
  have hcatch {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {r E : ZFSet.{u}}
      (hE : ∀ e ∈ E, e ⊆ questions) (hr : r ∈ (M.extend _ (hstage hγ)).carrier)
      (hEm : E ∈ (M.extend _ (hstage hγ)).carrier)
      (hs : Spined (M.extend _ (hstage hγ)).carrier (aleph1In M.carrier) questions r E)
      (h : Catches (aleph1In M.carrier) r E (M.extend _ (hstage hγ)).carrier) :
      Catches (aleph1In M.carrier) r E N.carrier :=
    Book.catches_extend_kept questions_mem isCountableIn_questions hkept hE (B.index_lt hγ)
      (hstage hγ) hr hEm hs h _ (isOrdinal_aleph2In.isTransitive _ hγ) B.index_top G hG rfl
  have hstage1 {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
      aleph1In (M.extend _ (hstage hγ)).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hγ)) (hstage hγ)
  -- No Souslin tree is left.
  have hST : ¬ ExistsBinarySouslinTreeIn N.carrier :=
    B.not_existsBinarySouslinTreeIn hall hgood questions_mem isCountableIn_questions hG
  have h0 : ∅ ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  obtain ⟨hb, hs⟩ : BoundingNumberEqAleph1In N.carrier ∧ SplittingNumberEqAleph1In N.carrier := by
    obtain ⟨x, hx, hxf, hc⟩ := exists_catches_cones (B.chIn_stage hCH h0 (hstage h0))
    have hKN := Book.extend_mono B.index_top (B.index_lt h0)
      (isOrdinal_aleph2In.isTransitive _ h0) hG (hstage h0)
    have hruns : HasRuns N.carrier x := hasRuns_of_catches
      (N₀ := (M.extend _ (hstage h0)).carrier) fun k hk b hb ↦ by
        have h := hc.runs hk hb
        have hr := runs_mem (aleph1In_mem (M := (M.extend _ (hstage h0)).carrier)) hx
          (trans (trans omega_mem (zfNat_mem_omega 2)) hb)
        rw [hstage1 h0] at h hr
        rw [h1]
        exact hcatch h0 (fun e he ↦ (subset_of_mem_starts he).trans hpq) hr (starts_mem hk)
          (spined_runs.mono_values hpq) h
    have hxf' : ZFSet.IsFunc (aleph1In N.carrier) (cantorRealsIn N.carrier) x := by
      rw [h1, ← hstage1 h0]
      refine ⟨fun z hz ↦ ?_, hxf.2⟩
      obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hxf.1 hz)
      obtain ⟨hy, hyf⟩ := mem_cantorRealsIn.mp hy
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_cantorRealsIn.mpr ⟨hKN hy, hyf⟩⟩
    exact ⟨hruns.boundingNumberEqAleph1In (hKN hx) hxf',
      hruns.splittingNumberEqAleph1In (hKN hx) hxf'⟩
  have hQ : ¬ ExistsQSetIn N.carrier := by
    rintro ⟨X, hX, hXu, hXQ⟩
    obtain ⟨x, hx, hxi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hXu
    have hr := segments_mem (N := N.carrier) aleph1In_mem hx
    have hxf : ZFSet.IsFunc (aleph1In M.carrier) (cantorRealsIn N.carrier) x := by
      rw [← h1]
      refine ⟨fun z hz ↦ ?_, hxi.1.2⟩
      obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hxi.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, hXQ.1 hy⟩
    rw [h1] at hr
    obtain ⟨γ, hγ, h⟩ := Book.exists_stage_forall hG [segments (aleph1In M.carrier) x] fun Y hY ↦ by
      obtain rfl := List.mem_singleton.mp hY
      exact ⟨hr, _, prod_mem hW hI, hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In
        omega_subset_aleph1In hW hI (hasInjectionIn_refl hW)
        (hasInjectionIn_trans hI omega_mem hW hIc
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)), segments_subset⟩
    have hrK := h (hstage hγ) _ (List.mem_singleton.mpr rfl)
    have hKN := Book.extend_mono B.index_top (B.index_lt hγ)
      (isOrdinal_aleph2In.isTransitive _ hγ) hG (hstage hγ)
    have hMK : M.carrier ⊆ (M.extend _ (hstage hγ)).carrier :=
      subset_genericExtension _ (hstage hγ).one_mem
    obtain ⟨A, hA, hAW, hAu, hc⟩ := exists_catches_rowsOff (B.chIn_stage hCH hγ (hstage hγ))
      rndBinSeqs_mem isCountableIn_rndBinSeqs hrK
    rw [hstage1 hγ] at hAW hAu hc
    have h := hcatch hγ (fun e he ↦ (subset_of_mem_rowsOff he).trans hBq) hrK
      (rowsOff_mem (hMK hW) rndBinSeqs_mem hrK hA)
      ((spined_rowsOff (isFunc_of_segments_mem (hMK hW) hxf hrK)).mono_values hBq) hc
    exact Catches.not_isQSetIn hx hxi (hKN hA) (h1.symm ▸ hAW) (h1.symm ▸ hAu) (h1.symm ▸ h) hXQ
  have hnCH : ¬ CHIn N.carrier := mt chIn_implies_meagreCoveringEqAleph1In hcov
  have h2 : HasInjectionIn N.carrier (aleph2In N.carrier) (powersetIn N.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hnCH
  obtain ⟨h3, h4, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  exact ⟨N, hST, hQ, hb, hs, hnon, hcov, ⟨h2, h3⟩, hasInjectionIn_trans
    (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem) h4 h2,
    B.freeOrBoundedIn hall hgood hG⟩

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
