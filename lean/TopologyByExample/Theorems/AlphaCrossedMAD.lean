/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCrossedRows
import all TopologyByExample.Theorems.PairAlternativeAlpha
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Positive row-finite sets and incompatible selections

The matrix is positive on the labelled family. Remove successively
more of its reserved sets and take a positive pseudointersection. It
avoids each row almost entirely but cannot miss the intersection of
any two neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Alpha.Crossed.Labels

open MADSlicing TopologyByExample.Alpha.Matrix

theorem select (i : Bool) (s : ℕ → Set D)
    (hi : ∀ n, (s n).Infinite) (hs : ∀ n, Avoids (tests i) (s n)) :
    ∃ A ⊆ ⋃ n, s n, A.Infinite ∧ Avoids (tests i) A ∧ Alpha.Captures s A .four := by
  obtain ⟨Y, hY, hYi, hYa, hYc⟩ := Orthogonal.transversal (pair i)
    (fun n ↦ code '' s n) (fun n ↦ (hi n).image code_inj.injOn)
    (fun n ↦ avoids_iff.mp (hs n))
  have he : code '' (code ⁻¹' Y) = Y := by
    refine image_preimage_eq_of_subset ?_
    rintro y hy
    obtain ⟨n, z, _, rfl⟩ := mem_iUnion.mp (hY hy)
    exact mem_range_self _
  refine ⟨code ⁻¹' Y, ?_, fun hf ↦ hYi (he ▸ hf.image code), avoids_iff.mpr (he.symm ▸ hYa),
    hYc.mono ?_⟩
  · intro z hz
    obtain ⟨n, w, hw, he'⟩ := mem_iUnion.mp (hY hz)
    exact mem_iUnion.mpr ⟨n, code_inj he' ▸ hw⟩
  · rintro n ⟨_, ⟨z, hz, rfl⟩, h⟩
    exact ⟨z, hz, h⟩

theorem positive_range : Positive labelledFamily.family (range code) := by
  apply (infinite_range_of_injective block_inj).mono
  rintro _ ⟨n, rfl⟩
  refine ⟨block_mem n, ((Matrix.row_infinite n).image code_inj.injOn).mono ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  exact ⟨(show z.1 = n from hz) ▸ code_mem z, mem_range_self _⟩

/-- A positive set avoiding the corner and meeting each row finitely. -/
theorem diagonal : ∃ W ⊆ range code, Positive labelledFamily.family W ∧
    RowFinite (code ⁻¹' W) ∧ (0, 0) ∉ code ⁻¹' W := by
  let Q (n : ℕ) := range code \ ⋃₀ (block '' Iic n)
  have ha : Antitone Q := fun _ _ h ↦
    sdiff_subset_sdiff_right (sUnion_mono (image_mono (Iic_subset_Iic.mpr h)))
  have hp (n : ℕ) : Positive labelledFamily.family (Q n) := by
    refine positive_range.sdiff_sUnion labelledFamily.maximal.toIsAlmostDisjointFamily
      ((finite_Iic n).image _) ?_
    rintro _ ⟨j, _, rfl⟩
    exact block_mem j
  obtain ⟨W, hW, hP, hs⟩ :=
    (positivePCollection_of_maximal labelledFamily.maximal).exists_subset_first ha hp
  refine ⟨W, hW.trans sdiff_subset, hP, ?_, fun h ↦ (hW h).2 ?_⟩
  · intro n
    refine ((hs n).preimage code_inj.injOn).subset fun z hz ↦ ⟨hz.2, fun h ↦ h.2 ?_⟩
    exact ⟨block n, mem_image_of_mem _ self_mem_Iic, (show z.1 = n from hz.1) ▸ code_mem z⟩
  · exact ⟨block 0, mem_image_of_mem _ self_mem_Iic, code_mem (0, 0)⟩

private theorem small {i : Bool} {U : Set D}
    (hU : ∀ A, Avoids (tests i) A → (A \ U).Finite) :
    (support labelledFamily.family (code '' Uᶜ)).Finite := by
  apply finite_support (i := !i)
  intro a ha
  have hn : Avoids (tests i) (code ⁻¹' a) := by
    refine avoids_iff.mpr fun b hb ↦ (across ha b hb).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, hb⟩
    exact ⟨hz, hb⟩
  refine ((hU _ hn).image code).subset ?_
  rintro _ ⟨⟨z, hz, rfl⟩, he⟩
  exact ⟨z, ⟨he, hz⟩, rfl⟩

theorem witness : ∃ E, RowFinite E ∧ (0, 0) ∉ E ∧ ∀ U V,
    (∀ A, Avoids (tests false) A → (A \ U).Finite) →
    (∀ A, Avoids (tests true) A → (A \ V).Finite) → ∃ z ∈ E, z ∈ U ∧ z ∈ V := by
  obtain ⟨W, hw, hp, hr, hc⟩ := diagonal
  refine ⟨_, hr, hc, fun U V hu hv ↦ ?_⟩
  obtain ⟨a, ha, ho⟩ := (hp.sdiff ((small hu).union (small hv))).nonempty
  have hf {T : Set ℕ} (h : a ∉ support labelledFamily.family T) : (a ∩ T).Finite :=
    not_infinite.mp fun hi ↦ h ⟨ha.1, hi⟩
  obtain ⟨y, hy, hout⟩ := (ha.2.sdiff
    ((hf fun h ↦ ho (.inl h)).union (hf fun h ↦ ho (.inr h)))).nonempty
  obtain ⟨z, rfl⟩ := hw hy.2
  exact ⟨z, hy.2, Classical.byContradiction fun h ↦ hout (.inl ⟨hy.1, z, h, rfl⟩),
    Classical.byContradiction fun h ↦ hout (.inr ⟨hy.1, z, h, rfl⟩)⟩

/-- Two families with incompatible selections and a common closure witness. -/
def incompatible : Crossed.Pair where
  tests := tests
  rows := rows
  select := select
  separate := separate
  witness := witness

end TopologyByExample.Alpha.Crossed.Labels
