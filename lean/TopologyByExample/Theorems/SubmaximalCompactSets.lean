/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalFiltered
public import TopologyByExample.Theorems.SmallDiagonalCountability

/-!
# Compact sets in submaximal spaces

Reduce to compacta with one fewer nonisolated point by deleting an
arbitrary open neighbourhood of that point. Either of two countability
conditions then suffices to recover countability of the whole compactum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SubmaximalSpace

variable {X : Type*} [TopologicalSpace X]

private theorem countable_of_finite {K F : Set X} (hk : IsCompact K) (hf : F.Finite)
    (hi : ∀ x ∈ K, x ∉ F → IsOpen ({x} : Set X))
    (hc : ∀ (x : X) (S : Set X), (∀ U, IsOpen U → x ∈ U → (S \ U).Countable) → S.Countable) :
    K.Countable := by
  induction F, hf using Set.Finite.induction_on generalizing K with
  | empty =>
    exact (hk.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨{x}, hi x hx (notMem_empty _), inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩)).countable
  | @insert p F _ _ ih =>
    refine hc p K fun U ho hp ↦ ih (hk.diff ho) ?_
    intro x hx hxf
    refine hi x hx.1 fun h ↦ ?_
    rcases h with rfl | hxf'
    · exact hx.2 hp
    exact hxf hxf'

private theorem compactSets (h : SubmaximalSpace X)
    (hc : ∀ (x : X) (S : Set X), (∀ U, IsOpen U → x ∈ U → (S \ U).Countable) → S.Countable) :
    CompactSetsCountable X := by
  intro K hk
  let F := {x ∈ K | ¬ IsOpen ({x} : Set X)}
  have hf : F.Finite := h.finite_nonisolated hk (sep_subset _ _) fun _ hx ↦ hx.2
  exact countable_of_finite hk hf (fun _ hx hn ↦ Classical.byContradiction fun ho ↦ hn ⟨hx, ho⟩) hc

/-- A small diagonal precludes an uncountable compact subspace of a submaximal space. -/
theorem compactSets_of_smallDiagonal (h : SubmaximalSpace X) (hs : SmallDiagonal X) :
    CompactSetsCountable X :=
  h.compactSets fun _ _ ↦ hs.countable_of_remainder

/-- Gδ points also force all compact subsets of a submaximal space to be countable. -/
theorem compactSets_of_gdeltaPoints (h : SubmaximalSpace X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : CompactSetsCountable X := by
  refine h.compactSets fun x S hc ↦ ?_
  obtain ⟨U, hu, hn, he⟩ := hg x
  have hux : ∀ V ∈ U, x ∈ V := mem_sInter.mp (he.subset (mem_singleton x))
  refine ((hn.biUnion fun V hv ↦ hc V (hu _ hv) (hux V hv)).insert x).mono fun y hy ↦ ?_
  by_cases hxy : y = x
  · exact Or.inl hxy
  refine Or.inr (Classical.byContradiction fun h ↦ hxy ?_)
  apply (show ⋂₀ U ⊆ {x} from he.symm.subset)
  exact mem_sInter.mpr fun V hv ↦ Classical.byContradiction fun hh ↦
    h (mem_iUnion₂.mpr ⟨V, hv, hy, hh⟩)

end TopologyByExample.SubmaximalSpace
