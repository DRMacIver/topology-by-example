/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Weak.Embedding
public import TopologyByExample.Theorems.PL.Weak.Compact
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Relabelling a weak realization across universes

Including a subcomplex induces a closed embedding. Restriction along a label embedding
that covers every actual vertex induces a homeomorphism, so empty coordinates may be
discarded. In particular a compact weak realization admits a finite set of labels in
the smallest universe.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Function Set Topology

variable {V W : Type*} {K L : PreAbstractSimplicialComplex V}

/-- The induced complex on labels from another type. -/
def reindex (K : PreAbstractSimplicialComplex V) (e : W ↪ V) :
    PreAbstractSimplicialComplex W where
  faces := {s | s.map e ∈ K}
  isRelLowerSet_faces := by
    intro s hs
    have h : s.map e ∈ K := hs
    refine ⟨by simpa using face_nonempty h, fun t hts ht ↦ ?_⟩
    exact face_of_subset h (Finset.map_subset_map.mpr hts) ht.map

@[simp] theorem mem_reindex {e : W ↪ V} {s : Finset W} : s ∈ reindex K e ↔ s.map e ∈ K :=
  Iff.rfl

@[simp] theorem mem_vertices_reindex {e : W ↪ V} {w : W} :
    w ∈ vertices (reindex K e) ↔ e w ∈ vertices K := by
  change ({w} : Finset W).map e ∈ K ↔ _
  rw [Finset.map_singleton]
  rfl

namespace WeakRealization

/-- The inclusion of the realization of a subcomplex. -/
def incl (h : K ≤ L) : WeakRealization K → WeakRealization L :=
  map (Embedding.refl V) fun s hs ↦ by rw [Finset.map_refl]; exact h hs

@[simp] theorem incl_weight (h : K ≤ L) (x : WeakRealization K) (v : V) :
    (incl h x).weight v = x.weight v :=
  map_weight (Embedding.refl V) _ x v

theorem isClosedEmbedding_incl (h : K ≤ L) : IsClosedEmbedding (incl h) :=
  isClosedEmbedding_map _ _

theorem mem_range_incl (h : K ≤ L) (x : WeakRealization L) :
    x ∈ range (incl h) ↔ x.support ∈ K := by
  rw [incl, mem_range_map]
  simp

/-- A compact set lies in the image of a finite subcomplex. -/
theorem exists_finite_subcomplex_range {A : Set (WeakRealization K)} (h : IsCompact A) :
    ∃ L, ∃ hL : L ≤ K, L.faces.Finite ∧ A ⊆ range (incl hL) := by
  obtain ⟨L, hL, hf, ha⟩ := exists_finite_subcomplex h
  exact ⟨L, hL, hf, fun x hx ↦ (mem_range_incl _ x).mpr (ha _ hx)⟩

variable (K) (e : W ↪ V)

/-- The induced map from the reindexed realization, extending weights by zero. -/
def reindexMap : WeakRealization (reindex K e) → WeakRealization K :=
  map e fun _ hs ↦ mem_reindex.mp hs

theorem mem_range_reindexMap (x : WeakRealization K) :
    x ∈ range (reindexMap K e) ↔ ↑x.support ⊆ range e := by
  rw [reindexMap, mem_range_map]
  constructor
  · rintro ⟨s, _, he⟩
    rw [← he, Finset.coe_map]
    exact image_subset_range _ _
  · intro hx
    let t := x.support.preimage e e.injective.injOn
    have he : t.map e = x.support := by
      apply Finset.coe_injective
      dsimp only [t]
      rw [Finset.coe_map, Finset.coe_preimage]
      exact image_preimage_eq_of_subset hx
    exact ⟨t, mem_reindex.mpr (he.symm ▸ x.support_mem), he⟩

/-- Restriction along any enumeration of the actual vertices preserves the weak realization.
The label types may be infinite or lie in different universes. -/
def reindexHomeomorph (h : vertices K ⊆ range e) :
    WeakRealization (reindex K e) ≃ₜ WeakRealization K := by
  have hi : IsClosedEmbedding (reindexMap K e) := isClosedEmbedding_map _ _
  have hs : Surjective (reindexMap K e) :=
    fun x ↦ (mem_range_reindexMap K e x).mpr fun _ hv ↦
      h (mem_vertices_of_mem_face x.support_mem hv)
  exact IsHomeomorph.homeomorph _ (isHomeomorph_iff_continuous_isClosedMap_bijective.mpr
    ⟨hi.continuous, hi.isClosedMap, hi.injective, hs⟩)

@[simp] theorem reindexHomeomorph_weight (h : vertices K ⊆ range e)
    (x : WeakRealization (reindex K e)) (w : W) :
    (reindexHomeomorph K e h x).weight (e w) = x.weight w :=
  map_weight e (fun _ hs ↦ mem_reindex.mp hs) x w

/-- Enumerate exactly the vertices of a compact weak realization by a finite ordinal. -/
theorem exists_fin_weak [CompactSpace (WeakRealization K)] :
    ∃ (n : ℕ) (L : PreAbstractSimplicialComplex (Fin n)),
      vertices L = univ ∧ Nonempty (WeakRealization L ≃ₜ WeakRealization K) := by
  let := (finite_vertices_of_compactSpace (K := K)).fintype
  let b := (Fintype.equivFin (vertices K)).symm
  let e := b.toEmbedding.trans (Embedding.subtype (· ∈ vertices K))
  have h : vertices K ⊆ range e := by
    intro v hv
    obtain ⟨w, hw⟩ := b.surjective ⟨v, hv⟩
    exact ⟨w, congrArg Subtype.val hw⟩
  exact ⟨_, reindex K e, eq_univ_of_forall fun w ↦ mem_vertices_reindex.mpr (b w).property,
    ⟨reindexHomeomorph K e h⟩⟩

end WeakRealization

end TopologyByExample.PL
