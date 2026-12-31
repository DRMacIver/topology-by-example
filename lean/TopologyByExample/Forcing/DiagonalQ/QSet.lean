/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Stages
import TopologyByExample.Forcing.DiagonalQ.Reading
import TopologyByExample.Forcing.HechlerQSet.Separate
import TopologyByExample.Forcing.HechlerSplitting.Matched
import TopologyByExample.Forcing.HechlerSplitting.Shift
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Universe.QSet

/-!
# An uncountable Q-set in the final model

Code a proposed subset of the first ground's Cantor reals as the zeroth row of
a relation on the first uncountable ordinal. At a late enough visit to a nice
name for this relation, the identity rows separate the proposed subset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel Book

private theorem code_subset {V : Set ZFSet.{u}} [TransitiveModel V]
    {X O Z a : ZFSet.{u}} (ha : a ∈ V) (hi : IsInjection X O a) (ho : O ∈ V)
    (hz : Z ∈ V) (hs : Z ⊆ X) : ∃ S ∈ V, S ⊆ ZFSet.prod {∅} O ∧
      ∀ x ∈ X, x ∈ Z ↔ ZFSet.pair ∅ (apply a x) ∈ S := by
  have hd : Definable2 V fun _ i ↦ ∃ x ∈ Z, i = apply a x := by zfdef
  refine ⟨_, pairSep_mem hd (singleton_mem (empty_mem _)) ho, ?_, fun x hx ↦ ?_⟩
  · intro z h
    obtain ⟨i, hi, j, hj, rfl, _⟩ := ZFSet.mem_pairSep.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩
  rw [pair_mem_pairSep]
  refine ⟨fun h ↦ ⟨ZFSet.mem_singleton.mpr rfl, apply_mem_codomain hi.1 hx, x, h, rfl⟩, ?_⟩
  rintro ⟨_, _, y, hy, he⟩
  rwa [hi.apply_inj hx (hs hy) he]

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} {p : Plan M₀ M d}
  {B : Book M} {G : Set ZFSet.{u}}

local notation "κ" => aleph2In M.carrier
local notation "X" => cantorRealsIn M₀.carrier

theorem Follows.qSet (h : Follows p B) (hg : IsGeneric (B.poset B.index_top) G) :
    ExistsQSetIn (M.extend _ hg).carrier := by
  have hm : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hm₀ := p.start.sub.trans hm
  have hx₀ := cantorRealsIn_mem (M := M₀.carrier)
  have hw := ccc_aleph1In_eq M _ (B.hasCCC B.index_top) hg
  refine ⟨X, hm₀ hx₀, ?_, ?_, fun Z hz hzx ↦ ?_⟩
  · intro hc
    have hi := (hasInjectionIn_aleph1_of_not_isCountableIn hx₀
      not_isCountableIn_cantorRealsIn).in_larger_model hm₀
    rw [← p.start.aleph1, ← hw] at hi
    exact not_isCountableIn_aleph1In
      (hasInjectionIn_trans aleph1In_mem (hm₀ hx₀) omega_mem hi hc)
  · intro x hx
    obtain ⟨h₁, h₂⟩ := mem_cantorRealsIn.mp hx
    exact mem_cantorRealsIn.mpr ⟨hm₀ h₁, h₂⟩
  obtain ⟨S, hs, hS, he⟩ := code_subset (hm p.codes) p.inj (hm aleph1In_mem) hz hzx
  obtain ⟨F, hf, γ, hγ, hn⟩ := Avoid.exists_row_name M B.mem B.func hg hs hS
  obtain ⟨β, hβ, hγβ, hj, heq⟩ := p.lists.visits _ hf _ hγ
  have hi := B.index_lt hβ
  have hb := B.subset_of_mem B.index_top hβ
  have hk := res_generic B.index_top hi hb hg
  have hv : M.carrier ⊆ (M.extend _ hk).carrier := subset_genericExtension _ hk.one_mem
  have hβ₁ := ccc_aleph1In_eq M _ (B.hasCCC hi) hk
  have hsub : genericSet (B.poset hi) (B.res G β) ⊆ fsDomain M.carrier κ :=
    fun _ ht ↦ domain_mono B.index_top hi hb (hk.subset ((mem_genericSet hk.subset).mp ht))
  have hread : ∀ x ∈ X, x ∈ Z ↔ ZFSet.pair ∅ (apply p.a x) ∈
      fsEvalRel M.carrier (apply p.raw β) (genericSet (B.poset hi) (B.res G β)) := by
    rw [heq, show fsEvalRel M.carrier F (genericSet (B.poset hi) (B.res G β)) = S from
      hn β hβ hγβ]
    exact he
  have ht := p.table.hits p.rows p.inj hsub hread
  obtain ⟨hy, ho⟩ := h.separator hβ hj hk
  have hH := coord_generic B.index_top hg hβ (h.good hβ)
  rw [← hβ₁] at ho hH
  refine separate (p.labels.up hv hβ₁) ho hH p.rows (hv p.numbering)
    (empty_mem_finSubsetsIn omega_mem) hy ?_ ht (ext_res_subset B.index_top hi hb hg)
    (coord_mem_ext B.index_top hg hβ)
  intro x hx
  obtain ⟨h₁, h₂⟩ := mem_cantorRealsIn.mp hx
  exact mem_cantorRealsIn.mpr ⟨hv (p.start.sub h₁), h₂⟩

end TopologyByExample.Forcing.DiagonalQ
