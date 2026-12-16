/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Transporting separation by homeomorphisms

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.ForbiddenTriples

universe u

/-- Two disjoint nonempty opens give Hausdorff separation under double transitivity. -/
theorem s1_1 (X : Type u) [TopologicalSpace X] (h : StronglyTwoHomogeneousSpace X)
    (ht : ¬T2Space X) (hn : ¬PreirreducibleSpace X) : False := by
  apply hn
  constructor
  rintro U V hu hv ⟨a, _, ha⟩ ⟨b, _, hb⟩
  by_contra hno
  have hd : Disjoint U V := disjoint_left.mpr fun {z} hz hz' ↦ hno ⟨z, trivial, hz, hz'⟩
  have hab : a ≠ b := fun he ↦ disjoint_left.mp hd (he ▸ ha) hb
  apply ht
  constructor
  intro x y hxy
  obtain ⟨e, he, he'⟩ := h.out x y a b hxy hab
  exact ⟨_, _, hu.preimage e.continuous, hv.preimage e.continuous,
    (show e x ∈ U from he.symm ▸ ha), (show e y ∈ V from he'.symm ▸ hb), hd.preimage e⟩

/-- A proper nonempty open gives T₁ separation under double transitivity. -/
theorem s1_2 (X : Type u) [TopologicalSpace X] (h : StronglyTwoHomogeneousSpace X)
    (ht : ¬T1Space X) (hn : ¬IndiscreteTopology X) : False := by
  apply hn
  constructor
  apply top_unique
  intro U hu
  apply (isOpen_top_iff _).mpr
  rcases U.eq_empty_or_nonempty with he | ⟨a, ha⟩
  · exact .inl he
  right
  refine eq_univ_of_forall fun b ↦ ?_
  by_contra hb
  apply ht
  apply t1Space_iff_exists_open.mpr
  intro x y hxy
  obtain ⟨e, he, he'⟩ := h.out x y a b hxy (fun he ↦ hb (he ▸ ha))
  exact ⟨_, hu.preimage e.continuous, (show e x ∈ U from he.symm ▸ ha),
    fun (hy : e y ∈ U) ↦ hb (he' ▸ hy)⟩

/-- One closed point of a homogeneous space makes every singleton closed. -/
theorem s7_1 (X : Type u) [TopologicalSpace X] (h : HomogeneousSpace X)
    (hp : HasClosedPoint X) (hn : ¬T1Space X) : False := by
  obtain ⟨a, ha⟩ := hp.exists_isClosed
  apply hn
  constructor
  intro x
  obtain ⟨e, rfl⟩ := h.out a x
  simpa only [image_singleton] using e.isClosedMap _ ha

end TopologyByExample.ForbiddenTriples
