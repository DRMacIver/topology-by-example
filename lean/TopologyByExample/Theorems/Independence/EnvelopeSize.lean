/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.EnvelopeCategory
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.LocalCountability

/-!
# Density and discrete subsets of the enlargement

Every nonempty open set contains a full-sized set of extra rows.
Every subset of the rows of smaller cardinality is closed discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

namespace CccEnvelope

variable {Y : Type} [TopologicalSpace Y] [UltranormalSpace Y] [Uncountable Y]

theorem many_rows {U : Set (Space Y)} (hu : IsOpen U) (hn : U.Nonempty) :
    #Y ≤ #(extra ⁻¹' U) := by
  by_contra! hc
  obtain ⟨s, p, H, hh, he⟩ := pattern_inside hu hn
  obtain ⟨d, hd, h⟩ := realize s p (hh.union hc)
  exact hd (Or.inr (he d (fun h ↦ hd (Or.inl h)) h))

variable [CountableSetsClosed Y]

/-- A dense set must contain |Y| extra rows. -/
theorem density : Cardinals.density (Space Y) = #Y := by
  refine le_antisymm ((Cardinals.density_le_iff (aleph0_le_mk Y)).mpr
    ⟨univ, dense_univ, by rw [mk_univ, cardinality]⟩) ?_
  obtain ⟨D, hd, hle⟩ := Cardinals.exists_dense_mk_le_density (Space Y)
  let A := D ∪ range (base (Y := Y))
  have hp : extra ⁻¹' A = extra ⁻¹' D := by
    refine Subset.antisymm ?_ (preimage_mono subset_union_left)
    rintro d (h | ⟨_, he⟩)
    · exact h
    exact nomatch he
  by_contra! h
  have hc : IsClosed A := by
    refine closed_of_trace ?_ ?_
    · rw [show base ⁻¹' A = univ from eq_univ_of_forall fun y ↦ Or.inr (mem_range_self y)]
      exact isClosed_univ
    rw [hp]
    exact (mk_preimage_of_injective _ _ extra_injective).trans_lt (hle.trans_lt h)
  have hu : A = univ := eq_univ_of_forall fun x ↦
    closure_minimal (show D ⊆ A from subset_union_left) hc (hd x)
  have hl := many_rows (hu.symm ▸ isOpen_univ)
    ⟨base (Classical.arbitrary Y), Or.inr (mem_range_self _)⟩
  rw [hp] at hl
  exact (not_le_of_gt h) (hl.trans ((mk_preimage_of_injective _ _ extra_injective).trans hle))

theorem discrete_rows {D : Set (Row Y)} (hd : Few D) :
    IsClosed (extra '' D) ∧ IsDiscrete (extra '' D) := by
  have hc {A : Set (Space Y)} (h : A ⊆ extra '' D) : IsClosed A := by
    refine closed_of_trace ?_ ?_
    · rw [show base ⁻¹' A = ∅ by
        apply eq_empty_iff_forall_notMem.mpr
        intro y hy
        obtain ⟨_, _, he⟩ := h hy
        exact nomatch he]
      exact isClosed_empty
    have hs := preimage_mono (f := extra) h
    rw [preimage_image_eq _ extra_injective] at hs
    exact (mk_le_mk_of_subset hs).trans_lt hd
  refine ⟨hc subset_rfl, isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_⟩
  refine ⟨_, (hc (sdiff_subset (t := {x}))).isOpen_compl, ?_⟩
  ext y
  by_cases he : y = x
  · subst y
    simp [hx]
  simp [he]

/-- Every nonempty open set contains an ambient closed discrete subset
of any prescribed cardinality smaller than the original carrier. -/
theorem local_extent {U : Set (Space Y)} (hu : IsOpen U) (hn : U.Nonempty)
    {κ : Cardinal.{0}} (hk : κ < #Y) :
    ∃ D ⊆ U, IsClosed D ∧ IsDiscrete D ∧ #D = κ := by
  have hl := hk.le.trans (many_rows hu hn)
  rw [← mk_out κ] at hl
  obtain ⟨e⟩ := hl
  let f : κ.out → Row Y := Subtype.val ∘ e
  have hi : Injective f := Subtype.val_injective.comp e.injective
  have hf : #(range f) = κ := (mk_range_eq _ hi).trans (mk_out κ)
  obtain ⟨hc, hd⟩ := discrete_rows (hf.trans_lt hk : Few (range f))
  refine ⟨extra '' range f, ?_, hc, hd, (mk_image_eq extra_injective).trans hf⟩
  rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
  exact (e i).property

theorem not_locallyLindelof (h : ℵ₁ < #Y) : ¬ LocallyLindelofSpace (Space Y) := by
  intro hl
  obtain ⟨W, hw, hwl⟩ := hl.out (base (Classical.arbitrary Y))
  obtain ⟨U, hs, hu, hx⟩ := mem_nhds_iff.mp hw
  obtain ⟨D, hd, hc, hi, he⟩ := local_extent hu ⟨_, hx⟩ h
  have hn := (hwl.of_isClosed_subset hc (hd.trans hs)).countable_of_isDiscrete hi
  exact aleph0_lt_aleph_one.not_ge (he.ge.trans (le_aleph0_iff_set_countable.mpr hn))

end CccEnvelope

end TopologyByExample.Independence
