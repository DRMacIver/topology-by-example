/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenSetCount
public import TopologyByExample.Theorems.OpenFamilyCriteria
import Mathlib.Tactic.TypeStar

/-!
# Open sets and networks of a product

An open subset of a product is determined by one open subset of the
first factor for each member of a network of the second factor.
For a given network member N, record the largest open set U for
which the rectangle U × N is contained in the given set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample

section Codes

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {ι : Type*}

/-- An indexed network on Y codes open sets of the product by open sets of X. -/
theorem open_product_code (N : ι → Set Y)
    (hn : ∀ y V, IsOpen V → y ∈ V → ∃ i, y ∈ N i ∧ N i ⊆ V) :
    Nonempty (Opens (X × Y) ↪ (ι → Opens X)) := by
  let p : Opens (X × Y) → ι → Opens X :=
    fun S i ↦ ⟨interior {x | ∀ y ∈ N i, (x, y) ∈ S}, isOpen_interior⟩
  have mono (S T : Opens (X × Y)) (h : p S ≤ p T) : S ≤ T := by
    rintro ⟨x, y⟩ hx
    obtain ⟨U, V, hu, hv, hxu, hyv, he⟩ := isOpen_prod_iff.mp S.isOpen x y hx
    obtain ⟨i, hyi, hi⟩ := hn y V hv hyv
    have hs : U ⊆ {z | ∀ w ∈ N i, (z, w) ∈ S} := by
      intro z hz w hw
      exact he (show (z, w) ∈ U ×ˢ V from ⟨hz, hi hw⟩)
    have hm : x ∈ p S i := interior_maximal hs hu hxu
    have ht : x ∈ interior {z | ∀ w ∈ N i, (z, w) ∈ T} := h i hm
    exact interior_subset ht y hyi
  exact ⟨⟨p, fun S T h ↦ le_antisymm (mono S T h.le) (mono T S h.ge)⟩⟩

/-- Countable topology is preserved on taking a product with a finite topology. -/
theorem CountablyManyOpenSets.prod_finite [CountablyManyOpenSets X] (hf : Finite (Opens Y)) :
    CountablyManyOpenSets (X × Y) := by
  obtain ⟨e⟩ := open_product_code (X := X) (fun V : Opens Y ↦ (V : Set Y))
    (fun _ V hv hy ↦ ⟨⟨V, hv⟩, hy, subset_rfl⟩)
  exact e.injective.countable

end Codes

namespace Cardinals

universe u

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]

/-- A network on the second factor controls the exponential upper bound. -/
theorem openSetCount_prod_le :
    openSetCount (X × Y) ≤ openSetCount X ^ networkWeight Y := by
  obtain ⟨N, hn, hc⟩ := exists_network_mk_le_networkWeight Y
  obtain ⟨e⟩ := open_product_code (X := X) (fun V : N ↦ V.val) (by
    intro y V hv hy
    obtain ⟨A, ha, hm, hs⟩ := hn y V hv hy
    exact ⟨⟨A, ha⟩, hm, hs⟩)
  have h := aleph0_le_openSetCount X
  refine max_le (h.trans (self_le_power _ (one_le_aleph0.trans (aleph0_le_networkWeight Y))))
    ((mk_le_of_injective e.injective).trans ?_)
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right (le_max_right _ _)).trans
    (power_le_power_left (aleph0_pos.trans_le h).ne' hc)

/-- A factor with a finite topology gives no increase in the open set count. -/
theorem openSetCount_prod_le_of_finite (hf : Finite (Opens Y)) :
    openSetCount (X × Y) ≤ openSetCount X := by
  obtain ⟨e⟩ := open_product_code (X := X) (fun V : Opens Y ↦ (V : Set Y))
    (fun _ V hv hy ↦ ⟨⟨V, hv⟩, hy, subset_rfl⟩)
  refine max_le (aleph0_le_openSetCount X) ((mk_le_of_injective e.injective).trans ?_)
  let := Fintype.ofFinite (Opens Y)
  rw [mk_arrow, lift_id, lift_id, mk_fintype (Opens Y)]
  exact (power_le_power_right (le_max_right _ _)).trans (power_nat_le (aleph0_le_openSetCount X))

end Cardinals

end TopologyByExample
