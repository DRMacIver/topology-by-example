/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CutPointRegular
public import TopologyByExample.Theorems.Networks
import Mathlib.Tactic.TypeStar

/-!
# Covering cut-point spaces by paths

A dense connected subset of a cut-point space is the whole space.
Choosing paths from a fixed point to a dense set therefore gives a
cover by path ranges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.CutPointSpace

variable {X : Type*} [TopologicalSpace X] [CutPointSpace X] [PathPreconnectedSpace X]

/-- Paths from one point to a dense set suffice to cover a cut-point space. -/
theorem exists_path_cover {D : Set X} (hd : Dense D) :
    ∃ (x : X) (f : ∀ d : D, Path x d.val), (⋃ d : D, range (f d)) = univ := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  let f (d : D) : Path x d.val := (PathPreconnectedSpace.joined x d.val).some
  have hc : IsPreconnected (⋃ d, range (f d)) :=
    isPreconnected_iUnion ⟨x, mem_iInter.mpr fun d ↦ ⟨0, (f d).source⟩⟩
      fun d ↦ isPreconnected_range (f d).continuous
  have he : Dense (⋃ d, range (f d)) := hd.mono fun z hz ↦
    mem_iUnion.mpr ⟨⟨z, hz⟩, 1, (f ⟨z, hz⟩).target⟩
  have h := interior_closure_subset_of_preconnected hc
  rw [he.closure_eq, interior_univ] at h
  exact ⟨x, f, eq_univ_of_univ_subset h⟩

/-- A path-connected cut-point space of density at most the continuum has
cardinality at most the continuum. -/
theorem cardinality_of_path (h : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 := by
  obtain ⟨D, hd, hs⟩ := Cardinals.exists_dense_mk_le_density X
  obtain ⟨x, f, hf⟩ := exists_path_cover hd
  let g (p : D × unitInterval) : X := f p.1 p.2
  have hg : Function.Surjective g := by
    intro z
    obtain ⟨d, t, ht⟩ := mem_iUnion.mp (show z ∈ ⋃ d, range (f d) by rw [hf]; exact mem_univ z)
    exact ⟨(d, t), ht⟩
  refine (mk_le_of_surjective hg).trans ?_
  rw [mk_prod, mk_unitInterval, lift_continuum, lift_uzero]
  exact (mul_le_mul_left (hs.trans h) _).trans continuum_mul_self.le

variable [SeparableSpace X]

/-- In a separable path-connected cut-point space, countably many compact
path ranges cover the space. -/
theorem sigmaCompact_of_path : SigmaCompactSpace X := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have : Countable D := hc
  obtain ⟨x, f, hf⟩ := exists_path_cover hd
  constructor
  rw [← hf]
  exact isSigmaCompact_iUnion_of_isCompact _ fun d ↦ isCompact_range (f d).continuous

/-- The images of a countable basis under countably many paths form a
network in a separable path-connected cut-point space. -/
theorem countableNetwork_of_path : CountableNetwork X := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have : Countable D := hc
  obtain ⟨x, f, hf⟩ := exists_path_cover hd
  let B := countableBasis unitInterval
  have : Countable B := countable_countableBasis _
  refine ⟨_, countable_range (fun p : D × B ↦ f p.1 '' p.2.val), fun z U hu hz ↦ ?_⟩
  obtain ⟨d, t, rfl⟩ := mem_iUnion.mp (show z ∈ ⋃ d, range (f d) by rw [hf]; exact mem_univ z)
  obtain ⟨b, hb, ht, hs⟩ := (isBasis_countableBasis unitInterval).exists_subset_of_mem_open
    (show t ∈ f d ⁻¹' U from hz) (hu.preimage (f d).continuous)
  exact ⟨_, ⟨(d, ⟨b, hb⟩), rfl⟩, ⟨t, ht, rfl⟩, image_subset_iff.mpr hs⟩

end TopologyByExample.CutPointSpace
