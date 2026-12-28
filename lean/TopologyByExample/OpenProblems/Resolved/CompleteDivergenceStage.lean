/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceSelect
public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceBook
import TopologyByExample.Forcing.Iteration.FiniteSupport.FinalModel

/-!
# The promise stages in a finite-support book

A. Dow's *Compact C-closed spaces need not be sequential* uses a promise order depending
on the preceding splitting data. It suffices that the comparison is a promise order in
each prefix extension. The bound and its codes may depend on that extension.
We verify the stage is used and supplies
an almost homogeneous set of exits in the final extension.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Promise

open TopologyByExample.Forcing TransitiveModel

variable {M : CTM.{u}} {B : Book M} {d e α Y R : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The promise order for a request can depend on the earlier generic,
including the choice of the bound on the selected exits. -/
def Uses (B : Book M) (hα : α ∈ aleph2In M.carrier) : Prop :=
  ∀ K, IsGeneric (B.poset (B.index_lt hα)) K → ∃ d ∈ aleph1In M.carrier,
    ∃ e, Codes M.carrier (aleph1In M.carrier) d e ∧ ∃ R, Order e (B.rel hα K) R

/-- This slot really uses its indicated order. -/
theorem good (hα : α ∈ aleph2In M.carrier) (hl : Uses B hα) :
    B.Good α := by
  let hi := B.index_lt hα
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier B.f α) (apply B.f α) := by
    refine (fsIter_isPreorder_iff M B.mem B.func hi (B.name_mem hα)).mpr fun K hK ↦ ?_
    obtain ⟨_, -, _, h, _, hR⟩ := hl K hK
    obtain ⟨hr, ht, hm⟩ := order_laws h hR
    refine ⟨hr, ht, ?_⟩
    intro p q r hpq hqr
    obtain ⟨hp, hq, -⟩ := mem_fsEvalRel.mp hpq
    exact hm p hp q hq r (mem_fsEvalRel.mp hqr).2.1 hpq hqr
  have hc := fsIter_hasCCC M B.mem B.func α hi
  refine ⟨hpre, (fsIter_isCCC_iff M B.mem B.func hi (B.name_mem hα) hpre hc).mpr
    fun K hK ↦ ?_⟩
  obtain ⟨d, hd, _, h, _, hR⟩ := hl K hK
  have hs := subset_genericExtension (B.poset hi) hK.one_mem
  have hd' := trans aleph1In_mem hd
  have hw : d ∈ aleph1In (M.extend _ hK).carrier := by
    rw [ccc_aleph1In_eq M _ hc hK]
    exact hd
  exact ccc (fsStagePoset M B.mem B.func hi (B.name_mem hα) hpre hK)
    (h.lift aleph1In_mem hd' hs) (isCountableIn_of_mem_aleph1In hw) (hs hd') hR

/-- A bounded positive family already in the preceding model has an infinite
almost homogeneous subset in the final model. -/
theorem final_selection (hα : α ∈ aleph2In M.carrier) (hd : d ∈ aleph1In M.carrier)
    (h : Codes M.carrier (aleph1In M.carrier) d e)
    (hl : Uses B hα)
    (hG : IsGeneric (B.poset B.index_top) G)
    (hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α))
    (hR : Order e (B.rel hα (B.res G α)) R) (hf : ∀ i ∈ d, ZFSet.pair i i ∉ R)
    (hy : Y ∈ (M.extend _ hK).carrier) (hys : Y ⊆ d)
    (hpos : Positive (M.extend _ hK).carrier (aleph1In M.carrier) R Y) :
    ∃ Z ∈ (M.extend _ hG).carrier, Z ⊆ Y ∧ ¬IsFiniteIn (M.extend _ hG).carrier Z ∧
      ∀ j ∈ aleph1In M.carrier, ∃ s ∈ finSubsetsIn (M.extend _ hG).carrier d,
        ∀ i ∈ Z, i ∉ s → ZFSet.pair i j ∈ R := by
  obtain ⟨H, hH, hs, -, -, hdir, hmeet⟩ :=
    fsIter_stage_generic_filter M B.mem B.func hα (good hα hl) hG
  have hg : Generic (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα (B.res G α)) H :=
    ⟨hs, hdir, hmeet⟩
  have hw : M.carrier ⊆ (M.extend _ hK).carrier :=
    subset_genericExtension (B.poset (B.index_lt hα)) hK.one_mem
  have hd' := trans aleph1In_mem hd
  exact select (h.lift aleph1In_mem hd' hw) (hw aleph1In_mem) (hw hd')
    (isOrdinal_aleph1In.isTransitive _ hd) hR hf hg hy hys hpos
    (Book.extend_mono B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα)) hG hK) hH

end TopologyByExample.OpenProblems.Resolved.Dow.Promise
