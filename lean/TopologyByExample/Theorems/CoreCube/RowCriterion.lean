/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.RowNoCopies
public import TopologyByExample.Theorems.CoreCube.RowExchange

/-!
# The precise obstruction to independent actions

At distinct sites of a pointwise fixed T₀ base, the two attached
homeomorphism groups account for all homeomorphisms exactly when
neither attachment has a matching clopen row component at its site.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.CoreCube.Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

private theorem no_copy_of_surjective
    (H : Surjective (pairExtension (S := S) (T := T) A))
    {X : Type} [TopologicalSpace X] {f : X → Space A S T} (hf : IsClosedEmbedding f)
    (hb : ∀ b, base b ∉ range f) (hr : ∀ s j, row s j ∉ range f)
    (ht : ∀ U : Set X, IsOpen U → IsOpen (left ⁻¹' (f '' U)) ∧ IsOpen (right ⁻¹' (f '' U)))
    {d : A.D} (hp : ∀ x, foot (f x) = d.val) (n : ℕ) :
    IsEmpty (RowComponent X (A.code (d, n))) := by
  refine ⟨fun R ↦ ?_⟩
  let g : Option ℕ → Space A S T := f ∘ R.point
  have hc : IsClosed (range g) := by
    rw [show range g = f '' range R.point from range_comp _ _]
    exact hf.isClosedMap _ R.closed
  have ho (U : Set (Option ℕ)) (hl : ∀ i j, Below (A.code (d, n)) i j → j ∈ U → i ∈ U) :
      IsOpen (left ⁻¹' (g '' U)) ∧ IsOpen (right ⁻¹' (g '' U)) := by
    rw [show g '' U = f '' (R.point '' U) from image_comp _ _ _]
    exact ht _ (R.open_lower U hl)
  have hs : range g ⊆ range f := range_comp_subset_range _ _
  obtain ⟨e, _, he, _, _⟩ := exists_row_exchange (d, n) (g := g)
    (hf.injective.comp R.point.injective) (fun b h ↦ hb b (hs h)) (fun s j h ↦ hr s j (hs h))
    hc (fun i ↦ hp (R.point i)) (fun i j h ↦ (R.spec i j h).map hf.continuous) ho
  obtain ⟨p, rfl⟩ := H e
  exact hr (d, n) none ⟨R.point none, (he none).symm⟩

/-- Matching clopen copies of labelled rows at the two attachment sites
are exactly the obstruction to the product description of the group. -/
theorem surjective_pairExtension_iff [T0Space A.B]
    (hb : ∀ e : Space A S T ≃ₜ Space A S T, ∀ b, e (base b) = base b) (hpq : A.p ≠ A.q) :
    Surjective (pairExtension (S := S) (T := T) A) ↔
      (∀ n, IsEmpty (RowComponent S (A.code (A.p, n)))) ∧
      (∀ n, IsEmpty (RowComponent T (A.code (A.q, n)))) := by
  refine ⟨fun H ↦ ?_, fun h ↦ surjective_pairExtension_of_no_copies hb hpq h.1 h.2⟩
  constructor
  · refine no_copy_of_surjective H closed_left (by simp) (by simp) ?_ (fun _ ↦ rfl)
    intro U hu
    rw [preimage_image_eq _ (closed_left (A := A) (T := T)).injective]
    refine ⟨hu, ?_⟩
    convert (isOpen_empty : IsOpen (∅ : Set T)) using 1
    ext
    simp
  · refine no_copy_of_surjective H closed_right (by simp) (by simp) ?_ (fun _ ↦ rfl)
    intro U hu
    rw [preimage_image_eq _ (closed_right (A := A) (S := S)).injective]
    refine ⟨?_, hu⟩
    convert (isOpen_empty : IsOpen (∅ : Set S)) using 1
    ext
    simp

end TopologyByExample.CoreCube.Space
