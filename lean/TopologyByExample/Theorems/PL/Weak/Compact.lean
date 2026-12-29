/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Weak.Basic
import Mathlib.Topology.DiscreteSubset
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Tactic.TypeStar

/-!
# Compact sets meet only finitely many open simplices

Choose one point in each open simplex met by a compact set. Every subset of the chosen
points is closed, since it meets each closed simplex in a finite set. Consequently the
chosen points form a compact discrete space, hence are finite in number.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set

variable {V : Type*} {K : PreAbstractSimplicialComplex V}

/-- The vertices which occur in a face, excluding unused labels. -/
def vertices (K : PreAbstractSimplicialComplex V) : Set V := {v | {v} ∈ K}

theorem mem_vertices_of_mem_face {s : Finset V} {v : V} (hs : s ∈ K) (hv : v ∈ s) :
    v ∈ vertices K :=
  face_of_subset hs (Finset.singleton_subset_iff.mpr hv) (Finset.singleton_nonempty _)

theorem finite_faces_of_finite_vertices (h : (vertices K).Finite) : K.faces.Finite := by
  apply h.toFinset.powerset.finite_toSet.subset
  intro s hs
  exact Finset.mem_powerset.mpr fun _ hi ↦ h.mem_toFinset.mpr (mem_vertices_of_mem_face hs hi)

namespace WeakRealization

variable {A : Set (WeakRealization K)}

/-- A set with at most one point in each relative interior is closed. -/
theorem isClosed_of_injOn_support (h : InjOn support A) : IsClosed A := by
  refine isClosed_iff.mpr fun s _ ↦ Set.Finite.isClosed ?_
  exact Set.Finite.of_injOn (f := support)
    (fun _ hx ↦ Finset.mem_powerset.mpr hx.2) (h.mono inter_subset_left)
    s.powerset.finite_toSet

/-- A set with at most one point in each relative interior is discrete. -/
theorem isDiscrete_of_injOn_support (h : InjOn support A) : IsDiscrete A :=
  isDiscrete_iff_forall_mem_exists_isClosed.mpr fun B hB ↦
    ⟨B, isClosed_of_injOn_support (h.mono hB), inter_eq_self_of_subset_left hB⟩

/-- Only finitely many distinct supports occur in a compact set. -/
theorem finite_supports (h : IsCompact A) : (support '' A).Finite := by
  have hs : SurjOn support A (support '' A) := Subset.rfl
  obtain ⟨B, hb, hi, he⟩ := hs.exists_subset_injOn_image_eq
  have hc := h.of_isClosed_subset (isClosed_of_injOn_support hi) hb
  rw [← he]
  exact (hc.finite (isDiscrete_of_injOn_support hi)).image _

/-- A compact set uses just finitely many vertex labels. -/
theorem exists_finite_support (h : IsCompact A) :
    ∃ s : Finset V, A ⊆ simplex K s := by
  have hf := (finite_supports h).biUnion (t := fun s ↦ (s : Set V))
    fun s _ ↦ s.finite_toSet
  refine ⟨hf.toFinset, fun x hx ↦ ?_⟩
  exact fun _ hi ↦ hf.mem_toFinset.mpr (mem_biUnion (mem_image_of_mem support hx) hi)

/-- Every compact set lies in a finite subcomplex, which can be taken to be full on
a finite set of labels. -/
theorem exists_finite_subcomplex (h : IsCompact A) :
    ∃ L ≤ K, L.faces.Finite ∧ ∀ x ∈ A, x.support ∈ L := by
  obtain ⟨s, hs⟩ := exists_finite_support h
  let L : PreAbstractSimplicialComplex V :=
    { faces := {t | t ∈ K ∧ t ⊆ s}
      isRelLowerSet_faces := fun {_} ht ↦
        ⟨face_nonempty ht.1, fun _ h₁ h₂ ↦ ⟨face_of_subset ht.1 h₁ h₂, h₁.trans ht.2⟩⟩ }
  exact ⟨L, fun _ ht ↦ ht.1, s.powerset.finite_toSet.subset
    (fun _ ht ↦ Finset.mem_powerset.mpr ht.2), fun x hx ↦ ⟨x.support_mem, hs hx⟩⟩

/-- Closedness and a common finite support characterize compactness. -/
theorem isCompact_iff_closed_finite_support :
    IsCompact A ↔ IsClosed A ∧ ∃ s : Finset V, A ⊆ simplex K s := by
  refine ⟨fun h ↦ ⟨h.isClosed, exists_finite_support h⟩, ?_⟩
  rintro ⟨h, s, hs⟩
  exact (isCompact_simplex K s).of_isClosed_subset h hs

/-- The point of mass one at a vertex. -/
def vertex (v : vertices K) : WeakRealization K := by
  classical
  refine ⟨fun i ↦ if i = v.val then 1 else 0, ?_, {v.val}, v.property, ?_, ?_⟩
  · intro i
    by_cases h : i = v.val <;> simp [h]
  · intro i hi
    by_contra hn
    exact hi (ite_eq_right (mt Finset.mem_singleton.mpr hn))
  · simp

@[simp] theorem support_vertex (v : vertices K) : (vertex v).support = {v.val} := by
  classical
  ext i
  rw [mem_support]
  by_cases h : i = v.val <;> simp [weight, coordinates, vertex, h]

theorem finite_vertices_of_compactSpace [CompactSpace (WeakRealization K)] :
    (vertices K).Finite := by
  obtain ⟨s, hs⟩ := exists_finite_support (isCompact_univ (X := WeakRealization K))
  refine s.finite_toSet.subset fun v hv ↦ ?_
  have h : (vertex (⟨v, hv⟩ : vertices K)).support ⊆ s := hs (mem_univ _)
  exact Finset.singleton_subset_iff.mp (by simpa only [support_vertex] using h)

/-- A weak realization is compact exactly when its complex has finitely many faces. -/
theorem compactSpace_iff_finite_faces : CompactSpace (WeakRealization K) ↔ K.faces.Finite := by
  refine ⟨fun _ ↦ finite_faces_of_finite_vertices finite_vertices_of_compactSpace, fun h ↦ ?_⟩
  rw [← isCompact_univ_iff]
  have he : (univ : Set (WeakRealization K)) = ⋃ s ∈ K.faces, simplex K s :=
    eq_univ_of_forall (fun x ↦ mem_biUnion x.support_mem (Finset.Subset.refl x.support)) |>.symm
  rw [he]
  exact h.isCompact_biUnion fun _ hs ↦ isCompact_face hs

/-- The same characterization counts only labels actually present in the complex. -/
theorem compactSpace_iff_finite_vertices :
    CompactSpace (WeakRealization K) ↔ (vertices K).Finite :=
  ⟨fun _ ↦ finite_vertices_of_compactSpace,
    fun h ↦ compactSpace_iff_finite_faces.mpr (finite_faces_of_finite_vertices h)⟩

instance [Finite V] (K : PreAbstractSimplicialComplex V) : CompactSpace (WeakRealization K) :=
  compactSpace_iff_finite_vertices.mpr (vertices K).toFinite

end WeakRealization

end TopologyByExample.PL
