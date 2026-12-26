/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargeMAModel
public import TopologyByExample.Forcing.SmallSplitting.DynamicBook
public import TopologyByExample.Forcing.SmallSplitting.IterationProduct
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.LargeMAModel
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# The iteration of length `ℵ_{ω+1}` as an iteration of an arbitrary length

The finite support iteration of `TopologyByExample.Forcing.Examples.LargeMAModel` has the properties
which are collected in `IterationData.Lawful`.

* `isIterationOrder_lma`: the recursion for the orders of the stages.
* `lmaData`: the iteration as an instance of `IterationData`.
* `lawful_lmaData`: its properties.
* `exists_lma_restricted_book`: bookkeeping for restricted iterands.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel IterationData

section Book

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The validity of a stage is definable. -/
theorem definable3_lmaStageGood : Definable3 M (fun α leα F ↦
    α ∈ lmaLambda M ∧ F ∈ iterNames M (lmaLambda M) ∧ LMAStageGood M α leα F) := by
  have h2 := lmaLambda_mem (M := M)
  have h := (((((b3_pureDelta0_toDefinablePred (M := M) pureDelta0_lmaStageGood.{u}).reindex
    (fun | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 0 | 4 => 1 | 5 => 2 | _ => 3)).spec
      aleph1In_mem).spec (fsDomain_mem h2)).spec lmaCntFuns_mem).spec (empty_mem M)
  refine ((Delta0Pred.mem_const h2 0).toDefinable.and
    ((Delta0Pred.mem_const (iterNames_mem h2) 2).toDefinable.and h)).of_iff fun ρ hρ ↦ ?_
  refine and_congr_right fun hα ↦ and_congr_right fun hF ↦ ?_
  exact (lmaStageGood_iff_raw (trans h2 hα) (isOrdinal_lmaLambda.isTransitive _ hα) hF).symm

/-- The orders of the stages of the iteration of length `ℵ_{ω+1}` satisfy the recursion. -/
theorem isIterationOrder_lma :
    IsIterationOrder M (lmaLambda M) (LMAStageGood M) (lmaIterLe M) where
  mem := lmaLambda_mem
  ord := isOrdinal_lmaLambda
  definable := definable3_lmaStageGood
  graph b hb hf := ⟨_, lmaIterLe_graph_mem hb hf, fun _ ↦ mem_wfRecGraph⟩
  sub b hb hf α hα := (lmaIterPoset M b hb hf α hα).le_subset
  iff b _ _ α hα p q := by
    have h2 := lmaLambda_mem (M := M)
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact mem_lmaIterLe_iff (fun _ h ↦ h) h2
    · exact mem_lmaIterLe_iff (isOrdinal_lmaLambda.isTransitive _ h) (trans h2 h)

/-- **Bookkeeping for restricted iterands.** Let `Acc` be a definable condition on the names at the
stages of the iteration of length `ℵ_{ω+1}`. There is a bookkeeping function such that all
nontrivial stages satisfy `Acc`, and every name which satisfies `Acc` at all late stages is used at
some late stage. -/
theorem exists_lma_restricted_book (hGCH : GCHIn M)
    {Acc : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hAcc : Definable3 M fun α leα F ↦
      α ∈ lmaLambda M ∧ F ∈ iterNames M (lmaLambda M) ∧ Acc α leα F) :
    ∃ book ∈ M, ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book ∧
      (∀ β ∈ lmaLambda M, LMAStageGood M β (lmaIterLe M book β) (apply book β) →
        Acc β (lmaIterLe M book β) (apply book β)) ∧
      ∀ F ∈ lmaNicePreorders M, ∀ α₀ ∈ lmaLambda M,
        (∀ α ∈ lmaLambda M, α₀ ∈ α → Acc α (lmaIterLe M book α) F) →
        ∃ α ∈ lmaLambda M, α₀ ∈ α ∧ apply book α = F := by
  obtain ⟨raw, hraw, hrf, hhit⟩ := lma_exists_bookkeeping_of_gch (M := M) hGCH
  have h1 := aleph1In_mem (M := M)
  have hD := fsDomain_mem (lmaLambda_mem (M := M))
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  have hbf : ZFSet.IsFunc (ZFSet.prod (aleph1In M) (aleph1In M))
      (cntSubsetsIn M (fsDomain M (lmaLambda M))) (b3FBad M) :=
    ⟨fun z hz ↦ by
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mp hy ▸ (mem_cntSubsetsIn hD).mpr
        ⟨empty_mem M, ZFSet.empty_subset _, isCountableIn_empty⟩⟩,
      fun x hx ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩,
        fun y hy ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
  have hb : b3FBad M ∈ iterNames M (lmaLambda M) :=
    (mem_funsIn (prod_mem h1 h1) (cntSubsetsIn_mem hD)).mpr
      ⟨prod_mem (prod_mem h1 h1) (singleton_mem (empty_mem M)), hbf⟩
  obtain ⟨book, hB, hf, hg, hh⟩ := isIterationOrder_lma.exists_restricted_book hb hraw hrf hhit hAcc
  refine ⟨book, hB, hf, fun β hβ hgood ↦ (hg β hβ).resolve_left fun he ↦ ?_, hh⟩
  let P := lmaIterPoset M book hB hf β (ZFSet.mem_insert_of_mem _ hβ)
  rw [he] at hgood
  exact b3_not_fsIsPreorder_fBad P.one_mem_P (P.le_refl ∅ P.one_mem_P) hgood.1

end Book

variable {M : CTM.{u}} {book : ZFSet.{u}}

/-- The iteration of length `ℵ_{ω+1}` with a given bookkeeping function. -/
noncomputable def lmaData (hB : book ∈ M.carrier)
    (hF : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book) :
    IterationData M where
  len := lmaLambda M.carrier
  book := book
  le := lmaIterLe M.carrier book
  Good α F := LMAStageGood M.carrier α (lmaIterLe M.carrier book α) F
  len_mem := by exact lmaLambda_mem
  isOrdinal_len := by exact isOrdinal_lmaLambda
  exists_bound _ h1 h2 h3 := by exact lma_exists_bound_of_hasInjectionIn_aleph1 h1 h2 h3
  book_mem := hB
  book_func := hF
  le_mem _ h := lmaIterLe_mem hB hF h
  le_subset α h := (lmaIterPoset M.carrier book hB hF α h).le_subset
  le_refl α h := (lmaIterPoset M.carrier book hB hF α h).le_refl
  le_trans α h p q r h1 h2 := (lmaIterPoset M.carrier book hB hF α h).le_trans h1 h2
  le_empty α h := (lmaIterPoset M.carrier book hB hF α h).le_one

variable (hB : book ∈ M.carrier)
  (hF : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)

/-- The stages of the two iterations agree. -/
theorem stage_lmaData {α : ZFSet.{u}} (h : (lmaData hB hF).IsStage α) :
    (lmaData hB hF).stage h = lmaIterPoset M.carrier book hB hF α h := rfl

/-- The iteration of length `ℵ_{ω+1}` has the properties of a finite support iteration. -/
theorem lawful_lmaData : (lmaData hB hF).Lawful where
  hasCCC α h := lmaIter_hasCCC M hB hF α h
  good_iff α h F hFN := by
    have hα := ZFSet.mem_insert_of_mem (lmaLambda M.carrier) h
    constructor
    · rintro ⟨hp, hc⟩ K hK
      obtain ⟨h1, h2, h3⟩ := (lmaIter_isPreorder_iff M hB hF hα hFN).mp hp K hK
      refine ⟨h1, h2, h3, fun A hA hAs ha ↦ ?_⟩
      exact (lmaIter_isCCC_iff M hB hF hα hFN hp (lmaIter_hasCCC M hB hF α hα)).mp hc K hK A hA
        ⟨hAs, fun ξ hξ η hη hne ⟨ζ, hζ, h⟩ ↦ ha ξ hξ η hη hne ζ hζ h⟩
    · intro hall
      have hp : FSIsPreorder M.carrier α (lmaIterLe M.carrier book α) F :=
        (lmaIter_isPreorder_iff M hB hF hα hFN).mpr fun K hK ↦
          ⟨(hall K hK).1, (hall K hK).2.1, (hall K hK).2.2.1⟩
      exact ⟨hp, (lmaIter_isCCC_iff M hB hF hα hFN hp (lmaIter_hasCCC M hB hF α hα)).mpr
        fun K hK A hA ha ↦ (hall K hK).2.2.2 A hA ha.1 fun ξ hξ η hη hne ζ hζ h' ↦
          ha.2 ξ hξ η hη hne ⟨ζ, hζ, h'⟩⟩
  compat_of_disjoint α h β hβ p hp q hq hd := by
    rintro ⟨u, hu, h1, h2⟩
    obtain ⟨hw, h3, h4⟩ := lmaIter_limit_amalgamate h hβ hp hq hd hu h1 h2
    exact ⟨_, hw, h3, h4⟩
  compat_succ β hβ hi p hp q hq hdp hdq u hu ζ hζ h1 h2 hg := by
    obtain ⟨hw, h3, h4⟩ := lmaIter_succ_amalgamate hβ hp hq hdp hdq hu hζ h1 h2 hg
    exact ⟨_, hw, h3, h4⟩
  restrict α h β hβ hs G hG := lmaIter_generic_restrict hB hF h hβ hs hG
  extend β hβ K hK p hp := by
    have hpP : p ∈ fsDomain M.carrier β := hK.subset hp
    have hβM := hβ.mem
    exact lmaIter_generic_extend M hB hF (ZFSet.mem_insert _ _) hβ hβ.sub hK
      (fsDomain_mono hβM lmaLambda_mem hβ.sub hpP)
      (by rwa [restrict_eq_self_of_mem_fsDomain hβM hpP])
  extension_subset β hβ K K' hK hK' hi :=
    lmaIter_extend_subset hB hF (ZFSet.mem_insert _ _) hβ hβ.sub hK hK' hi
  support F hFN := lmaNicePreorder_support_bound hFN
  forced F hFN G hG h :=
    lmaIter_condition_ccc_preorder M hB hF hFN hG h.1 h.2.1 h.2.2.1 h.2.2.2
  conditioned F hFN β hβ p hp := lmaIter_conditioned_build M hB hF hFN hβ hp
  filter α h hg G hG K hK hKe := by
    subst hKe
    obtain ⟨H, hH, hs, h0, -, -, hd, hD⟩ := lmaIter_stage_generic_filter M hB hF h hg hG
    exact ⟨H, hH, hs, h0, hd, hD⟩

/-- Being good together with the twist is definable. -/
theorem definable3_lmaTwistGood {M : Set ZFSet.{u}} [TransitiveModel M] {Λ : ZFSet.{u}}
    (hΛ : Λ ∈ M) : Definable3 M (fun α leα F ↦
      α ∈ lmaLambda M ∧ F ∈ iterNames M (lmaLambda M) ∧ LMAStageGood M α leα F ∧
        ∃ F₂ ∈ iterNames M (lmaLambda M), IsTwistName M Λ F F₂ ∧ LMAStageGood M α leα F₂) := by
  have hg := definable3_lmaStageGood (M := M)
  have ht := definable2_isTwistName_of_length (lmaLambda_mem (M := M)) hΛ
  have hd : Definable3 M fun α leα F ↦
      (α ∈ lmaLambda M ∧ F ∈ iterNames M (lmaLambda M) ∧ LMAStageGood M α leα F) ∧
      ∃ F₂ ∈ M, (F ∈ iterNames M (lmaLambda M) ∧ F₂ ∈ iterNames M (lmaLambda M) ∧
        IsTwistName M Λ F F₂) ∧
        (α ∈ lmaLambda M ∧ F₂ ∈ iterNames M (lmaLambda M) ∧ LMAStageGood M α leα F₂) := by
    have h0 := empty_mem M
    zfdef [hg, ht]
  refine hd.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨⟨hα, hF, h⟩, F₂, -, ⟨-, h2, ht⟩, -, -, h'⟩
    exact ⟨hα, hF, h, F₂, h2, ht, h'⟩
  · rintro ⟨hα, hF, h, F₂, h2, ht, h'⟩
    exact ⟨⟨hα, hF, h⟩, F₂, trans (iterNames_mem lmaLambda_mem) h2, ⟨hF, h2, ht⟩, hα, h2, h'⟩

end TopologyByExample.Forcing.CoherentTree
