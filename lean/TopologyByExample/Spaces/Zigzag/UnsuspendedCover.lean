/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Cover
import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# Covers of the zigzag of circles

Shrink a cover on each vertex separately. Each edge receives the unions
of the two incident families, pulled back by their attaching maps. This
at most doubles the multiplicity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Zigzag

section Extension

variable {X : Type} [TopologicalSpace X] {f : C(X, X)} {ι : Type}
  {U : ι → Set (Zigzag f)}

private theorem trace_cover (hc : (⋃ a, U a) = univ) (i : ℤ) :
    (⋃ a, v i ⁻¹' U a) = univ := by
  rw [← preimage_iUnion, hc, preimage_univ]

private def extend (f : C(X, X)) (V : ℤ → ι → Set X) (a : ι) : Set (Zigzag f) :=
  {z | match z with
    | v i x => x ∈ V i a
    | e i x => x ∈ V i a ∨ f x ∈ V (i + 1) a}

private theorem extend_shrinking (ho : ∀ a, IsOpen (U a)) {V : ℤ → ι → Set X}
    (hv : ∀ i a, IsOpen (V i a)) (hs : ∀ i a, V i a ⊆ v i ⁻¹' U a)
    (hc : ∀ i, (⋃ a, V i a) = univ) :
    (∀ a, IsOpen (extend f V a)) ∧ (∀ a, extend f V a ⊆ U a) ∧
      (⋃ a, extend f V a) = univ := by
  refine ⟨fun a ↦ ⟨fun i ↦ hv i a, fun i ↦ (hv i a).union
    ((hv (i + 1) a).preimage f.continuous), fun _ _ ↦ Or.inl, fun _ _ ↦ Or.inr⟩, ?_, ?_⟩
  · rintro a (⟨i, x⟩ | ⟨i, x⟩) h
    · exact hs i a h
    exact Or.elim h (fun hx ↦ (ho a).2.2.1 i x (hs i a hx))
      (fun hx ↦ (ho a).2.2.2 i x (hs (i + 1) a hx))
  · have hit (i : ℤ) (x : X) : ∃ a, x ∈ V i a :=
      mem_iUnion.mp (by rw [hc]; trivial)
    apply eq_univ_of_forall
    rintro (⟨i, x⟩ | ⟨i, x⟩)
    · exact mem_iUnion.mpr (hit i x)
    obtain ⟨a, ha⟩ := hit i x
    exact mem_iUnion.mpr ⟨a, Or.inl ha⟩

variable (f : C(X, X))

private theorem metacompact_of_compact [CompactSpace X] : MetacompactSpace (Zigzag f) := by
  classical
  constructor
  intro U ho hc
  have hu : (⋃ a : U, a.val) = univ := by rwa [← sUnion_eq_iUnion]
  choose J hJ using fun i ↦ isCompact_univ.elim_finite_subcover
    (fun a : U ↦ (v i : X → Zigzag f) ⁻¹' a.val)
    (fun a ↦ (ho _ a.property).1 i) (trace_cover hu i).ge
  let V (i : ℤ) (a : U) : Set X := if a ∈ J i then v i ⁻¹' a.val else ∅
  have hv (i : ℤ) (a : U) : IsOpen (V i a) := by
    unfold V
    split
    · exact (ho _ a.property).1 i
    · exact isOpen_empty
  have hs (i : ℤ) (a : U) : V i a ⊆ v i ⁻¹' a.val := by
    unfold V
    split
    · exact Subset.rfl
    · exact empty_subset _
  have hcov (i : ℤ) : (⋃ a, V i a) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨a, ha, hx⟩ := mem_iUnion₂.mp (hJ i (mem_univ x))
    exact mem_iUnion.mpr ⟨a, by simpa [V, ha] using hx⟩
  obtain ⟨hw, hsub, hcover⟩ := extend_shrinking (U := fun a : U ↦ a.val)
    (fun a ↦ ho _ a.property) hv hs hcov
  refine ⟨range (extend f V), forall_mem_range.mpr hw, by rwa [sUnion_range], ?_, ?_⟩
  · intro z
    have hf (i : ℤ) (x : X) : {a | x ∈ V i a}.Finite := by
      apply (J i).finite_toSet.subset
      intro a ha
      by_contra hn
      simp [V, show a ∉ J i from hn] at ha
    have hf' : {a | z ∈ extend f V a}.Finite := by
      cases z with
      | v i x => exact hf i x
      | e i x => exact (hf i x).union (hf (i + 1) (f x))
    apply ((hf'.image (extend f V)).preimage Subtype.val_injective.injOn).subset
    rintro ⟨_, a, rfl⟩ ha
    exact ⟨a, ha, rfl⟩
  · rintro _ ⟨a, rfl⟩
    exact ⟨a.val, a.property, hsub a⟩

private theorem dim_of_fibre {n : ℕ} (hd : CoveringDimLe X n) :
    CoveringDimLe (Zigzag f) (n + n + 1) := by
  intro m U ho hc
  choose V hv hs hcov hmul using fun i ↦
    hd m (fun a ↦ v i ⁻¹' U a) (fun a ↦ (ho a).1 i) (trace_cover hc i)
  obtain ⟨hw, hsub, hcover⟩ := extend_shrinking ho hv hs hcov
  refine ⟨extend f V, hw, hsub, hcover, ?_⟩
  rintro (⟨i, x⟩ | ⟨i, x⟩)
  · exact (hmul i x).trans (show n + 1 ≤ n + n + 1 + 1 by omega)
  · exact (ncard_union_le {a | x ∈ V i a} {a | f x ∈ V (i + 1) a}).trans
      ((Nat.add_le_add (hmul i x) (hmul (i + 1) (f x))).trans
        (show n + 1 + (n + 1) ≤ n + n + 1 + 1 by omega))

end Extension

/-- A finite subcover on each vertex gives a point-finite refinement. -/
theorem circle_metacompact : MetacompactSpace (Zigzag sq) :=
  metacompact_of_compact sq

/-- Dimension one on each vertex allows multiplicity at most four on the edges. -/
theorem circle_dim_three : CoveringDimLe (Zigzag sq) 3 :=
  dim_of_fibre sq PolishSpaces.circle_dimAtMostOne.out

/-- The zigzag of circles has finite covering dimension. -/
theorem circle_finiteDimensional : FiniteDimensionalSpace (Zigzag sq) :=
  ⟨3, circle_dim_three⟩

/-- Vertex and edge circles give a countable cover by countable-dimensional subspaces. -/
theorem circle_countableDimensional : CountableDimensionalSpace (Zigzag sq) := by
  have := PolishSpaces.circle_dimAtMostOne
  have hf : CountableDimensionalSpace Circle :=
    PolishSpaces.dimAtMostOne_secondCountable_regular_countableDimensional
  let U : ℤ ⊕ ℤ → Set (Zigzag sq)
    | .inl i => range (v i)
    | .inr i => range (e i)
  refine PolishSpaces.countableDimensional_of_countable_cover U ?_ ?_
  · apply eq_univ_of_forall
    rintro (⟨i, x⟩ | ⟨i, x⟩)
    · exact mem_iUnion.mpr ⟨.inl i, mem_range_self x⟩
    · exact mem_iUnion.mpr ⟨.inr i, mem_range_self x⟩
  · rintro (i | i)
    · exact (Homeomorph.countableDimensionalSpace_iff
        (closedEmbedding_v sq i).isEmbedding.toHomeomorph).mp hf
    · exact (Homeomorph.countableDimensionalSpace_iff
        (openEmbedding_e sq i).isEmbedding.toHomeomorph).mp hf

end TopologyByExample.Zigzag
