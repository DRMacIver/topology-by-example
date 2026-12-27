/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ManifoldCellHomology

/-!
# Field homology of a connected sum with a top class on one side

Suppose the second summand is a manifold with nonzero top homology.
Off the top dimension its positive homology adds to that of the first
summand. In top dimension the first summand gives the whole group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.CWConnectedSum

open CWComplexes LocalModels

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [T2Space X] [T2Space Y] [CompactSpace X] [CompactSpace Y] [PreconnectedSpace Y]
  {A : Set X} {B : Set Y} [PathConnectedSpace B]
  (F : Type) [Field F] {d : ℕ} (a : CellAttach X A (d + 1)) (b : CellAttach Y B (d + 1))
  (hd : 1 ≤ d) (hy : ∀ y : Y, At y (Fin (d + 1) → ℝ))
  [Nontrivial (SingularHomology F Y (d + 1))]

include hd hy

/-- The two summands contribute independently in positive degrees
different from the dimension of the attachment. -/
theorem homology_of_ne (j : ℕ) (hj : 1 ≤ j) (hn : j ≠ d + 1) :
    Nonempty ((SingularHomology F Y j × SingularHomology F X j) ≃ₗ[F]
      SingularHomology F (Space a b) j) := by
  obtain ⟨e⟩ := positive_homology a b F (b.splits_of_top hd F hy) j hj
  let f := LinearEquiv.ofBijective (singularHomologyMap F (mvInclUToX B) j).hom
    ⟨b.injective_of_top hd F hy j hj, b.surjective_of_ne hd F j hj hn⟩
  exact ⟨(f.symm.prodCongr (LinearEquiv.refl F _)).trans e⟩

/-- A top class in the manifold summand leaves the top group of the
other summand unchanged. -/
theorem homology_top :
    Nonempty (SingularHomology F X (d + 1) ≃ₗ[F] SingularHomology F (Space a b) (d + 1)) := by
  obtain ⟨e⟩ := positive_homology a b F (b.splits_of_top hd F hy) (d + 1) d.succ_pos
  let : Unique (SingularHomology F B (d + 1)) :=
    ⟨⟨0⟩, fun _ ↦ (b.exterior_top hd F hy).elim _ _⟩
  exact ⟨LinearEquiv.uniqueProd.symm.trans e⟩

/-- Adding a manifold with the homology of a sphere preserves all
positive homology groups of the other summand. -/
theorem homology_of_sphere
    (hs : ∀ i, 1 ≤ i → i ≠ d + 1 → Subsingleton (SingularHomology F Y i))
    (j : ℕ) (hj : 1 ≤ j) :
    Nonempty (SingularHomology F X j ≃ₗ[F] SingularHomology F (Space a b) j) := by
  by_cases h : j = d + 1
  · subst j
    exact homology_top F a b hd hy
  obtain ⟨e⟩ := homology_of_ne F a b hd hy j hj h
  let : Unique (SingularHomology F Y j) := ⟨⟨0⟩, fun _ ↦ (hs j hj h).elim _ _⟩
  exact ⟨LinearEquiv.uniqueProd.symm.trans e⟩

end TopologyByExample.CWConnectedSum
