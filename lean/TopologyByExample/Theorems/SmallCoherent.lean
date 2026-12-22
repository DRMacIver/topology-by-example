/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UpperSignsMore
import TopologyByExample.Theorems.MoreCoherentProducts

/-!
# Preserving coherence of upper labellings in a subspace

For each pair of points, retain finitely many generators of the
intersection of their least neighbourhoods. The same generators
work for the intersection in the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.UpperLabels

section

variable {X : Type} [TopologicalSpace X]

private theorem trace_iff {S : Set X} (z x : S) :
    z ∈ saturation {x} ↔ z.val ∈ saturation {x.val} := by
  rw [saturation_singleton_eq, saturation_singleton_eq, mem_ofPred_eq, mem_ofPred_eq,
    specLE_iff_specializes, specLE_iff_specializes, subtype_specializes_iff]

private theorem compact_trace {S D : Set X} (x y : S) (hf : D.Finite) (hs : D ⊆ S)
    (hd : saturation {x.val} ∩ saturation {y.val} = ⋃ w ∈ D, saturation {w}) :
    IsCompact (saturation {x} ∩ saturation {y}) := by
  let E : Set S := Subtype.val ⁻¹' D
  have he : E.Finite := hf.preimage Subtype.val_injective.injOn
  have eq : saturation {x} ∩ saturation {y} = ⋃ w ∈ E, saturation {w} := by
    ext z
    rw [mem_inter_iff, trace_iff, trace_iff, ← mem_inter_iff, hd]
    constructor
    · intro h
      obtain ⟨w, hw, hz⟩ := mem_iUnion₂.mp h
      let p : S := ⟨w, hs hw⟩
      exact mem_biUnion (show p ∈ E from hw) ((trace_iff z p).mpr hz)
    · intro h
      obtain ⟨w, hw, hz⟩ := mem_iUnion₂.mp h
      exact mem_biUnion (show w.val ∈ D from hw) ((trace_iff z w).mp hz)
  rw [eq]
  exact he.isCompact_biUnion fun _ _ ↦ isCompact_saturation_singleton _

variable [AlexandrovDiscrete X] [CoherentSpace X]

private theorem generators (x y : X) :
    ∃ D : Set X, D.Finite ∧ saturation {x} ∩ saturation {y} = ⋃ w ∈ D, saturation {w} := by
  have hs (x : X) := isSaturated_saturation ({x} : Set X)
  exact finite_saturations (CoherentSpace.isCompact_inter _ _
    (isCompact_saturation_singleton x) (hs x) (isCompact_saturation_singleton y) (hs y))
    ((hs x).inter (hs y))

private theorem preserve_coherent :
    ∃ R : Finset X → Set X, (∀ F, (R F).Finite) ∧
      ∀ S : Set X, (∀ F : Finset X, (↑F : Set X) ⊆ S → R F ⊆ S) → CoherentSpace S := by
  classical
  choose D hf hd using generators (X := X)
  let R (F : Finset X) := ⋃ x ∈ (↑F : Set X), ⋃ y ∈ (↑F : Set X), D x y
  refine ⟨R, fun F ↦ F.finite_toSet.biUnion fun x _ ↦
    F.finite_toSet.biUnion fun y _ ↦ hf x y, ?_⟩
  intro S hS
  have keep (x y : S) : D x.val y.val ⊆ S := by
    let F : Finset X := {x.val, y.val}
    have hs : (↑F : Set X) ⊆ S := by simp [F, insert_subset_iff]
    intro z hz
    exact hS F hs (mem_biUnion (show x.val ∈ (↑F : Set X) by simp [F])
      (mem_biUnion (show y.val ∈ (↑F : Set X) by simp [F]) hz))
  refine ⟨fun K L hk sk hl sl ↦ ?_⟩
  obtain ⟨A, ha, rfl⟩ := finite_saturations hk sk
  obtain ⟨B, hb, rfl⟩ := finite_saturations hl sl
  rw [iUnion₂_inter]
  refine ha.isCompact_biUnion fun x _ ↦ ?_
  rw [inter_iUnion₂]
  exact hb.isCompact_biUnion fun y _ ↦ compact_trace x y (hf _ _) (keep x y) (hd _ _)

end

/-- Keeping a finite set of generators for each pair of orbits suffices
to preserve coherence in a subspace of the finite-group quotient. -/
theorem coherent_operation {G : Type} [Group G] [Finite G] :
    ∃ R : Finset (Space G) → Set (Space G), (∀ F, (R F).Countable) ∧
      ∀ S : Set (Space G), (∀ F : Finset (Space G), (↑F : Set (Space G)) ⊆ S → R F ⊆ S) →
        CoherentSpace S := by
  have : CoherentSpace (Space G) := coherent
  obtain ⟨R, hf, hs⟩ := preserve_coherent (X := Space G)
  exact ⟨R, fun F ↦ (hf F).countable, hs⟩

end TopologyByExample.UpperLabels
