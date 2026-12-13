/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Covering

/-!
# Splitting neighborhoods of compact fibers

A map which collapses no nontrivial continuum on a compact Hausdorff domain
has zero-dimensional fibers. Disjoint refinements on fibers persist over neighborhoods
of their values.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

variable {X Y : Type} [TopologicalSpace X]

/-- A compact fiber on which no continuum is nondegenerate is totally disconnected. -/
theorem light_fiber {p : X → Y}
    (hlight : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton)
    {y : Y} (hc : IsCompact (p ⁻¹' {y})) : TotallyDisconnectedSpace (p ⁻¹' {y}) := by
  let F := p ⁻¹' {y}
  let : CompactSpace F := isCompact_iff_compactSpace.mp hc
  apply totallyDisconnectedSpace_iff_connectedComponent_subsingleton.mpr
  intro x a ha b hb
  have hs : (Subtype.val '' connectedComponent x : Set X).Subsingleton := by
    apply hlight _
      (isClosed_connectedComponent.isCompact.image continuous_subtypeVal)
      (isConnected_connectedComponent.image _ continuous_subtypeVal.continuousOn)
    rintro _ ⟨u, _, rfl⟩ _ ⟨v, _, rfl⟩
    exact (show p u = y from u.prop).trans (show p v = y from v.prop).symm
  exact Subtype.ext (hs ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

/-- A finite open cover splits over a neighborhood of a compact totally disconnected
fiber of a closed map. -/
theorem split_at [T2Space X] [TopologicalSpace Y] [NormalSpace X]
    (p : X → Y) (hclosed : IsClosedMap p)
    {k : ℕ} (U : Fin k → Set X) (hu : ∀ i, IsOpen (U i)) (hcov : ⋃ i, U i = univ)
    (y : Y) (hc : IsCompact (p ⁻¹' {y})) (ht : TotallyDisconnectedSpace (p ⁻¹' {y})) :
    ∃ W : Set Y, IsOpen W ∧ y ∈ W ∧ ∃ V : Fin k → Set X,
      (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧ Pairwise (fun i j ↦ Disjoint (V i) (V j)) ∧
      p ⁻¹' W ⊆ ⋃ i, V i := by
  let F := p ⁻¹' {y}
  let : CompactSpace F := isCompact_iff_compactSpace.mp hc
  obtain ⟨P, hP, hPU, hpc, hpo⟩ :=
    PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := F) k
      (fun i ↦ Subtype.val ⁻¹' U i) (fun i ↦ (hu i).preimage continuous_subtypeVal)
      (by rw [← preimage_iUnion, hcov, preimage_univ])
  obtain ⟨Q, hqc, _, hqp⟩ := exists_iUnion_eq_closure_subset hP (fun _ ↦ toFinite _) hpc
  let C (i : Fin k) : Set X := Subtype.val '' closure (Q i)
  have hC (i : Fin k) : IsClosed (C i) :=
    (isClosed_closure.isCompact.image continuous_subtypeVal).isClosed
  have hd : Pairwise (fun i j ↦ Disjoint (C i) (C j)) := by
    intro i j hij
    exact disjoint_image_of_injective Subtype.val_injective
      ((TbeOp1242.disjoint_of_ncard_le_one hpo hij).mono (hqp i) (hqp j))
  obtain ⟨B, ho, hcb, hdb⟩ := TbeOp1242.exists_pairwise_disjoint_open_nhds C hC hd
  let V (i : Fin k) := B i ∩ U i
  have hV (i : Fin k) : IsOpen (V i) := (ho i).inter (hu i)
  have hv : F ⊆ ⋃ i, V i := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hqc ▸ mem_univ (⟨x, hx⟩ : F))
    exact mem_iUnion.mpr ⟨i, hcb i ⟨_, subset_closure hi, rfl⟩, hPU i (hqp i (subset_closure hi))⟩
  refine ⟨(p '' (⋃ i, V i)ᶜ)ᶜ, (hclosed _ (isOpen_iUnion hV).isClosed_compl).isOpen_compl,
    ?_, V, fun i ↦ ⟨hV i, inter_subset_right⟩, fun i j hij ↦
      (hdb hij).mono inter_subset_left inter_subset_left, ?_⟩
  · rintro ⟨x, hx, he⟩
    exact hx (hv he)
  · intro x hx
    by_contra h
    exact hx ⟨x, h, rfl⟩

/-- On a compact domain, the noncollapse of continua gives local splittings
over the countable cube. -/
theorem local_split [T2Space X] [CompactSpace X] (p : X → (ℕ → unitInterval)) (hp : Continuous p)
    (hlight : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton)
    {k : ℕ} (U : Fin k → Set X) (hu : ∀ i, IsOpen (U i)) (hcov : ⋃ i, U i = univ)
    (y : ℕ → unitInterval) :
    ∃ W : Set (ℕ → unitInterval), IsOpen W ∧ y ∈ W ∧ ∃ V : Fin k → Set X,
      (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧ Pairwise (fun i j ↦ Disjoint (V i) (V j)) ∧
      p ⁻¹' W ⊆ ⋃ i, V i := by
  have hc : IsCompact (p ⁻¹' {y}) := (isClosed_singleton.preimage hp).isCompact
  exact split_at p hp.isClosedMap U hu hcov y hc (light_fiber hlight hc)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
