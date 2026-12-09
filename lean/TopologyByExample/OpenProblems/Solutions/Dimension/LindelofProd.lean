/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# Products of Lindelöf and σ-compact spaces

The product of a Lindelöf set and a compact set is Lindelöf (`IsLindelof.prod_isCompact`): cover
each slice `{x} × t` by finitely many members, thicken it to a tube `u × t` by the tube lemma, and
use countably many tubes. Hence the product of a Lindelöf space and a σ-compact space is Lindelöf
(`lindelofSpace_prod_of_sigmaCompactSpace`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Dimension

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- The product of a Lindelöf set and a compact set is Lindelöf. -/
theorem IsLindelof.prod_isCompact {s : Set X} {t : Set Y} (hs : IsLindelof s)
    (ht : IsCompact t) : IsLindelof (s ×ˢ t) := by
  refine isLindelof_of_countable_subcover fun {ι} U hUo hcov => ?_
  -- finitely many members cover each slice, and then a tube around it
  have hslice : ∀ x ∈ s, ∃ F : Finset ι, ∃ u : Set X, IsOpen u ∧ x ∈ u ∧
      u ×ˢ t ⊆ ⋃ i ∈ F, U i := by
    intro x hx
    have hc : IsCompact ({x} ×ˢ t) := isCompact_singleton.prod ht
    obtain ⟨F, hF⟩ := hc.elim_finite_subcover U hUo
      (fun p hp => hcov (mk_mem_prod (mem_singleton_iff.1 hp.1 ▸ hx) hp.2))
    obtain ⟨u, v, hu, -, hxu, htv, huv⟩ := generalized_tube_lemma isCompact_singleton ht
      (isOpen_biUnion fun i _ => hUo i) hF
    exact ⟨F, u, hu, hxu (mem_singleton x), (prod_mono le_rfl htv).trans huv⟩
  choose! F u hu hxu hut using hslice
  obtain ⟨r, hrs, hrc, hsr⟩ : ∃ r ⊆ s, r.Countable ∧ s ⊆ ⋃ x ∈ r, u x := by
    obtain ⟨r, hrc, hsr⟩ := hs.elim_countable_subcover (fun x : s => u x)
      (fun x => hu x x.property) (fun x hx => mem_iUnion.2 ⟨⟨x, hx⟩, hxu x hx⟩)
    refine ⟨Subtype.val '' r, by simp, hrc.image _, ?_⟩
    rw [biUnion_image]
    exact hsr
  refine ⟨⋃ x ∈ r, (F x : Set ι), hrc.biUnion fun x _ => (F x).countable_toSet, ?_⟩
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  obtain ⟨x, hxr, hax⟩ := mem_iUnion₂.1 (hsr ha)
  obtain ⟨i, hiF, hi⟩ := mem_iUnion₂.1 (hut x (hrs hxr) (mk_mem_prod hax hb))
  exact mem_iUnion₂.2 ⟨i, mem_iUnion₂.2 ⟨x, hxr, hiF⟩, hi⟩

/-- The product of a Lindelöf space and a σ-compact space is Lindelöf. -/
theorem lindelofSpace_prod_of_sigmaCompactSpace [LindelofSpace X] [SigmaCompactSpace Y] :
    LindelofSpace (X × Y) := by
  refine ⟨?_⟩
  have : (univ : Set (X × Y)) = ⋃ n, (univ : Set X) ×ˢ compactCovering Y n := by
    rw [← prod_iUnion, iUnion_compactCovering, univ_prod_univ]
  rw [this]
  exact isLindelof_iUnion fun n =>
    IsLindelof.prod_isCompact isLindelof_univ (isCompact_compactCovering Y n)

end TopologyByExample.Dimension
