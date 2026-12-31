/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanCodes
import TopologyByExample.Theorems.SparseTwin007

/-!
# A countable collection of cylinders inside each dense open set

The full cube is separable. Around each member of a countable dense set lying
inside a prescribed open set, take a basic cylinder inside it. When the open set
is dense the union of these cylinders is still dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

open Cardinal

/-- A finite pattern prescribes finitely many values in the cube. -/
def cylinder (p : Pattern) : Set Cube :=
  {x | ∀ a ∈ p, x a.1 = a.2}

/-- Every cylinder is open. -/
theorem isOpen_cylinder (p : Pattern) : IsOpen (cylinder p) := by
  have he : cylinder p = ⋂ a ∈ p, (fun x : Cube ↦ x a.1) ⁻¹' {a.2} := by
    ext x
    simp only [cylinder, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
  rw [he]
  exact isOpen_biInter_finset fun _ _ ↦
    (isOpen_discrete _).preimage (continuous_apply _)

/-- Every point in an open set is contained in a cylinder inside that set. -/
theorem exists_cylinder {U : Set Cube} (hu : IsOpen U) {x : Cube} (hx : x ∈ U) :
    ∃ p, x ∈ cylinder p ∧ cylinder p ⊆ U := by
  obtain ⟨I, u, ho, hs⟩ := isOpen_pi_iff.mp hu _ hx
  refine ⟨I.image (fun i ↦ (i, x i)), ?_, fun y hy ↦ hs fun i hi ↦ ?_⟩
  · intro a ha
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp ha
    rfl
  · have he : y i = x i := hy _ (Finset.mem_image_of_mem _ hi)
    rw [he]
    exact (ho i hi).2

/-- The open union described by a code. -/
def cylinders (q : Code) : Set Cube := ⋃ n, cylinder (q n)

/-- The union of any sequence of cylinders is open. -/
theorem isOpen_cylinders (q : Code) : IsOpen (cylinders q) :=
  isOpen_iUnion fun _ ↦ isOpen_cylinder _

/-- Membership in a listed cylinder only depends on the support of the code. -/
theorem mem_cylinder_of_eqOn {q : Code} {n : ℕ} {x y : Cube}
    (h : EqOn x y (support q)) (hx : x ∈ cylinder (q n)) : y ∈ cylinder (q n) :=
  fun a ha ↦ (h (mem_support ha)).symm.trans (hx a ha)

/-- Membership in the whole union only depends on the same countable support. -/
theorem mem_cylinders_of_eqOn {q : Code} {x y : Cube}
    (h : EqOn x y (support q)) (hx : x ∈ cylinders q) : y ∈ cylinders q := by
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  exact mem_iUnion.mpr ⟨n, mem_cylinder_of_eqOn h hn⟩

/-- The full cube has a countable dense subset. -/
theorem separable_cube : SeparableSpace Cube := by
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ (ℕ → Bool)) := (Cardinal.le_def _ _).mp (by
    rw [← power_def, mk_bool, mk_nat, two_power_aleph0, mk_index]
    exact aleph_one_le_continuum)
  exact OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective

/-- In a separable space a cover of a dense open set has a sequence of members
with dense union. -/
theorem dense_subunion {X A : Type*} [TopologicalSpace X] [SeparableSpace X] [Nonempty X]
    {U : Set X} (hu : IsOpen U) (hd : Dense U) (V : A → Set X)
    (hV : ∀ x ∈ U, ∃ a, x ∈ V a ∧ V a ⊆ U) :
    ∃ q : ℕ → A, Dense (⋃ n, V (q n)) ∧ (⋃ n, V (q n)) ⊆ U := by
  obtain ⟨D, hc, he⟩ := exists_countable_dense X
  have hi : Dense (D ∩ U) := by
    refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
    obtain ⟨x, hx, hxv, hxu⟩ := he.exists_mem_open (hv.inter hu)
      (hd.inter_open_nonempty V hv hn)
    exact ⟨x, hxv, hx, hxu⟩
  obtain ⟨d, h⟩ := (hc.mono (inter_subset_left (s := D) (t := U))).exists_eq_range hi.nonempty
  have hx (n) : d n ∈ D ∩ U := h.symm ▸ mem_range_self n
  choose q hq hs using fun n ↦ hV (d n) (hx n).2
  refine ⟨q, hi.mono ?_, iUnion_subset hs⟩
  rw [h]
  exact range_subset_iff.mpr fun n ↦ mem_iUnion.mpr ⟨n, hq n⟩

/-- Every dense open set contains a dense union of a sequence of basic cylinders. -/
theorem dense_code {U : Set Cube} (hu : IsOpen U) (hd : Dense U) :
    ∃ q, Dense (cylinders q) ∧ cylinders q ⊆ U := by
  have := separable_cube
  exact dense_subunion hu hd cylinder fun _ ↦ exists_cylinder hu

end TopologyByExample.LuzinBoolean
