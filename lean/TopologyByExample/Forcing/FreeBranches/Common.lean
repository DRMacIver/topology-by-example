/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Chains
public import TopologyByExample.Forcing.FreeBranches.Embeds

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

variable {M : CTM.{u}} {I D S i c γ : ZFSet.{u}} {hI : I ∈ M.carrier} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "F" => finSubsetsIn M.carrier (aleph1In M.carrier)

private theorem fresh (hg : IsGeneric (prep hI) G) (hr : Ranked I W) (hi : i ∈ I)
    (hd : Codes W F S i) (ht : Thin M.carrier S) (hc : c ∈ F) (hγ : γ ∈ W) :
    ∃ z ∈ i, γ ∈ fst z ∧ At (trace hI G) i z (fst z) ∧ ∀ a ∈ c, ZFSet.pair a (fst z) ∉ S := by
  have hw := aleph1In_mem (M := M.carrier)
  have hcv := mem_of_mem_finSubsetsIn hw hc
  have hiV := trans hI hi
  have hgv := trans hw hγ
  have hS := ht.mem
  let Q (q : ZFSet.{u}) := ∃ z ∈ i, γ ∈ fst z ∧ At q i z (fst z) ∧
    ∀ a ∈ c, ZFSet.pair a (fst z) ∉ S
  have hQ : Definable1 M.carrier Q := by
    unfold Q At
    zfdef [definable_fst (V := M.carrier)] <;> exact fun _ h ↦ fst_mem h
  obtain ⟨q, hq, z, hz, hz', ha, ht'⟩ := hg.meets_of_refinements hQ fun p hp ↦ by
    obtain ⟨δ, hδ, hb⟩ := bound hr (hg.subset hp)
    obtain ⟨α, hα, h₁, h₂⟩ := exists_mem_aleph1In_above hγ hδ
    obtain ⟨β, hβ, hl, hav⟩ := ht.above c hcv
      ((finitePartIn_iff hcv).mpr ((mem_finSubsetsIn_iff hw).mp hc)) α hα
    obtain ⟨z, hz, rfl⟩ := hd.2 β hβ
    obtain ⟨r, he, hr⟩ := extend (hg.subset hp) hi hz hβ hb (mem_aleph1In_trans hβ h₂ hl)
    exact ⟨r, he.mem_left, he, z, hz, mem_aleph1In_trans hβ h₁ hl, hr, hav⟩
  exact ⟨z, hz, hz', (mem_trace hg).mpr ⟨q, hq, ha⟩, ht'⟩

/-- Each old relation has the required partial map into the common relation. -/
theorem embeds (hg : IsGeneric (prep hI) G) (hr : Ranked I W) (hi : i ∈ I)
    (hd : Codes W F S i) (ht : Thin M.carrier S) :
    Embeds (M.extend _ hg).carrier S (graph W (trace hI G) i) (rel W I (trace hI G)) := by
  have he := countablyClosed_aleph1In_eq M _ (closed hI) hg
  have H := systems_generic hg
  have hw := aleph1In_mem (M := M.carrier)
  have ho := isOrdinal_aleph1In (M := M.carrier)
  refine ⟨by rw [he]; exact graph_sub, graph_func ho H.coherent,
    graph_step ho H.coherent hd hi, fun t htm htf γ hγ ↦ ?_⟩
  rw [he] at htf hγ ⊢
  let e := graph W (trace hI G) i
  have hc : pre W e t ∈ F := mem_finSubsetsIn_of_finite hw
    (pre_finite ho H.coherent ((finitePartIn_iff htm).mp htf).2) ZFSet.sep_subset
  obtain ⟨z, hz, hl, ha, hv⟩ := fresh hg hr hi hd ht hc hγ
  have hzw := (hd.1 z hz).1
  refine ⟨_, hzw, _, hzw, ha.graph H.records_sub hd, hl, hl, fun x hx h ↦ ?_⟩
  obtain ⟨w, hw, hx', he'⟩ := pull H.records_sub H.coherent hd ha h
  exact hv _ (ZFSet.mem_sep.mpr ⟨(hd.1 w hw).1, x, hx, hx'.graph H.records_sub hd⟩) he'

/-- The relation of all labelled branches is itself thin. -/
theorem common_thin (hg : IsGeneric (prep hI) G) (hd : Indexed W F D I)
    (ht : ∀ S ∈ D, Thin M.carrier S) :
    Thin (M.extend _ hg).carrier (rel W I (trace hI G)) := by
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have he := countablyClosed_aleph1In_eq M _ (closed hI) hg
  refine ⟨rel_mem (hsub aleph1In_mem) (hsub hI) (trace_mem hg),
    fun _ h ↦ by rw [he]; exact rel_sub h, ?_, fun c hm hf γ hγ ↦ ?_⟩
  · rw [he]
    exact fun _ hm hs hb ↦ bounded_countable hg hd ht hm hs hb
  by_cases hn : ∃ i, i ∈ I
  · obtain ⟨i, hi⟩ := hn
    obtain ⟨S, hS, h⟩ := hd.2 i hi
    obtain ⟨_, -, y, hy, -, -, hl, hav⟩ :=
      (embeds hg hd.ranked hi h (ht S hS)).above c hm hf γ hγ
    exact ⟨y, hy, hl, hav⟩
  obtain ⟨y, hy, hl, -⟩ := exists_mem_aleph1In_above hγ hγ
  refine ⟨y, hy, hl, fun x _ h ↦ ?_⟩
  obtain ⟨-, -, -, i, hi, -⟩ := pair_mem_pairSep.mp h
  exact hn ⟨i, hi⟩

/-- After the countably closed preparation, all old thin relations admit
partial embeddings into one thin relation. -/
theorem common_relation (hg : IsGeneric (prep hI) G) (hd : Indexed W F D I)
    (ht : ∀ S ∈ D, Thin M.carrier S) :
    ∃ U, Thin (M.extend _ hg).carrier U ∧
      ∀ S ∈ D, ∃ e ∈ (M.extend _ hg).carrier, Embeds (M.extend _ hg).carrier S e U := by
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  refine ⟨_, common_thin hg hd ht, fun S hS ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := hd.1 S hS
  exact ⟨_, graph_mem (hsub aleph1In_mem) (trace_mem hg) (hsub (trans hI hi)),
    embeds hg hd.ranked hi h (ht S hS)⟩

end TopologyByExample.Forcing.FreeBranches
