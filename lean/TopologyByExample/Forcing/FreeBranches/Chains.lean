/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Preimage
public import TopologyByExample.Forcing.FreeBranches.Capture
public import TopologyByExample.Forcing.FreeBranches.Preserve

/-!
# Bounded sets in the common relation

Two labels with a common upper bound appear on a branch through
that bound. Hence an uncountable finitely bounded set would lie on
one branch. Its uncountable preimage would contradict preservation
of thinness for the original relation on that branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I W F D R Y a b x y : ZFSet.{u}}

private theorem common (hm : Y ∈ V) (hb : BoundedSetIn V W (rel W I R) Y)
    (hx : x ∈ Y) (hy : y ∈ Y) :
    ∃ t, ZFSet.pair x t ∈ rel W I R ∧ ZFSet.pair y t ∈ rel W I R := by
  have hf := insert_mem_finSubsetsIn hm hx (singleton_mem_finSubsetsIn hm hy)
  obtain ⟨h, hs, hc⟩ := (mem_finSubsetsIn hm).mp hf
  obtain ⟨t, -, ht⟩ := hb _ h ((finitePartIn_iff h).mpr ⟨hs, hc.finite⟩)
  exact ⟨t, (ht _ (ZFSet.mem_insert _ _)).2,
    (ht _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))).2⟩

private theorem occurs (hm : Y ∈ V) (hb : BoundedSetIn V W (rel W I R) Y)
    (hx : x ∈ Y) : ∃ a ∈ R, snd (snd a) = x := by
  obtain ⟨_, h, -⟩ := common hm hb hx hx
  obtain ⟨-, -, -, _, -, _, -, _, -, h, -⟩ := pair_mem_pairSep.mp h
  exact ⟨_, h, by rw [snd_pair, snd_pair]⟩

private theorem chain (hd : Indexed W F D I) (hs : R ⊆ records I W) (hc : Coherent R)
    (hm : Y ∈ V) (hb : BoundedSetIn V W (rel W I R) Y)
    (ha : a ∈ R) (hya : snd (snd a) ∈ Y) (hb' : b ∈ R) (hyb : snd (snd b) ∈ Y)
    (hlt : snd (snd a) ∈ snd (snd b)) : ZFSet.pair (fst b) (snd a) ∈ R := by
  obtain ⟨t, h₁, h₂⟩ := common hm hb hya hyb
  obtain ⟨-, -, -, j, hj, w, -, z, -, hw, hz, -⟩ := pair_mem_pairSep.mp h₂
  obtain ⟨S, -, hS⟩ := hd.2 j hj
  obtain ⟨u, -, hu, -⟩ := pull hs hc hS hz h₁
  have he := hu.same (at_of_record hs ha) hc
  have h := hu.copy hw (at_of_record hs hb') hc hlt
  unfold At at h
  rwa [he, ← (mark_parts (parts (hs ha)).2.1).2.2] at h

variable {M : CTM.{u}} {hI : I ∈ M.carrier} {G : Set ZFSet.{u}}

/-- Every finitely bounded set for the common relation is countable. -/
theorem bounded_countable (hg : IsGeneric (prep hI) G)
    (hd : Indexed (aleph1In M.carrier) (finSubsetsIn M.carrier (aleph1In M.carrier)) D I)
    (ht : ∀ S ∈ D, FreePoset.Thin M.carrier S) (hm : Y ∈ (M.extend _ hg).carrier)
    (hs : Y ⊆ aleph1In M.carrier) (hb : BoundedSetIn (M.extend _ hg).carrier (aleph1In M.carrier)
      (rel (aleph1In M.carrier) I (trace hI G)) Y) :
    IsCountableIn (M.extend _ hg).carrier Y := by
  by_contra hn
  have hW := aleph1In_mem (M := M.carrier)
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have he := countablyClosed_aleph1In_eq M _ (closed hI) hg
  have hU := unbounded_of_uncountable_aleph1 hm (he.symm ▸ hs) hn
  rw [he] at hU
  have H := systems_generic hg
  obtain ⟨i, hi, h⟩ := capture hg hd.ranked hm (fun γ hγ ↦ by
    obtain ⟨x, hx, hl⟩ := hU γ hγ
    obtain ⟨a, ha, rfl⟩ := occurs hm hb hx
    exact ⟨_, ha, hx, hl⟩) fun _ ha hya _ hb' hyb ↦
      chain hd H.records_sub H.coherent hm hb ha hya hb' hyb
  obtain ⟨S, hS, hiS⟩ := hd.2 i hi
  have hG := graph_mem (hsub hW) (trace_mem hg) (hsub (trans hI hi))
  refine hn (countable_of_pre hG hm (hsub hW) (graph_func isOrdinal_aleph1In H.coherent)
    (fun x hx ↦ ?_) ?_)
  · obtain ⟨a, ha, rfl⟩ := occurs hm hb hx
    have hv := h _ ha hx
    rw [(mark_parts (parts (H.records_sub ha)).2.1).2.2] at hv
    have hz := At.graph hv H.records_sub hiS
    exact ⟨_, (pair_mem_pairSep.mp hz).1, hz⟩
  have hbounded := (thin_preserved (closed hI) hg (ht S hS)).bounded
  rw [he] at hbounded
  have hf := finSubsetsIn_eq_of_subset hsub hW
  exact hbounded _ (pre_mem (hsub hW) hG hm) ZFSet.sep_subset
    (pre_bounded (hsub hW) isOrdinal_aleph1In zero_mem_aleph1 H.records_sub H.coherent
      (hf.symm ▸ hd) (hf.symm ▸ hiS) hm hb)

end TopologyByExample.Forcing.FreeBranches
