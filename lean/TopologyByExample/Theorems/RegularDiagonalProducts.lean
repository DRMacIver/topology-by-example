/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularGDelta
import Mathlib.Tactic.TypeStar

/-!
# Regular Gδ points and diagonals in products

Pull back point and diagonal neighbourhoods under the projections
and intersect the resulting countably many families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace RegularGDeltaDiagonal

/-- Coordinate projections reduce the product to two intersections. -/
theorem prod (hx : RegularGDeltaDiagonal X) (hy : RegularGDeltaDiagonal Y) :
    RegularGDeltaDiagonal (X × Y) := by
  have he : diagonal (X × Y) = Prod.map Prod.fst Prod.fst ⁻¹' diagonal X ∩
      Prod.map Prod.snd Prod.snd ⁻¹' diagonal Y := Set.ext fun _ ↦ Prod.ext_iff
  rw [RegularGDeltaDiagonal, he]
  exact (IsRegularGDelta.preimage hx (continuous_fst.prodMap continuous_fst)).inter
    (IsRegularGDelta.preimage hy (continuous_snd.prodMap continuous_snd))

/-- Both nonempty factors embed by constant sections. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    RegularGDeltaDiagonal (X × Y) ↔ RegularGDeltaDiagonal X ∧ RegularGDeltaDiagonal Y :=
  ⟨fun h ↦ ⟨of_injective h (continuous_id.prodMk (continuous_const (y := Classical.arbitrary Y)))
      (fun _ _ e ↦ (Prod.mk.inj e).1),
    of_injective h ((continuous_const (y := Classical.arbitrary X)).prodMk continuous_id)
      (fun _ _ e ↦ (Prod.mk.inj e).2)⟩,
    fun ⟨hx, hy⟩ ↦ prod hx hy⟩

/-- Countable products have regular Gδ diagonals whenever their factors do. -/
theorem pi {ι : Type*} [Countable ι] {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    (h : ∀ i, RegularGDeltaDiagonal (A i)) : RegularGDeltaDiagonal (∀ i, A i) := by
  have he : diagonal (∀ i, A i) =
      ⋂ i, Prod.map (Function.eval i) (Function.eval i) ⁻¹' diagonal (A i) := by
    ext p
    exact ⟨fun hh ↦ mem_iInter.mpr (congrFun hh), fun hh ↦ funext (mem_iInter.mp hh)⟩
  rw [RegularGDeltaDiagonal, he]
  exact IsRegularGDelta.iInter fun i ↦ IsRegularGDelta.preimage (h i)
    ((continuous_apply i).prodMap (continuous_apply i))

/-- The countable power reflects the property by the diagonal embedding. -/
theorem power_iff : RegularGDeltaDiagonal (ℕ → X) ↔ RegularGDeltaDiagonal X :=
  ⟨fun h ↦ of_injective (f := fun x _ ↦ x) h (continuous_pi fun _ ↦ continuous_id)
    (fun _ _ he ↦ congrFun he 0), fun h ↦ pi fun _ ↦ h⟩

end RegularGDeltaDiagonal

namespace CountableClosedPseudocharacter

/-- Isolate the two coordinates separately. -/
theorem prod (hx : CountableClosedPseudocharacter X) (hy : CountableClosedPseudocharacter Y) :
    CountableClosedPseudocharacter (X × Y) := by
  intro p
  have he : ({p} : Set (X × Y)) = Prod.fst ⁻¹' {p.1} ∩ Prod.snd ⁻¹' {p.2} :=
    Set.ext fun _ ↦ Prod.ext_iff
  rw [he]
  exact ((hx p.1).preimage continuous_fst).inter ((hy p.2).preimage continuous_snd)

/-- The factors of a nonempty product inherit countable closed pseudocharacter. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    CountableClosedPseudocharacter (X × Y) ↔
      CountableClosedPseudocharacter X ∧ CountableClosedPseudocharacter Y :=
  ⟨fun h ↦ ⟨of_injective h (continuous_id.prodMk (continuous_const (y := Classical.arbitrary Y)))
      (fun _ _ e ↦ (Prod.mk.inj e).1),
    of_injective h ((continuous_const (y := Classical.arbitrary X)).prodMk continuous_id)
      (fun _ _ e ↦ (Prod.mk.inj e).2)⟩,
    fun ⟨hx, hy⟩ ↦ prod hx hy⟩

/-- The countably many coordinate families suffice to isolate a point in the product. -/
theorem pi {ι : Type*} [Countable ι] {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    (h : ∀ i, CountableClosedPseudocharacter (A i)) :
    CountableClosedPseudocharacter (∀ i, A i) := by
  intro x
  have he : ({x} : Set (∀ i, A i)) = ⋂ i, Function.eval i ⁻¹' {x i} := by
    ext y
    exact ⟨fun hh ↦ mem_iInter.mpr (congrFun hh), fun hh ↦ funext (mem_iInter.mp hh)⟩
  rw [he]
  exact IsRegularGDelta.iInter fun i ↦ (h i (x i)).preimage (continuous_apply i)

/-- Countable closed pseudocharacter of a countable power. -/
theorem power_iff : CountableClosedPseudocharacter (ℕ → X) ↔ CountableClosedPseudocharacter X :=
  ⟨fun h ↦ of_injective (f := fun x _ ↦ x) h (continuous_pi fun _ ↦ continuous_id)
    (fun _ _ he ↦ congrFun he 0), fun h ↦ pi fun _ ↦ h⟩

end CountableClosedPseudocharacter

end TopologyByExample
