/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Book
public import TopologyByExample.Forcing.DiagonalQ.Action
import TopologyByExample.Forcing.DiagonalQ.Linked
import TopologyByExample.Forcing.Preservation.CCC

/-!
# Checking the iterands and lifting the action

The projected order at a separation stage is σ-centred and linked over the earlier
extension. The static action on the iteration domain preserves comparisons at
Cohen stages by assumption and at separation stages by the row translation law.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ.Follows

open TransitiveModel Book

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} {p : Plan M₀ M d}
  {B : Book M} {β : ZFSet.{u}} (h : Follows p B)

local notation "κ" => aleph2In M.carrier
local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier ZFSet.omega
local notation "X" => cantorRealsIn M₀.carrier

include h

theorem separator (hβ : β ∈ κ) (hn : β ∉ p.J) {G : Set ZFSet.{u}}
    (hg : IsGeneric (B.poset (B.index_lt hβ)) G) :
    let Y := mask Γ p.c p.a p.A (apply p.raw β) (genericSet (B.poset (B.index_lt hβ)) G) X
    Y ∈ (M.extend _ hg).carrier ∧ Order W p.e Y (B.rel hβ G) := by
  have hm : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  refine ⟨mask_mem (hm (finSubsetsIn_mem omega_mem)) (hm p.numbering) (hm p.codes)
    (hm p.table.mem) (hm (apply_mem p.lists.names (trans aleph2In_mem hβ)))
    (genericSet_mem_genericExtension _ hg.toIsFilter) (hm p.labels.points),
    B.rel_subset hβ G, fun i hi j hj ↦ ?_⟩
  exact (h.compare β hβ hn G hg i hi j hj).trans compare_iff

theorem localOrder (hβ : β ∈ κ) {G : Set ZFSet.{u}}
    (hg : IsGeneric (B.poset (B.index_lt hβ)) G) :
    Local (M.extend _ hg).carrier d W (B.rel hβ G) := by
  have hm : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hw := ccc_aleph1In_eq M _ (B.hasCCC (B.index_lt hβ)) hg
  by_cases hj : β ∈ p.J
  · rw [h.coin _ hβ hj _ hg]
    exact p.coin.localOrder _ hm hw
  obtain ⟨hy, ho⟩ := h.separator hβ hj hg
  rw [← hw] at ho ⊢
  exact ho.localOrder (p.labels.up hm hw) hy (p.start.sub.trans hm) cantorRealsIn_mem
    (p.start.data.mono hm) (p.start.index.trans hw.symm) p.start.labels p.start.finite

theorem centred (hβ : β ∈ κ)
    (hp : FSIsPreorder M.carrier β (fsIterLe M.carrier B.f β) (apply B.f β))
    (G : Set ZFSet.{u}) (hg : IsGeneric (B.poset (B.index_lt hβ)) G) :
    IsSigmaCentredIn (M.extend _ hg).carrier (fsStagePoset M B.mem B.func (B.index_lt hβ)
      (name_mem hβ) hp hg) :=
  (h.localOrder hβ hg).centred _ rfl rfl

theorem good (hβ : β ∈ κ) : B.Good β := by
  have hi := B.index_lt hβ
  have hf := name_mem (B := B) hβ
  have hp : FSIsPreorder M.carrier β (fsIterLe M.carrier B.f β) (apply B.f β) := by
    refine (fsIter_isPreorder_iff M B.mem B.func hi hf).mpr fun G hg ↦ ?_
    have he := (h.localOrder hβ hg).pre
    exact ⟨he.refl, he.top, he.trans⟩
  exact ⟨hp, (fsIter_isCCC_iff M B.mem B.func hi hf hp (B.hasCCC hi)).mpr
    fun G hg ↦ isSigmaCentredIn_implies_hasCCC _ (h.centred hβ hp G hg)⟩

theorem equivariant (hβ : β ∈ κ) : Equivariant B (slot p.J p.ρ p.σ) p.A hβ := by
  intro hA H hH g hg i hi j hj hij
  have hH' := hA.generic hg hH
  by_cases hb : β ∈ p.J
  · rw [h.coin _ hβ hb _ hH] at hij
    rw [h.coin _ hβ hb _ hH', slot_in hb]
    exact p.coin.mono _ hg _ hi _ hj hij
  rw [slot_out hb]
  refine (h.compare _ hβ hb _ hH' _ (p.trans.perm.mem hg hi) _ (p.trans.perm.mem hg hj)).mpr ?_
  exact ((h.compare _ hβ hb _ hH _ hi _ hj).mp hij).move p.labels p.rows p.trans hA hH hg hi hj

theorem action : Orbit.Action (B.poset B.index_top) ZFSet.omega p.A :=
  p.table.action B.index_top fun _ _ hb ↦ h.equivariant hb

end TopologyByExample.Forcing.DiagonalQ.Follows
