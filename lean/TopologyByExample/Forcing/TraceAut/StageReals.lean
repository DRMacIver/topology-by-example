/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.PrefixRead
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.TraceAut.TraceCut

/-!
# The sequence of intermediate powersets

The family of all ground tables for subsets of the integers is a single
set in the final extension. Evaluating the tables on successive initial
segments of the filter gives the sequence of intermediate powersets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel Book

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}

local notation "κ" => aleph2In M.carrier

/-- A single function in the extension lists all the earlier stages' sets of reals. -/
theorem exists_stage_reals (hG : IsGeneric (B.poset B.index_top) G) :
    ∃ T ∈ (M.extend _ hG).carrier,
      ZFSet.IsFunc κ (powersetIn (M.extend _ hG).carrier (subsets (M.extend _ hG).carrier)) T ∧
      ∀ β, ∀ hβ : β ∈ κ, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β),
        apply T β = subsets (M.extend _ hK).carrier := by
  let V := (M.extend _ hG).carrier
  let H := genericSet (B.poset B.index_top) G
  have hsub : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have hH : H ∈ V := genericSet_mem_genericExtension _ hG.toIsFilter
  have ht : Diagonal.tables (B.poset B.index_top) ∈ V := hsub Diagonal.tables_mem
  have hm : subsets V ∈ V := subsets_mem
  let F (β A : ZFSet.{u}) := ∀ x ∈ subsets V,
    x ∈ A ↔ ∃ D ∈ Diagonal.tables (B.poset B.index_top), PrefixRead H D β x
  have hd : Definable2 V F := by unfold F PrefixRead; zfdef
  have hs (β) (hβ : β ∈ κ) (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) :
      subsets (M.extend _ hK).carrier ∈ powersetIn V (subsets V) ∧
      F β (subsets (M.extend _ hK).carrier) := by
    have hb := B.subset_of_mem B.index_top hβ
    have he : (M.extend _ hK).carrier ⊆ V := extend_mono B.index_top _ hb hG hK
    exact ⟨(mem_powersetIn hm).mpr ⟨he subsets_mem, subsets_mono he⟩, fun x hx ↦
      mem_subsets_stage_iff B.index_top _ hb hG hK (mem_subsets.mp hx).2⟩
  obtain ⟨T, hT, hf, he⟩ := exists_selector_of_definable (hsub (aleph2In_mem (M := M.carrier)))
    (powersetIn_mem hm) hd fun β hβ ↦ ⟨_, hs β hβ (res_generic B.index_top
      (B.index_lt hβ) (B.subset_of_mem B.index_top hβ) hG)⟩
  refine ⟨T, hT, hf, fun β hβ hK ↦ ZFSet.ext fun x ↦ ?_⟩
  obtain ⟨hr, hb⟩ := hs β hβ hK
  by_cases hx : x ∈ subsets V
  · exact (he β hβ x hx).trans (hb x hx).symm
  exact iff_of_false (fun h ↦ hx (((mem_powersetIn hm).mp (apply_mem_codomain hf hβ)).2 h))
    (fun h ↦ hx (((mem_powersetIn hm).mp hr).2 h))

end TopologyByExample.Forcing.TraceAut
