/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinCharacters

/-!
# Compact sets of coordinate characters

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP
open scoped symmDiff

variable {I J : Type}

open Classical in
/-- The sign of a single cell. -/
def sign (j : J) (i : I) : Dual I J where
  toFun x := if i ∈ (x j).val then -1 else 1
  map_one' := ite_eq_right (notMem_empty _)
  map_mul' x y := by
    change (if i ∈ (x j).val ∆ (y j).val then -1 else 1 : Circle) = _
    apply Circle.coe_injective
    by_cases hx : i ∈ (x j).val <;> by_cases hy : i ∈ (y j).val <;>
      simp [mem_symmDiff, hx, hy]
  continuous_toFun := by
    apply continuous_def.mpr
    intro U _
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    have h := (window_open x {j} (countable_singleton i)).mem_nhds mem_window
    refine mem_of_superset h fun y hy ↦ ?_
    change (if i ∈ (y j).val then -1 else 1 : Circle) ∈ U
    rw [hy j (Finset.mem_singleton_self _) i rfl]
    exact hx

theorem sign_test (j : J) (i : I) (x : Power I J) :
    sign j i x = -1 ↔ i ∈ (x j).val := by
  classical
  change (if i ∈ (x j).val then -1 else 1 : Circle) = -1 ↔ _
  simp [ite_eq_left_iff, (Circle.neg_ne_self 1).symm]

/-- A compact set uses finitely many columns in each fixed row. -/
theorem compact_columns {K : Set (Power I J)} (hk : IsCompact K) (j : J) :
    (⋃ x ∈ K, (x j).val).Finite := by
  let D := (fun x : Power I J ↦ x j) '' K
  have : CompactSpace D := isCompact_iff_compactSpace.mp (hk.image (continuous_apply j))
  have hD : D.Finite := Set.finite_coe_iff.mp PSpace.finite_of_countablyCompactSpace
  refine (hD.biUnion fun y _ ↦ finite y).subset fun i hi ↦ ?_
  obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp hi
  exact mem_iUnion₂.mpr ⟨x j, ⟨x, hx, rfl⟩, h⟩

theorem sign_tendsto (j : J) : Tendsto (sign j : I → Dual I J) cofinite (𝓝 1) := by
  classical
  apply (ContinuousMonoidHom.isInducing_toContinuousMap _ _).tendsto_nhds_iff.mpr
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hk U _ hu
  filter_upwards [(compact_columns hk j).compl_mem_cofinite] with i hi x hx
  have h : i ∉ (x j).val := fun he ↦ hi (mem_iUnion₂.mpr ⟨x, hx, he⟩)
  change (if i ∈ (x j).val then -1 else 1 : Circle) ∈ U
  rw [ite_eq_right h]
  exact hu hx

/-- The coordinate characters of one row, together with the identity. -/
def rowSigns (j : J) : Set (Dual I J) := insert 1 (range (sign j))

theorem rowSigns_compact (j : J) : IsCompact (rowSigns j : Set (Dual I J)) :=
  (sign_tendsto j).isCompact_insert_range_of_cofinite

end TopologyByExample.Leptin
