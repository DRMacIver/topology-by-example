/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardLimits
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.SmallClasses

/-!
# Scattered and almost discrete spaces

In scattered spaces the isolated points are dense in the space. Applying
the same argument in every subspace gives a bound on hereditary density.
If there is just one non-isolated point, every open set containing it has
closed discrete complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

variable (X : Type u) [TopologicalSpace X]

/-- All points but one supply a family of disjoint open singletons. -/
theorem card_le_cellularity_of_almostDiscrete [AlmostDiscreteSpace X] :
    card X ≤ cellularity X := by
  obtain ⟨p, _, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  let D := ({p} : Set X)ᶜ
  have hd : #D ≤ cellularity X :=
    mk_le_cellularity_of_isolated (f := (Subtype.val : D → X))
      Subtype.val_injective (fun d ↦ hp _ d.property)
  have he : (Set.univ : Set X) = insert p D := by ext; simp [D, or_not]
  rw [card_le_iff (aleph0_le_cellularity X), ← mk_univ, he]
  exact mk_insert_le.trans ((add_le_add hd le_rfl).trans_eq
    (add_one_eq (aleph0_le_cellularity X)))

/-- One member covering the unique non-isolated point and at most one
per point of the remaining closed discrete set form a subcover. -/
theorem lindelofDegree_le_extent_of_almostDiscrete [AlmostDiscreteSpace X] :
    lindelofDegree X ≤ extent X := by
  obtain ⟨p, _, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  rw [lindelofDegree_le_iff (aleph0_le_extent X)]
  intro U ho hu
  have hc (x : X) : ∃ V ∈ U, x ∈ V := mem_sUnion.mp (hu.symm ▸ mem_univ x)
  obtain ⟨V, hv, hm⟩ := hc p
  have hd : IsDiscrete Vᶜ := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    have hne : x ≠ p := fun h ↦ hx (h.symm ▸ hm)
    exact ⟨{x}, hp _ hne, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  choose g hg hs using fun x : (Vᶜ : Set X) ↦ hc x.val
  refine ⟨insert V (range g), insert_subset hv (range_subset_iff.mpr hg), ?_, ?_⟩
  · have hb := mk_le_extent (ho _ hv).isClosed_compl hd
    exact mk_insert_le.trans ((add_le_add (mk_range_le.trans hb) le_rfl).trans_eq
      (add_one_eq (aleph0_le_extent X)))
  apply eq_univ_of_forall
  intro x
  by_cases h : x ∈ V
  · exact mem_sUnion.mpr ⟨_, mem_insert _ _, h⟩
  exact mem_sUnion.mpr ⟨_, mem_insert_of_mem _ (mem_range_self _), hs ⟨x, h⟩⟩

private theorem dense_isolated [ScatteredSpace X] : Dense {x : X | IsOpen ({x} : Set X)} := by
  apply dense_iff_inter_open.mpr
  intro U ho hn
  obtain ⟨x, hx, V, hv, hs⟩ := ScatteredSpace.exists_isolated hn
  refine ⟨x, hx, isOpen_iff_mem_nhds.mpr ?_⟩
  rintro y (rfl : y = x)
  exact mem_of_superset (inter_mem hv (ho.mem_nhds hx)) hs

/-- Open singletons give a π-base in every scattered space. -/
theorem piWeight_le_cellularity_of_scattered [ScatteredSpace X] :
    piWeight X ≤ cellularity X := by
  let D := {x : X | IsOpen ({x} : Set X)}
  have hd : #D ≤ cellularity X :=
    mk_le_cellularity_of_isolated (f := (Subtype.val : D → X))
      Subtype.val_injective (fun d ↦ d.property)
  refine (piWeight_le_iff (aleph0_le_cellularity X)).mpr
    ⟨(fun x ↦ ({x} : Set X)) '' D, ⟨?_, ?_⟩, mk_image_le.trans hd⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨hx, singleton_nonempty _⟩
  intro U ho hn
  obtain ⟨x, hx, hd⟩ := dense_iff_inter_open.mp (dense_isolated X) _ ho hn
  exact ⟨_, mem_image_of_mem _ hd, singleton_subset_iff.mpr hx⟩

/-- Witness closure with a small set of isolated points at each point. -/
theorem piCharacter_le_tightness_of_scattered [ScatteredSpace X] :
    piCharacter X ≤ tightness X := by
  apply piCharacter_le_of_closure (aleph0_le_tightness X)
  intro x _
  obtain ⟨D, hs, hd, hx⟩ := (tightness_le_iff (X := X)
    (aleph0_le_tightness X)).mp le_rfl _ x (dense_isolated X x)
  exact ⟨D, hd, fun _ h ↦ hs h, hx⟩

/-- Each scattered subspace has a dense discrete set of isolated points. -/
theorem hereditaryDensity_le_spread_of_scattered [ScatteredSpace X] :
    hereditaryDensity X ≤ spread X := by
  rw [hereditaryDensity_le_iff (aleph0_le_spread X)]
  intro S
  let : ScatteredSpace S := ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  exact (density_le_piWeight S).trans ((piWeight_le_cellularity_of_scattered S).trans
    ((cellularity_le_spread S).trans (spread_le_of_isEmbedding IsEmbedding.subtypeVal)))

end TopologyByExample.Cardinals.Standard
