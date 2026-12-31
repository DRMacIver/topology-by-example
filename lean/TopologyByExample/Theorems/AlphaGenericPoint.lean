/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Separating a point inside its closure

A part of the closure which is totally disconnected or zero-dimensional
cannot be dense there if it omits all generic points. Countably many such
parts give countably many neighbourhoods isolating the generic points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- The points indistinguishable from z form a relative Gδ in the closure of z. -/
@[expose] def GenericGDelta (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ z : X, ∃ V : ℕ → Set X, (∀ n, IsOpen (V n) ∧ z ∈ V n) ∧
    ∀ y ∈ closure ({z} : Set X), (∀ n, y ∈ V n) → y ⤳ z

namespace GenericGDelta

/-- A locally closed singleton is open in its own closure. -/
theorem of_td [TDSpace X] : GenericGDelta X := by
  intro z
  obtain ⟨U, F, hu, hf, he⟩ := TDSpace.isLocallyClosed_singleton z
  have hz := he.subset (mem_singleton z)
  refine ⟨fun _ ↦ U, fun _ ↦ ⟨hu, hz.1⟩, fun y hy h ↦ ?_⟩
  exact specializes_of_eq (he.symm.subset
    ⟨h 0, closure_minimal (singleton_subset_iff.mpr hz.2) hf hy⟩)

/-- In a clopen-based subspace every point of a preirreducible subset
belongs to the closure of each of its singletons. -/
private theorem layer {Z D : Set X} (hz : ZeroDimensionalSpace Z) (hd : D ⊆ Z)
    (hc : IsPreirreducible D) {x y : X} (hx : x ∈ D) (hy : y ∈ D) : x ⤳ y := by
  refine specializes_iff_forall_open.mpr fun U hu hyu ↦ ?_
  obtain ⟨B, hb, hyb, hbu⟩ :=
    (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp hz).exists_subset_of_mem_open
      (show (⟨y, hd hy⟩ : Z) ∈ Subtype.val ⁻¹' U from hyu) (hu.preimage continuous_subtypeVal)
  have hb' : IsClopen B := hb
  obtain ⟨V, hv, hvb⟩ := isOpen_induced_iff.mp hb'.isOpen
  obtain ⟨W, hw, hwb⟩ := isOpen_induced_iff.mp hb'.isClosed.isOpen_compl
  suffices (⟨x, hd hx⟩ : Z) ∈ B from hbu this
  by_contra hn
  obtain ⟨a, ha, hav, haw⟩ := hc V W hv hw
    ⟨y, hy, show (⟨y, hd hy⟩ : Z) ∈ Subtype.val ⁻¹' V from hvb.symm ▸ hyb⟩
    ⟨x, hx, show (⟨x, hd hx⟩ : Z) ∈ Subtype.val ⁻¹' W from hwb.symm ▸
      (show (⟨x, hd hx⟩ : Z) ∈ Bᶜ from hn)⟩
  have haV : (⟨a, hd ha⟩ : Z) ∈ Subtype.val ⁻¹' V := hav
  have haW : (⟨a, hd ha⟩ : Z) ∈ Subtype.val ⁻¹' W := haw
  rw [hvb] at haV
  rw [hwb] at haW
  exact haW haV

/-- Each layer admits an open set at z avoiding its strict specialisations. -/
private theorem omit_layer (z : X) {Z : Set X}
    (hz : IsTotallyDisconnected Z ∨ ZeroDimensionalSpace Z) :
    ∃ U : Set X, (IsOpen U ∧ z ∈ U) ∧ ∀ y ∈ closure ({z} : Set X) ∩ Z, y ∈ U → y ⤳ z := by
  let D := {y ∈ closure ({z} : Set X) ∩ Z | ¬y ⤳ z}
  have hn : z ∉ closure D := by
    intro h
    have he : closure D = closure ({z} : Set X) :=
      Subset.antisymm (closure_minimal (fun _ hy ↦ hy.1.1) isClosed_closure)
        (closure_minimal (singleton_subset_iff.mpr h) isClosed_closure)
    have hc : IsPreirreducible D := by
      rw [← isPreirreducible_iff_closure, he]
      exact isPreirreducible_singleton.closure
    obtain ⟨y, hy⟩ := closure_nonempty_iff.mp ⟨z, h⟩
    have hd : D ⊆ Z := fun _ ha ↦ ha.1.2
    have hsub : D ⊆ closure ({y} : Set X) := by
      intro x hx
      apply specializes_iff_mem_closure.mp
      rcases hz with ht | hZ
      · exact specializes_of_eq (ht D hd hc.isPreconnected hy hx)
      exact layer hZ hd hc hy hx
    exact hy.2 (specializes_iff_mem_closure.mpr (closure_minimal hsub isClosed_closure h))
  exact ⟨_, ⟨isClosed_closure.isOpen_compl, hn⟩, fun _ hy hu ↦
    by_contra fun h ↦ hu (subset_closure ⟨hy, h⟩)⟩

/-- Countably many layers of either kind suffice. -/
theorem of_layers {Z : ℕ → Set X} (hc : (⋃ n, Z n) = univ)
    (hz : ∀ n, IsTotallyDisconnected (Z n) ∨ ZeroDimensionalSpace (Z n)) :
    GenericGDelta X := by
  intro z
  choose V ho hs using fun n ↦ omit_layer z (hz n)
  refine ⟨V, ho, fun y hy h ↦ ?_⟩
  obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hc y
  exact hs n y ⟨hy, hn⟩ (h n)

/-- Countable dimension provides zero-dimensional layers. -/
theorem of_dimension [CountableDimensionalSpace X] : GenericGDelta X := by
  obtain ⟨Z, he, hz⟩ := CountableDimensionalSpace.out (X := X)
  exact of_layers he fun n ↦ .inr (hz n)

/-- A countable dispersion set gives one totally disconnected layer and
countably many singletons. -/
theorem of_dispersion [HasCountableDispersionSet X] : GenericGDelta X := by
  obtain ⟨D, hc, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  rcases D.eq_empty_or_nonempty with rfl | hn
  · exact of_layers (Z := fun _ ↦ (∅ : Set X)ᶜ) (iUnion_eq_univ_iff.mpr fun _ ↦ ⟨0, by simp⟩)
      fun _ ↦ .inl ht
  obtain ⟨f, rfl⟩ := hc.exists_eq_range hn
  let Z : ℕ → Set X
    | 0 => (range f)ᶜ
    | n + 1 => {f n}
  refine of_layers (Z := Z) (iUnion_eq_univ_iff.mpr fun y ↦ ?_) ?_
  · by_cases hy : y ∈ range f
    · obtain ⟨n, rfl⟩ := hy
      exact ⟨n + 1, rfl⟩
    exact ⟨0, hy⟩
  rintro (_ | n)
  · exact .inl ht
  exact .inl isTotallyDisconnected_singleton

end GenericGDelta

end TopologyByExample.Alpha
