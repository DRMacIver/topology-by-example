/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.DiagonalDegree
public import TopologyByExample.Cardinals.ClosedPseudocharacterBounds
public import TopologyByExample.Theorems.GDeltaProperties
import Mathlib.Tactic.TypeStar

/-!
# Diagonal bounds and continuous injections

Take sections to compare diagonal and point invariants. Pull back a
diagonal along the square of a continuous injection to compare spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {κ : Cardinal.{u}}

/-- A Gδ diagonal has a T₁ domain. -/
theorem t1Space_of_gdeltaDiagonal (h : IsGδ (diagonal X)) : T1Space X :=
  t1Space_of_gdeltaPoints (gdeltaPoints_of_gdeltaDiagonal h)

/-- Singleton intersections using the identity operation. -/
theorem pseudocharacter_le_iff_intersection [T1Space X] (hκ : ℵ₀ ≤ κ) :
    pseudocharacter X ≤ κ ↔ ∀ x : X, HasOpenIntersection {x} id κ := by
  rw [pseudocharacter_le_iff hκ]
  refine forall_congr' fun x ↦ ⟨?_, ?_⟩
  · rintro ⟨U, ho, he, hm⟩
    refine ⟨U, fun u hu ↦ ⟨ho _ hu, he.symm.subset.trans (sInter_subset_of_mem hu)⟩, ?_, hm⟩
    simpa only [id, sInter_eq_biInter] using he
  rintro ⟨U, ho, he, hm⟩
  exact ⟨U, fun _ hu ↦ (ho _ hu).1, by simpa only [id, sInter_eq_biInter] using he, hm⟩

/-- Singleton intersections using closure. -/
theorem closedPseudocharacter_le_iff_intersection [T2Space X] (hκ : ℵ₀ ≤ κ) :
    closedPseudocharacter X ≤ κ ↔ ∀ x : X, HasOpenIntersection {x} closure κ := by
  rw [closedPseudocharacter_le_iff hκ]
  simp only [HasOpenIntersection, singleton_subset_iff]

/-- Sections of open neighbourhoods of the diagonal isolate single points. -/
theorem pseudocharacter_le_diagonalDegree (X : Type u) [TopologicalSpace X] [T1Space X] :
    pseudocharacter X ≤ diagonalDegree X := by
  have hκ := aleph0_le_diagonalDegree X
  exact (pseudocharacter_le_iff_intersection hκ).mpr fun x ↦
    ((diagonalDegree_le_iff hκ).mp le_rfl).preimage_id
      (continuous_id.prodMk (continuous_const (y := x)))

/-- Sections of closed neighbourhoods of the diagonal isolate single points. -/
theorem closedPseudocharacter_le_regularDiagonalDegree
    (X : Type u) [TopologicalSpace X] [T25Space X] :
    closedPseudocharacter X ≤ regularDiagonalDegree X := by
  have hκ := aleph0_le_regularDiagonalDegree X
  exact (closedPseudocharacter_le_iff_intersection hκ).mpr fun x ↦
    ((regularDiagonalDegree_le_iff hκ).mp le_rfl).preimage_closure
      (continuous_id.prodMk (continuous_const (y := x)))

/-- A continuous injection pulls the target diagonal back to the source diagonal. -/
theorem diagonalDegree_le_of_injective [T1Space Y] {f : X → Y}
    (hf : Continuous f) (hi : Function.Injective f) :
    diagonalDegree X ≤ diagonalDegree Y := by
  have : T1Space X := by
    refine ⟨fun x ↦ ?_⟩
    have he : f ⁻¹' {f x} = {x} := Set.ext fun _ ↦ hi.eq_iff
    exact he ▸ isClosed_singleton.preimage hf
  have hκ := aleph0_le_diagonalDegree Y
  have he : Prod.map f f ⁻¹' diagonal Y = diagonal X := Set.ext fun _ ↦ hi.eq_iff
  exact (diagonalDegree_le_iff hκ).mpr (he ▸
    ((diagonalDegree_le_iff hκ).mp le_rfl).preimage_id (hf.prodMap hf))

/-- Continuous injections pull back families witnessing regular diagonal degree. -/
theorem regularDiagonalDegree_le_of_injective [T25Space Y] {f : X → Y}
    (hf : Continuous f) (hi : Function.Injective f) :
    regularDiagonalDegree X ≤ regularDiagonalDegree Y := by
  have := T25Space.of_injective_continuous hi hf
  have hκ := aleph0_le_regularDiagonalDegree Y
  have he : Prod.map f f ⁻¹' diagonal Y = diagonal X := Set.ext fun _ ↦ hi.eq_iff
  exact (regularDiagonalDegree_le_iff hκ).mpr (he ▸
    ((regularDiagonalDegree_le_iff hκ).mp le_rfl).preimage_closure (hf.prodMap hf))

/-- Singletons in the deleted square give the cardinality bound. -/
theorem diagonalDegree_le_card (X : Type u) [TopologicalSpace X] [T1Space X] :
    diagonalDegree X ≤ card X := by
  let U (p : X × X) := ({p} : Set (X × X))ᶜ
  have hm : #(X × X) ≤ card X := by
    simp only [mk_prod, lift_id]
    exact (mul_le_mul' (mk_le_card X) (mk_le_card X)).trans_eq (mul_eq_self (aleph0_le_card X))
  have ho (p : X × X) (hp : p ∉ diagonal X) : diagonal X ⊆ U p :=
    fun _ hh he ↦ hp (he ▸ hh)
  refine (diagonalDegree_le_iff (aleph0_le_card X)).mpr
    ⟨U '' (diagonal X)ᶜ, forall_mem_image.mpr (fun p hp ↦
      ⟨isClosed_singleton.isOpen_compl, ho p hp⟩), Subset.antisymm ?_ ?_,
      mk_image_le.trans ((mk_set_le _).trans hm)⟩
  · intro p hp
    by_contra hn
    exact mem_iInter₂.mp hp _ (mem_image_of_mem U hn) rfl
  intro p hp
  refine mem_iInter₂.mpr ?_
  rintro _ ⟨q, hq, rfl⟩
  exact ho _ hq hp

end TopologyByExample.Cardinals
