/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeTower.Prune
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Restricting the gaps of a forest

Given a bound at each countable ordinal, keep an edge if the higher vertex
has a predecessor soon enough above each intervening cut. The restricted
relation is still a forest, and the predecessors of a high vertex can be
represented by a bounded vertex at any specified cut.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open CoherentTree

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W T F x z y : ZFSet.{u}}

local notation "O" => aleph1In V

/-- For every cut at or above `x` and below `y`, either `y` is strictly below
the prescribed bound or an intermediate predecessor is. -/
def Bridges (W T F x y : ZFSet.{u}) : Prop :=
  ∀ β ∈ W, x ⊆ β → β ∈ y → y ∉ apply F β →
    ∃ z ∈ W, β ∈ z ∧ z ∈ apply F β ∧ ZFSet.pair z y ∈ T

/-- The restriction obtained by requiring every cut to be bridged. -/
def trim (W T F : ZFSet.{u}) :=
  ZFSet.pairSep (fun x y ↦ ZFSet.pair x y ∈ T ∧ Bridges W T F x y) W W

theorem trim_mem (hw : W ∈ V) (ht : T ∈ V) (hf : F ∈ V) : trim W T F ∈ V :=
  pairSep_mem (by unfold Bridges; zfdef) hw hw

theorem trim_sub : trim W T F ⊆ T := by
  intro p hp
  obtain ⟨x, -, y, -, rfl, hxy, -⟩ := ZFSet.mem_pairSep.mp hp
  exact hxy

omit [TransitiveModel V] in
theorem edge_lt (h : IndexTree V W T) (he : ZFSet.pair x y ∈ T) : x ∈ y := by
  obtain ⟨a, -, b, -, he, ha⟩ := h.lt _ he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ha

omit [TransitiveModel V] in
theorem earlier (h : IndexTree V W T) (hx : x ∈ W) (hz : z ∈ W) (hy : y ∈ W)
    (hxz : x ∈ z) (hxy : ZFSet.pair x y ∈ T) (hzy : ZFSet.pair z y ∈ T) :
    ZFSet.pair x z ∈ T := by
  rcases h.tree x hx z hz y hy hxy hzy with rfl | h | he
  · exact (ZFSet.mem_irrefl _ hxz).elim
  · exact h
  exact (ZFSet.mem_asymm hxz (edge_lt h he)).elim

theorem trim_up (hxy : ZFSet.pair x y ∈ trim O T F)
    (hz : z ∈ O) (hxz : x ∈ z) (hzy : ZFSet.pair z y ∈ T) :
    ZFSet.pair z y ∈ trim O T F := by
  obtain ⟨-, hy, -, hb⟩ := pair_mem_pairSep.mp hxy
  refine pair_mem_pairSep.mpr ⟨hz, hy, hzy, fun β hm hs ↦ hb β hm ?_⟩
  exact (isOrdinal_aleph1In.mem hm).isTransitive _ (hs hxz)

private theorem trim_down (h : IndexTree V O T) (hf : ZFSet.IsFunc O O F)
    (hxy : ZFSet.pair x y ∈ trim O T F) (hzy : ZFSet.pair z y ∈ trim O T F)
    (hxz : x ∈ z) : ZFSet.pair x z ∈ trim O T F := by
  obtain ⟨hx, hy, he, hb⟩ := pair_mem_pairSep.mp hxy
  obtain ⟨hz, -, he', -⟩ := pair_mem_pairSep.mp hzy
  refine pair_mem_pairSep.mpr ⟨hx, hz, earlier h hx hz hy hxz he he', fun β hm hs hβz hn ↦ ?_⟩
  have hz' := edge_lt h he'
  have ho := isOrdinal_aleph1In.mem (apply_mem_codomain hf hm)
  have h₁ : apply F β ⊆ z := ((isOrdinal_aleph1In.mem hz).mem_or_subset ho).resolve_left hn
  obtain ⟨t, ht, hβt, htf, ht'⟩ := hb β hm hs
    ((isOrdinal_aleph1In.mem hy).mem_trans hβz hz')
    (fun h' ↦ hn (ho.mem_trans hz' h'))
  exact ⟨t, ht, hβt, htf, earlier h ht hz hy (h₁ htf) ht' he'⟩

theorem trim_tree (h : IndexTree V O T) (hf : ZFSet.IsFunc O O F) :
    IndexTree V O (trim O T F) := by
  refine ⟨fun p hp ↦ h.lt _ (trim_sub hp), fun x hx z hz y hy hxz hzy ↦ ?_,
    fun x hx z hz y _ hxy hzy ↦ ?_, fun C hc hs hh ↦ h.chain C hc hs
      fun a ha b hb he ↦ trim_sub (hh a ha b hb he)⟩
  · obtain ⟨-, -, hxz, hb⟩ := pair_mem_pairSep.mp hxz
    obtain ⟨-, -, hzy, hc⟩ := pair_mem_pairSep.mp hzy
    refine pair_mem_pairSep.mpr ⟨hx, hy, h.trans _ hx _ hz _ hy hxz hzy,
      fun β hm hs hβy hn ↦ ?_⟩
    rcases (isOrdinal_aleph1In.mem hm).mem_or_subset (isOrdinal_aleph1In.mem hz) with hβz | hzβ
    · by_cases h' : z ∈ apply F β
      · exact ⟨_, hz, hβz, h', hzy⟩
      obtain ⟨u, hu, hβu, huf, huz⟩ := hb _ hm hs hβz h'
      exact ⟨_, hu, hβu, huf, h.trans _ hu _ hz _ hy huz hzy⟩
    exact hc _ hm hzβ hβy hn
  rcases (isOrdinal_aleph1In.mem hx).mem_trichotomous (isOrdinal_aleph1In.mem hz)
    with h' | rfl | h'
  exacts [.inr (.inl (trim_down h hf hxy hzy h')), .inl rfl,
    .inr (.inr (trim_down h hf hzy hxy h'))]

end TopologyByExample.Forcing.TraceForest
