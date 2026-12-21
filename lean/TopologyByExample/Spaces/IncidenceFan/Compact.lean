/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceFan.Base
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
import all TopologyByExample.Spaces.IncidenceFan.Restriction

/-!
# Compactness and failure of coherence in the incidence fan

The saturation of the original copy is the compact open complement of
the tip. Its intersection with a row together with its limit is an
infinite discrete set of leaves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.IncidenceFan

open Space

/-- There are two copies of the countable group and one extra point. -/
theorem countable : Countable Space := by
  let g : Option (X ⊕ X) → Space
    | none => tip
    | some (.inl x) => base x
    | some (.inr x) => leaf x
  apply Function.Surjective.countable (f := g)
  rintro (x | x | _)
  · exact ⟨some (.inl x), rfl⟩
  · exact ⟨some (.inr x), rfl⟩
  · exact ⟨none, rfl⟩

private theorem leaf_open (x : X) : IsOpen {leaf x} :=
  ⟨by simp [preimage], by simp, by simp⟩

/-- Every leaf is isolated. -/
theorem isolated : HasIsolatedPoint Space :=
  ⟨leaf (point 1 1), leaf_open _⟩

/-- A strict specialisation from a leaf to its original point cannot be reversed. -/
theorem t0 : T0Space Space := by
  refine ⟨fun x y h ↦ ?_⟩
  by_contra hn
  obtain ⟨z, rfl, rfl⟩ := strict_pair h.specializes hn
  cases h.specializes'.mem_open (leaf_open z) rfl

private theorem open_compl_tip : IsOpen ({tip}ᶜ : Set Space) :=
  ⟨by simp [preimage], by simp, by simp⟩

private theorem compact_compl_tip : IsCompact ({tip}ᶜ : Set Space) := by
  have : NoetherianSpace X := Spaces.Incidence.noetherian
  have he : saturation (range base) = {tip}ᶜ := by
    refine Subset.antisymm (fun _ h ↦ h _ ⟨open_compl_tip, by simp⟩) ?_
    rintro (x | x | _) hx
    · exact subset_saturation _ (mem_range_self x)
    · exact fun _ h ↦ h.1.2.1 x (h.2 (mem_range_self x))
    · exact (hx rfl).elim
  rw [← he]
  exact IsCompact.saturation (isCompact_range base_closed.continuous)

/-- Adjoining the tip to the compact saturation of the base gives the entire fan. -/
theorem compact : CompactSpace Space := by
  apply isCompact_univ_iff.mp
  simpa only [insert_eq, union_compl_self] using compact_compl_tip.insert tip

/-- Intersecting a row with its limit and the compact complement of the
tip leaves an infinite discrete row. -/
theorem not_coherent : ¬ CoherentSpace Space := by
  intro h
  let f : G → Space := fun j ↦ leaf (point 1 j)
  have ht : Tendsto f cofinite (𝓝 tip) :=
    tendsto_nhds.mpr fun _ ho hx ↦ ho.2.2 hx 1
  have hs : IsSaturated (insert tip (range f)) := by
    refine isSaturated_iff_forall_specLE.mpr fun x hx y hy ↦ ?_
    by_cases he : y = x
    · exact he.symm ▸ hx
    obtain ⟨a, rfl, rfl⟩ := strict_pair (specLE_iff_specializes.mp hy) he
    simp [f] at hx
  have hk := h.isCompact_inter _ _ compact_compl_tip (IsOpen.isSaturated open_compl_tip)
    ht.isCompact_insert_range_of_cofinite hs
  have he : {tip}ᶜ ∩ insert tip (range f) = range f := by
    ext z
    cases z <;> simp [f]
  rw [he] at hk
  have hd : IsDiscrete (range f) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨j, rfl⟩
    exact ⟨_, leaf_open (point 1 j), inter_eq_left.mpr (singleton_subset_iff.mpr
      (mem_range_self j))⟩
  have hf : Function.Injective f := fun _ _ he ↦
    congrArg (fun y : X ↦ y.val.2) (leaf.inj he)
  exact infinite_range_of_injective hf (hk.finite hd)

end TopologyByExample.IncidenceFan
