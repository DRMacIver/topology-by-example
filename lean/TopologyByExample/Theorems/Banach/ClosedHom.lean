/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.NearlyOpenGroup
public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Completely metrizable subgroups are closed

A homomorphism inducing the topology is nearly open as a map into
the closure of its range. Apply open mapping there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach

universe u v w z

open TopologicalSpace

variable {H : Type u} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
  {G : Type v} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

omit [Group H] [IsTopologicalGroup H] [Group G] [IsTopologicalGroup G] in
/-- An inducing map with dense range is nearly open. -/
theorem nearlyOpen_of_inducing_dense {f : H → G} (he : IsInducing f) (hd : DenseRange f) :
    IsNearlyOpen f := by
  intro x U hu
  rw [he.nhds_eq_comap, mem_comap] at hu
  obtain ⟨V, hv, hs⟩ := hu
  apply mem_of_superset (interior_mem_nhds.mpr hv)
  apply (hd.subset_closure_image_preimage_of_isOpen isOpen_interior).trans
  exact closure_mono (image_mono ((preimage_mono interior_subset).trans hs))

/-- A completely metrizable group embeds as a closed subgroup of every
Hausdorff group in which it embeds. -/
theorem closedEmbedding_of_embedding [IsCompletelyMetrizableSpace H] [T2Space G]
    (f : H →* G) (he : IsEmbedding f) : IsClosedEmbedding f := by
  let S := f.range.topologicalClosure
  let g := f.codRestrict S (fun x ↦ f.range.le_topologicalClosure ⟨x, rfl⟩)
  have hi : IsEmbedding g := IsEmbedding.subtypeVal.of_comp_iff.mp he
  have hd : DenseRange g := by
    apply Subtype.dense_iff.mpr
    rw [← range_comp]
    exact fun _ h ↦ h
  have ho := isOpenMap_of_nearlyOpen g hi.continuous
    (nearlyOpen_of_inducing_dense hi.isInducing hd)
  have hs := surjective_of_dense_open g ho hd
  refine ⟨he, isClosed_of_closure_subset ?_⟩
  intro y hy
  obtain ⟨x, hx⟩ := hs ⟨y, hy⟩
  exact ⟨x, congrArg Subtype.val hx⟩

omit [IsTopologicalGroup H] [IsTopologicalGroup G] in
/-- An embedded group is isomorphic as a topological group to its range. -/
theorem range_equivalence (f : H →* G) (he : IsEmbedding f) :
    ∃ e : f.range ≃* H, Continuous e ∧ IsOpenMap e := by
  let e := MonoidHom.ofInjective he.injective
  have hc : Continuous e := IsEmbedding.subtypeVal.continuous_iff.mpr he.continuous
  have hi : Continuous e.symm := he.continuous_iff.mpr (by
    have eq : f ∘ e.symm = (Subtype.val : f.range → G) := funext fun x ↦
      congrArg Subtype.val (e.apply_symm_apply x)
    rw [eq]
    exact continuous_subtypeVal)
  let e₀ : f.range ≃ₜ H := ⟨e.symm.toEquiv, hi, hc⟩
  exact ⟨e.symm, hi, e₀.isOpenMap⟩

end TopologyByExample.Banach
