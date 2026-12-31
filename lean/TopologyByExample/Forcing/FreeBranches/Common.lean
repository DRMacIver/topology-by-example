/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Chains
public import TopologyByExample.Forcing.FreeBranches.Maps
public import TopologyByExample.Forcing.FreeBranches.Preserve

/-!
# A common thin relation

The preparation adds a partial increasing map for each old relation.
Given finitely many forbidden labels, their preimages on a branch
form a finite set of old ranks. Extending with a fresh tag avoiding
these ranks gives the required freedom on that branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows FreePoset

variable {M : CTM.{u}} {I D : ZFSet.{u}} {hI : I ∈ M.carrier} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "F" => finSubsetsIn M.carrier (aleph1In M.carrier)

/-- Combine the selected branches. The preparation is generic over the model
in which the branch relations are given, and the resulting relation lives in
a common extension where the capture property and thinness still hold. -/
theorem combine {N V : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel V]
    {inc : M.carrier ⊆ N} (hg : IsGeneric ((prep hI).lift inc) G) (hn : aleph1In N = W)
    (sub : M.carrier ⊆ V) (he : aleph1In V = W) (hr : trace hI G ∈ V)
    {test : ZFSet.{u} → ZFSet.{u} → Prop} (hdef : Definable2 V test) {J : ZFSet.{u}}
    (hj : J ∈ V) (hji : J ⊆ I) (hrk : Ranked I W) (hd : Indexed test W F D J)
    (ht : ∀ S ∈ D, Thin N S ∧ Thin V S) (hcap : Captures V W J (trace hI G)) :
    ∃ U, Thin V U ∧ ∀ S ∈ D, ∃ e ∈ V, Embeds V S e U := by
  have hw := sub aleph1In_mem
  have H := systems_generic hg.of_lift
  have hf := finSubsetsIn_eq_of_subset sub aleph1In_mem
  refine ⟨_, ⟨rel_mem hdef hw hj hr, fun _ h ↦ by rw [he]; exact rel_sub h,
    ?_, fun c hm hfin γ hγ ↦ ?_⟩, fun S hS ↦ ?_⟩
  · rw [he]
    exact fun _ hm hs hb ↦ countable_of_capture he hj hr H.records_sub H.coherent
      (hf.symm ▸ hd) (fun S hS ↦ (ht _ hS).2) hcap hm hs hb
  · by_cases h : ∃ i, i ∈ J
    · obtain ⟨i, hi⟩ := h
      obtain ⟨S, hS, h⟩ := hd.2 i hi
      obtain ⟨_, -, y, hy, -, -, hl, hav⟩ :=
        (embeds hg hrk (hji hi) hi hn he h (ht S hS).1).above c hm hfin γ hγ
      exact ⟨y, hy, hl, hav⟩
    obtain ⟨y, hy, hl, -⟩ := exists_mem_aleph1In_above hγ hγ
    refine ⟨y, hy, hl, fun x _ h' ↦ ?_⟩
    obtain ⟨-, -, -, i, hi, -⟩ := pair_mem_pairSep.mp h'
    exact h ⟨i, hi⟩
  obtain ⟨i, hi, h⟩ := hd.1 S hS
  exact ⟨_, graph_mem hw hr (trans hj hi), embeds hg hrk (hji hi) hi hn he h (ht S hS).1⟩

/-- After the countably closed preparation, all old thin relations admit
partial embeddings into one thin relation. -/
theorem common_relation (hg : IsGeneric (prep hI) G) (hd : Indexed (· ∈ ·) W F D I)
    (ht : ∀ S ∈ D, Thin M.carrier S) :
    ∃ U, Thin (M.extend _ hg).carrier U ∧
      ∀ S ∈ D, ∃ e ∈ (M.extend _ hg).carrier, Embeds (M.extend _ hg).carrier S e U := by
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have he := countablyClosed_aleph1In_eq M _ (closed hI) hg
  refine combine (inc := Set.Subset.rfl) hg rfl hsub he (trace_mem hg) (by zfdef)
    (hsub hI) subset_rfl hd.ranked hd
    (fun S hS ↦ ⟨ht S hS, thin_preserved (closed hI) hg (ht S hS)⟩) ?_
  intro A hA hu hc
  refine capture hg hd.ranked hA (fun γ hγ ↦ ?_) hc
  obtain ⟨a, ha, -, hy, hl⟩ := hu γ hγ
  exact ⟨a, ha, hy, hl⟩

end TopologyByExample.Forcing.FreeBranches
