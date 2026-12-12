/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Algebra.OpenSubgroup
public import Mathlib.Topology.Separation.Regular

/-!
# Small subgroups modulo the identity component

We prove the part of van Dantzig's theorem we need by translating a compact open neighborhood
and taking its stabilizer. In a locally compact group we apply this to the group of components.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

variable {M : Type*} [Group M] [TopologicalSpace M] [IsTopologicalGroup M]

/-- The identity component is invariant under conjugation. -/
theorem normal_component : (Subgroup.connectedComponentOfOne M).Normal where
  conj_mem x hx m := by
    have hc : Continuous (fun y : M => m * y * m⁻¹) := by fun_prop
    have h := hc.mapsTo_connectedComponent 1 hx
    change m * x * m⁻¹ ∈ connectedComponent (1 : M)
    simpa using h

/-- A locally compact totally disconnected Hausdorff group has a basis of open subgroups at
the identity, in the sense that every neighborhood of the identity contains one. -/
theorem exists_open_subgroup [LocallyCompactSpace M] [T2Space M]
    [TotallyDisconnectedSpace M] {U : Set M} (hU : U ∈ 𝓝 (1 : M)) :
    ∃ P : Subgroup M, (P : Set M) ∈ 𝓝 (1 : M) ∧ (P : Set M) ⊆ U := by
  obtain ⟨V, hVU, hVo, hV⟩ := mem_nhds_iff.mp hU
  obtain ⟨K, hK, hi, hKV⟩ := exists_compact_subset hVo hV
  obtain ⟨W, hW, h1, hWK⟩ := exists_isClopen_mem_of_isOpen isOpen_interior hi
  have hWc := hK.of_isClosed_subset hW.1 (hWK.trans interior_subset)
  obtain ⟨S, T, hS, -, h1S, hWT, hst⟩ := generalized_tube_lemma
    (isCompact_singleton (x := (1 : M))) hWc (hW.2.preimage continuous_mul)
    (by rintro ⟨x, y⟩ ⟨hx, hy⟩; simpa [show x = 1 from hx] using hy)
  have hsub : ∀ m ∈ S, m • W ⊆ W :=
    fun m hm => smul_set_subset_iff.mpr fun y hy => hst (mk_mem_prod hm (hWT hy))
  refine ⟨MulAction.stabilizer M W, ?_, ?_⟩
  · have hS1 := hS.mem_nhds (h1S (mem_singleton 1))
    filter_upwards [hS1, inv_mem_nhds_one M hS1] with m hm hmi
    refine MulAction.mem_stabilizer_iff.mpr (Subset.antisymm (hsub m hm) ?_)
    simpa using smul_set_subset_iff_subset_inv_smul_set.mp (hsub m⁻¹ hmi)
  · intro m hm
    have hw : m • W = W := MulAction.mem_stabilizer_iff.mp hm
    apply hVU (hKV (interior_subset (hWK _)))
    rw [← hw]
    simpa using smul_mem_smul_set (a := m) h1

private theorem components_totallyDisconnected
    [(Subgroup.connectedComponentOfOne M).Normal] :
    TotallyDisconnectedSpace (M ⧸ Subgroup.connectedComponentOfOne M) := by
  let H := Subgroup.connectedComponentOfOne M
  have hf : ∀ q : M ⧸ H, IsConnected (QuotientGroup.mk ⁻¹' {q}) := by
    intro q
    obtain ⟨x, rfl⟩ := QuotientGroup.mk'_surjective H q
    have he : QuotientGroup.mk ⁻¹' {(QuotientGroup.mk' H) x} = x • connectedComponent (1 : M) := by
      ext y
      rw [mem_preimage, mem_singleton_iff, eq_comm, QuotientGroup.mk'_apply, QuotientGroup.eq,
        mem_smul_set_iff_inv_smul_mem]
      rfl
    rw [he, smul_connectedComponent]
    exact isConnected_connectedComponent
  rw [totallyDisconnectedSpace_iff_connectedComponent_one]
  change connectedComponent (QuotientGroup.mk (1 : M) : M ⧸ H) = {1}
  rw [← (QuotientGroup.isQuotientMap_mk H).image_connectedComponent hf]
  exact Subset.antisymm (image_subset_iff.mpr fun x hx =>
    (QuotientGroup.eq_one_iff x).mpr hx) (singleton_subset_iff.mpr
      ⟨1, mem_connectedComponent, map_one (QuotientGroup.mk' H)⟩)

/-- Each identity neighborhood contains representatives modulo the identity component of
every element of some open subgroup. -/
theorem exists_subgroup_mod_component [LocallyCompactSpace M]
    {U : Set M} (hU : U ∈ 𝓝 (1 : M)) :
    ∃ P : Subgroup M, (P : Set M) ∈ 𝓝 (1 : M) ∧
      ∀ m ∈ P, ∃ u ∈ U, u⁻¹ * m ∈ connectedComponent (1 : M) := by
  let H := Subgroup.connectedComponentOfOne M
  have : H.Normal := normal_component
  have : IsClosed (H : Set M) := isClosed_connectedComponent
  have : TotallyDisconnectedSpace (M ⧸ H) := components_totallyDisconnected
  let q := QuotientGroup.mk' H
  have hq : q '' U ∈ 𝓝 (1 : M ⧸ H) := by
    rw [← map_one q]
    exact QuotientGroup.isOpenMap_coe.image_mem_nhds hU
  obtain ⟨P, hP, hPU⟩ := exists_open_subgroup hq
  refine ⟨P.comap q, ?_, fun m hm => ?_⟩
  · have hq' : Continuous q := QuotientGroup.continuous_mk
    exact hq'.continuousAt.preimage_mem_nhds (by rw [map_one q]; exact hP)
  · obtain ⟨u, hu, he⟩ := hPU hm
    exact ⟨u, hu, QuotientGroup.eq.mp he⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
