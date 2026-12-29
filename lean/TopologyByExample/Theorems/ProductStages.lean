/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Basic
import Mathlib.Data.Set.Restrict

/-!
# Initial projections in a product

Restriction to the coordinates below a stage partitions a product into fibres.
A set is saturated at that stage if membership is constant on each fibre.
The set operations only use invariance under a relation, so they also apply
when the projection retains a separate factor at every stage.

For a well-founded index order, an initial segment can be extended by a
recursion whose rule at each coordinate only depends on earlier coordinates.

The original arguments were written by Gemini (Google's AI model) and Codex
(OpenAI's AI model) under the direction of David R. MacIver.
This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.ProductStages

variable {X : Type*}

/-- Membership is constant on related pairs. -/
def Saturated (r : X → X → Prop) (S : Set X) : Prop :=
  ∀ ⦃x y⦄, r x y → (x ∈ S ↔ y ∈ S)

namespace Saturated

variable {r : X → X → Prop} {S T : Set X}

theorem empty (r : X → X → Prop) : Saturated r ∅ := fun _ _ _ ↦ Iff.rfl

theorem univ (r : X → X → Prop) : Saturated r Set.univ := fun _ _ _ ↦ Iff.rfl

theorem compl (hS : Saturated r S) : Saturated r Sᶜ := fun _ _ h ↦ not_congr (hS h)

theorem union (hS : Saturated r S) (hT : Saturated r T) : Saturated r (S ∪ T) :=
  fun _ _ h ↦ or_congr (hS h) (hT h)

theorem inter (hS : Saturated r S) (hT : Saturated r T) : Saturated r (S ∩ T) :=
  fun _ _ h ↦ and_congr (hS h) (hT h)

theorem sdiff (hS : Saturated r S) (hT : Saturated r T) : Saturated r (S \ T) :=
  hS.inter hT.compl

theorem iUnion {ι : Sort*} {S : ι → Set X} (hS : ∀ i, Saturated r (S i)) :
    Saturated r (⋃ i, S i) := by
  intro x y h
  simp only [mem_iUnion]
  exact exists_congr fun i ↦ hS i h

theorem iInter {ι : Sort*} {S : ι → Set X} (hS : ∀ i, Saturated r (S i)) :
    Saturated r (⋂ i, S i) := by
  intro x y h
  simp only [mem_iInter]
  exact forall_congr' fun i ↦ hS i h

end Saturated

variable {ι F : Type*} [Preorder ι] {α β : ι} {x y z : ι → F}

/-- Restrict a point of the product to the coordinates strictly below `α`. -/
def proj (α : ι) (x : ι → F) : Iio α → F := (Iio α).domRestrict x

/-- Two points agree at every coordinate strictly below `α`. -/
def Agree (α : ι) (x y : ι → F) : Prop := ∀ ξ < α, x ξ = y ξ

/-- Membership in the set is determined by coordinates strictly below `α`. -/
abbrev SatBelow (α : ι) (S : Set (ι → F)) : Prop := Saturated (Agree α) S

theorem agree_refl (α : ι) (x : ι → F) : Agree α x x := fun _ _ ↦ rfl

theorem agree_symm (h : Agree α x y) : Agree α y x :=
  Set.EqOn.symm (s := Iio α) h

theorem agree_trans (h₁ : Agree α x y) (h₂ : Agree α y z) : Agree α x z :=
  Set.EqOn.trans (s := Iio α) h₁ h₂

theorem agree_mono (hβα : β ≤ α) (h : Agree α x y) : Agree β x y :=
  Set.EqOn.mono (Iio_subset_Iio hβα) h

theorem agree_iff_proj_eq : Agree α x y ↔ proj α x = proj α y :=
  (Set.domRestrict_eq_domRestrict_iff (s := Iio α) (f₁ := x) (f₂ := y)).symm

theorem satBelow_mono (hβα : β ≤ α) {S : Set (ι → F)} (hS : SatBelow β S) : SatBelow α S :=
  fun _ _ hxy ↦ hS (agree_mono hβα hxy)

theorem satBelow_not_agree (α : ι) (p : ι → F) : SatBelow α {y | ¬ Agree α y p} :=
  fun _ _ hxy ↦ not_congr ⟨agree_trans (agree_symm hxy), agree_trans hxy⟩

/-- Preserve `y` below `α`, and solve the equations `x i = g i hi x` at indices
`i ≥ α` satisfying `P`. Each equation can use all the earlier coordinates.
During the recursion we fill the remaining coordinates with values of `y`. -/
theorem exists_extension_on [WellFoundedLT ι] (α : ι) (y : ι → F) {P : ι → Prop}
    (g : ∀ i, P i → (ι → F) → F)
    (hg : ∀ i hi x z, Agree i x z → g i hi x = g i hi z) :
    ∃ x, Agree α x y ∧ ∀ i (hi : P i), α ≤ i → x i = g i hi x := by
  classical
  let step (i : ι) (past : ∀ j, j < i → F) : F :=
    if h : α ≤ i ∧ P i then g i h.2 (fun j ↦ if hj : j < i then past j hj else y j)
    else y i
  let x : ι → F := wellFounded_lt.fix step
  have hx (i : ι) : x i = step i (fun j _ ↦ x j) := wellFounded_lt.fix_eq step i
  refine ⟨x, fun i hi ↦ ?_, fun i hi h ↦ ?_⟩
  · rw [hx]
    exact dite_eq_right (fun h ↦ hi.not_ge h.1)
  · rw [hx]
    dsimp only [step]
    rw [dite_eq_left (And.intro h hi)]
    exact hg i hi _ x fun j hj ↦ dite_eq_left hj

/-- Extend an initial segment by a rule depending only on earlier coordinates. -/
theorem exists_extension [WellFoundedLT ι] (α : ι) (y : ι → F)
    (g : ι → (ι → F) → F) (hg : ∀ i ⦃x z⦄, Agree i x z → g i x = g i z) :
    ∃ x, Agree α x y ∧ ∀ i, α ≤ i → x i = g i x := by
  obtain ⟨x, hxy, hx⟩ := exists_extension_on α y (P := fun _ ↦ True) (fun i _ ↦ g i)
    (fun i _ _ _ h ↦ hg i h)
  exact ⟨x, hxy, fun i ↦ hx i trivial⟩

variable [TopologicalSpace F]

theorem continuous_proj (α : ι) : Continuous (proj (F := F) α) :=
  Pi.continuous_domRestrict (Iio α)

/-- The fibres of an initial projection are closed if the factor is T₁. -/
theorem isClosed_agree [T1Space F] (α : ι) (p : ι → F) :
    IsClosed {x | Agree α x p} := by
  simp only [agree_iff_proj_eq]
  exact isClosed_singleton.preimage (continuous_proj α)

end TopologyByExample.ProductStages
