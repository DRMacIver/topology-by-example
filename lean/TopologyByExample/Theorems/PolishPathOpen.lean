/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin009

/-!
# Open mapping for Polish groups

Apply Effros's neighbourhood theorem to a transitive action and then to
left translation along a surjective homomorphism. The target needs only
to be metrizable and Baire.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open TopologicalSpace Function Set

namespace TopologyByExample.PolishGroup

variable {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G] [PolishSpace G]

/-- Orbit maps of continuous transitive actions of Polish groups on
metrizable Baire spaces are open. -/
theorem isOpenMap_orbit {X : Type*} [TopologicalSpace X] [MetrizableSpace X] [BaireSpace X]
    (act : G → X → X) (ha : Continuous fun p : G × X ↦ act p.1 p.2)
    (h₁ : ∀ x, act 1 x = x) (hm : ∀ g h x, act (g * h) x = act g (act h x))
    (ht : ∀ x y, ∃ g, act g x = y) (x : X) : IsOpenMap fun g ↦ act g x := by
  let := upgradeIsCompletelyMetrizable G
  let := metrizableSpaceMetric X
  intro U hu
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro _ ⟨g, hg, rfl⟩
  have hv := hu.preimage (continuous_mul_const g)
  have h1 : 1 ∈ (fun h ↦ h * g) ⁻¹' U := by simpa only [mem_preimage, one_mul]
  have hn := OpenProblems.Solutions.UniformlyPathConnected.effros_nhds_of_transitive
    act ha h₁ hm ht (act g x) hv h1
  refine Filter.mem_of_superset hn ?_
  rintro _ ⟨h, hh, rfl⟩
  exact ⟨h * g, hh, hm h g x⟩

/-- A continuous surjective group homomorphism from a Polish group onto
a metrizable Baire group is open. -/
theorem isOpenMap_of_surjective {H : Type*} [TopologicalSpace H] [Group H]
    [IsTopologicalGroup H] [MetrizableSpace H] [BaireSpace H]
    {F : Type*} [FunLike F G H] [MonoidHomClass F G H] (f : F)
    (hf : Continuous f) (hs : Surjective f) : IsOpenMap f := by
  have ht (x y : H) : ∃ g, f g * x = y := by
    obtain ⟨g, hg⟩ := hs (y * x⁻¹)
    exact ⟨g, by rw [hg, inv_mul_cancel_right]⟩
  simpa only [mul_one] using isOpenMap_orbit (fun g x ↦ f g * x)
    ((hf.comp continuous_fst).mul continuous_snd) (fun x ↦ by rw [map_one, one_mul])
    (fun g h x ↦ by rw [map_mul, mul_assoc]) ht 1

end TopologyByExample.PolishGroup
