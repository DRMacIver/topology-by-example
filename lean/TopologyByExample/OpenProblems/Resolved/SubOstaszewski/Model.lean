/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.OpenProblems.Resolved.SubOstaszewski.Catalogue
public import TopologyByExample.Forcing.OstaszewskiModels.Guess
public import TopologyByExample.Forcing.OstaszewskiModels.Sentence
import TopologyByExample.Forcing.Examples.CichonCohen
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.QSetIteration.Apply
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.RandomTreeIteration.Runs
import all TopologyByExample.Forcing.RandomTreeIteration.Model
import TopologyByExample.Forcing.SouslinFree.Ground
import all TopologyByExample.Forcing.SouslinFree.Model
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import all TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.OstaszewskiModels.Ground
import TopologyByExample.Forcing.OstaszewskiModels.Limit
import TopologyByExample.Forcing.OstaszewskiModels.TameCatches
import TopologyByExample.Forcing.OstaszewskiModels.TreeBook

/-!
# An Ostaszewski space without Souslin trees

Start from the constructible universe of a countable model and iterate with finite supports in `ω₂`
steps, adding an antichain to every tree order without uncountable chains, and generic sequences
which avoid narrow sets. In the last model there is no Souslin tree. All stages are tame, so the
guessing principle for increasing sequences of finite sets survives. It gives a countably compact
sub-Ostaszewski space.

The long constant runs of a Luzin set survive as well, hence `𝔟 = 𝔰 = ℵ₁`, and there is no
uncountable `Q`-set. The arguments for these two statements follow the ones for the iteration of
Souslin trees with the same poset for the reals.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile Hechler Narrow Runs

/-- There is a model of the guessing principle for finite sets without Souslin trees and without
uncountable `Q`-sets in which `𝔟 = 𝔰 = ℵ₁`, `non(ℳ), cov(ℳ) > ℵ₁` and `2^ℵ₀ = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_guess_noSouslin_noQSet :
    ∃ N : CTM.{u}, ExistsGuessIn N.carrier ∧
      ¬ ExistsBinarySouslinTreeIn N.carrier ∧ ¬ ExistsQSetIn N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ SplittingNumberEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hW := aleph1In_mem (M := M.carrier)
  have hI := rndBinSeqs_mem (M := M.carrier)
  have hIc := isCountableIn_rndBinSeqs (M := M.carrier)
  have hBq : rndBinSeqs.{u} ⊆ questions := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have hpq : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ⊆ questions :=
    fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hΦ := isFins_b3FinSubsetsIn hW
  have hΦM := b3FinSubsetsIn_mem (M := M.carrier) hW
  obtain ⟨B, hstg, hlast⟩ := exists_tree_book M hGCH
  have htame : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K, Runs.Tame (M.extend _ hK).carrier
        (aleph1In M.carrier) (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (B.rel hβ K) :=
    fun β hβ _ ↦ (hstg β hβ).2
  let P := B.poset B.index_top
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hST, hnon, hcov⟩ := hlast G hG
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
    Book.catches_extend_tame hΦM hΦ questions_mem isCountableIn_questions htame hE (B.index_lt hγ)
      (hstage hγ) hr hEm hs h _ (isOrdinal_aleph2In.isTransitive _ hγ) B.index_top G hG rfl
  have hstage1 {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
      aleph1In (M.extend _ (hstage hγ)).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hγ)) (hstage hγ)
  -- The guess of the ground model survives.
  have hguess : ExistsGuessIn N.carrier := by
    obtain ⟨Φ, hΦ₁, S, hS, a, ha, h⟩ := existsGuessIn_of_diamondIn hD
    have he : Φ = b3FinSubsetsIn M.carrier (aleph1In M.carrier) :=
      ZFSet.ext fun y ↦ (h.fins y).trans (hΦ y).symm
    have hMN : M.carrier ⊆ N.carrier := subset_genericExtension _ hG.one_mem
    refine ⟨Φ, hMN hΦ₁, S, hMN hS, a, hMN ha, .of_kept hΦ₁ hS ha h h1 ?_⟩
    exact he ▸ Book.kept_extend hΦM hΦ (b3_hasInjectionIn_finSubsetsIn hW hW isCardinalIn_aleph1In
      omega_subset_aleph1In (hasInjectionIn_refl hW)) htame _ B.index_top G hG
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
  exact ⟨N, hguess, hST, hQ, hb, hs, hnon, hcov, ⟨h2, h3⟩, hasInjectionIn_trans
    (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem) h4 h2⟩

/-- **A model with its profile.** The guessing principle for finite sets holds, there is no Souslin
tree and no uncountable `Q`-set, `𝔰 = 𝔟 = ℵ₁`, `𝔡, cov(ℳ), non(ℳ) > ℵ₁` and
`2^ℵ₀ = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_guess_withoutTree :
    ∃ N : CTM.{u}, (withoutTree false true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsGuessIn N.carrier := by
  obtain ⟨M, hg, hST, hQ, hb, hs, hn, hcov, hc, hp⟩ := exists_ctm_guess_noSouslin_noQSet.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd : ¬ DominatingNumberEqAleph1In M.carrier := fun h ↦ hcov
    (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In h)
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M, holds_of_cell (v := withoutTree false true false true true true false false) ?_
    (by simp [withoutTree, hST]) (by simp [withoutTree, withTree, hQ])
    (UniverseProfile.tower hQ) rfl rfl, hc, hg⟩
  constructor <;> simp [withoutTree, withTree, *]

/-- **It is consistent with ZFC that the guessing principle for finite sets holds and that there is
no Souslin tree.** -/
def escapingGuessNoSouslinConsistent :
    ConsistentWithZFC (EscapingGuess ∧ ¬ SuslinLine.ExistsBinarySouslinTree) where
  sentence := .and escapingGuessSentence (.not existsBinarySouslinTreeSentence)
  isSentence := by
    change max _ _ = 0
    have h : escapingGuessSentence.freeBound = 0 := isSentence_escapingGuessSentence
    rw [h]
    rfl
  faithful := and_congr
    ((satisfies_escapingGuessSentence_iff Set.univ).trans Runs.existsGuessIn_univ_iff)
    (not_congr satisfies_existsBinarySouslinTreeSentence_univ_iff)
  model := by
    obtain ⟨N, hN, -, hg⟩ := exists_ctm_guess_withoutTree.{0}
    exact ⟨N, (satisfies_escapingGuessSentence_iff N.carrier).mpr hg,
      fun h ↦ hN.souslinHypothesis.mp rfl (satisfies_existsBinarySouslinTreeSentence_iff.mp h)⟩

end TopologyByExample.Forcing

namespace TopologyByExample.OpenProblems.SubOstaszewski

open FrontierMined

/-- TBE-OP-4997 follows from the guessing principle for finite sets. -/
theorem op4997_of_escapingGuess (h : EscapingGuess) :
    CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  op4997_of_exists (existsSubOstaszewskiSpace_of_escapingGuess h)

/-- TBE-OP-4864 follows from the guessing principle for finite sets. -/
theorem op4864_of_escapingGuess (h : EscapingGuess) :
    OtherPropsFrontier10T6AndNotCompactAndCountCompact :=
  op4864_of_exists (existsCountablyCompactSubOstaszewskiSpace_of_escapingGuess h)

end TopologyByExample.OpenProblems.SubOstaszewski
