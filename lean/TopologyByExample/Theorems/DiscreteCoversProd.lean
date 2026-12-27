/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCoversPerfect
public import TopologyByExample.Theorems.WeaklySigmaDiscreteSum
import Mathlib.Tactic.TypeStar

/-!
# Products of spaces with discrete covers

Pairing the discrete layers works for all three cover conditions. In
particular the diagonal is Gδ for every σ-closed-discrete space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem discrete_rectangle {A : Set X} {B : Set Y} (ha : IsDiscrete A)
    (hb : IsDiscrete B) : IsDiscrete (A ×ˢ B) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun ⟨x, y⟩ h ↦ ?_
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp ha x h.1
  obtain ⟨V, hv, hf⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hb y h.2
  refine ⟨U ×ˢ V, hu.prod hv, ?_⟩
  rw [Set.prod_inter_prod, he, hf, singleton_prod_singleton]

namespace SigmaDiscreteSpace

/-- Products of σ-discrete spaces are σ-discrete. -/
theorem prod [SigmaDiscreteSpace X] [SigmaDiscreteSpace Y] : SigmaDiscreteSpace (X × Y) := by
  obtain ⟨A, ha, hd⟩ := out (X := X)
  obtain ⟨B, hb, he⟩ := out (X := Y)
  exact ⟨fun n ↦ A n.unpair.1 ×ˢ B n.unpair.2,
    by rw [iUnion_unpair_prod, ha, hb, univ_prod_univ],
    fun _ ↦ discrete_rectangle (hd _) (he _)⟩

/-- Nonempty factors reflect σ-discreteness. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    SigmaDiscreteSpace (X × Y) ↔ SigmaDiscreteSpace X ∧ SigmaDiscreteSpace Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine ⟨fun h ↦ ⟨of_injective (isEmbedding_prodMkLeft y).continuous
    (isEmbedding_prodMkLeft y).injective, of_injective (isEmbedding_prodMkRight x).continuous
      (isEmbedding_prodMkRight x).injective⟩, ?_⟩
  rintro ⟨h, k⟩
  exact prod

end SigmaDiscreteSpace

namespace SigmaClosedDiscreteSpace

/-- Products of σ-closed-discrete spaces are σ-closed-discrete. -/
theorem prod [SigmaClosedDiscreteSpace X] [SigmaClosedDiscreteSpace Y] :
    SigmaClosedDiscreteSpace (X × Y) := by
  obtain ⟨A, ha, hd⟩ := out (X := X)
  obtain ⟨B, hb, he⟩ := out (X := Y)
  exact ⟨fun n ↦ A n.unpair.1 ×ˢ B n.unpair.2,
    by rw [iUnion_unpair_prod, ha, hb, univ_prod_univ],
    fun _ ↦ ⟨(hd _).1.prod (he _).1, discrete_rectangle (hd _).2 (he _).2⟩⟩

/-- Nonempty factors reflect σ-closed-discreteness. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    SigmaClosedDiscreteSpace (X × Y) ↔ SigmaClosedDiscreteSpace X ∧ SigmaClosedDiscreteSpace Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine ⟨fun h ↦ ⟨of_injective (isEmbedding_prodMkLeft y).continuous
    (isEmbedding_prodMkLeft y).injective, of_injective (isEmbedding_prodMkRight x).continuous
      (isEmbedding_prodMkRight x).injective⟩, ?_⟩
  rintro ⟨h, k⟩
  exact prod

/-- The diagonal is Gδ since every subset of the square is Gδ. -/
theorem diagonal [SigmaClosedDiscreteSpace X] : IsGδ (Set.diagonal X) := by
  have : SigmaClosedDiscreteSpace (X × X) := prod
  exact isGδ _

end SigmaClosedDiscreteSpace

namespace WeaklySigmaDiscreteSpace

/-- Products of weakly σ-discrete spaces are weakly σ-discrete. -/
theorem prod [WeaklySigmaDiscreteSpace X] [WeaklySigmaDiscreteSpace Y] :
    WeaklySigmaDiscreteSpace (X × Y) := by
  obtain ⟨A, hd, hc, ha⟩ := out (X := X)
  obtain ⟨B, he, hg, hb⟩ := out (X := Y)
  refine of_layers (fun i j ↦ A i ×ˢ B j) (fun i j ↦ discrete_rectangle (hd i) (he j))
    (fun i j ↦ ?_) ?_
  · rw [closure_prod_eq]
    refine (prod_mono ((initial_closed_iff A).mp hc i) ((initial_closed_iff B).mp hg j)).trans ?_
    rw [iUnion₂_prod_const]
    simp only [prod_iUnion₂, Subset.rfl]
  simp only [← prod_iUnion, ← iUnion_prod_const, ha, hb, univ_prod_univ]

/-- Nonempty factors reflect weak σ-discreteness. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    WeaklySigmaDiscreteSpace (X × Y) ↔ WeaklySigmaDiscreteSpace X ∧ WeaklySigmaDiscreteSpace Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine ⟨fun h ↦ ⟨of_injective (isEmbedding_prodMkLeft y).continuous
    (isEmbedding_prodMkLeft y).injective, of_injective (isEmbedding_prodMkRight x).continuous
      (isEmbedding_prodMkRight x).injective⟩, ?_⟩
  rintro ⟨h, k⟩
  exact prod

end WeaklySigmaDiscreteSpace

end TopologyByExample
