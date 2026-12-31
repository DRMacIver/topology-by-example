/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.StageCCC
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SouslinTree
import TopologyByExample.Forcing.Definability.Choice

/-!
# Bookkeeping for the finite support iteration of random forcing

The relation specifying an iterand is definable. Choose a name for each stage and
order where one exists, then use recursion on the stages. For the actual stage
orders CH guarantees the required names. One additional selection gives a single
ground-model sequence of the witnessing enumerations.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) revised the proof using the shared
selectors under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under CH there is a book whose every stage is a valid random iterand. -/
theorem exists_fsRandomBook_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier) :
    ∃ book ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book ∧
      (∀ α ∈ aleph2In M.carrier,
        FSRandomStage M.carrier α (fsIterLe M.carrier book α) (apply book α)) ∧
      (∀ α ∈ aleph2In M.carrier,
        FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α)) := by
  have hNiceM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hp := fsDomain_mem h2M
  have hpp := TransitiveModel.prod_mem hp hp
  obtain ⟨D, hd, hs, hu, he⟩ := exists_definable_pair_selector h2M
    (TransitiveModel.powersetIn_mem hpp) hNiceM definable3_fsRandomStage
  let F₀ := ZFSet.prod (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) {(∅ : ZFSet.{u})}
  have h₀ : F₀ ∈ fsNicePreorders M.carrier := FSBook.empty_nice
  have h₀M := TransitiveModel.trans hNiceM h₀
  let Choose (α l F : ZFSet.{u}) :=
    D α l F ∨ ((∀ G ∈ fsNicePreorders M.carrier, ¬ D α l G) ∧ F = F₀)
  have hc : Definable3 M.carrier Choose := by zfdef [hd]
  have ht : ∀ α ∈ M.carrier, ∀ l ∈ M.carrier,
      ∃! F, F ∈ fsNicePreorders M.carrier ∧ Choose α l F := by
    intro α _ l _
    by_cases h : ∃ F ∈ fsNicePreorders M.carrier, D α l F
    · obtain ⟨F, hF, hD⟩ := h
      refine ⟨F, ⟨hF, .inl hD⟩, fun G hG ↦ ?_⟩
      exact hG.2.elim (fun h ↦ hu α l G F h hD) fun h ↦ (h.1 F hF hD).elim
    · push Not at h
      exact ⟨F₀, ⟨h₀, .inr ⟨h, rfl⟩⟩, fun G hG ↦ (hG.2.resolve_left (h G hG.1)).2⟩
  obtain ⟨book, hBookM, hBookFunc, hbook⟩ := exists_dynamic_fsBook hc ht
  have hAllStage : ∀ α ∈ aleph2In M.carrier,
      FSRandomStage M.carrier α (fsIterLe M.carrier book α) (apply book α) := by
    intro α hα
    rcases hbook α hα with h | ⟨hno, _⟩
    · exact hs _ _ _ h
    let P := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα)
    have hsub : P.P ⊆ fsDomain M.carrier (aleph2In M.carrier) :=
      fsDomain_mono (TransitiveModel.trans h2M hα) h2M (isOrdinal_aleph2In.isTransitive _ hα)
    have hl : P.le ∈ TransitiveModel.powersetIn M.carrier
        (ZFSet.prod (fsDomain M.carrier (aleph2In M.carrier))
          (fsDomain M.carrier (aleph2In M.carrier))) := by
      refine (TransitiveModel.mem_powersetIn hpp).mpr ⟨P.le_mem, fun z hz ↦ ?_⟩
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (P.le_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hsub ha, hsub hb⟩
    obtain ⟨F, hF, hD⟩ := he α hα P.le hl
      (exists_fsRandomStage_of_ch M hCH hBookM hBookFunc hα)
    exact (hno F hF hD).elim
  exact ⟨book, hBookM, hBookFunc, hAllStage, fun α hα2 =>
    fsRandomStage_implies_stageGood M hBookM hBookFunc hα2 (hAllStage α hα2)⟩

/-- Given a bookkeeping function `book` whose every stage satisfies `FSRandomStage`, select inside
`M` a coherent family `eBook : ω₂^M → (ω₁^M → fsRndTreeNames M ω₂^M)` of stage enumerations
witnessing `FSRandomStageWith` at every `α ∈ ω₂^M`. -/
theorem exists_fsRandomEnumBook {book : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hAllStage : ∀ α ∈ aleph2In M,
      FSRandomStage M α (fsIterLe M book α) (apply book α)) :
    ∃ eBook ∈ M,
      ZFSet.IsFunc (aleph2In M)
        (TransitiveModel.funsIn M (aleph1In M) (fsRndTreeNames M (aleph2In M))) eBook ∧
      ∀ α ∈ aleph2In M,
        FSRandomStageWith M α (fsIterLe M book α) (apply book α) (apply eBook α) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  -- All stage enumerations lie in a single set of the ground model.
  have hN2M : fsRndTreeNames M (aleph2In M) ∈ M := fsRndTreeNames_mem h2M
  let EAll := TransitiveModel.funsIn M (aleph1In M) (fsRndTreeNames M (aleph2In M))
  have hEAllM : EAll ∈ M := TransitiveModel.funsIn_mem h1M hN2M
  let leG := wfRecGraph (fsIterStep M book) (insert (aleph2In M) (aleph2In M))
  have hLeGM : leG ∈ M := fsIterLe_graph_mem hBookM hBookFunc
  have hLeG (α) (hα : α ∈ aleph2In M) : apply leG α = fsIterLe M book α :=
    apply_eq_of_mem (isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr
      ⟨α, ZFSet.mem_insert_of_mem _ hα, rfl⟩)
  let Good (α e : ZFSet.{u}) := FSRandomStageWith M α (apply leG α) (apply book α) e
  have hd : Definable2 M Good := definable_fsRandomStageWith (.var 0)
    (.apply (.const hLeGM) (.var 0)) (.apply (.const hBookM) (.var 0)) (.var 1)
  have hex : ∀ α ∈ aleph2In M, ∃ e ∈ EAll, Good α e := by
    intro α hα
    obtain ⟨_, hF, e, he, hf, hs, hi⟩ := hAllStage α hα
    have hsub := fsRndTreeNames_mono (TransitiveModel.trans h2M hα) h2M
      (isOrdinal_aleph2In.isTransitive _ hα)
    refine ⟨e, (TransitiveModel.mem_funsIn h1M hN2M).mpr ⟨he, isFunc_mono hf hsub⟩, ?_⟩
    unfold Good
    rw [hLeG α hα]
    exact ⟨hα, hF, hf, hs, hi⟩
  obtain ⟨eBook, he, hef, hs⟩ := exists_selector_of_definable h2M hEAllM hd hex
  refine ⟨eBook, he, hef, fun α hα ↦ ?_⟩
  rw [← hLeG α hα]
  exact hs α hα

end TopologyByExample.Forcing
