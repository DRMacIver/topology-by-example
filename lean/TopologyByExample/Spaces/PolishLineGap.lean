/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Algebra.Module.Cardinality
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The line with a sequence of positive points deleted

Delete the reciprocals of the positive integers, keeping their limit. The
result is a dense, completely metrizable and σ-compact subspace of the real
line which fails local compactness at zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PolishLineGap

/-- The deleted points. -/
noncomputable def puncture (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- The line with the reciprocals of the positive integers removed. -/
abbrev Space := ↥((range puncture)ᶜ)

/-- Each deleted point lies to the right of zero. -/
theorem puncture_pos (n : ℕ) : 0 < puncture n := by
  unfold puncture
  positivity

/-- The deleted points converge to zero. -/
theorem tendsto_puncture : Tendsto puncture atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

/-- Zero is retained. -/
theorem zero_mem : (0 : ℝ) ∈ (range puncture)ᶜ := by
  rintro ⟨n, h⟩
  exact (puncture_pos n).ne' h

/-- The space contains zero. -/
theorem nonempty : Nonempty Space := ⟨⟨0, zero_mem⟩⟩

/-- The complement of the convergent sequence together with its limit is open. -/
theorem isOpen_off_zero : IsOpen (insert 0 (range puncture))ᶜ :=
  tendsto_puncture.isCompact_insert_range.isClosed.isOpen_compl

/-- Apart from zero, each surviving point is interior in the real line. -/
theorem mem_interior {x : ℝ} (hx : x ∈ (range puncture)ᶜ) (hne : x ≠ 0) :
    x ∈ interior (range puncture)ᶜ :=
  mem_interior_iff_mem_nhds.mpr (mem_of_superset
    (isOpen_off_zero.mem_nhds (show x ∈ (insert 0 (range puncture))ᶜ from
      fun h ↦ h.elim hne hx)) (compl_subset_compl.mpr (subset_insert _ _)))

/-- The inclusion is an embedding. -/
theorem embeddableInRealLine : EmbeddableInRealLine Space :=
  ⟨Subtype.val, IsEmbedding.subtypeVal⟩

/-- The deleted set is countable, so the remaining subspace is completely metrizable. -/
theorem completelyMetrizable : IsCompletelyMetrizableSpace Space :=
  (countable_range puncture).isGδ_compl.isCompletelyMetrizableSpace

/-- An open subspace of the line together with a single point is σ-compact. -/
theorem sigmaCompact : SigmaCompactSpace Space := by
  have := isOpen_off_zero.locallyCompactSpace
  obtain ⟨K, hk, he⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr
    (inferInstance : SigmaCompactSpace ↥((insert 0 (range puncture))ᶜ))
  apply isSigmaCompact_iff_sigmaCompactSpace.mp
  refine ⟨fun n ↦ insert 0 (K n), fun n ↦ (hk n).insert _, ?_⟩
  ext x
  have hx := Set.ext_iff.mp he x
  simp only [mem_iUnion, mem_insert_iff, mem_compl_iff] at hx ⊢
  by_cases h : x = 0
  · subst x
    exact iff_of_true ⟨0, Or.inl rfl⟩ zero_mem
  · simpa [h] using hx

/-- Even after deleting one additional point the remaining set is dense. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  obtain ⟨U, ho, he⟩ := isOpen_induced_iff.mp hx
  have hxU : x.val ∈ U := show x ∈ Subtype.val ⁻¹' U from he.symm ▸ mem_singleton x
  obtain ⟨y, hy, hne⟩ := ((countable_range puncture).insert x.val).dense_compl ℝ
    |>.inter_open_nonempty U ho ⟨x.val, hxU⟩
  let z : Space := ⟨y, fun hm ↦ hne (Or.inr hm)⟩
  have hz : z ∈ Subtype.val ⁻¹' U := hy
  rw [he] at hz
  exact hne (Or.inl (congrArg Subtype.val (mem_singleton_iff.mp hz)))

/-- A dense locally compact subspace would be open, but the deleted points
converge to a point of the subspace. -/
theorem not_locallyCompact : ¬ LocallyCompactSpace Space := by
  intro h
  have ho := isOpen_range_of_isDenseInducing
    ((countable_range puncture).dense_compl ℝ).isDenseInducing_val
  rw [Subtype.range_coe] at ho
  obtain ⟨n, hn⟩ := (tendsto_puncture.eventually (ho.mem_nhds zero_mem)).exists
  exact hn (mem_range_self n)

/-- The entire negative ray survives. -/
theorem not_totallyDisconnected : ¬ TotallyDisconnectedSpace Space := by
  intro h
  have hs : Iic (0 : ℝ) ⊆ (range puncture)ᶜ := by
    rintro _ hx ⟨n, rfl⟩
    exact (puncture_pos n).not_ge hx
  have ht := totallyDisconnectedSpace_subtype_iff.mp h _ hs isPreconnected_Iic
  exact (show (-1 : ℝ) ≠ 0 by norm_num)
    (ht (show (-1 : ℝ) ∈ Iic 0 by simp) (show (0 : ℝ) ∈ Iic 0 from le_rfl))

end TopologyByExample.PolishLineGap
