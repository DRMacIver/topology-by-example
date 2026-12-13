/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
import all TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace

/-!
# Homeomorphisms of the compact T₁ grid space

Facts about the homeomorphisms of `Spaces.CompactT1NonCompactOpenHomeoSpace.Point`, the grid
`ℕ × ℤ` of isolated points with two added points `apex` (whose neighbourhoods contain all but
finitely many points of the half grid `ℕ × ℕ`) and `infinity` (whose neighbourhoods are cofinite):

* `homeomorph_infinity`, `homeomorph_apex`: every homeomorphism fixes `infinity` (the only point
  all of whose neighbourhoods are cofinite) and `apex` (the only other non-isolated point);
* `swapHomeo`: exchanging two grid points is a homeomorphism;
* `motion`: translating one row by one step is a homeomorphism of infinite order.

Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1

open Set TopologyByExample TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point

/-- The open sets of the grid space. -/
theorem isOpen_iff {U : Set Point} :
    IsOpen U ↔ (infinity ∈ U → Uᶜ.Finite) ∧ (apex ∈ U → (half \ U).Finite) :=
  Iff.rfl

/-- The complement of the half grid is infinite. -/
theorem infinite_compl_half : (halfᶜ : Set Point).Infinite := by
  have : Set.Infinite (range fun k : ℕ ↦ cell 0 (-(k : ℤ) - 1)) :=
    infinite_range_of_injective fun a b h ↦ by simp at h; omega
  refine this.mono ?_
  rintro _ ⟨k, rfl⟩
  change ¬(0 ≤ -(k : ℤ) - 1)
  omega

/-- The half grid minus a finite set is infinite. -/
theorem infinite_half_diff (F : Set Point) (hF : F.Finite) : (half \ F).Infinite := by
  have : Set.Infinite (range fun k : ℕ ↦ cell 0 (k : ℤ)) :=
    infinite_range_of_injective fun a b h ↦ by simpa using h
  have hsub : range (fun k : ℕ ↦ cell 0 (k : ℤ)) ⊆ half := by
    rintro _ ⟨k, rfl⟩
    change (0 : ℤ) ≤ k
    omega
  exact fun h ↦ this ((h.union hF).subset fun x hx ↦
    (em (x ∈ F)).elim Or.inr fun hxF ↦ Or.inl ⟨hsub hx, hxF⟩)

/-- Grid points are isolated. -/
theorem isOpen_singleton_cell (i : ℕ) (j : ℤ) : IsOpen ({cell i j} : Set Point) :=
  ⟨fun h ↦ by simp at h, fun h ↦ by simp at h⟩

/-- `apex` is not isolated. -/
theorem not_isOpen_singleton_apex : ¬IsOpen ({apex} : Set Point) := fun h ↦
  infinite_half_diff {apex} (finite_singleton _) (h.2 rfl)

/-- Every neighbourhood of `apex` contains a grid point. -/
theorem exists_cell_mem {U : Set Point} (hU : IsOpen U) (ha : apex ∈ U) :
    ∃ i j, cell i j ∈ U := by
  obtain ⟨x, ⟨hxh, hxa⟩, hxU⟩ :=
    ((infinite_half_diff {apex} (finite_singleton _)).sdiff (hU.2 ha)).nonempty
  cases x with
  | apex => exact (hxa rfl).elim
  | infinity => exact hxh.elim
  | cell i j => exact ⟨i, j, not_not.1 fun h ↦ hxU ⟨hxh, h⟩⟩

/-- Every homeomorphism fixes `infinity`, the only point all of whose neighbourhoods are
cofinite. -/
theorem homeomorph_infinity (h : Point ≃ₜ Point) : h infinity = infinity := by
  have hP : ∀ U : Set Point, IsOpen U → h infinity ∈ U → Uᶜ.Finite := by
    intro U hU hiU
    have h1 : (h ⁻¹' U)ᶜ.Finite := (hU.preimage h.continuous).1 hiU
    have : Uᶜ = h '' (h ⁻¹' U)ᶜ := by
      rw [← preimage_compl, h.image_preimage]
    rw [this]
    exact h1.image _
  rcases hx : h infinity with _ | _ | ⟨i, j⟩
  · have := hP half ⟨False.elim, fun _ ↦ by simp⟩ (hx ▸ trivial)
    exact (infinite_compl_half this).elim
  · rfl
  · have := hP {cell i j} (isOpen_singleton_cell i j) (hx ▸ rfl)
    exact ((infinite_compl_half.sdiff (finite_singleton (cell i j))).not_finite
      (this.subset fun x hx ↦ hx.2)).elim

/-- Every homeomorphism fixes `apex`, the only non-isolated point other than `infinity`. -/
theorem homeomorph_apex (h : Point ≃ₜ Point) : h apex = apex := by
  rcases hx : h apex with _ | _ | ⟨i, j⟩
  · rfl
  · rw [← homeomorph_infinity h] at hx
    exact absurd (h.injective hx) (by simp)
  · apply absurd _ not_isOpen_singleton_apex
    have : h ⁻¹' {cell i j} = {apex} := by
      ext y
      simp only [mem_preimage, mem_singleton_iff]
      exact ⟨fun hy ↦ h.injective (hy.trans hx.symm), fun hy ↦ hy ▸ hx⟩
    rw [← this]
    exact (isOpen_singleton_cell i j).preimage h.continuous

/-- An equivalence of the grid space fixing `apex` and `infinity` and moving only finitely many
points of the half grid out of it is continuous. -/
theorem continuous_of_equiv (e : Point ≃ Point) (ha : e apex = apex) (hi : e infinity = infinity)
    (hfin : {x | x ∈ half ∧ e x ∉ half}.Finite) : Continuous e := by
  refine continuous_def.2 fun U hU ↦ ⟨fun hiU ↦ ?_, fun haU ↦ ?_⟩
  · have := (hU.1 (by simpa [hi] using hiU)).preimage e.injective.injOn
    simpa [preimage_compl] using this
  · have h1 := (hU.2 (by simpa [ha] using haU)).preimage e.injective.injOn
    refine (h1.union hfin).subset fun x ⟨hxh, hxU⟩ ↦ ?_
    by_cases hex : e x ∈ half
    · exact Or.inl ⟨hex, hxU⟩
    · exact Or.inr ⟨hxh, hex⟩

/-- Exchanging two grid points is a homeomorphism. -/
def swapHomeo (a b : Point) (ha : ∃ i j, a = cell i j) (hb : ∃ i j, b = cell i j) :
    Point ≃ₜ Point where
  toEquiv := Equiv.swap a b
  continuous_toFun := continuous_of_equiv _
    (Equiv.swap_apply_of_ne_of_ne (by rintro rfl; simp at ha) (by rintro rfl; simp at hb))
    (Equiv.swap_apply_of_ne_of_ne (by rintro rfl; simp at ha) (by rintro rfl; simp at hb))
    ((finite_singleton a).insert b |>.subset fun x ⟨hxh, hx⟩ ↦ by
      by_contra hne
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at hne
      exact hx (by rwa [Equiv.swap_apply_of_ne_of_ne hne.2 hne.1]))
  continuous_invFun := continuous_of_equiv _
    (Equiv.swap_apply_of_ne_of_ne (by rintro rfl; simp at ha) (by rintro rfl; simp at hb))
    (Equiv.swap_apply_of_ne_of_ne (by rintro rfl; simp at ha) (by rintro rfl; simp at hb))
    ((finite_singleton a).insert b |>.subset fun x ⟨hxh, hx⟩ ↦ by
      by_contra hne
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at hne
      exact hx (by rwa [Equiv.swap_apply_of_ne_of_ne hne.2 hne.1]))

/-- `swapHomeo a b` sends `a` to `b`. -/
theorem swapHomeo_apply_left (a b : Point) (ha : ∃ i j, a = cell i j) (hb : ∃ i j, b = cell i j) :
    swapHomeo a b ha hb a = b :=
  Equiv.swap_apply_left a b

/-- Translation of row `0` by `d` steps. -/
def rowShift (d : ℤ) : Point → Point
  | apex => apex
  | infinity => infinity
  | cell i j => cell i (if i = 0 then j + d else j)

/-- Composing row translations adds the steps. -/
theorem rowShift_rowShift (d e : ℤ) (x : Point) :
    rowShift d (rowShift e x) = rowShift (e + d) x := by
  cases x with
  | apex => rfl
  | infinity => rfl
  | cell i j =>
    simp only [rowShift]
    split <;> simp [add_assoc]

/-- Translation by `0` steps is the identity. -/
theorem rowShift_zero (x : Point) : rowShift 0 x = x := by
  cases x <;> simp [rowShift]

/-- Translation of row `0` by one step, as an equivalence. -/
def rowEquiv : Point ≃ Point where
  toFun := rowShift 1
  invFun := rowShift (-1)
  left_inv x := by simp [rowShift_rowShift, rowShift_zero]
  right_inv x := by simp [rowShift_rowShift, rowShift_zero]

/-- A row translation moves only finitely many points of the half grid out of it. -/
theorem finite_rowShift (d : ℤ) : {x | x ∈ half ∧ rowShift d x ∉ half}.Finite := by
  refine (Set.finite_Icc 0 (-d) |>.image fun j ↦ cell 0 j).subset fun x ⟨hxh, hx⟩ ↦ ?_
  cases x with
  | apex => exact (hx trivial).elim
  | infinity => exact hxh.elim
  | cell i j =>
    change 0 ≤ j at hxh
    change ¬(0 ≤ if i = 0 then j + d else j) at hx
    split at hx
    · subst i
      exact ⟨j, ⟨by omega, by omega⟩, rfl⟩
    · exact (hx hxh).elim

/-- Translation of row `0` by one step, as a homeomorphism. -/
def motion : Point ≃ₜ Point where
  toEquiv := rowEquiv
  continuous_toFun := continuous_of_equiv _ rfl rfl (finite_rowShift 1)
  continuous_invFun := continuous_of_equiv rowEquiv.symm rfl rfl (finite_rowShift (-1))

/-- The `k`-th iterate of `motion` moves `cell 0 0` to `cell 0 k`, so `motion` has infinite
order. -/
theorem iterate_motion (k : ℕ) : (motion : Point → Point)^[k] (cell 0 0) = cell 0 (k : ℤ) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih]
    simp [motion, rowEquiv, rowShift]

end TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1
