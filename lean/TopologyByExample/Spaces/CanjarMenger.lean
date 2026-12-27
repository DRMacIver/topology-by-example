/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarSelection
public import TopologyByExample.Theorems.ReznichenkoUltrafilter
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# A Menger ultrafilter when the dominating number is the continuum

In the second countable subspace, any open cover reduces to a sequence
of traces of open subsets of Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open Cardinal CardinalCharacteristics CoverGames ReznichenkoUltrafilter

private theorem lift_cover {p : Ultrafilter ℕ}
    {U : Set (Set (Space p))} (hu : Legal .point U) :
    ∃ W : ℕ → Set Bits, (∀ j, IsOpen (W j)) ∧
      (∀ j, Subtype.val ⁻¹' W j ∈ U) ∧ ∀ x ∈ members p, ∃ j, x ∈ W j := by
  have : Nonempty U := hu.1.to_subtype
  have hc : (univ : Set (Space p)) ⊆ ⋃ u : U, u.val := by
    intro x _
    obtain ⟨u, h, hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
    exact mem_iUnion.mpr ⟨⟨u, h⟩, hx (mem_singleton x)⟩
  obtain ⟨f, hf⟩ := isLindelof_univ.indexed_countable_subcover
    (fun u : U ↦ u.val) (fun u ↦ hu.2.1 _ u.property) hc
  choose W ho he using fun j ↦ isOpen_induced_iff.mp (hu.2.1 _ (f j).property)
  refine ⟨W, ho, fun j ↦ (he j).symm ▸ (f j).property, fun x hx ↦ ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hf (mem_univ (⟨x, hx⟩ : Space p)))
  rw [← he j] at hj
  exact ⟨j, hj⟩

/-- Each cover has a finite selection contributing to a cover of the whole ultrafilter. -/
theorem menger_of_resolving {p : Ultrafilter ℕ}
    (h : ∀ V : Screens, Resolves V (members p)) : Wins .point .fin .sequence (Space p) := by
  have hex (U : ℕ → Set (Set (Space p))) (hu : ∀ i, Legal .point (U i)) :
      ∃ F : ℕ → Set (Set (Space p)), (∀ i, F i ⊆ U i ∧ (F i).Finite) ∧
        Covers .point (⋃ i, F i) := by
    choose W ho hm hc using fun i ↦ lift_cover (hu i)
    obtain ⟨g, hg⟩ := select_open h W ho hc
    refine ⟨fun i ↦ (fun j ↦ Subtype.val ⁻¹' W i j) '' Iic (g i), fun i ↦
      ⟨image_subset_iff.mpr fun j _ ↦ hm i j, (finite_Iic _).image _⟩, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨i, j, hj, hx⟩ := hg x.val x.property
    exact ⟨_, mem_iUnion.mpr ⟨i, j, hj, rfl⟩, singleton_subset_iff.mpr hx⟩
  choose! F hf using hex
  refine ⟨F, fun U V n he ↦ ?_, hf⟩
  exact congrArg (fun W ↦ F W n) (funext fun i ↦ he i trivial)

/-- Equality of the dominating number and the continuum suffices for a free
Menger ultrafilter on the natural numbers. -/
theorem exists_menger (hd : dominatingNumber = 𝔠) :
    ∃ p : Ultrafilter ℕ, p.toFilter ≤ cofinite ∧ Wins .point .fin .sequence (Space p) := by
  obtain ⟨p, hp, h⟩ := exists_resolving hd
  exact ⟨p, hp, menger_of_resolving h⟩

end TopologyByExample.Canjar
