/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Selection.Cover.Blocks

/-!
# A single convex Gδ selection test for Haver's property C

Given any basis of a space, one can use that basis as the label
set in a c₀ space. If every lower hemicontinuous field of relatively
closed convex values in the resulting target admits a continuous
selection, the space has property C. This direction requires no
covering or separation hypothesis on the domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.Banach

universe u

/-- Continuous selections for all lower hemicontinuous fields with
nonempty relatively closed convex values in a specified subset. -/
def HasRelativeConvexSelections (X : Type*) [TopologicalSpace X] {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] (Y : Set E) : Prop :=
  ∀ Φ : X → Set Y, LowerHemicontinuous Φ →
    (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ Convex ℝ (Subtype.val '' Φ x : Set E)) →
    ∃ f : X → Y, Continuous f ∧ ∀ x, f x ∈ Φ x

namespace CoverSelection

variable {ι X : Type*} [TopologicalSpace X]

private theorem exists_common_refinements [Nonempty X]
    {B : ι → Set X} (hB : IsTopologicalBasis (range B)) {U : ℕ → Set (Set X)}
    (ho : ∀ n, (∀ A ∈ U n, IsOpen A) ∧ ⋃₀ U n = univ) :
    ∃ W : ℕ → ι → Set X, (∀ n i, IsOpen (W n i)) ∧ (∀ n x, ∃ i, x ∈ W n i) ∧
      ∀ n i, ∀ k ≤ n + 1, ∃ A ∈ U (Nat.pair n k), W n i ⊆ A := by
  classical
  let P (n : ℕ) (i : ι) := ∀ k ≤ n + 1, ∃ A ∈ U (Nat.pair n k), B i ⊆ A
  let W (n : ℕ) (i : ι) := if P n i then B i else ∅
  have hc (n : ℕ) (x : X) : ∃ A ∈ U n, x ∈ A :=
    mem_sUnion.mp ((ho n).2.ge (mem_univ x))
  refine ⟨W, fun n i ↦ ?_, fun n x ↦ ?_, fun n i k hk ↦ ?_⟩
  · unfold W
    split <;> [exact hB.isOpen (mem_range_self _); exact isOpen_empty]
  · choose A hA hx using fun k ↦ hc (Nat.pair n k) x
    have hopen : IsOpen (⋂ k ∈ Iic (n + 1), A k) :=
      (finite_Iic _).isOpen_biInter fun k _ ↦ (ho _).1 _ (hA k)
    obtain ⟨_, ⟨i, rfl⟩, hi, hsub⟩ := hB.exists_subset_of_mem_open
      (mem_iInter₂.mpr fun k _ ↦ hx k) hopen
    have hpi : P n i := fun k hk ↦ ⟨A k, hA k, fun _ h ↦ mem_iInter₂.mp (hsub h) k hk⟩
    exact ⟨i, by simpa [W, hpi] using hi⟩
  · unfold W
    split
    · rename_i h
      exact h k hk
    · obtain ⟨A, hA, -⟩ := hc (Nat.pair n k) (Classical.arbitrary X)
      exact ⟨A, hA, empty_subset _⟩

/-- A single selection test, with as many labels as the given basis
has members, implies Haver's property C. -/
theorem hasHaverPropertyC_of_basis [TopologicalSpace ι] [DiscreteTopology ι]
    {B : ι → Set X} (hB : IsTopologicalBasis (range B))
    (h : HasRelativeConvexSelections X (Target ι)) : HasHaverPropertyC X := by
  intro U ho
  rcases isEmpty_or_nonempty X with he | he
  · exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp, by simp⟩, by ext x; exact isEmptyElim x⟩
  obtain ⟨W, hw, hc, hs⟩ := exists_common_refinements hB ho
  obtain ⟨f, hf, hm⟩ := h (field W) (lowerHemicontinuous_field hw hc)
    (fun x ↦ ⟨field_nonempty hc x, isClosed_field W x, convex_field W x⟩)
  exact disjoint_refinement_of_selection hs hf hm

end CoverSelection

/-- If every convex Gδ subset of every real Banach space has the
selection property for a given domain, the domain is a C-space. -/
theorem hasHaverPropertyC_of_convex_gdelta_selections {X : Type u} [TopologicalSpace X]
    (h : ∀ (E : Type u) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E],
      ∀ Y : Set E, Convex ℝ Y → IsGδ Y → HasRelativeConvexSelections X Y) :
    HasHaverPropertyC X := by
  let ι := {s : Set X // IsOpen s}
  let : TopologicalSpace ι := ⊥
  let : DiscreteTopology ι := ⟨rfl⟩
  have hb : IsTopologicalBasis (range (Subtype.val : ι → Set X)) := by
    have he : range (Subtype.val : ι → Set X) = {s : Set X | IsOpen s} := by
      ext s
      exact ⟨fun ⟨t, ht⟩ ↦ ht ▸ t.property, fun h ↦ ⟨⟨s, h⟩, rfl⟩⟩
    rw [he]
    exact isTopologicalBasis_opens
  exact CoverSelection.hasHaverPropertyC_of_basis hb
    (h (CoverSelection.Grid ι) _ CoverSelection.convex_target CoverSelection.isGδ_target)

end TopologyByExample.Banach
