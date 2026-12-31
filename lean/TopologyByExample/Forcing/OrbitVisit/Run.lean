/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitVisit.Coord
public import TopologyByExample.Forcing.OrbitVisit.Many
import TopologyByExample.Forcing.HechlerSplitting.Shift
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Choosing a filter at a later visit

Extend a prescribed prefix up to a later occurrence of the fixed order.
Choose its filter to contain second coordinates at unboundedly many indices,
combine it with the prefix, and continue to a full generic filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitVisit

variable {M : CTM.{u}} {B : Book M} {S α β f : ZFSet.{u}} {G K : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "κ" => aleph2In M.carrier

private theorem stage_hits (hβ : β ∈ κ) (hgood : B.Good β)
    (hk : IsGeneric (B.poset (B.index_lt hβ)) K) (he : B.rel hβ K = S)
    (hf : f ∈ (M.extend _ hk).carrier)
    (hall : ∀ i ∈ W, ∃ a ∈ W, ∃ b ∈ W, ZFSet.pair i (ZFSet.pair a b) ∈ f) :
    ∃ g, Hechler.IsGenericSet (M.extend _ hk).carrier W S g ∧ Hits W f g := by
  have hs : B.rel hβ K ∈ (M.extend _ hk).carrier := Book.rel_mem_ext hβ hk
  have hp := Book.rel_isPre hβ hgood hk
  have hc := (B.good_iff hβ).mp hgood K hk
  rw [he] at hs hp hc
  rw [← B.aleph1_stage (B.index_lt hβ) hk] at hp hc hall ⊢
  exact exists_many hs hp hc hf hall

/-- The later visit supplies a filter meeting many second coordinates of any
list given in the prefix. The full generic can retain that prefix. -/
theorem Late.extend (hlate : Late B S) (hgood : ∀ β ∈ κ, B.Good β)
    (hα : α ∈ κ) (hG : IsGeneric (B.poset (B.index_lt hα)) G)
    (hf : f ∈ (M.extend _ hG).carrier)
    (hall : ∀ i ∈ W, ∃ a ∈ W, ∃ b ∈ W, ZFSet.pair i (ZFSet.pair a b) ∈ f) :
    ∃ L, ∃ hl : IsGeneric (B.poset B.index_top) L, B.res L α = G ∧
      ∃ g ∈ (M.extend _ hl).carrier,
        Hechler.IsGenericSet (M.extend _ hG).carrier W S g ∧ Hits W f g := by
  obtain ⟨β, hβ, hαβ, he⟩ := hlate α hα
  have ia := B.index_lt hα
  have ib := B.index_lt hβ
  have is := B.index_succ hβ
  have hab := B.subset_of_mem ib hαβ
  obtain ⟨K, hk, -, hr⟩ := Book.exists_extend ib ia hab hG
    (empty_mem_fsDomain (B.index_mem ib)) (by rw [restrict_empty_left]; exact hG.one_mem)
  have hsub : B.ext α G ⊆ B.ext β K := by
    rw [← hr]
    exact Book.ext_res_subset ib ia hab hk
  obtain ⟨g, hg, hu⟩ := stage_hits hβ (hgood _ hβ) hk (he _ hk) (hsub hf) hall
  obtain ⟨H, hh, hrh, hcoord⟩ := Book.exists_combine hβ (hgood _ hβ) hk
    (g := g) (by rw [he _ hk]; exact hg)
  obtain ⟨L, hl, -, hrl⟩ := Book.exists_extend B.index_top is (B.index_subset is) hh
    (empty_mem_fsDomain aleph2In_mem) (by rw [restrict_empty_left]; exact hh.one_mem)
  have hk' : B.res L β = K := by
    rw [← Book.res_res is ib (subset_insert_self β), hrl, hrh]
  refine ⟨L, hl, ?_, g, ?_, ⟨hg.sub, hg.zero, hg.up, hg.dir, fun D hd ↦
    hg.meets D (hsub hd)⟩, hu⟩
  · rw [← Book.res_res ib ia hab, hk', hr]
  · rw [← hcoord, ← hrl, Book.coord_res B.index_top is (B.index_subset is) hl
      (ZFSet.mem_insert _ _)]
    exact Book.coord_mem_ext B.index_top hl hβ

end TopologyByExample.Forcing.OrbitVisit
