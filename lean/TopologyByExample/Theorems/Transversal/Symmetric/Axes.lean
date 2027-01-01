/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Symmetric.Selection
public import TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaInjection
import Mathlib.Topology.Constructions.SumProd

/-!
# Realizing a whole selection profile at one point

The local requirements at the intersection of two axes in a product
are the conjunctions of the corresponding requirements in the factors.
Choose three points witnessing all failures between them, and combine
them using two such crosses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha.Transversal

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- The two axes through a point of a product realize the conjunction
of the two given local selection profiles. -/
theorem axes (x : X) (y : Y) :
    ∃ (Z : Type (max u v)) (_ : TopologicalSpace Z) (z : Z),
      (∀ k, Selects k z ↔ Selects k x ∧ Selects k y) ∧
      (FullAt z ↔ FullAt x ∧ FullAt y) ∧ (PartialAt z ↔ PartialAt x ∧ PartialAt y) := by
  let Z := {p : X × Y | p.2 = y ∨ p.1 = x}
  let z : Z := ⟨(x, y), Or.inl rfl⟩
  let f (a : X) : Z := ⟨(a, y), Or.inl rfl⟩
  let g (b : Y) : Z := ⟨(x, b), Or.inr rfl⟩
  have hf : IsEmbedding f :=
    (IsEmbedding.of_comp_iff (f := f) IsEmbedding.subtypeVal).mp (isEmbedding_prodMkLeft y)
  have hg : IsEmbedding g :=
    (IsEmbedding.of_comp_iff (f := g) IsEmbedding.subtypeVal).mp (isEmbedding_prodMkRight x)
  have cover : ∀ p, p ∈ range f ∨ p ∈ range g := by
    rintro ⟨⟨a, b⟩, h | h⟩
    · change b = y at h
      subst b
      exact .inl ⟨a, rfl⟩
    change a = x at h
    subst a
    exact .inr ⟨b, rfl⟩
  have h := converges_image_iff hf (show f x = z from rfl)
  have h' := converges_image_iff hg (show g y = z from rfl)
  exact ⟨Z, _, z, selects_iff_binary hf.injective hg.injective h h' cover,
    fullAt_iff_binary hf.injective hg.injective h h' cover,
    partialAt_iff_binary hf.injective hg.injective h h' cover⟩

omit [TopologicalSpace X] in
private theorem decides [Nonempty X] {P : X → Prop} {Q : Prop} (h : Q ↔ ∀ x, P x) :
    ∃ x, P x ↔ Q := by
  by_cases hQ : Q
  · obtain ⟨x⟩ := ‹Nonempty X›
    exact ⟨x, iff_of_true (h.mp hQ x) hQ⟩
  obtain ⟨x, hx⟩ := not_forall.mp (mt h.mpr hQ)
  exact ⟨x, iff_of_false hx hQ⟩

/-- All seven global conditions on a space can be read off
at a single point of another space in the same universe. -/
theorem global_point (X : Type u) [TopologicalSpace X] :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (y : Y),
      (∀ k, Selects k y ↔ Space k X) ∧ (FullAt y ↔ FullTransversalDichotomy X) ∧
      (PartialAt y ↔ PartialTransversalDichotomy X) := by
  rcases isEmpty_or_nonempty X with h | h
  · let y := (⟨⟩ : PUnit.{u + 1})
    have ha (k : Kind) : Selects k y := selects_of_countable (by infer_instance)
    exact ⟨_, _, y, fun k ↦ iff_of_true (ha k) ⟨fun x ↦ isEmptyElim x⟩,
      iff_of_true (half_iff_two_full.mp (ha .half)).2 ⟨fun x ↦ isEmptyElim x⟩,
      iff_of_true (three_iff_four_partial.mp (ha .three)).2 ⟨fun x ↦ isEmptyElim x⟩⟩
  obtain ⟨x, hx⟩ := exists_profile_point X
  obtain ⟨a, ha⟩ := decides (P := FullAt (X := X)) (Q := FullTransversalDichotomy X)
    ⟨fun h ↦ h.out, fun h ↦ ⟨h⟩⟩
  obtain ⟨b, hb⟩ := decides (P := PartialAt (X := X)) (Q := PartialTransversalDichotomy X)
    ⟨fun h ↦ h.out, fun h ↦ ⟨h⟩⟩
  obtain ⟨Y, t, y, sy, fy, py⟩ := axes x a
  obtain ⟨Z, u, z, sz, fz, pz⟩ := axes y b
  refine ⟨Z, u, z, fun k ↦ ?_, ?_, ?_⟩
  · rw [sz, sy]
    exact ⟨fun h ↦ (hx k).mp h.1.1, fun h ↦ ⟨⟨h.out x, h.out a⟩, h.out b⟩⟩
  · rw [fz, fy]
    exact ⟨fun h ↦ ha.mp h.1.2, fun h ↦ ⟨⟨h.out x, h.out a⟩, h.out b⟩⟩
  rw [pz, py]
  exact ⟨fun h ↦ hb.mp h.2, fun h ↦ ⟨⟨h.out x, h.out a⟩, h.out b⟩⟩

end TopologyByExample.Alpha.Transversal
