/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Finite support extensions of totally separated spaces

Every compact connected subset of such an extension is finite. The vertices
of a compact set involve only finitely many original points. Clopen sets
separate all remaining original points from each other and from the vertices.

Every sphere map consequently contracts at a vertex. But no infinite compact
set can contract in the extension, since the trace of such a contraction
would be a compact connected set containing the original set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace ContinuousMap
open scoped unitInterval

namespace TopologyByExample.FiniteSupportExtension

variable {X : Type*} [TopologicalSpace X] [TotallySeparatedSpace X]

private theorem separate (A : Finset X) {x : X} (hx : x ∉ A) :
    ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ (A : Set X) ⊆ Uᶜ := by
  have aux (y : A) := exists_isClopen_of_totally_separated
    (show x ≠ y.val from fun e ↦ hx (e.symm ▸ y.property))
  choose U hu hm ho using aux
  refine ⟨⋂ y, U y, ⟨isClosed_iInter fun y ↦ (hu y).1,
    isOpen_iInter_of_finite fun y ↦ (hu y).2⟩, mem_iInter.mpr hm, ?_⟩
  exact fun y hy h ↦ ho ⟨y, hy⟩ (mem_iInter.mp h _)

/-- Outside the chart index, each original point forms a component of its own. -/
theorem eq_of_preconnected_in_chart {A : Finset X} {K : Set (FiniteSupportExtension X)}
    (hc : IsPreconnected K) (ha : K ⊆ chart A) {x : X} (hx : base x ∈ K) (hn : x ∉ A)
    {z : FiniteSupportExtension X} (hz : z ∈ K) : z = base x := by
  classical
  by_contra hne
  have h : x ∉ support z := by
    cases z with
    | base y => exact fun h ↦ hne (congrArg base (Finset.mem_singleton.mp h).symm)
    | vertex F => exact fun h ↦ hn (vertex_mem_chart.mp (ha hz) h)
  obtain ⟨U, hu, hxu, hs⟩ := separate (A ∪ support z) (Finset.notMem_union.mpr ⟨hn, h⟩)
  let V := base '' U
  let W := {y : FiniteSupportExtension X | (support y : Set X) ⊆ Uᶜ}
  have hv : IsOpen V := isOpenEmbedding_base.isOpenMap U hu.2
  have hw : IsOpen W := isOpen_support_subset hu.1.isOpen_compl
  have hcov : K ⊆ V ∪ W := by
    rintro (y | F) hy
    · by_cases hm : y ∈ U
      · exact Or.inl (mem_image_of_mem base hm)
      exact Or.inr fun t ht ↦ (Finset.mem_singleton.mp ht).symm ▸ hm
    exact Or.inr fun _ ht ↦ hs (Finset.mem_union_left _ (vertex_mem_chart.mp (ha hy) ht))
  obtain ⟨_, _, ⟨y, hy, rfl⟩, hw'⟩ := hc V W hv hw hcov
    ⟨_, hx, mem_image_of_mem base hxu⟩
    ⟨z, hz, fun _ ht ↦ hs (Finset.mem_union_right _ ht)⟩
  exact hw' (Finset.mem_singleton_self _) hy

/-- In the extension of a totally separated space, compact connected sets are finite. -/
theorem finite_of_compact_preconnected {K : Set (FiniteSupportExtension X)} (hk : IsCompact K)
    (hc : IsPreconnected K) : K.Finite := by
  obtain ⟨A, ha⟩ := exists_chart hk
  by_cases h : ∃ x, base x ∈ K ∧ x ∉ A
  · obtain ⟨x, hx, hn⟩ := h
    exact (finite_singleton (base x)).subset fun _ hz ↦ eq_of_preconnected_in_chart hc ha hx hn hz
  refine ((A.finite_toSet.image base).union ((finite_vertices hk).image vertex)).subset ?_
  rintro (x | F) hx
  · exact Or.inl ⟨x, by_contra fun hn ↦ h ⟨x, hx, hn⟩, rfl⟩
  exact Or.inr ⟨F, hx, rfl⟩

omit [TotallySeparatedSpace X] in
/-- One vertex receives every point in a finite image by specialisation. -/
theorem nullhomotopic_of_finite_range {Y : Type*} [TopologicalSpace Y]
    (f : C(Y, FiniteSupportExtension X)) (hf : (range f).Finite) : f.Nullhomotopic := by
  classical
  let A := hf.toFinset.biUnion support
  refine ⟨vertex A, SpecializationContractions.homotopic_of_specializes fun y ↦
    specializes_vertex fun x hx ↦ ?_⟩
  exact Finset.mem_biUnion.mpr ⟨_, hf.mem_toFinset.mpr (mem_range_self y), hx⟩

/-- All maps of spheres, including the two-point sphere, contract in the extension. -/
theorem weakContractible : LocalHomotopy.WeakContractible (FiniteSupportExtension X) := by
  refine ⟨inferInstance, fun n f ↦ nullhomotopic_of_finite_range f ?_⟩
  cases n with
  | zero =>
    have : Finite (EuclSphere 0) := Finite.of_equiv Bool euclSphereZeroHomeomorphBool.symm.toEquiv
    exact finite_range f
  | succ n =>
    have := euclSphere_pathConnected n
    exact finite_of_compact_preconnected (isCompact_range f.continuous)
      (isPreconnected_range f.continuous)

/-- A compact domain admits a nullhomotopic map to the extension exactly when the
image of the map is finite. -/
theorem nullhomotopic_iff {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    (f : C(Y, FiniteSupportExtension X)) : f.Nullhomotopic ↔ (range f).Finite := by
  refine ⟨?_, nullhomotopic_of_finite_range f⟩
  rintro ⟨z, ⟨H⟩⟩
  have h : IsPreconnected (range H) := by
    have he : range H = ⋃ y : Y, range (fun t : I ↦ H (t, y)) := by
      ext x
      exact ⟨fun ⟨⟨t, y⟩, ht⟩ ↦ mem_iUnion.mpr ⟨y, t, ht⟩,
        fun hx ↦ let ⟨y, t, ht⟩ := mem_iUnion.mp hx; ⟨(t, y), ht⟩⟩
    rw [he]
    exact isPreconnected_iUnion ⟨z, mem_iInter.mpr fun y ↦ ⟨1, H.apply_one y⟩⟩
      fun y ↦ isPreconnected_range (H.continuous.comp (continuous_id.prodMk continuous_const))
  refine (finite_of_compact_preconnected (isCompact_range H.continuous) h).subset ?_
  rintro _ ⟨y, rfl⟩
  exact ⟨(0, y), H.apply_zero y⟩

/-- Contractibility would force every compact set in the original space to be finite. -/
theorem anticompact_of_contractible [ContractibleSpace (FiniteSupportExtension X)] :
    AnticompactSpace X := by
  refine ⟨fun K hk ↦ ?_⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let f : C(K, FiniteSupportExtension X) := ⟨base ∘ Subtype.val, continuous_base.comp
    continuous_subtypeVal⟩
  have hf := (nullhomotopic_iff f).mp ((id_nullhomotopic _).comp_left f)
  exact (hf.preimage isOpenEmbedding_base.injective.injOn).subset fun x hx ↦ ⟨⟨x, hx⟩, rfl⟩

/-- Infinite compact totally separated spaces give noncontractible extensions. -/
theorem not_contractible [CompactSpace X] [Infinite X] :
    ¬ ContractibleSpace (FiniteSupportExtension X) := by
  intro h
  have := anticompact_of_contractible (X := X)
  exact infinite_univ (AnticompactSpace.finite_of_isCompact (univ : Set X) isCompact_univ)

end TopologyByExample.FiniteSupportExtension
