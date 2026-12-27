/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Lattice.Nat
public import Mathlib.Basic.Countable.Basic
public import Mathlib.Order.Hom.Basic

/-!
# Order embeddings by recursively matched pieces

Compare two subsets of a partial order by matching pieces, keeping all
comparisons between distinct pieces. Ordinary pieces have embeddings already.
Recursive pieces must miss a designated point of the source. Designating the
first remaining point in a fixed enumeration gives a finite bound for each
individual computation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.TreeEmbedding

variable {T : Type} [PartialOrder T]

/-- An embedding of A into B preserving and reflecting the partial order.
Values outside A are irrelevant. -/
def Embeds (A B : Set T) : Prop :=
  ∃ e : T → T, MapsTo e A B ∧ ∀ x ∈ A, ∀ y ∈ A, (x ≤ y ↔ e x ≤ e y)

namespace Embeds

/-- Inclusion witnesses an embedding. -/
theorem of_subset {A B : Set T} (h : A ⊆ B) : Embeds A B :=
  ⟨id, fun _ hx ↦ h hx, fun _ _ _ _ ↦ Iff.rfl⟩

/-- The embedding comparison is reflexive. -/
theorem refl (A : Set T) : Embeds A A := of_subset (Subset.refl _)

/-- The embedding comparison is transitive. -/
theorem trans {A B C : Set T} (h : Embeds A B) (g : Embeds B C) : Embeds A C := by
  obtain ⟨e, he, hm⟩ := h
  obtain ⟨f, hf, hn⟩ := g
  exact ⟨f ∘ e, hf.comp he, fun x hx y hy ↦ (hm _ hx _ hy).trans (hn _ (he hx) _ (he hy))⟩

/-- For one-point source sets it suffices that the target is nonempty. -/
theorem of_small {A B : Set T} (ha : A.Subsingleton) (hb : B.Nonempty) : Embeds A B := by
  obtain ⟨b, hb⟩ := hb
  exact ⟨fun _ ↦ b, fun _ _ ↦ hb, fun _ hx _ hy ↦ iff_of_true (ha hx hy).le le_rfl⟩

/-- The embedding comparison for subsets is equivalent to existence of
an order embedding of the corresponding subtypes. -/
theorem iff_orderEmbedding {A B : Set T} : Embeds A B ↔ Nonempty (A ↪o B) := by
  classical
  constructor
  · rintro ⟨e, he, hm⟩
    exact ⟨OrderEmbedding.ofMapLEIff (fun x : A ↦ (⟨e x.val, he x.property⟩ : B))
      fun x y ↦ (hm _ x.property _ y.property).symm⟩
  · rintro ⟨e⟩
    refine ⟨fun x ↦ if hx : x ∈ A then (e ⟨x, hx⟩).val else x, ?_, ?_⟩
    · intro x hx
      simpa only [hx, ↓reduceDIte] using (e ⟨x, hx⟩).property
    · intro x hx y hy
      simp only [hx, hy, ↓reduceDIte]
      exact (e.le_iff_le (a := ⟨x, hx⟩) (b := ⟨y, hy⟩)).symm

end Embeds

/-- A matched decomposition of A into pieces with targets contained in B.
Recursive pieces must strictly raise the least code of a source point. -/
structure Split (R : Set T → Set T → Prop) (code : T → ℕ) (A B : Set T) where
  /-- Set of pieces. -/
  Idx : Type
  /-- Source blocks. -/
  src : Idx → Set T
  /-- Target blocks. -/
  dst : Idx → Set T
  /-- Choice of block containing each source point. -/
  block : A → Idx
  /-- Each point belongs to the specified piece. -/
  mem : ∀ x : A, x.val ∈ src (block x)
  /-- The target pieces lie in B. -/
  sub : ∀ i, dst i ⊆ B
  /-- Distinct blocks give uniform, matching comparisons. -/
  cross : ∀ ⦃i j⦄, i ≠ j → ∀ x ∈ src i, ∀ y ∈ src j, ∀ u ∈ dst i, ∀ v ∈ dst j,
    (x ≤ y ↔ u ≤ v)
  /-- Each block has a known embedding or gives a smaller task. -/
  step : ∀ i, Embeds (src i) (dst i) ∨
    (R (src i) (dst i) ∧ ∀ x ∈ src i, ∃ y ∈ A, code y < code x)

namespace Split

variable {A B : Set T}

/-- If the embedding is already available, the whole source may be a single piece. -/
def done (R : Set T → Set T → Prop) (code : T → ℕ) (h : Embeds A B) :
    Split R code A B where
  Idx := Unit
  src := fun _ ↦ A
  dst := fun _ ↦ B
  block := fun _ ↦ ()
  mem := fun x ↦ x.property
  sub := fun _ ↦ Subset.refl _
  cross := fun _ _ h ↦ (h (Subsingleton.elim _ _)).elim
  step := fun _ ↦ .inl h

end Split

end TopologyByExample.TreeEmbedding
