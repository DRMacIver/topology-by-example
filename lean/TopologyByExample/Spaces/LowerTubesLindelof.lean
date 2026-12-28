/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LowerTubes
public import TopologyByExample.Theorems.LindelofDeleted
public import TopologyByExample.Theorems.LindelofPowers

/-!
# Lindelöf powers and the deleted square of the lower tubes

A neighbourhood of the point one level higher contains an ordinary product
neighbourhood of the original point. On the deleted square the two shifted
points are still distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.LowerTubes

private theorem lindelof_shift {Y Z : Type*} [TopologicalSpace Y] [SecondCountableTopology Y]
    [TopologicalSpace Z] (s : Set Z) {p q : Y → Z} (hp : Surjective p)
    (hs : ∀ y, p y ∈ s → q y ∈ s) (ht : ∀ y, Tendsto p (𝓝 y) (𝓝 (q y))) : IsLindelof s := by
  refine isLindelof_of_countable_subcover fun U ho hc ↦ ?_
  let V i := interior (p ⁻¹' U i)
  have hv : p ⁻¹' s ⊆ ⋃ i, V i := by
    intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (hs y hy))
    exact mem_iUnion.mpr ⟨i, mem_interior_iff_mem_nhds.mpr ((ht y) ((ho i).mem_nhds hi))⟩
  obtain ⟨A, ha, hsub⟩ := (HereditarilyLindelofSpace.isLindelof _).elim_countable_subcover V
    (fun _ ↦ isOpen_interior) hv
  refine ⟨A, ha, fun z hz ↦ ?_⟩
  obtain ⟨y, rfl⟩ := hp z
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hsub (show y ∈ p ⁻¹' s from hz))
  exact mem_iUnion₂.mpr ⟨i, hi, show y ∈ p ⁻¹' U i from interior_subset h⟩

private abbrev Ordinary := (ℕ → ℝ) × ℕ

private def point (y : Ordinary) : Space := ⟨y.1, y.2⟩

private def shift (y : Ordinary) : Space := ⟨y.1, y.2 + 1⟩

private theorem onto : Surjective point := fun ⟨x, n⟩ ↦ ⟨(x, n), rfl⟩

private theorem shifted (y : Ordinary) : Tendsto point (𝓝 y) (𝓝 (shift y)) := by
  refine tendsto_nhds.mpr fun U ho hu ↦ ?_
  obtain ⟨V, hv, hy, hs⟩ := ho _ hu
  have hn : IsOpen ({y.2} : Set ℕ) := isOpen_discrete _
  filter_upwards [(hv.prod hn).mem_nhds (show y ∈ V ×ˢ {y.2} from ⟨hy, rfl⟩)]
    with z hz
  exact hs (point z) (Nat.lt_succ_of_le (le_of_eq hz.2)) hz.1

/-- All countably many coordinates may be shifted together. -/
theorem powerfullyLindelof : PowerfullyLindelof Space := by
  refine ⟨lindelof_shift univ (p := fun f : ℕ → Ordinary ↦ point ∘ f)
    (q := fun f ↦ shift ∘ f) ?_ (fun _ _ ↦ trivial) ?_⟩
  · intro f
    choose g hg using fun i ↦ onto (f i)
    exact ⟨g, funext hg⟩
  exact fun f ↦ tendsto_pi_nhds.mpr fun i ↦
    (shifted (f i)).comp ((continuous_apply i).tendsto f)

/-- Distinct points have distinct shifts, so the same argument covers the deleted square. -/
theorem lindelofDeletedSquare : LindelofDeletedSquare Space := by
  refine lindelof_shift (diagonal Space)ᶜ (p := Prod.map point point)
    (q := Prod.map shift shift) (onto.prodMap onto) ?_ ?_
  · intro y h he
    have h₁ := congrArg Space.base (show shift y.1 = shift y.2 from he)
    have h₂ := congrArg Space.level (show shift y.1 = shift y.2 from he)
    apply h
    exact congrArg₂ Space.mk h₁ (Nat.succ.inj h₂)
  exact fun y ↦ ((shifted y.1).comp (continuous_fst.tendsto y)).prodMk_nhds
    ((shifted y.2).comp (continuous_snd.tendsto y))

end TopologyByExample.LowerTubes
