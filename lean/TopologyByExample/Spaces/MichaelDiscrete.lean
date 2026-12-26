/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelModification
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Topology.DiscreteSubset

/-!
# Discrete subspaces of Michael modifications and their products

The points outside the retained set form a discrete subspace. In a
product with the original topology on those points, the corresponding
diagonal is closed as well.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

variable {X : Type} [TopologicalSpace X] {D L : Set X}

/-- The points outside the retained set. -/
def isolated (D L : Set X) : Set (Space D L) := out ⁻¹' Dᶜ

/-- Every subset of the isolated part is discrete. -/
theorem discrete_of_subset {A : Set (Space D L)} (ha : A ⊆ isolated D L) : IsDiscrete A := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun p hp ↦
    ⟨{p}, open_singleton (ha hp), inter_eq_left.mpr (singleton_subset_iff.mpr hp)⟩

omit [TopologicalSpace X] in
/-- The isolated part corresponds exactly to the difference of the two subsets. -/
theorem image_isolated : out '' isolated D L = L \ D := by
  ext y
  constructor
  · rintro ⟨p, hp, rfl⟩
    exact ⟨(mem p).resolve_left hp, hp⟩
  rintro ⟨hy, hn⟩
  exact ⟨point y (.inr hy), hn, rfl⟩

omit [TopologicalSpace X] in
/-- There are uncountably many isolated points. -/
theorem uncountable_isolated (hc : D.Countable) (hl : ¬L.Countable) :
    ¬(isolated D L).Countable := by
  intro h
  have hs := h.image out
  rw [image_isolated] at hs
  exact hl ((hs.union hc).mono (fun _ hy ↦ or_iff_not_imp_right.mpr fun hn ↦ ⟨hy, hn⟩))

omit [TopologicalSpace X] in
/-- The carrier is uncountable if the second subset is. -/
theorem not_countable (hl : ¬L.Countable) : ¬Countable (Space D L) := by
  intro _
  have h := countable_range (out : Space D L → X)
  rw [range_out] at h
  exact hl (h.mono subset_union_right)

/-- A countable retained part cannot restore hereditary Lindelöfness. -/
theorem not_hereditarilyLindelof (hc : D.Countable) (hl : ¬L.Countable) :
    ¬HereditarilyLindelofSpace (Space D L) := by
  intro _
  exact uncountable_isolated hc hl
    ((HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete
      (discrete_of_subset Subset.rfl))

/-- With countably many retained points hereditary Lindelöfness is
equivalent to countability of the second subset. -/
theorem hereditarilyLindelof_iff (hc : D.Countable) :
    HereditarilyLindelofSpace (Space D L) ↔ L.Countable := by
  refine ⟨fun h ↦ by_contra fun hn ↦ not_hereditarilyLindelof hc hn h, fun hl ↦ ?_⟩
  have : Countable (Space D L) := (hc.union hl).to_subtype
  exact ⟨fun s _ ↦ (to_countable s).isLindelof⟩

/-- The coincidence set of the two inclusions into the ambient space. -/
def diagonal (D L A : Set X) : Set (A × Space D L) :=
  {p | p.1.val = out p.2}

/-- Over a disjoint set in a Hausdorff ambient space the diagonal is
closed and discrete. -/
theorem closed_discrete [T2Space X] {A : Set X} (hd : Disjoint A D) :
    IsClosed (diagonal D L A) ∧ IsDiscrete (diagonal D L A) := by
  have hc : IsClosed (diagonal D L A) :=
    isClosed_eq (continuous_subtypeVal.comp continuous_fst) (continuous_out.comp continuous_snd)
  refine ⟨hc, isDiscrete_iff_forall_mem_exists_isOpen.mpr fun p hp ↦ ?_⟩
  have he : p.1.val = out p.2 := hp
  have hn : out p.2 ∉ D := fun h ↦ disjoint_left.mp hd p.1.property (he ▸ h)
  refine ⟨Prod.snd ⁻¹' {p.2}, (open_singleton hn).preimage continuous_snd, ?_⟩
  refine eq_singleton_iff_unique_mem.mpr ⟨⟨rfl, hp⟩, ?_⟩
  rintro q ⟨heq, hq⟩
  have h2 : q.2 = p.2 := heq
  exact Prod.ext (Subtype.ext ((show q.1.val = out q.2 from hq).trans
    ((congrArg out h2).trans he.symm))) h2

/-- An uncountable overlap outside the retained part prevents Lindelöfness
of the product. -/
theorem product_not_lindelof [T2Space X] {A : Set X} (hd : Disjoint A D)
    (hu : ¬(A ∩ L).Countable) : ¬LindelofSpace (A × Space D L) := by
  intro _
  obtain ⟨hc, hi⟩ := closed_discrete (L := L) hd
  refine hu (((hc.isLindelof.countable_of_isDiscrete hi).image (fun p ↦ p.1.val)).mono ?_)
  rintro x ⟨ha, hl⟩
  exact ⟨(⟨x, ha⟩, point x (.inr hl)), rfl, rfl⟩

end TopologyByExample.MichaelModification
