/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsLeadingLift
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Retracts in dense sets of leading-index groups and their powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.Leading

variable {X : Type*} [TopologicalSpace X] [T1Space X] {r : X}
  {e : ℕ ≃ {x : X // x ≠ r}}

/-- The label at any chosen centre of a dense subspace admits a continuous
section sending the root back to the centre. -/
theorem dense_section [Countable X] (ho : ∀ z : X, z ≠ r → IsOpen {z})
    {D : Set (Group e)} (hd : Dense D) (x : D) :
    ∃ f : X → D, Continuous f ∧ f r = x ∧ LeftInverse (label x.val ∘ Subtype.val) f := by
  let a := (Homeomorph.funUnique Unit (Group e)).symm
  let d := a.image D
  have hd' : Dense (a '' D) := a.surjective.denseRange.dense_image a.continuous hd
  obtain ⟨s, hs, hr, hu⟩ := lift_labels hd' (d x) r ho (fun _ ↦ id)
    (fun _ ↦ continuous_id) (fun _ _ ↦ Iff.rfl) (finite_univ : (univ : Set Unit).Finite)
  refine ⟨d.symm ∘ s, d.symm.continuous.comp hs, ?_, fun z ↦ hu () (mem_univ _) z⟩
  rw [comp_apply, hr, d.symm_apply_apply]

variable {Z : Type*} [TopologicalSpace Z]

/-- An embedded closed set whose points other than one are isolated even
in the ambient space is a retract. -/
theorem collapse {Y : Type*} [TopologicalSpace Y] (o : Z) {f : Z → Y}
    (hf : IsClosedEmbedding f) (ho : ∀ z : Z, z ≠ o → IsOpen {f z}) :
    ∃ g : Y → Z, Continuous g ∧ LeftInverse g f := by
  classical
  let g (y : Y) := if h : y ∈ range f then h.choose else o
  have hg (z : Z) : g (f z) = z := by
    rw [show g (f z) = (mem_range_self (f := f) z).choose from dite_eq_left _]
    exact hf.injective (mem_range_self z).choose_spec
  have hu (y : Y) (hy : y ∉ range f) : g y = o := dite_eq_right hy
  have him (A : Set Z) (ha : o ∉ A) : g ⁻¹' A = f '' A := by
    ext y
    constructor
    · intro h
      by_cases hy : y ∈ range f
      · obtain ⟨z, rfl⟩ := hy
        exact ⟨z, by simpa only [mem_preimage, hg] using h, rfl⟩
      exact (ha (hu y hy ▸ (show g y ∈ A from h))).elim
    rintro ⟨z, hz, rfl⟩
    simpa only [mem_preimage, hg] using hz
  refine ⟨g, continuous_def.mpr fun U hU ↦ ?_, hg⟩
  by_cases h : o ∈ U
  · rw [← isClosed_compl_iff, ← preimage_compl, him Uᶜ (not_not.mpr h)]
    exact hf.isClosedMap _ hU.isClosed_compl
  rw [him U h]
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro _ ⟨z, hz, rfl⟩
  exact mem_of_superset ((ho z (fun he ↦ h (he ▸ hz))).mem_nhds rfl)
    (singleton_subset_iff.mpr (mem_image_of_mem _ hz))

variable [T1Space Z] [Countable Z] {I : Type*} [Countable I] [Nontrivial I]

/-- A retract of the label square whose two coordinates both leave the
root at every nonexceptional point lifts into every dense subspace of
every nontrivial countable power. -/
theorem dense_power_section (o : Z) (ho : ∀ z : Z, z ≠ o → IsOpen {z})
    {a b : Z → X} (ha : Continuous a) (hb : Continuous b)
    (hra : ∀ z, a z = r ↔ z = o) (hrb : ∀ z, b z = r ↔ z = o)
    {g : X × X → Z} (hg : Continuous g) (he : ∀ z, g (a z, b z) = z)
    {D : Set (I → Group e)} (hd : Dense D) (x : D) :
    ∃ (s : Z → D) (p : D → Z), Continuous s ∧ Continuous p ∧ s o = x ∧ LeftInverse p s := by
  classical
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  let u (k : I) := if k = i then a else b
  have hu (k) : Continuous (u k) := by unfold u; split <;> assumption
  have hr (k) (z) : u k z = r ↔ z = o := by
    unfold u
    split
    · exact hra z
    exact hrb z
  obtain ⟨s, hs, hx, hl⟩ := lift_labels hd x o ho u hu hr ((finite_singleton j).insert i)
  let l (k : I) (y : D) := label (x.val k) (y.val k)
  have hc (k : I) : Continuous (l k) :=
    (label_continuous _).comp ((continuous_apply _).comp continuous_subtypeVal)
  refine ⟨s, g ∘ (fun y ↦ (l i y, l j y)), hs, hg.comp ((hc i).prodMk (hc j)), hx, ?_⟩
  intro z
  have hi : l i (s z) = a z := by simpa [l, u] using hl i (by simp) z
  have hj : l j (s z) = b z := by simpa [l, u, hij.symm] using hl j (by simp) z
  change g (l i (s z), l j (s z)) = z
  rw [hi, hj, he]

end TopologyByExample.Alpha.Leading
