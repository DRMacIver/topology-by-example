/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.BorelGuesses.Steps
public import TopologyByExample.Forcing.SplittingCompacta.UniverseModels
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.UniversalHechler
import TopologyByExample.Forcing.FiniteHitting.Hechler
import TopologyByExample.Forcing.HechlerIteration.Preserve
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.HechlerSplitting.HechlerOver
import TopologyByExample.Forcing.IndependentSplitting.LastModel
import all TopologyByExample.Forcing.TreeNormality.Reals
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A coded Hechler iteration with dominating reals

Over a model of the continuum hypothesis there is a finite-support iteration of length `ω₂` whose
steps are copies of Hechler forcing with common codes. The reals of each intermediate model are
eventually bounded by one real of the final model.

The construction of the codes is adapted from `Forcing/HechlerSplitting/HechlerModels.lean`, which
was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel Hechler CoherentNormality Book MillerReflect
open TopologyByExample.Forcing.SplittingCompacta TopologyByExample.IndependentSplitting

/-- The set of triples of the codes is countable. -/
private theorem isCountableIn_triples {N : Set ZFSet.{u}} [TransitiveModel N] :
    IsCountableIn N Triples.{u} :=
  have h := isCountableIn_finSeqs_omega (M := N)
  isCountableIn_prod (prod_mem natSeqs_mem natSeqs_mem) omega_mem
    (isCountableIn_prod natSeqs_mem natSeqs_mem h h)
    (hasInjectionIn_of_subset omega_mem fun _ h ↦ h)

/-- The iteration of Hechler forcing with prescribed codes over a model of the continuum
hypothesis. -/
private theorem exists_coded_hechler_book (M : CTM.{u}) (hCH : CHIn M.carrier) :
    ∃ (B : Book M) (C : ZFSet.{u}), B.IsCoded C := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hT := triples_mem (N := M.carrier)
  have hω1 : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_aleph1In
  obtain ⟨J, hJ, hJi⟩ := hasInjectionIn_prod_of_bounds h1 (isCardinalIn_alephNatIn 1) hω1 h1 hT
    (hasInjectionIn_of_subset h1 fun _ h ↦ h)
    (hasInjectionIn_trans hT omega_mem h1 isCountableIn_triples
      (hasInjectionIn_of_subset omega_mem hω1))
  obtain ⟨C, hCd⟩ : ∃ C, C = codeMap (aleph1In M.carrier) J := ⟨_, rfl⟩
  have hC : C ∈ M.carrier := hCd ▸ codeMap_mem h1 hJ
  have hCs : C ⊆ ZFSet.prod Triples (aleph1In M.carrier) := hCd ▸ ZFSet.sep_subset
  have hCt (x : ZFSet.{u}) (hx : x ∈ Triples) : ∃ n ∈ aleph1In M.carrier, ZFSet.pair x n ∈ C :=
    hCd ▸ exists_code hJi hx
  obtain ⟨b, hb, hbf, hbook⟩ := exists_coded_book M hCH hJ hJi
  let B : Book M := ⟨b, hb, hbf⟩
  exact ⟨B, C,
    { mem := hC
      good := fun β hβ ↦ (hbook β hβ).choose
      copy := fun β hβ K hK ↦ by
        obtain ⟨hgood, h⟩ := hbook β hβ
        obtain ⟨-, e, he, hcopy, hcode⟩ := h K hK
        exact ⟨e, he, { hcopy with
          coded := hCd ▸ hcode
          code_sub := hCs
          total_code := hCt
          pre := Book.rel_isPre (B := B) hβ hgood hK }⟩ }⟩

/-- **A coded Hechler iteration.** It has length `ω₂`, its ground model satisfies the continuum
hypothesis, and one real of the final model eventually bounds the reals of a given intermediate
model. -/
theorem exists_coded_iteration :
    ∃ (M : CTM.{u}) (B : Book M) (C : ZFSet.{u}) (G : Set ZFSet.{u})
      (hG : IsGeneric (B.poset B.index_top) G), CHIn M.carrier ∧ B.IsCoded C ∧
      ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), ∃ b ∈ omegaFunsIn (St hG B.index_top),
        ∀ x ∈ omegaFunsIn (St hG (B.index_lt hα)), EventuallyLe x b := by
  obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{u}
  obtain ⟨B, C, hB⟩ := exists_coded_hechler_book M hCH
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  obtain ⟨A, hA, hs⟩ := Hechler.exists_eventuallySplits hCH
  obtain ⟨E, hE, he, he'⟩ := hs.exists_often hA
  refine ⟨M, B, C, G, hG, hCH, hB, fun α hα ↦ ?_⟩
  obtain ⟨⟨b, hb, hd⟩, -⟩ := Hechler.exists_reals M B.mem B.func hα (hB.good α hα)
    (fun K hK ↦ let ⟨e, he, h⟩ := hB.copy α hα K hK; ⟨e, he, h.toIsCopy⟩) hE he he' hG
      (res_gen hG (B.index_lt hα))
  refine ⟨b, ?_, hd⟩
  unfold St
  rw [st_top hG]
  exact hb

assert_standard_axioms exists_coded_iteration

end TopologyByExample.Forcing.UniversalBaire
