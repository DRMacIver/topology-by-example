/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Initial
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Simultaneous recursion for the colour tables

At stage c keep exactly those pairs in the raw relation whose second
component is legal for the already constructed prefix. The test for this
depends only on the earlier tables even when it is applied to arbitrary
countable sets of triples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

namespace Edges

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {b c a B R f t : ZFSet.{u}}

theorem Legal.congr (h : D.Legal V R b t) (heq : ∀ a ∈ b, apply R a = apply B a) :
    D.Legal V B b t := by
  refine { h with obeys := ?_ }
  intro a ha e he
  have ho := h.obeys a ha e he
  unfold Obeys Same Yes No at ho ⊢
  rwa [← heq a ha]

private def keep (D : Edges.{u}) (W c R t : ZFSet.{u}) : Prop :=
  t ⊆ ZFSet.prod (ZFSet.prod c W) ZFSet.omega ∧ IsFunction t ∧
    ∀ a ∈ c, ∀ e ∈ D.E, D.Obeys R t a e

private theorem def_keep (h : D.Valid V) :
    Definable3 V (keep D (aleph1In V)) := by
  have hE := h.index_mem
  have hL := h.ladder_mem
  have hF := h.cuts
  unfold keep Obeys tip cut Same Yes No
  zfdef [def_fn]

private def Step (D : Edges.{u}) (W U f c R y : ZFSet.{u}) : Prop :=
  ∀ x ∈ W, ∀ t ∈ U, ZFSet.pair x t ∈ y ↔ ZFSet.pair x t ∈ apply f c ∧ keep D W c R t

/-- A sequence of positive tables obtained by discarding the illegal labels. -/
theorem Valid.index (h : D.Valid V) (hb : b ∈ V) (ho : ZFSet.IsOrdinal b) (hf : f ∈ V) :
    ∃ B, D.Tables V B b ∧ ∀ c ∈ b, ∀ x ∈ aleph1In V, ∀ t,
      D.Legal V B c t → (ZFSet.pair x t ∈ apply B c ↔ ZFSet.pair x t ∈ apply f c) := by
  let U := cntSubsetsIn V (entries V b)
  have hU : U ∈ V := cntSubsetsIn_mem (entries_mem hb)
  have hX := prod_mem (aleph1In_mem (M := V)) hU
  have hA := powersetIn_mem hX
  have h0 := (mem_powersetIn hX).mpr ⟨empty_mem V,
    fun {x} hx ↦ (ZFSet.notMem_empty x hx).elim⟩
  have hk := def_keep h
  obtain ⟨B, hB, hs⟩ := exists_ord_seq_of_step hb ho hA h0
    (Step := Step D (aleph1In V) U f) (by unfold Step; zfdef [hk]) (by
      intro c hc R hR _ _
      have hcM := trans hb hc
      let P := fun z ↦ ∃ x ∈ aleph1In V, ∃ t ∈ U,
        z = ZFSet.pair x t ∧ z ∈ apply f c ∧ keep D (aleph1In V) c R t
      have hp : Definable1 V P := by unfold P; zfdef [hk]
      refine ⟨_, (mem_powersetIn hX).mpr
        ⟨sep_mem_of_definable hp hX, ZFSet.sep_subset⟩, ?_⟩
      intro x hx t ht
      rw [ZFSet.mem_sep]
      refine ⟨?_, fun hh ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ht⟩, x, hx, t, ht, rfl, hh⟩⟩
      rintro ⟨-, _, _, _, _, he, hm, hu⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hm, hu⟩)
  obtain ⟨hBM, hBf⟩ := (mem_funsIn hb hA).mp hB
  have hr (c) (hc : c ∈ b) (a) (ha : a ∈ c) :
      apply (restrict B c) a = apply B a :=
    apply_restrict (isFunction_of_isFunc hBf)
      (by rw [dom_eq_of_isFunc hBf]; exact ho.subset_of_mem hc ha) ha
  refine ⟨B, ⟨hBM, ?_⟩, ?_⟩
  · intro c hc t ht
    obtain ⟨x, hx⟩ := mem_ran.mp ht
    obtain ⟨hx', ht'⟩ := ZFSet.pair_mem_prod.mp
      (((mem_powersetIn hX).mp (apply_mem_codomain hBf hc)).2 hx)
    obtain ⟨hM, -, hn⟩ := (mem_cntSubsetsIn (entries_mem hb)).mp ht'
    obtain ⟨-, hsub, hfn, hobs⟩ := (hs _ hc _ hx' _ ht').mp hx
    exact Legal.congr ⟨hM, hsub, hn, hfn, hobs⟩ (hr c hc)
  · intro c hc x hx t ht
    have hu := ht.larger (ho.subset_of_mem hc)
    have htU := (mem_cntSubsetsIn (entries_mem hb)).mpr ⟨hu.mem, hu.sub, hu.count⟩
    have hr' := ht.congr (fun a ha ↦ (hr c hc a ha).symm)
    exact (hs c hc x hx t htU).trans
      (and_iff_left ⟨hr'.sub, hr'.fn, hr'.obeys⟩)

end Edges

end TopologyByExample.Forcing.VariableLadders
