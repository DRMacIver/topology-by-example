/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Preimage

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
  {I J W F D R Y a b x y : ZFSet.{u}} {test : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem common (hm : Y ∈ V) (hb : BoundedSetIn V W (rel test W I R) Y)
    (hx : x ∈ Y) (hy : y ∈ Y) :
    ∃ t, ZFSet.pair x t ∈ rel test W I R ∧ ZFSet.pair y t ∈ rel test W I R := by
  have hf := insert_mem_finSubsetsIn hm hx (singleton_mem_finSubsetsIn hm hy)
  obtain ⟨h, hs, hc⟩ := (mem_finSubsetsIn hm).mp hf
  obtain ⟨t, -, ht⟩ := hb _ h ((finitePartIn_iff h).mpr ⟨hs, hc.finite⟩)
  exact ⟨t, (ht _ (ZFSet.mem_insert _ _)).2,
    (ht _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))).2⟩

private theorem occurs (hm : Y ∈ V) (hb : BoundedSetIn V W (rel test W J R) Y)
    (hx : x ∈ Y) : ∃ a ∈ R, fst a ∈ J ∧ snd (snd a) = x := by
  obtain ⟨_, h, -⟩ := common hm hb hx hx
  obtain ⟨-, -, -, _, hi, _, -, _, -, h, -⟩ := pair_mem_pairSep.mp h
  exact ⟨_, h, by rwa [fst_pair], by rw [snd_pair, snd_pair]⟩

private theorem chain (hd : Indexed test W F D J) (hs : R ⊆ records I W) (hc : Coherent R)
    (hm : Y ∈ V) (hb : BoundedSetIn V W (rel test W J R) Y)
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

/-- Every cofinal chain using the selected indices is on one such index. -/
@[expose] def Captures (V : Set ZFSet.{u}) (W J R : ZFSet.{u}) : Prop :=
  ∀ Y ∈ V, (∀ γ ∈ W, ∃ a ∈ R, fst a ∈ J ∧ snd (snd a) ∈ Y ∧ γ ∈ snd (snd a)) →
    (∀ a ∈ R, snd (snd a) ∈ Y → ∀ b ∈ R, snd (snd b) ∈ Y →
      snd (snd a) ∈ snd (snd b) → ZFSet.pair (fst b) (snd a) ∈ R) →
    ∃ i ∈ J, ∀ a ∈ R, snd (snd a) ∈ Y → ZFSet.pair i (snd a) ∈ R

/-- Pull a bounded set back along the index supplied by capture. -/
theorem countable_of_capture (he : aleph1In V = W) (hj : J ∈ V) (hr : R ∈ V)
    (hs : R ⊆ records I W) (hc : Coherent R) (hd : Indexed test W (finSubsetsIn V W) D J)
    (ht : ∀ S ∈ D, FreePoset.Thin V S) (hcap : Captures V W J R)
    (hm : Y ∈ V) (hy : Y ⊆ W) (hb : BoundedSetIn V W (rel test W J R) Y) :
    IsCountableIn V Y := by
  subst W
  by_contra hn
  have hw := aleph1In_mem (M := V)
  have hu := unbounded_of_uncountable_aleph1 hm hy hn
  obtain ⟨i, hi, h⟩ := hcap _ hm (fun γ hγ ↦ by
    obtain ⟨x, hx, hl⟩ := hu γ hγ
    obtain ⟨a, ha, hj, rfl⟩ := occurs hm hb hx
    exact ⟨_, ha, hj, hx, hl⟩) fun _ ha hya _ hb' hyb ↦ chain hd hs hc hm hb ha hya hb' hyb
  obtain ⟨S, hS, hiS⟩ := hd.2 i hi
  have hG := graph_mem hw hr (trans hj hi)
  refine hn (countable_of_pre hG hm hw (graph_func isOrdinal_aleph1In hc) (fun x hx ↦ ?_) ?_)
  · obtain ⟨a, ha, -, rfl⟩ := occurs hm hb hx
    have hv := h _ ha hx
    rw [(mark_parts (parts (hs ha)).2.1).2.2] at hv
    have hz := At.graph hv hs hiS
    exact ⟨_, (pair_mem_pairSep.mp hz).1, hz⟩
  exact (ht S hS).bounded _ (pre_mem hw hG hm) ZFSet.sep_subset
    (pre_bounded hw isOrdinal_aleph1In zero_mem_aleph1 hs hc hd hiS hm hb)

end TopologyByExample.Forcing.FreeBranches
