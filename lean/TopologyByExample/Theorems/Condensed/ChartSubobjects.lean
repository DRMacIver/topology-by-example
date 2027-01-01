/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.CategoryTheory.Filtered.Basic
public import TopologyByExample.Theorems.Condensed.QcqsSubobjects
public import TopologyByExample.Theorems.Condensed.ClosedCoincidence
public import TopologyByExample.Theorems.Condensed.QuasiseparatedSpaces
public import TopologyByExample.Theorems.Condensed.CompactRepresentables
public import TopologyByExample.Theorems.Condensed.ChartCompactness

/-!
# Failure of filteredness after splitting a point

The two chart subobjects have compact Hausdorff sources. Their common upper bounds
would give simultaneous factorizations through a quasiseparated subobject. In contrast,
for a Hausdorff target the inclusion of the union of two compact subspaces gives a
common upper bound after condensation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open CategoryTheory
open scoped Topology

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

open Charts (sheet)

variable {K : Type u} [TopologicalSpace K] [CompactSpace K] [T2Space K]

/-- An injective continuous map with compact Hausdorff source gives a qcqs subobject. -/
noncomputable def compactSubobject {X : Type u} [TopologicalSpace X] (f : C(K, X))
    (hf : Function.Injective f) : QcqsSubobject (obj X) :=
  have := (mono_map_iff f).mpr hf
  QcqsSubobject.mk (map f) (quasicompact_obj K) (quasiseparated_obj K)

/-- A compact subspace of a Hausdorff space defines a qcqs subobject. -/
noncomputable def compactInclusion {H : Type u} [TopologicalSpace H] [T2Space H] (S : Set H)
    (hS : IsCompact S) : QcqsSubobject (obj H) :=
  have := isCompact_iff_compactSpace.mp hS
  compactSubobject (ContinuousMap.subtypeVal S) Subtype.val_injective

/-- Inclusion of compact subspaces gives inclusion of qcqs subobjects. -/
theorem compactInclusion_mono {H : Type u} [TopologicalSpace H] [T2Space H] {S T : Set H}
    {hS : IsCompact S} {hT : IsCompact T} (h : S ⊆ T) :
    compactInclusion S hS ≤ compactInclusion T hT := by
  let i : C(S, T) := ⟨Set.inclusion h, continuous_subtypeVal.subtype_mk _⟩
  have := (mono_map_iff (ContinuousMap.subtypeVal S)).mpr Subtype.val_injective
  have := (mono_map_iff (ContinuousMap.subtypeVal T)).mpr Subtype.val_injective
  exact Subobject.mk_le_mk_of_comm (map i) rfl

/-- In a Hausdorff space, the compact union supplies an explicit qcqs upper bound. -/
theorem compactInclusion_union {H : Type u} [TopologicalSpace H] [T2Space H] {S T : Set H}
    (hS : IsCompact S) (hT : IsCompact T) :
    compactInclusion S hS ≤ compactInclusion (S ∪ T) (hS.union hT) ∧
      compactInclusion T hT ≤ compactInclusion (S ∪ T) (hS.union hT) :=
  ⟨compactInclusion_mono Set.subset_union_left, compactInclusion_mono Set.subset_union_right⟩

variable (p : K)

/-- One of the two chart subobjects at the split point. -/
noncomputable def chartSubobject (i : Bool) : QcqsSubobject (obj (WithOrigins K p Bool)) :=
  have := mono_chart p i
  QcqsSubobject.mk (map (sheet p i)) (quasicompact_obj K) (quasiseparated_obj K)

/-- The arrows of the two qcqs chart subobjects are jointly epimorphic. -/
theorem jointlyEpi_chartSubobjects :
    JointlyEpi (Y := fun i : ULift.{u + 1} Bool ↦ (chartSubobject p i.down).val)
      (fun i ↦ (chartSubobject p i.down).val.arrow) := by
  intro Z a b h
  apply jointlyEpi_charts p
  intro i
  have := mono_chart p i.down
  obtain ⟨f, hf⟩ := QcqsSubobject.exists_factor
    (m := map (sheet p i.down)) (hc := quasicompact_obj K) (hs := quasiseparated_obj K)
    (S := chartSubobject p i.down) le_rfl
  simpa only [← Category.assoc, hf] using congrArg (fun g ↦ f ≫ g) (h i)

variable [(𝓝[≠] p).NeBot]

/-- No qcqs subobject contains both chart subobjects at a nonisolated point. -/
theorem no_common_upper_bound_charts :
    ¬∃ U : QcqsSubobject (obj (WithOrigins K p Bool)),
      chartSubobject p false ≤ U ∧ chartSubobject p true ≤ U := by
  rintro ⟨U, h₀, h₁⟩
  have := mono_chart p false
  have := mono_chart p true
  unfold chartSubobject at h₀ h₁
  obtain ⟨a, ha⟩ := QcqsSubobject.exists_factor h₀
  obtain ⟨b, hb⟩ := QcqsSubobject.exists_factor h₁
  exact no_common_qs_factor p U.property.2 U.val.arrow ⟨a, b, ha, hb⟩

/-- The qcqs subobjects of the doubled space do not form a directed order. -/
theorem not_isDirectedOrder_qcqsSubobject :
    ¬IsDirectedOrder (QcqsSubobject (obj (WithOrigins K p Bool))) :=
  fun h ↦ no_common_upper_bound_charts p (h.directed _ _)

/-- The poset of qcqs subobjects after splitting a nonisolated point is not filtered. -/
theorem not_isFiltered_qcqsSubobject :
    ¬IsFiltered (QcqsSubobject (obj (WithOrigins K p Bool))) :=
  fun _ ↦ not_isDirectedOrder_qcqsSubobject p (IsFiltered.isDirectedOrder _)

end TopologyByExample.CondensedTopology.Ordinary
