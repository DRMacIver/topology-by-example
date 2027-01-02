/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLabels.Complement

/-!
# Reading all five properties on a compact set of labels

On the labels in the compact set the extra convergence tests
are automatic. Since the complementary support passes even
the first property, we obtain exactly the profile on the union
of the original rows carrying one of the chosen labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Labels

open RowSpectrum

variable {Y K : Type*} [TopologicalSpace Y] [TopologicalSpace K] [T2Space Y] [T2Space K]
  [CompactSpace K] {y : Y} {s : ℕ → Set Y} {g : ℕ → K} {r : Y → K} {F : Set K} {t : K}
  {k : Kind}

theorem inside (ho : ∀ a ≠ y, IsOpen ({a} : Set Y)) (hf : IsCompact F) (ht : t ∈ F) :
    @SelectsOn _ (induced y r F) k (edge y r t) (label y r ⁻¹' F) ↔
      SelectsOn k y (r ⁻¹' F) := by
  refine @selectsOn_section_of_subset _ _ (induced y r F) _ (edge y r t) y k (node y r)
    (node_injective y r) (label y r ⁻¹' F) fun A ha ↦ ?_
  rw [converges ho hf ht]
  exact and_iff_left fun _ hu ↦ finite_empty.subset fun b h ↦
    (h.2 (subset_of_mem_nhdsSet hu (ha h.1))).elim

omit [TopologicalSpace Y] [T2Space Y] [TopologicalSpace K] [T2Space K] [CompactSpace K] in
theorem support (hs : (⋃ i, s i) = univ) (hr : ∀ i, ∀ a ∈ s i, r a = g i) (F : Set K) :
    block s (g ⁻¹' F) = r ⁻¹' F := by
  ext a
  constructor
  · intro h
    obtain ⟨i, hi, ha⟩ := mem_iUnion₂.mp h
    exact show r a ∈ F from (hr i a ha).symm ▸ (show g i ∈ F from hi)
  intro h
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hs.symm.subset (mem_univ a))
  exact mem_iUnion₂.mpr ⟨i, show g i ∈ F from (hr i a hi) ▸ (show r a ∈ F from h), hi⟩

/-- Collapse a compact set of labels with a countable outer base. -/
theorem read (ho : ∀ a ≠ y, IsOpen ({a} : Set Y)) (hs : (⋃ i, s i) = univ)
    (hr : ∀ i, ∀ a ∈ s i, r a = g i) (hb : BaseOne y s)
    (hf : IsCompact F) (hc : (𝓝ˢ F).IsCountablyGenerated) (ht : t ∈ F) :
    Selects k (Collapse.mk (edge y r '' F) (edge y r t)) ↔ g ⁻¹' F ∈ success y s k := by
  change _ ↔ SelectsOn k y (block s (g ⁻¹' F))
  rw [selects hf ht, ← @selectsOn_univ _ k (edge y r t) (induced y r F),
    support hs hr, ← inside ho hf ht]
  refine ⟨fun h ↦ @SelectsOn.mono _ (induced y r F) _ _ _ _ h (subset_univ _), fun h ↦ ?_⟩
  have hw := @SelectsOn.union _ k (edge y r t) _ _ (induced y r F) h
    (outside ho hr hb hf hc ht k)
  rwa [union_compl_self] at hw

end TopologyByExample.Alpha.Labels
