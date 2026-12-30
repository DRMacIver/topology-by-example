/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanMatrix
public import TopologyByExample.Theorems.LuzinSets

/-!
# Dense Luzin subgroups with all tests on countable sets of generators

When a code occurs arbitrarily late, a suitable occurrence lies above its
entire support. This gives density and lets us read any assignment on a
countable set of rows. Moreover, in every dense open set of the cube lie all
finite sums whose largest row index is sufficiently high.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

open Cardinal

variable {q : OmegaOne → Code} {r : OmegaOne → Cube}

/-- The preset columns realise every test on countably many rows. -/
theorem Fits.allTests (hr : Fits q r) (hq : Repeats q) : AllTests r := by
  classical
  intro S hs z
  obtain ⟨t, ht⟩ := exists_support (hs.mono (sep_subset S fun j ↦ z j = 1))
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hs
  obtain ⟨i, hi, he⟩ := hq t b
  refine ⟨i, fun j hj ↦ ?_⟩
  rw [hr.column j i ((hb hj).trans_lt hi), he]
  simp only [test, ht, mem_sep_iff, hj, true_and]
  exact (by decide : ∀ v : ZMod 2, (if v = 1 then 1 else 0) = v) (z j)

/-- The generators hit each nonempty open set arbitrarily late. -/
theorem Fits.cofinal_hit (hr : Fits q r) (hq : Repeats q) {U : Set Cube}
    (hu : IsOpen U) (hn : U.Nonempty) (b : OmegaOne) : ∃ i > b, r i ∈ U := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨p, hp, hs⟩ := exists_cylinder hu hx
  let t : Code := fun _ ↦ p
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_support t)
  obtain ⟨i, hi, he⟩ := hq t (max a b)
  have hsup : support (q i) ⊆ Iic i := by
    rw [he]
    exact fun _ hj ↦ (ha hj).trans ((le_max_left _ _).trans hi.le)
  have hm := hr.hit i (by rw [he]; exact ⟨x, hp⟩) hsup
  rw [he] at hm
  exact ⟨i, (le_max_right _ _).trans_lt hi, hs hm⟩

/-- The subgroup is dense in the full cube. -/
theorem Fits.dense (hr : Fits q r) (hq : Repeats q) : Dense (subgroup r : Set Cube) := by
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨i, -, hi⟩ := hr.cofinal_hit hq hu hn ⊥
  exact ⟨r i, hi, row_mem r i⟩

/-- Every nonempty relatively open set in the group is uncountable. -/
theorem Fits.uncountable_open (hr : Fits q r) (hq : Repeats q) {U : Set (Group r)}
    (hu : IsOpen U) (hn : U.Nonempty) : ¬U.Countable := by
  let f (i : OmegaOne) : Group r := ⟨r i, row_mem r i⟩
  have hf : Function.Injective f := (hr.allTests hq).row_injective
  intro hc
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hc.preimage hf)
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp hu
  obtain ⟨x, hx⟩ := hn
  have hxv : x.val ∈ V := by
    rw [← he] at hx
    exact hx
  obtain ⟨i, hi, hm⟩ := hr.cofinal_hit hq hv ⟨_, hxv⟩ a
  exact hi.not_ge (ha (show f i ∈ U by rw [← he]; exact hm))

/-- The largest row index of a sum outside a fixed dense open set is bounded. -/
theorem Fits.countable_outside (hr : Fits q r) (hq : Repeats q) {U : Set Cube}
    (hu : IsOpen U) (hd : Dense U) : ((subgroup r : Set Cube) ∩ Uᶜ).Countable := by
  obtain ⟨t, ht, hs⟩ := dense_code hu hd
  obtain ⟨i, -, he⟩ := hq t ⊥
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_support (q i))
  have hq' : Dense (cylinders (q i)) := by rwa [he]
  refine (countable_sums r (OmegaOne.countable_Iic (max i b))).mono ?_
  rintro x ⟨hx, hn⟩
  obtain ⟨s, rfl⟩ : x ∈ range (total r) := hx
  refine ⟨s, fun a ha ↦ ?_, rfl⟩
  by_contra h
  let m := s.max' ⟨a, ha⟩
  have hm : m ∈ s := Finset.max'_mem s _
  have hle : max i b ≤ m :=
    (lt_of_not_ge (show ¬a ≤ max i b from h)).le.trans (Finset.le_max' s a ha)
  have hsub : support (q i) ⊆ Iic m :=
    fun _ hj ↦ (hb hj).trans ((le_max_right _ _).trans hle)
  have hj (j) (hjs : j ∈ s.erase m) : j < m :=
    lt_of_le_of_ne (Finset.le_max' _ _ (Finset.mem_erase.mp hjs).2) (Finset.mem_erase.mp hjs).1
  have hl := hr.translate m i ((le_max_left _ _).trans hle) hq' hsub (s.erase m) hj
  rw [he, total, Finset.add_sum_erase _ _ hm] at hl
  exact hn (hs hl)

/-- The resulting subgroup meets every meagre subset of the ambient cube countably. -/
theorem Fits.isLuzinSet (hr : Fits q r) (hq : Repeats q) :
    IsLuzinSet (subgroup r : Set Cube) := by
  constructor
  · intro hc
    have h : #(Group r) ≤ ℵ₀ := mk_le_aleph0_iff.mpr hc.to_subtype
    rw [(hr.allTests hq).cardinality] at h
    exact aleph0_lt_aleph_one.not_ge h
  intro M hm
  obtain ⟨S, hs, hc, hcover⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  have hsmall (A : Set Cube) (ha : A ∈ S) :
      ((subgroup r : Set Cube) ∩ (closure A)ᶜᶜ).Countable :=
    hr.countable_outside hq isClosed_closure.isOpen_compl
      (interior_eq_empty_iff_dense_compl.mp (hs A ha))
  refine (hc.biUnion hsmall).mono fun x hx ↦ ?_
  obtain ⟨A, ha, hxa⟩ := mem_sUnion.mp (hcover hx.2)
  exact mem_iUnion₂.mpr ⟨A, ha, hx.1, not_not.mpr (subset_closure hxa)⟩

end TopologyByExample.LuzinBoolean
