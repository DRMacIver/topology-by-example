/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.ClosedCopy

/-!
# A W-group obstruction for locally countable σ-discrete spaces

A discrete set of countable ordinals misses a club.
Consequently a σ-discrete set cannot be stationary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open GoodManifold OrdinalCombinatorics Order

/-- The order topology on the countable ordinals. -/
local instance : TopologicalSpace Index := Preorder.topology Index

local instance : OrderTopology Index := ⟨rfl⟩

/-- A stationary subset of the countable ordinals is never discrete. -/
theorem not_discrete {T : Set Index} (ht : IsStationary T) : ¬ IsDiscrete T := by
  intro hd
  choose e he using fun b ↦ ht.isCofinal (next b)
  obtain ⟨C,hC,hc⟩ := closure_club e
  obtain ⟨c,hct,hcc,hpos⟩ := ht (hC.inter_Ioi zero)
  have hne : (T ∩ Iio c).Nonempty := ⟨e zero,(he zero).1,hc c hcc zero hpos⟩
  have hl : IsLUB (T ∩ Iio c) c := by
    refine ⟨fun _ h ↦ (show _ < c from h.2).le, fun z hz ↦ le_of_not_gt fun h ↦ ?_⟩
    exact (lt_of_lt_of_le (lt_next z) (he z).2).not_ge
      (hz ⟨(he z).1,hc c hcc z h⟩)
  obtain ⟨U,hu,heq⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd c hct
  obtain ⟨x,hx,hxt,hlt⟩ := mem_closure_iff.mp (hl.mem_closure hne) U hu
    ((show c ∈ U ∩ T from heq.symm ▸ mem_singleton c).1)
  exact (show x < c from hlt).ne (show x ∈ ({c} : Set Index) from heq ▸
    (show x ∈ U ∩ T from ⟨hx,hxt⟩))

/-- No stationary subset of the first uncountable ordinal is σ-discrete. -/
theorem not_sigma {S : Set Index} (hs : IsStationary S) : ¬ SigmaDiscreteSpace S := by
  intro h
  obtain ⟨A,he,hd⟩ := h.out
  have hu : IsStationary (⋃ n, Subtype.val '' A n) := by
    rw [← image_iUnion,he,image_univ,Subtype.range_coe]
    exact hs
  obtain ⟨n,hn⟩ := (isStationary_iUnion_iff_of_countable omegaOne_cof_ne_aleph0).mp hu
  exact not_discrete hn ((hd n).image IsInducing.subtypeVal)

/-- An uncountable locally countable σ-discrete T₁ space where every
two uncountable closed sets meet cannot embed in any W-group. -/
theorem ClosedIntersection.not_embeds {X : Type*} [TopologicalSpace X]
    [T1Space X] [LocallyCountableSpace X] [Uncountable X] [SigmaDiscreteSpace X]
    (h : ClosedIntersection X) : ¬ EmbedsInWGroup X := by
  intro he
  obtain ⟨_,hs,_,hf⟩ := h.stationary_copy
  exact not_sigma hs (SigmaDiscreteSpace.of_injective hf.continuous hf.injective)

end TopologyByExample.ChartOrdinal
