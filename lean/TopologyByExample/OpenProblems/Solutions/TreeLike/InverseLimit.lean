/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.TreeCover
public import TopologyByExample.Theorems.SequentialInverseLimit

/-!
# Tree covers of inverse limits

For an inverse sequence of compact Hausdorff spaces with surjective bonding maps, every finite open
cover of the limit is refined by the preimage, under a single coordinate projection, of a finite
open cover of that coordinate space (`exists_projection_refinement`). Consequently, if every
coordinate space has tree covers refining its finite open covers, so does the limit
(`hasTreeCovers_limit`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- A set determined by an open condition on one coordinate is also determined by an open condition
on any later coordinate. -/
theorem exists_open_preimage_projection {n N : ℕ} (hnN : n ≤ N) {U : Set (X n)} (hU : IsOpen U) :
    ∃ O : Set (X N), IsOpen O ∧ projection f n ⁻¹' U = projection f N ⁻¹' O := by
  induction N, hnN using Nat.le_induction with
  | base => exact ⟨U, hU, rfl⟩
  | succ N _ ih =>
    obtain ⟨O, hO, hEq⟩ := ih
    refine ⟨f N ⁻¹' O, (f N).continuous.isOpen_preimage _ hO, ?_⟩
    rw [hEq]
    ext x
    simp

/-- A finite cylinder of open sets is the preimage of an open set under one coordinate projection,
for any coordinate beyond those used by the cylinder. -/
theorem exists_open_cylinder_eq (s : Finset ℕ) (U : ∀ n, Set (X n)) (hU : ∀ n ∈ s, IsOpen (U n))
    (N : ℕ) (hN : ∀ n ∈ s, n ≤ N) :
    ∃ O : Set (X N), IsOpen O ∧ cylinder f s U = projection f N ⁻¹' O := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨univ, isOpen_univ, by ext x; simp⟩
  | insert a s ha ih =>
    obtain ⟨O, hO, hEq⟩ := ih (fun n hn ↦ hU n (Finset.mem_insert_of_mem hn))
      (fun n hn ↦ hN n (Finset.mem_insert_of_mem hn))
    obtain ⟨P, hP, hPEq⟩ := exists_open_preimage_projection f (hN a (Finset.mem_insert_self a s))
      (hU a (Finset.mem_insert_self a s))
    refine ⟨P ∩ O, hP.inter hO, ?_⟩
    have h1 : cylinder f (insert a s) U = projection f a ⁻¹' U a ∩ cylinder f s U := by
      ext x
      simp [mem_cylinder]
    rw [h1, hEq, hPEq, preimage_inter]

/-- Every point of an open subset of the limit lies in a smaller set determined by an open condition
on a single coordinate. -/
theorem exists_projection_nhds {W : Set (Limit f)} (hW : IsOpen W) {x : Limit f} (hx : x ∈ W) :
    ∃ (N : ℕ) (O : Set (X N)), IsOpen O ∧ x ∈ projection f N ⁻¹' O ∧
      projection f N ⁻¹' O ⊆ W := by
  obtain ⟨S, ⟨s, U, hU, rfl⟩, hxS, hSW⟩ :=
    (isTopologicalBasis_cylinders f).exists_subset_of_mem_open hx hW
  obtain ⟨O, hO, hEq⟩ := exists_open_cylinder_eq f s U hU (s.sup id)
    (fun n hn ↦ Finset.le_sup (f := id) hn)
  exact ⟨s.sup id, O, hO, hEq ▸ hxS, hEq ▸ hSW⟩

/-- For surjective bonding maps between compact Hausdorff spaces, every finite open cover of the
limit is refined by the preimage of a finite open cover of a single coordinate space, with the same
index set. -/
theorem exists_projection_refinement [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)]
    [∀ n, Nonempty (X n)] (hsurj : ∀ n, Function.Surjective (f n))
    {ι : Type*} (W : ι → Set (Limit f)) (hWo : ∀ i, IsOpen (W i)) (hWc : ⋃ i, W i = univ) :
    ∃ (N : ℕ) (V : ι → Set (X N)), (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧
      ∀ i, projection f N ⁻¹' V i ⊆ W i := by
  classical
  have hmem (x : Limit f) : ∃ i, x ∈ W i := mem_iUnion.mp (hWc ▸ trivial)
  choose i hi using hmem
  have hloc (x : Limit f) := exists_projection_nhds f (hWo (i x)) (hi x)
  choose N O hO hxO hOW using hloc
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ projection f (N x) ⁻¹' O x)
    (fun x ↦ (projection f (N x)).continuous.isOpen_preimage _ (hO x))
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hxO x⟩)
  set M := t.sup N
  have hle (x : Limit f) (hx : x ∈ t) : N x ≤ M := Finset.le_sup (f := N) hx
  have hlift (x : Limit f) : ∃ P : Set (X M), IsOpen P ∧
      (x ∈ t → projection f (N x) ⁻¹' O x = projection f M ⁻¹' P) := by
    by_cases hx : x ∈ t
    · obtain ⟨P, hP, hEq⟩ := exists_open_preimage_projection f (hle x hx) (hO x)
      exact ⟨P, hP, fun _ ↦ hEq⟩
    · exact ⟨∅, isOpen_empty, fun h ↦ absurd h hx⟩
  choose P hP hPEq using hlift
  refine ⟨M, fun j ↦ ⋃ x ∈ t, ⋃ (_ : i x = j), P x, fun j ↦ ?_, ?_, fun j ↦ ?_⟩
  · exact isOpen_biUnion fun x _ ↦ isOpen_iUnion fun _ ↦ hP x
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨z, rfl⟩ := surjective_projection f hsurj M y
    obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp (ht (mem_univ z))
    rw [hPEq x hx] at hzx
    exact mem_iUnion.mpr ⟨i x, mem_iUnion₂.mpr ⟨x, hx, mem_iUnion.mpr ⟨rfl, hzx⟩⟩⟩
  · intro z hz
    obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp hz
    obtain ⟨rfl, hzP⟩ := mem_iUnion.mp hzx
    have hz' : z ∈ projection f M ⁻¹' P x := hzP
    rw [← hPEq x hx] at hz'
    exact hOW x hz'

/-- If every coordinate space of an inverse sequence of compact Hausdorff spaces with surjective
bonding maps has tree covers refining its finite open covers, then so does the limit. -/
theorem hasTreeCovers_limit [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)]
    [∀ n, Nonempty (X n)] (hsurj : ∀ n, Function.Surjective (f n))
    (h : ∀ n, HasTreeCovers (X n)) : HasTreeCovers (Limit f) := by
  intro k W hWo hWc
  obtain ⟨N, V, hVo, hVc, hVW⟩ := exists_projection_refinement f hsurj W hWo hWc
  obtain ⟨ι, _, G, U, hT, hR⟩ := h N k V hVo hVc
  refine ⟨ι, inferInstance, G, fun j ↦ projection f N ⁻¹' U j,
    hT.preimage (projection f N).continuous (surjective_projection f hsurj N), fun j ↦ ?_⟩
  obtain ⟨i, hi⟩ := hR j
  exact ⟨i, (preimage_mono hi).trans (hVW i)⟩

end TopologyByExample.TreeLike
