/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.SmallClasses

/-!
# Ultraconnected extensions by finite supports

Adjoin a vertex for each finite subset of a space. A neighbourhood of a vertex contains
its support and all the vertices of subsets. The original space embeds openly, any two
points have a common specialisation, and a compact set meets only finitely many vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample

/-- The finite support extension of a space. -/
inductive FiniteSupportExtension (Y : Type*)
  /-- A point in the original open subspace. -/
  | base (y : Y)
  /-- A vertex indexed by a finite subset of the original space. -/
  | vertex (F : Finset Y)

namespace FiniteSupportExtension

variable {Y : Type*}

/-- The underlying sum of points and vertices. -/
def equivSum : FiniteSupportExtension Y ≃ Y ⊕ Finset Y where
  toFun
    | base y => .inl y
    | vertex F => .inr F
  invFun := Sum.elim base vertex
  left_inv x := by cases x <;> rfl
  right_inv x := by cases x <;> rfl

instance : Nonempty (FiniteSupportExtension Y) := ⟨vertex ∅⟩

instance [Nonempty Y] : Nontrivial (FiniteSupportExtension Y) :=
  ⟨⟨base (Classical.arbitrary Y), vertex ∅, by simp⟩⟩

instance [Infinite Y] : Infinite (FiniteSupportExtension Y) :=
  Infinite.of_injective base (fun _ _ ↦ base.inj)

instance [Countable Y] : Countable (FiniteSupportExtension Y) :=
  equivSum.injective.countable

/-- The extension preserves infinite cardinality. -/
theorem mk_eq [Infinite Y] : #(FiniteSupportExtension Y) = #Y := by
  rw [mk_congr equivSum, mk_sum, lift_id, lift_id, mk_finset_of_infinite, add_mk_eq_self]

/-- The finite subset associated with a point of the extension. -/
def support : FiniteSupportExtension Y → Finset Y
  | base y => {y}
  | vertex F => F

/-- An original point has singleton support. -/
@[simp] theorem support_base (y : Y) : support (base y) = {y} := rfl

/-- The support of a vertex is its index. -/
@[simp] theorem support_vertex (F : Finset Y) : support (vertex F) = F := rfl

/-- All original points and the vertices whose supports lie in a fixed finite set. -/
def chart (A : Finset Y) : Set (FiniteSupportExtension Y) :=
  {x | match x with
    | base _ => True
    | vertex F => F ⊆ A}

/-- Every chart contains all the original points. -/
@[simp] theorem mem_chart_base (y : Y) (A : Finset Y) : base y ∈ chart A := trivial

/-- Membership of a vertex in a chart. -/
@[simp] theorem vertex_mem_chart {F A : Finset Y} : vertex F ∈ chart A ↔ F ⊆ A := Iff.rfl

/-- The charts are increasing in their finite index. -/
theorem monotone_chart : Monotone (chart (Y := Y)) := by
  rintro A B h (_ | F) hF
  · trivial
  · exact Finset.Subset.trans hF h

variable [TopologicalSpace Y]

instance : TopologicalSpace (FiniteSupportExtension Y) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ F, vertex F ∈ U → ∀ x, support x ⊆ F → x ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hU hV :=
    ⟨hU.1.inter hV.1, fun F h x hx ↦ ⟨hU.2 F h.1 x hx, hV.2 F h.2 x hx⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun F h x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hU, hF⟩ := h
      exact mem_sUnion.mpr ⟨U, hU, (hS U hU).2 F hF x hx⟩

/-- A set is open exactly when its trace is open and it respects the vertex supports. -/
theorem isOpen_iff {U : Set (FiniteSupportExtension Y)} :
    IsOpen U ↔ IsOpen (base ⁻¹' U) ∧ ∀ F, vertex F ∈ U → ∀ x, support x ⊆ F → x ∈ U :=
  Iff.rfl

/-- The inclusion of the original space is continuous. -/
theorem continuous_base : Continuous (base : Y → FiniteSupportExtension Y) :=
  continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1

/-- The original space embeds as an open subspace. -/
theorem isOpenEmbedding_base : IsOpenEmbedding (base : Y → FiniteSupportExtension Y) := by
  have hi : Function.Injective (base : Y → FiniteSupportExtension Y) := fun _ _ ↦ base.inj
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨continuous_base, hi, fun U hU ↦ isOpen_iff.mpr ⟨?_, ?_⟩⟩
  · rwa [preimage_image_eq _ hi]
  · rintro F ⟨y, -, h⟩
    cases h

/-- The vertex with empty support is isolated. -/
theorem isOpen_empty_vertex : IsOpen ({vertex ∅} : Set (FiniteSupportExtension Y)) := by
  refine isOpen_iff.mpr ⟨?_, ?_⟩
  · simp [preimage]
  rintro F h x hx
  obtain rfl : F = ∅ := vertex.inj h
  cases x with
  | base y => simp at hx
  | vertex G => simp_all

/-- Points specialise to every vertex whose index contains their support. -/
theorem specializes_vertex {x : FiniteSupportExtension Y} {F : Finset Y} (h : support x ⊆ F) :
    x ⤳ vertex F :=
  specializes_iff_forall_open.mpr fun _ ho hF ↦ (isOpen_iff.mp ho).2 F hF x h

instance : UltraconnectedSpace (FiniteSupportExtension Y) := by
  classical
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦
    ⟨vertex (support x ∪ support y), specializes_vertex ?_, specializes_vertex ?_⟩
  · exact Finset.subset_union_left
  · exact Finset.subset_union_right

/-- With at least one original point, the extension fails the T₁ axiom. -/
theorem not_t1 [Nonempty Y] : ¬ T1Space (FiniteSupportExtension Y) := by
  intro h
  let x := base (Classical.arbitrary Y)
  have he := (specializes_vertex (x := x) (F := support x) (Finset.Subset.refl _)).eq
  simp [x] at he

/-- Charts are open in the extension. -/
theorem isOpen_chart (A : Finset Y) : IsOpen (chart A) := by
  refine isOpen_iff.mpr ⟨isOpen_univ, fun F hF x hx ↦ ?_⟩
  cases x with
  | base _ => trivial
  | vertex _ => exact Finset.Subset.trans hx hF

/-- A compact set lies in a single chart. -/
theorem exists_chart {K : Set (FiniteSupportExtension Y)} (h : IsCompact K) :
    ∃ A, K ⊆ chart A := by
  classical
  refine h.elim_directed_cover chart isOpen_chart ?_ monotone_chart.directed_le
  rintro (y | F) _
  · exact mem_iUnion.mpr ⟨∅, trivial⟩
  · exact mem_iUnion.mpr ⟨F, Finset.Subset.refl F⟩

/-- A compact set meets only finitely many vertices. -/
theorem finite_vertices {K : Set (FiniteSupportExtension Y)} (h : IsCompact K) :
    (vertex ⁻¹' K).Finite := by
  obtain ⟨A, hA⟩ := exists_chart h
  exact A.powerset.finite_toSet.subset fun _ hF ↦ Finset.mem_powerset.mpr
    (vertex_mem_chart.mp (hA hF))

/-- The points whose supports lie in an open set form an open set. -/
theorem isOpen_support_subset {U : Set Y} (h : IsOpen U) :
    IsOpen {x : FiniteSupportExtension Y | (support x : Set Y) ⊆ U} := by
  refine isOpen_iff.mpr ⟨?_, fun _ hF _ hx ↦ Set.Subset.trans (Finset.coe_subset.mpr hx) hF⟩
  simpa [preimage]

/-- The union of the supports of a compact set is compact in the original space. -/
theorem isCompact_supports {K : Set (FiniteSupportExtension Y)} (h : IsCompact K) :
    IsCompact (⋃ x ∈ K, (support x : Set Y)) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  let V (s : Finset ι) := {x : FiniteSupportExtension Y | (support x : Set Y) ⊆ ⋃ i ∈ s, U i}
  have hV (s) : IsOpen (V s) := isOpen_support_subset (isOpen_biUnion fun i _ ↦ ho i)
  have hm : Monotone V := fun _ _ hst _ hx ↦ Set.Subset.trans hx (biUnion_subset_biUnion_left hst)
  have hcov : K ⊆ ⋃ s, V s := by
    intro x hx
    exact mem_iUnion.mpr ((support x).finite_toSet.isCompact.elim_finite_subcover U ho
      ((subset_biUnion_of_mem hx).trans hc))
  obtain ⟨s, hs⟩ := h.elim_directed_cover V hV hcov hm.directed_le
  exact ⟨s, iUnion₂_subset fun _ hx ↦ hs hx⟩

/-- Anticompactness passes to the extension because the union of supports and the
set of vertices of a compact set are both finite. -/
instance [AnticompactSpace Y] : AnticompactSpace (FiniteSupportExtension Y) where
  finite_of_isCompact K hK := by
    have h := AnticompactSpace.finite_of_isCompact _ (isCompact_supports hK)
    refine ((h.image base).union ((finite_vertices hK).image vertex)).subset ?_
    rintro (y | F) hx
    · exact .inl ⟨y, mem_iUnion₂.mpr ⟨base y, hx, by simp⟩, rfl⟩
    · exact .inr ⟨F, hx, rfl⟩

end FiniteSupportExtension

end TopologyByExample
