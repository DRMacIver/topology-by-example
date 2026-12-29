/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitStacks.Basic
public import TopologyByExample.Forcing.OrbitStacks.Paths
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The tree order on the numbers of nodes

Ancestry of two nodes can be witnessed by the longer of their two bit strings. Thus
a new branch introduces no new instances of ancestry between old nodes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitStacks

open TransitiveModel OrbitTree

/-- Node with code `i` at level `a` along `b`. -/
def Number (j b a i : ZFSet.{u}) : Prop := ZFSet.pair (node b a) i ∈ j

/-- The strict ancestor relation on node numbers. -/
def index (V : Set ZFSet.{u}) [TransitiveModel V] (j : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun i k ↦ ∃ b ∈ V, ∃ a ∈ aleph1In V, ∃ c ∈ aleph1In V,
    a ∈ c ∧ Number j b a i ∧ Number j b c k) (aleph1In V) (aleph1In V)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {R D π N z j b b' i k t a c a' c' : ZFSet.{u}}

local notation "W" => aleph1In V

theorem index_mem (hj : j ∈ V) : index V j ∈ V :=
  pairSep_mem (by unfold Number node; zfdef) aleph1In_mem aleph1In_mem

theorem shorter (hc : c ∈ W) (ha : a ∈ c) :
    node (b ∩ insert c c) a = node b a := by
  have hs : insert a a ⊆ insert c c := by
    intro x hx
    refine ZFSet.mem_insert_of_mem _ ?_
    exact (ZFSet.mem_insert_iff.mp hx).elim (fun e ↦ e.symm ▸ ha)
      ((isOrdinal_aleph1In.mem hc).isTransitive _ ha ·)
  have he : (b ∩ insert c c) ∩ insert a a = b ∩ insert a a := by
    ext x
    simp only [ZFSet.mem_inter]
    exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, hs h.2⟩, h.2⟩⟩
  rw [node, node, he]

theorem agree (hc : c ∈ W) (ha : a ∈ c) (he : node b c = node b' c) :
    node b a = node b' a := by
  rw [← shorter (b := b) hc ha, (ZFSet.pair_inj.mp he).2, shorter hc ha]

namespace Number

variable (h : Start V R D π N z j)
include h

theorem of_node (hn : node b a ∈ N) : Number j b a (apply j (node b a)) :=
  pair_apply_mem (isFunction_of_isFunc h.num.1) ((dom_eq_of_isFunc h.num.1).symm ▸ hn)

theorem data (ht : Number j b a i) : node b a ∈ N ∧ i ∈ W ∧ apply j (node b a) = i :=
  let ht' := ZFSet.pair_mem_prod.mp (h.num.1.1 ht)
  ⟨ht'.1, ht'.2, apply_eq_of_mem (isFunction_of_isFunc h.num.1) ht⟩

theorem unique (hi : Number j b a i) (hi' : Number j b' a' i) :
    node b a = node b' a' :=
  h.num.apply_inj (hi.data h).1 (hi'.data h).1 ((hi.data h).2.2.trans (hi'.data h).2.2.symm)

theorem lt (hi : Number j b a i) (hk : Number j b' c k) (ha : a ∈ c) : i ∈ k := by
  obtain ⟨hn, -, rfl⟩ := hi.data h
  obtain ⟨hm, -, rfl⟩ := hk.data h
  exact h.num_mono hn hm ha

/-- The longer node can stand in for an external branch. -/
theorem anc (hi : Number j b a i) (hk : Number j b c k) (hc : c ∈ W) (ha : a ∈ c) :
    Anc (index V j) i k := by
  obtain ⟨hm, hw, -⟩ := hk.data h
  have hb := (mem_of_pair_mem (trans h.nodes hm)).2
  refine pair_mem_pairSep.mpr ⟨(hi.data h).2.1, hw, _, hb, _,
    isOrdinal_aleph1In.isTransitive _ hc ha, c, hc, ha, ?_, ?_⟩
  · rwa [Number, shorter hc ha]
  have eq : (b ∩ insert c c) ∩ insert c c = b ∩ insert c c := by
    ext x
    simp only [ZFSet.mem_inter, and_assoc, and_self]
  rwa [Number, node, eq]

/-- Read any given predecessor on the branch witnessing the higher endpoint. -/
theorem pred (hk : Number j b c k) (he : Anc (index V j) i k) :
    ∃ a ∈ c, Number j b a i := by
  obtain ⟨-, -, b', -, a, -, c', hc', ha, hi, hk'⟩ := pair_mem_pairSep.mp he
  have heq := hk.unique h hk'
  obtain rfl := (ZFSet.pair_inj.mp heq).1
  exact ⟨a, ha, by rwa [Number, agree hc' ha heq]⟩

/-- A point of the path lies strictly above the first level and at most at the second. -/
theorem onPath (hi : Number j b a i) (hk : Number j b c k) (hc : c ∈ W)
    (he : OnPath (index V j) i k t) :
    ∃ x ∈ W, a ∈ x ∧ (x = c ∨ x ∈ c) ∧ Number j b x t := by
  obtain ⟨he, htop⟩ := he
  obtain ⟨x, hx, hu, ht⟩ : ∃ x ∈ W, (x = c ∨ x ∈ c) ∧ Number j b x t := by
    rcases htop with rfl | hp
    · exact ⟨c, hc, .inl rfl, hk⟩
    obtain ⟨x, hx, ht⟩ := hk.pred h hp
    exact ⟨x, isOrdinal_aleph1In.isTransitive _ hc hx, .inr hx, ht⟩
  obtain ⟨a', ha', hi'⟩ := ht.pred h he
  obtain rfl := (ZFSet.pair_inj.mp (hi.unique h hi')).1
  exact ⟨x, hx, ha', hu, ht⟩

end Number

end TopologyByExample.Forcing.OrbitStacks
