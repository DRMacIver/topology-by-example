/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Schedule
public import TopologyByExample.Forcing.FreeQSet.Rows
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.FreeQSet.Separation
import TopologyByExample.Forcing.HereditaryRows.StageFilters
import TopologyByExample.Forcing.Iteration.FiniteSupport.LateNames
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.SouslinFree.Model

/-!
# An uncountable Q-set in the final model

A request is a relation on the first uncountable ordinal. Take a nice name and
schedule it after its support. The positive promises give a relatively `F_σ` set
among all the reals of that stage. Its trace on the first sequence is the
requested subset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {R₀ T : ZFSet.{u}}

private theorem Separates.stage (h : Separates B T) (hG : IsGeneric (B.poset B.index_top) G)
    {S : ZFSet.{u}} (hs : S ∈ (M.extend _ hG).carrier)
    (hsub : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, α ≠ ∅ ∧
      ∃ hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α),
        S ∈ (M.extend _ hK).carrier ∧ ∃ e ∈ (M.extend _ hK).carrier,
          Copy (M.extend _ hK).carrier (target (M.extend _ hK).carrier T
            (genericSet (B.poset (B.index_lt hα)) (B.res G α)) S) (B.rel hα (B.res G α)) e := by
  obtain ⟨F, hf, -, hv⟩ := (fsFrame M.carrier).exists_name_of_subset B.mem B.func B.index_top
    (B.hasCCC B.index_top) hG hs hsub
  obtain ⟨β, hβ, hb⟩ := fsNicePreorder_support_bound hf
  obtain ⟨α, hα, hβα, hc⟩ := h F hf β hβ
  have hK := Book.res_generic B.index_top (B.index_lt hα) (isOrdinal_aleph2In.isTransitive _ hα) hG
  have he : B.listed (B.index_lt hα) F (B.res G α) = S :=
    (FilteredBook.evalRel_eq B.mem B.func hα hβ ((isOrdinal_aleph2In.mem hα).isTransitive _ hβα)
      hb hG hK rfl).trans hv
  refine ⟨α, hα, fun e ↦ ZFSet.notMem_empty _ (e ▸ hβα), hK, ?_⟩
  rw [← he]
  exact ⟨B.listed_mem _ hf hK, hc _ hK⟩

/-- The range of the first sequence witnesses an uncountable Q-set. -/
theorem Separates.existsQSetIn (h : Separates B T) (hs : Start M R₀ T)
    (hb : Stages B R₀ T) (hG : IsGeneric (B.poset B.index_top) G) :
    ExistsQSetIn (M.extend _ hG).carrier := by
  obtain ⟨U, hu, hi, hrows⟩ := hs.sequence hb hG
  refine ⟨ran U, ran_mem hu, fun hc ↦ ?_, ran_subset_of_isFunc hi.1, fun A ha _ ↦ ?_⟩
  · refine not_isCountableIn_aleph1In (M := (M.extend _ hG).carrier)
      (isCountableIn_of_injective (R := fun x i ↦ ZFSet.pair i x ∈ U)
        aleph1In_mem (ran_mem hu) hc (by zfdef) (fun i h ↦ ?_)
          (fun _ _ _ _ _ _ ↦ hi.eq_of_pair_mem))
    exact ⟨_, apply_mem_ran_of_isFunc hi.1 h, pair_apply_mem_of_isFunc hi.1 h⟩
  have hw := B.subset_ext B.index_top hG aleph1In_mem
  obtain ⟨α, hα, hn, hK, hr, e, he, hc⟩ :=
    h.stage hG (request_mem hw hu ha) request_subset
  have hm := Book.extend_mono B.index_top (B.index_lt hα) (isOrdinal_aleph2In.isTransitive _ hα)
    hG hK
  have ht := target_mem (V := (M.extend _ hK).carrier) (B.subset_ext _ hK hs.table)
    (genericSet_mem_genericExtension _ hK.toIsFilter) hr
  obtain ⟨H, hH, hhw, hz, hd, hh⟩ := Book.exists_stage_filter hG hα (hb.good α hα) hK
  have h₁ := B.aleph1_stage (B.index_lt hα) hK
  rw [← h₁] at hhw hh
  obtain ⟨ℱ, hℱ, hcount, hclosed⟩ := hc.closedSets he ht ZFSet.sep_subset hm hH hhw hz hd hh
  have hu' := hrows α hα hn hK
  refine ⟨ℱ, hℱ, hcount, fun x hx ↦ ?_⟩
  have htrace := hu'.trace A hx
  rw [h₁] at htrace
  exact htrace.trans (hclosed x (ran_subset_of_isFunc hu'.func hx))

end TopologyByExample.Forcing.FreeQSet
