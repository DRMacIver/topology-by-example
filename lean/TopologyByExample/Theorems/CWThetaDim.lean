/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCompact1D

/-!
# Covering dimension of finite graphs

Choose one member of a finite open cover at each vertex and remove the vertex from
the other members. Shrink the resulting cover independently on each closed edge.
The shrunk covers automatically agree at the vertices, so they glue.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.CWComplexes.FinGraph

/-- A finite multigraph, allowing loops and isolated vertices, has dimension at most one. -/
theorem dimAtMostOneSpace (G : FinGraph) : DimAtMostOneSpace G.Space := by
  classical
  constructor
  intro m U hU hcov
  have hv : ∀ v : G.V, ∃ j, Space.vtx v ∈ U j :=
    fun v ↦ mem_iUnion.mp (hcov.symm ▸ mem_univ _)
  choose label hlabel using hv
  let A (j : Fin m) := U j \ Space.vtx '' {v : G.V | label v ≠ j}
  have hA : ∀ j, IsOpen (A j) := fun j ↦
    (hU j).sdiff ((Set.toFinite _).image _).isClosed
  have hAvert (v : G.V) (j : Fin m) : Space.vtx v ∈ A j ↔ label v = j := by
    simp only [A, mem_sdiff, mem_image, mem_ofPred_eq, Space.vtx.injEq, exists_eq_right,
      not_not, and_iff_right_iff_imp]
    rintro rfl
    exact hlabel v
  have hAcov : ⋃ j, A j = univ := by
    apply eq_univ_of_forall
    rintro (v | ⟨e, r⟩)
    · exact mem_iUnion.mpr ⟨label v, (hAvert v _).mpr rfl⟩
    · obtain ⟨j, hj⟩ := mem_iUnion.mp (show Space.edgePt e r ∈ ⋃ j, U j from
        hcov.symm ▸ mem_univ _)
      exact mem_iUnion.mpr ⟨j, hj, by simp⟩
  have href (e : G.E) := PolishSpaces.unitInterval_dimAtMostOne.out m
    (fun j ↦ G.edge e ⁻¹' A j) (fun j ↦ (hA j).preimage (continuous_edge e))
    (by rw [← preimage_iUnion, hAcov, preimage_univ])
  choose W hWo hWs hWc hWd using href
  have hvertex (e : G.E) (t : I) (v : G.V) (ht : G.edge e t = Space.vtx v) (j : Fin m) :
      t ∈ W e j ↔ label v = j := by
    have h (k : Fin m) (hk : t ∈ W e k) : label v = k := by
      apply (hAvert v k).mp
      rw [← ht]
      exact hWs e k hk
    refine ⟨h j, fun hj ↦ ?_⟩
    obtain ⟨k, hk⟩ := mem_iUnion.mp (show t ∈ ⋃ k, W e k by rw [hWc]; trivial)
    rwa [← hj, h k hk]
  let V (j : Fin m) : Set G.Space := {x | match x with
    | .vtx v => label v = j
    | .edgePt e r => (⟨r.val, r.property.1.le, r.property.2.le⟩ : I) ∈ W e j}
  have hglue (e : G.E) (j : Fin m) : G.edge e ⁻¹' V j = W e j := by
    ext t
    rw [mem_preimage]
    rcases unitInterval_cases t with rfl | rfl | ⟨h0, h1⟩
    · rw [edge_zero]
      exact (hvertex e 0 _ (edge_zero e) j).symm
    · rw [edge_one]
      exact (hvertex e 1 _ (edge_one e) j).symm
    · rw [edge_of_mem_Ioo e h0 h1]
      rfl
  refine ⟨V, fun j ↦ (isOpen_iff _).mpr fun e ↦ by rw [hglue]; exact hWo e j, ?_, ?_, ?_⟩
  · intro j x hx
    cases x with
    | vtx v =>
      change label v = j at hx
      exact hx ▸ hlabel v
    | edgePt e r =>
      let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      have ht : G.edge e t ∈ A j := hWs e j (show t ∈ W e j from hx)
      rw [edge_of_mem_Ioo e r.property.1 r.property.2] at ht
      exact ht.1
  · apply eq_univ_of_forall
    intro x
    cases x with
    | vtx v => exact mem_iUnion.mpr ⟨label v, rfl⟩
    | edgePt e r =>
      let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      obtain ⟨j, hj⟩ := mem_iUnion.mp (show t ∈ ⋃ j, W e j by rw [hWc]; trivial)
      exact mem_iUnion.mpr ⟨j, hj⟩
  · intro x
    cases x with
    | vtx v =>
      change {j | label v = j}.ncard ≤ _
      simp [eq_comm]
    | edgePt e r => exact hWd e ⟨r.val, r.property.1.le, r.property.2.le⟩

end TopologyByExample.CWComplexes.FinGraph
