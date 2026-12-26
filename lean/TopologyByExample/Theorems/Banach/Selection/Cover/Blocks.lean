/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Selection.Cover.Leaders
public import TopologyByExample.Theorems.Banach.Selection.Cover.Field
public import Mathlib.Data.Nat.Pairing

/-!
# Extracting disjoint refinements from a selection

Group the input covers into finite blocks. Choose one common
refinement per block. A selection of the associated array field
determines an open refinement at level (n,k) using precisely the
sets of k leaders of row n. Distinct sets of k leaders give disjoint
opens, and the bound on row mass ensures that all sizes needed are
available inside the block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.Banach

/-- Haver's property C. A sequence of open covers has open refinements
which are disjoint at each level and cover the space together. -/
def HasHaverPropertyC (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set (Set X), (∀ n, (∀ A ∈ U n, IsOpen A) ∧ ⋃₀ U n = univ) →
    ∃ V : ℕ → Set (Set X),
      (∀ n, (∀ A ∈ V n, IsOpen A ∧ ∃ B ∈ U n, A ⊆ B) ∧ (V n).PairwiseDisjoint id) ∧
      ⋃ n, ⋃₀ V n = univ

namespace CoverSelection

variable {ι X : Type*} [TopologicalSpace ι] [TopologicalSpace X]
  {U : ℕ → Set (Set X)} {W : ℕ → ι → Set X}

/-- A selected array yields one family of open sets per row and size. -/
def layer (f : X → Target ι) (n k : ℕ) : Set (Set X) :=
  {A | ∃ s : Finset ι, s.Nonempty ∧ s.card = k ∧ k ≤ n + 1 ∧
    A = (fun x ↦ (f x).val) ⁻¹' leaders n s}

variable {f : X → Target ι}

omit [TopologicalSpace X] in
/-- The family at a single level is pairwise disjoint. -/
theorem layer_disjoint (f : X → Target ι) (n k : ℕ) : (layer f n k).PairwiseDisjoint id := by
  rintro _ ⟨s, _, hs, _, rfl⟩ _ ⟨t, _, ht, _, rfl⟩ h
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  exact h (congrArg (fun r ↦ (fun x ↦ (f x).val) ⁻¹' leaders n r)
    (eq_of_mem_leaders (hs.trans ht.symm) hx hy))

/-- Every set assigned to a layer is open and refines the requested cover. -/
theorem layer_refines (hw : ∀ n i, ∀ k ≤ n + 1, ∃ B ∈ U (Nat.pair n k), W n i ⊆ B)
    (hf : Continuous f) (hm : ∀ x, f x ∈ field W x) (n k : ℕ) :
    ∀ A ∈ layer f n k, IsOpen A ∧ ∃ B ∈ U (Nat.pair n k), A ⊆ B := by
  rintro _ ⟨s, ⟨i, hi⟩, _, hk, rfl⟩
  obtain ⟨B, hb, hs⟩ := hw n i k hk
  refine ⟨isOpen_interior.preimage (continuous_subtypeVal.comp hf), B, hb, fun x hx ↦ hs ?_⟩
  by_contra h
  exact ne_zero_of_mem_leaders hx hi (hm x (n, i) h)

variable [DiscreteTopology ι]

/-- A continuous selection from the field of a sequence of common
refinements suffices to refine the original covers disjointly. -/
theorem disjoint_refinement_of_selection
    (hw : ∀ n i, ∀ k ≤ n + 1, ∃ B ∈ U (Nat.pair n k), W n i ⊆ B)
    (hf : Continuous f) (hm : ∀ x, f x ∈ field W x) :
    ∃ V : ℕ → Set (Set X),
      (∀ n, (∀ A ∈ V n, IsOpen A ∧ ∃ B ∈ U n, A ⊆ B) ∧ (V n).PairwiseDisjoint id) ∧
      ⋃ n, ⋃₀ V n = univ := by
  let V (m : ℕ) := layer f m.unpair.1 m.unpair.2
  refine ⟨V, fun m ↦ ⟨?_, layer_disjoint _ _ _⟩, iUnion_eq_univ_iff.mpr fun x ↦ ?_⟩
  · simpa using layer_refines hw hf hm m.unpair.1 m.unpair.2
  · obtain ⟨n, s, hs, hc, hx⟩ := exists_leaders (f x).property
    refine ⟨Nat.pair n s.card, mem_sUnion.mpr ⟨(fun x ↦ (f x).val) ⁻¹' leaders n s, ?_, hx⟩⟩
    unfold V
    rw [Nat.unpair_pair]
    exact ⟨s, hs, rfl, hc, rfl⟩

end CoverSelection

end TopologyByExample.Banach
