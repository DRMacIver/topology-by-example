/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartWGroup.Pairs
public import TopologyByExample.Spaces.LongRay

/-!
# Equal-height pairs on the open long ray

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartWGroup

open Prod.Lex Order TopologicalSpace

/-- The rational points in each block of the open long ray form a
dense set with countable initial segments. -/
theorem rational_dense :
    ∃ D : Set OpenLongRay, Dense D ∧ ∀ b, (D ∩ Iio b).Countable := by
  let D : Set OpenLongRay :=
    {x | ((ofLex x.val).2 : ℝ) ∈ range ((↑) : ℚ → ℝ)}
  refine ⟨D, dense_iff_inter_open.mpr ?_, fun b ↦ ?_⟩
  · rintro U ho ⟨x,hx⟩
    obtain ⟨l,r,⟨hl,hr⟩,hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hx)
    obtain ⟨d,hd,hd',hd''⟩ := LongRay.exists_mem_denseSet
      (show l.val < r.val from hl.trans hr) (LongRay.lt_toLex_succ r.val).le
    exact ⟨⟨d, l.property.trans hd'⟩, hs ⟨hd', hd''⟩, hd.2⟩
  have hc := LongRay.countable_denseSet (succ (ofLex b.val).1)
  refine (hc.preimage (Subtype.val_injective (p := fun x ↦ (⊥ : LongRay) < x))).mono ?_
  intro x h
  have hb : x.val < b.val := h.2
  exact ⟨(monotone_fst _ _ hb.le).trans_lt (lt_succ _), h.1⟩

/-- A W-group embedding forces uniqueness of paired limits along a
closed cofinal set of longitudes in the open long ray. -/
theorem long_paired_unique {T X : Type*} [TopologicalSpace T] [SeparableSpace T]
    [TopologicalSpace X] [T2Space X] [EmbedsInWGroup X]
    {f : OpenLongRay × T → X} (hf : Continuous f) :
    ∃ C : Set OpenLongRay, IsClosed C ∧ IsCofinal C ∧
      ∀ c ∈ C, ∀ p q, Paired f c p q → p = q := by
  obtain ⟨_, hd, hs⟩ := rational_dense
  exact paired_unique (fun _ ↦ OpenLongRay.bddAbove_of_countable) hd hs hf

end TopologyByExample.ChartWGroup
