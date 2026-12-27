/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklySigmaDiscrete
public import TopologyByExample.Theorems.BasisMultiplicityOrder
import Mathlib.Tactic.TypeStar

/-!
# Weak σ-discreteness and ranks of the specialization order

The index of first appearance distinguishes comparable points. In
Alexandrov spaces every such rank gives weak σ-discreteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

namespace WeaklySigmaDiscreteSpace

/-- Comparable distinct points have different ranks of first appearance. -/
theorem exists_rank [WeaklySigmaDiscreteSpace X] :
    ∃ r : X → ℕ, ∀ x y, SpecLE x y → r x ≤ r y ∧ (r y ≤ r x → x = y) := by
  classical
  obtain ⟨D, hd, hc, he⟩ := out (X := X)
  have hx (x : X) : ∃ n, x ∈ D n := mem_iUnion.mp (he.symm.subset (mem_univ x))
  let r (x : X) := Nat.find (hx x)
  have hr (x : X) : x ∈ D (r x) := Nat.find_spec (hx x)
  refine ⟨r, fun x y h ↦ ?_⟩
  have hsub : closure ({y} : Set X) ⊆ ⋃ i < r y + 1, D i :=
    closure_minimal (singleton_subset_iff.mpr
      (mem_iUnion₂.mpr ⟨r y, Nat.lt_succ_self _, hr y⟩)) (hc _)
  obtain ⟨n, hn, hxn⟩ := mem_iUnion₂.mp (hsub h)
  have hle : r x ≤ r y := (Nat.find_min' (hx x) hxn).trans (Nat.le_of_lt_succ hn)
  refine ⟨hle, fun hy ↦ ?_⟩
  obtain ⟨U, hu, heq⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd _) x (hr x)
  have hux := (heq.symm.subset (mem_singleton x)).1
  have hdy : y ∈ D (r x) := (hle.antisymm hy).symm ▸ hr y
  exact (show y = x from heq.subset ⟨specLE_iff_forall_isOpen.mp h _ hu hux, hdy⟩).symm

/-- In an Alexandrov space the rank condition is also sufficient. -/
theorem of_rank [AlexandrovDiscrete X] (r : X → ℕ)
    (hr : ∀ x y, SpecLE x y → r x ≤ r y ∧ (r y ≤ r x → x = y)) :
    WeaklySigmaDiscreteSpace X := by
  let D (n : ℕ) := {x | r x = n}
  refine ⟨D, fun n ↦ ?_, fun n ↦ ?_, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨r x, rfl⟩⟩
  · refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨{y | SpecLE x y}, isOpen_iff_forall_specializes.mpr (fun _ _ h h' ↦
        SpecLE.trans h' (specLE_iff_specializes.mpr h)), Subset.antisymm ?_
          (singleton_subset_iff.mpr ⟨specLE_refl _, hx⟩)⟩
    intro y hy
    exact ((hr x y hy.1).2 (le_of_eq ((show r y = n from hy.2).trans
      (show r x = n from hx).symm))).symm
  refine isOpen_compl_iff.mp (isOpen_iff_forall_specializes.mpr fun x y h hy hx ↦ ?_)
  obtain ⟨k, hk, hxe⟩ := mem_iUnion₂.mp hx
  have hle := (hr y x (specLE_iff_specializes.mpr h)).1
  exact hy (mem_iUnion₂.mpr ⟨r y, lt_of_le_of_lt hle
    (lt_of_eq_of_lt (show r x = k from hxe) hk), rfl⟩)

end WeaklySigmaDiscreteSpace

/-- The number of basic open sets through a point supplies a rank. -/
theorem HasPointFiniteBase.weaklySigmaDiscrete [T0Space X] (h : HasPointFiniteBase X) :
    WeaklySigmaDiscreteSpace X := by
  have := h.alexandrov
  obtain ⟨r, hr⟩ := h.exists_rank
  exact WeaklySigmaDiscreteSpace.of_rank r fun x y hxy ↦
    ⟨(hr x y hxy).1, fun hy ↦ hxy.antisymm ((hr x y hxy).2 hy)⟩

end TopologyByExample
