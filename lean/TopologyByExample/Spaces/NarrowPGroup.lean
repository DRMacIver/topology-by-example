/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NarrowPScattered

/-!
# Real factorization in strongly Choquet P-groups

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NarrowP

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [T2Space G] [PSpace G] [StronglyChoquetSpace G]

/-- Narrowness forces a strong Choquet P-group to be countable discrete. -/
theorem countable_discrete (h : IsNarrow G) : Countable G ∧ DiscreteTopology G := by
  have hs := scattered h continuous_id Function.injective_id
  obtain ⟨x, -, U, hu, he⟩ := scatteredSpace_iff_exists_isolated.mp hs _ univ_nonempty
  have hx : IsOpen ({x} : Set G) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro _ rfl
    exact mem_of_superset hu (fun y hy ↦ he ⟨hy, mem_univ y⟩)
  have h1 : IsOpen ({1} : Set G) := by
    simpa only [image_singleton, inv_mul_cancel] using isOpenMap_mul_left x⁻¹ _ hx
  exact ⟨h.countable id (h1.mem_nhds (mem_singleton _)) fun _ _ hne heq ↦
    hne (inv_mul_eq_one.mp heq), discreteTopology_of_isOpen_singleton_one h1⟩

theorem factor_iff : RFactorizableGroup G ↔ Countable G ∧ DiscreteTopology G := by
  refine ⟨fun h ↦ countable_discrete (narrow_of_factor h), ?_⟩
  rintro ⟨hc, hd⟩ f hf
  exact ⟨G, inferInstance, inferInstance, MonoidHom.id G, f, inferInstance, inferInstance,
    inferInstance, continuous_id, Function.surjective_id, hf, fun _ ↦ rfl⟩

end TopologyByExample.NarrowP
