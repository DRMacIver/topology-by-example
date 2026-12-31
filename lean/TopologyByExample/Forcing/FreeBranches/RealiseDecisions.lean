/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Packets
import TopologyByExample.Forcing.DowCompacta.Samples
import TopologyByExample.Forcing.FreeBranches.Order
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Realising a reflected table of positive decisions

Reading the labels whose conditions are in the filter gives a cofinal
set. For a finite subset, take one decision for each label. Below a
common refinement, the possible decisions of a strict upper bound
are dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {W E S p Y : ZFSet.{u}}

/-- The generic filter realises the two tests on the table as cofinality
and boundedness for the relation. -/
theorem realise_decisions (hg : IsGeneric P G) (hw : W ∈ M.carrier) (he : E ∈ M.carrier)
    (hread : ∀ x ∈ W, ∀ b ∈ W, ZFSet.pair x b ∈ S ↔
      ∃ q ∈ G, ZFSet.pair q (ZFSet.pair x b) ∈ E) (hp : p ∈ G)
    (hY : Y ∈ M.carrier) (hs : Y ⊆ ZFSet.prod P.P W)
    (hr : ∀ α ∈ W, Reaches W P.P P.le p α Y)
    (hl : ∀ c ∈ finSubsetsIn M.carrier (ZFSet.prod P.P W), c ⊆ Y → Extendible W P.P P.le E p c) :
    ∃ A ∈ (M.extend _ hg).carrier, A ⊆ W ∧ (∀ α ∈ W, ∃ x ∈ A, α ∈ x) ∧
      BoundedSetIn (M.extend _ hg).carrier W S A := by
  have hP := P.P_mem
  have hlm := P.le_mem
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hg' : genericSet P G ∈ (M.extend _ hg).carrier :=
    genericSet_mem_genericExtension P hg.toIsFilter
  have hy' := hsub hY
  let A := ZFSet.sep (fun x ↦ ∃ a ∈ genericSet P G, ZFSet.pair a x ∈ Y) W
  have hA : A ∈ (M.extend _ hg).carrier := sep_mem_of_definable (by zfdef) (hsub hw)
  refine ⟨_, hA, ZFSet.sep_subset, fun α ha ↦ ?_, fun c hm hf ↦ ?_⟩
  · have ha' := trans hw ha
    obtain ⟨r, hrg, ⟨a, ha, hra, x, hx, hax, hy⟩, -⟩ := hg.meets_definable_denseBelow hp
      (Q := fun r ↦ ∃ a ∈ P.P, ZFSet.pair r a ∈ P.le ∧ ∃ x ∈ W, α ∈ x ∧ ZFSet.pair a x ∈ Y)
      (by zfdef) (hr α ha)
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, a, (mem_genericSet hg.subset).mpr
      (hg.upward hrg ha hra), hy⟩, hax⟩
  obtain ⟨hcs, hcf⟩ := (finitePartIn_iff hm).mp hf
  obtain ⟨C, hc, hcov, hgood⟩ := DowCompacta.finite_sample hcf hY
    (R := fun x z ↦ ∃ a ∈ G, z = ZFSet.pair a x) fun x h ↦ by
      obtain ⟨-, a, ha, hy⟩ := ZFSet.mem_sep.mp (hcs h)
      exact ⟨_, hy, _, (mem_genericSet hg.subset).mp ha, rfl⟩
  obtain ⟨q, hq, hqp, hall⟩ := filter_finite_lower_bound P hg.toIsFilter hY hc hp
    (P := fun z a ↦ ∃ x ∈ c, z = ZFSet.pair a x) fun z hz ↦ by
      obtain ⟨x, hx, a, ha, heq⟩ := hgood z hz
      exact ⟨a, ha, x, hx, heq⟩
  obtain ⟨hcM, hcy, hfin⟩ := (mem_finSubsetsIn hY).mp hc
  have hb := hl C (mem_finSubsetsIn_of_finite (prod_mem hP hw) hfin.finite (hcy.trans hs)) hcy
  obtain ⟨r, hrg, ⟨b, hbw, h⟩, -⟩ := hg.meets_definable_denseBelow hq
    (Q := fun r ↦ ∃ b ∈ W, ∀ a ∈ P.P, ∀ x ∈ W, ZFSet.pair a x ∈ C →
      x ∈ b ∧ ZFSet.pair r (ZFSet.pair x b) ∈ E)
    (by zfdef) fun t ht htq ↦ by
      refine hb t ht (P.le_trans htq hqp) fun a _ x _ hax ↦ ?_
      obtain ⟨u, -, ⟨y, -, heq⟩, hqu⟩ := hall _ hax
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact P.le_trans htq hqu
  refine ⟨b, hbw, fun x hx ↦ ?_⟩
  obtain ⟨z, hz, a, ha, rfl⟩ := hcov _ hx
  have hxw := (ZFSet.mem_sep.mp (hcs hx)).1
  obtain ⟨hxb, he⟩ := h a (hg.subset ha) x hxw hz
  exact ⟨hxb, (hread x hxw b hbw).mpr ⟨_, hrg, he⟩⟩

end TopologyByExample.Forcing.FreeBranches
