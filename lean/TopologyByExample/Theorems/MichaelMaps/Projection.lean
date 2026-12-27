/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact

/-!
# Compact lifts of projections

Work with compact graphs inside a product. This avoids transporting
compact subsets through subtypes until the final mapping statements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B]

/-- The vertical section of a relation. -/
def fiber (R : Set (A × B)) (a : A) : Set B := {b | (a, b) ∈ R}

/-- A compact part of the relation has first projection exactly `K`. -/
def Lifts (R : Set (A × B)) (K : Set A) : Prop :=
  ∃ L : Set (A × B), IsCompact L ∧ L ⊆ R ∧ Prod.fst '' L = K

/-- Every countable compact set in the base has a compact lift. -/
def CountableLifts (R : Set (A × B)) : Prop :=
  ∀ K : Set A, IsCompact K → K.Countable → Lifts R K

/-- Convert compact lifts to compact subsets of the graph as a subspace. -/
theorem lifts_iff {R : Set (A × B)} {K : Set A} :
    Lifts R K ↔ ∃ L : Set R, IsCompact L ∧ (fun x : R ↦ x.val.1) '' L = K := by
  constructor
  · rintro ⟨L, hl, hs, rfl⟩
    refine ⟨Subtype.val ⁻¹' L, ?_, ?_⟩
    · rwa [Subtype.isCompact_iff, image_preimage_eq_of_subset (by simpa using hs)]
    · rw [show (fun x : R ↦ x.val.1) = Prod.fst ∘ Subtype.val from rfl, image_comp,
        image_preimage_eq_of_subset (by simpa using hs)]
  · rintro ⟨L, hl, rfl⟩
    exact ⟨Subtype.val '' L, hl.image continuous_subtypeVal, fun _ h ↦ by
      obtain ⟨x, _, rfl⟩ := h
      exact x.property, image_image _ _ _⟩

/-- Fiber compactness in the product implies fiber compactness in the subspace. -/
theorem compact_fiber {R : Set (A × B)} {a : A} (h : IsCompact (fiber R a)) :
    IsCompact {x : R | x.val.1 = a} := by
  let d (b : fiber R a) : R := ⟨(a, b.val), b.property⟩
  have hd : Continuous d :=
    (continuous_const.prodMk continuous_subtypeVal).subtype_mk fun b ↦ b.property
  have : CompactSpace (fiber R a) := isCompact_iff_compactSpace.mp h
  have he : {x : R | x.val.1 = a} = range d := by
    ext ⟨⟨u, v⟩, hv⟩
    constructor
    · intro hu
      change u = a at hu
      subst u
      exact ⟨⟨v, hv⟩, rfl⟩
    · rintro ⟨x, he⟩
      exact (congrArg (fun x ↦ x.val.1) he).symm
  rw [he]
  exact isCompact_range hd

theorem CountableLifts.surjective {R : Set (A × B)} (h : CountableLifts R) :
    Surjective (fun x : R ↦ x.val.1) := by
  intro a
  obtain ⟨L, _, he⟩ := lifts_iff.mp (h {a} isCompact_singleton (countable_singleton _))
  obtain ⟨x, _, hx⟩ := he.symm.subset (mem_singleton a)
  exact ⟨x, hx⟩

end TopologyByExample.MichaelMaps
