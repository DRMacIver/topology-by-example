/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Basic
public import Mathlib.Topology.Compactness.Compact

/-!
# Compact subsets for finite row complements

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

universe u v

variable {X : Type u} {I : Type v} [TopologicalSpace X] {p : X → I}

/-- The labels of rows with infinitely many points. -/
def large (p : X → I) : Set I := {i | (p ⁻¹' {i}).Infinite}

/-- The union of all finite rows. -/
def smallPart (p : X → I) : Set X := {x | p x ∉ large p}

namespace Rows

/-- Each row is closed. -/
theorem row_closed (h : Rows p) (i : I) : IsClosed (p ⁻¹' {i}) :=
  h.closed ((finite_singleton i).subset (image_preimage_subset _ _))

/-- Every subset of finitely many rows is discrete. -/
theorem discrete_on (h : Rows p) {D : Set X} (hf : (p '' D).Finite) : IsDiscrete D := by
  rw [isDiscrete_iff_discreteTopology]
  refine (h.subspace D).discrete (hf.subset ?_)
  rintro _ ⟨x, rfl⟩
  exact mem_image_of_mem p x.property

/-- A compact set meets each row in a finite set. -/
theorem row_finite (h : Rows p) {K : Set X} (hk : IsCompact K) (i : I) :
    (K ∩ p ⁻¹' {i}).Finite :=
  (hk.inter_right (h.row_closed i)).finite
    (h.discrete_on ((finite_singleton i).subset (fun _ ⟨_, hx, he⟩ ↦ he ▸ hx.2)))

/-- A compact set meets a finite union of rows in a finite set. -/
theorem finite_trace (h : Rows p) {K : Set X} (hk : IsCompact K) {J : Set I} (hj : J.Finite) :
    (K ∩ p ⁻¹' J).Finite := by
  refine (hj.biUnion fun i _ ↦ h.row_finite hk i).subset ?_
  rintro x ⟨hx, hi⟩
  exact mem_iUnion₂.mpr ⟨p x, hi, hx, rfl⟩

/-- A subset is compact exactly when it meets every row in only finitely many
points. -/
theorem compact_iff (h : Rows p) (K : Set X) :
    IsCompact K ↔ ∀ i, (K ∩ p ⁻¹' {i}).Finite := by
  refine ⟨h.row_finite, fun hk ↦ ?_⟩
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  rw [isCompact_iff_finite_subcover]
  intro κ U ho hc
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  have hf : (K \ U i).Finite := by
    refine (((h _).mp (ho i) ⟨x, hi⟩).biUnion fun j _ ↦ hk j).subset ?_
    rintro z ⟨hz, hn⟩
    exact mem_iUnion₂.mpr ⟨p z, mem_image_of_mem p hn, hz, rfl⟩
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
  classical
  refine ⟨insert i s, fun z hz ↦ ?_⟩
  by_cases hu : z ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hu⟩
  obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hs ⟨hz, hu⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hm⟩

/-- All finite rows together form a compact set. -/
theorem compact_smallPart (h : Rows p) : IsCompact (smallPart p) := by
  rw [h.compact_iff]
  intro i
  by_cases hi : i ∈ large p
  · have he : smallPart p ∩ p ⁻¹' {i} = ∅ := by
      refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
      exact hx.1 ((show p x = i from hx.2).symm ▸ hi)
    exact he.symm ▸ finite_empty
  · have hf : (p ⁻¹' {i}).Finite := not_infinite.mp hi
    exact hf.subset inter_subset_right

/-- Every compact subset carries the cofinite topology. -/
theorem compact_cofinite (h : Rows p) {K : Set X} (hk : IsCompact K) (U : Set K) :
    IsOpen U ↔ U.Nonempty → Uᶜ.Finite := by
  rw [h.subspace K U]
  refine ⟨fun hu hn ↦ ?_, fun hf hn ↦ (hf hn).image _⟩
  refine ((h.finite_trace hk (hu hn)).preimage Subtype.val_injective.injOn).subset ?_
  exact fun x hx ↦ ⟨x.property, mem_image_of_mem _ hx⟩

end Rows

end TopologyByExample.FiniteRows
