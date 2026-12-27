/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DiscreteTailExtensionSeparation
public import TopologyByExample.Operators.DiscreteTailExtensionDensity
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.LocalProperties
import Mathlib.Tactic.TypeStar

/-!
# Compactness and local covering properties of discrete tails

An entire row consists of isolated points and is closed. Restrictions
to compact subspaces are finite, while restrictions to weakly Lindelöf
subspaces are countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.DiscreteTailExtension

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem columns (S : Set X) :
    proj ⁻¹' S = ⋃ x : S, insert (root x.val) (range (leaf x.val)) := by
  ext z
  induction z using induction with
  | root y =>
    refine ⟨fun h ↦ mem_iUnion.mpr ⟨⟨y, h⟩, Or.inl rfl⟩, fun h ↦ ?_⟩
    obtain ⟨x, hx | ⟨n, he⟩⟩ := mem_iUnion.mp h
    · exact hx.symm ▸ (show root x.val ∈ proj ⁻¹' S from x.property)
    exact (root_ne_leaf _ _ _ he.symm).elim
  | leaf y k =>
    refine ⟨fun h ↦ mem_iUnion.mpr ⟨⟨y, h⟩, Or.inr (mem_range_self _)⟩, fun h ↦ ?_⟩
    obtain ⟨x, hx | ⟨n, he⟩⟩ := mem_iUnion.mp h
    · exact (root_ne_leaf _ _ _ hx.symm).elim
    exact he ▸ (show leaf x.val n ∈ proj ⁻¹' S from x.property)

/-- The inverse image of a finite set consists of finitely many compact columns. -/
theorem compact_columns {S : Set X} (hs : S.Finite) : IsCompact (proj ⁻¹' S) := by
  have := hs.to_subtype
  rw [columns]
  exact isCompact_iUnion fun x ↦ (tendsto_leaf x.val).isCompact_insert_range

/-- Pseudocompactness would force every row of isolated points to be finite. -/
theorem finite_of_pseudocompact (h : PseudocompactSpace (DiscreteTailExtension X)) : Finite X := by
  by_contra! hi
  have hin := infinite_range_of_injective (f := fun x : X ↦ leaf x 0) (fun _ _ he ↦
    (leaf_inj he).1)
  refine not_pseudocompactSpace_of_isClosed_of_isOpen_singleton hin
    (closed_row_subset 0 Subset.rfl) ?_ h
  rintro _ ⟨x, rfl⟩
  exact open_leaf x 0

/-- A discrete tail extension is compact precisely over a finite space. -/
theorem compact_iff : CompactSpace (DiscreteTailExtension X) ↔ Finite X := by
  refine ⟨fun _ ↦ finite_of_pseudocompact inferInstance, fun _ ↦ isCompact_univ_iff.mp ?_⟩
  exact compact_columns (finite_univ (α := X))

/-- Compact neighbourhoods at roots force finite neighbourhoods in the original space. -/
theorem locallyFinite_of_weaklyLocallyCompact (h : WeaklyLocallyCompactSpace
    (DiscreteTailExtension X)) : LocallyFiniteSpace X := by
  constructor
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds (root x)
  obtain ⟨U, hs, hu, hxu⟩ := mem_nhds_iff.mp hx
  obtain ⟨V, hv, hxv, n, ht⟩ := isOpen_iff.mp hu x hxu
  exact ⟨V, hv.mem_nhds hxv, ((locallyFinite_row n).finite_nonempty_inter_compact hk).subset
    fun y hy ↦ ⟨leaf y n, rfl, hs (ht ⟨hy, leaf_mem_tail.mpr le_rfl⟩)⟩⟩

/-- Compact neighbourhood bases in the extension are equivalent to finite neighbourhoods
in the original space. -/
theorem locallyCompact_iff : LocallyCompactSpace (DiscreteTailExtension X) ↔
    LocallyFiniteSpace X := by
  refine ⟨fun _ ↦ locallyFinite_of_weaklyLocallyCompact inferInstance, fun h ↦ ⟨?_⟩⟩
  intro z U hu
  induction z using induction with
  | leaf x n =>
    exact ⟨_, (open_leaf x n).mem_nhds rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hu),
      isCompact_singleton⟩
  | root x =>
    obtain ⟨W, hs, hw, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨V, hv, hxv, n, ht⟩ := isOpen_iff.mp hw x hx
    obtain ⟨S, hm, hf⟩ := h.out x
    have hi : proj ⁻¹' (S ∩ V) ∈ 𝓝 (root x) :=
      continuous_proj.continuousAt (inter_mem hm (hv.mem_nhds hxv))
    exact ⟨_, inter_mem hi ((isOpen_tail n).mem_nhds (root_mem_tail x n)),
      fun _ hy ↦ hs (ht ⟨hy.1.2, hy.2⟩),
      (compact_columns (hf.inter_of_left V)).inter_right (clopen_tail n).isClosed⟩

/-- Countable neighbourhoods are preserved and reflected. -/
theorem locallyCountable_iff : LocallyCountableSpace (DiscreteTailExtension X) ↔
    LocallyCountableSpace X := by
  refine ⟨fun _ ↦ LocallyCountableSpace.of_embedding embedding.isEmbedding, fun h ↦ ⟨?_⟩⟩
  intro z
  obtain ⟨V, hv, hc⟩ := h.out (proj z)
  refine ⟨_, continuous_proj.continuousAt hv, ?_⟩
  rw [columns]
  have := hc.to_subtype
  exact countable_iUnion fun _ ↦ (countable_range _).insert _

private theorem locallyCountable_of_weaklyLindelof
    (h : ∀ z : DiscreteTailExtension X, ∃ K ∈ 𝓝 z, WeaklyLindelofSpace K) :
    LocallyCountableSpace X := by
  constructor
  intro x
  obtain ⟨K, hx, hk⟩ := h (root x)
  obtain ⟨U, hs, hu, hxu⟩ := mem_nhds_iff.mp hx
  obtain ⟨V, hv, hxv, n, ht⟩ := isOpen_iff.mp hu x hxu
  let F (y : X) : Set K := Subtype.val ⁻¹' {leaf y n}
  have hl : LocallyFinite F := (locallyFinite_row n).preimage_continuous continuous_subtypeVal
  have hc : {y | (F y).Nonempty}.Countable := WeaklyLindelofSpace.countable_nonempty hl
    (fun y ↦ (open_leaf y n).preimage continuous_subtypeVal)
  refine ⟨V, hv.mem_nhds hxv, hc.mono ?_⟩
  intro y hy
  exact ⟨⟨leaf y n, hs (ht ⟨hy, leaf_mem_tail.mpr le_rfl⟩)⟩, rfl⟩

/-- CCC neighbourhoods in the extension force countable neighbourhoods in the base. -/
theorem locallyCountable_of_locallyCCC (h : LocallyCCCSpace (DiscreteTailExtension X)) :
    LocallyCountableSpace X := by
  refine locallyCountable_of_weaklyLindelof fun z ↦ ?_
  obtain ⟨K, hx, hk⟩ := h.out z
  exact ⟨K, hx, WeaklyLindelofSpace.of_ccc hk⟩

/-- Lindelöf neighbourhoods in the extension force countable neighbourhoods in the base. -/
theorem locallyCountable_of_locallyLindelof (h : LocallyLindelofSpace (DiscreteTailExtension X)) :
    LocallyCountableSpace X := by
  refine locallyCountable_of_weaklyLindelof fun z ↦ ?_
  obtain ⟨K, hx, hk⟩ := h.out z
  have := isLindelof_iff_lindelofSpace.mp hk
  exact ⟨K, hx, WeaklyLindelofSpace.of_lindelof⟩

/-- Every nonempty original space yields a nontrivial convergent sequence. -/
theorem hasSequence [Nonempty X] : HasNontrivialConvergentSequence (DiscreteTailExtension X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨leaf x, root x, fun _ _ he ↦ (leaf_inj he).2, tendsto_leaf x⟩

/-- A clopen leaf disconnects the extension. -/
theorem not_connected [Nonempty X] : ¬ PreconnectedSpace (DiscreteTailExtension X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  intro h
  rcases preconnectedSpace_iff_clopen.mp h _ (clopen_leaf x 0) with he | he
  · exact (singleton_nonempty _).ne_empty he
  exact root_ne_leaf x x 0 (he.ge (mem_univ _))

end TopologyByExample.DiscreteTailExtension
