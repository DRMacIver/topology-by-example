/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteOpenCircles
public import TopologyByExample.Theorems.BackwardLocalConnectivity

/-!
# Circles and dense backward orbits

Suppose a continuous open map with finite fibres has a compact
completely invariant set. If each point of the set has a dense
backward orbit in the set, circles accumulate either nowhere or
everywhere in it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {f : X → X} {K : Set X}

/-- A closed set containing each preimage of its points contains
the closure of every backward orbit starting in it. -/
theorem closure_backwardSaturation_subset {S : Set X} (hs : IsClosed S)
    (h : f ⁻¹' S ⊆ S) {A : Set X} (ha : A ⊆ S) : closure (backwardSaturation f A) ⊆ S := by
  apply closure_minimal _ hs
  intro x hx
  obtain ⟨n, hn⟩ := mem_backwardSaturation.mp hx
  clear hx
  induction n generalizing x with
  | zero => exact ha hn
  | succ n ih =>
    rw [iterate_succ_apply] at hn
    exact h (ih hn)

/-- A nonempty, relatively closed and backward invariant set must
contain the entire invariant space if every backward orbit is dense. -/
theorem eq_univ_of_backwardSaturation (hk : IsClosed K) (he : f ⁻¹' K = K)
    (hb : ∀ y ∈ K, K ⊆ closure (backwardSaturation f {y}))
    {A : Set K} (hs : IsClosed A) (hn : A.Nonempty)
    (h : ∀ (x : K) (hx : f x ∈ K), (⟨f x, hx⟩ : K) ∈ A → x ∈ A) : A = univ := by
  have hi : f ⁻¹' (Subtype.val '' A) ⊆ Subtype.val '' A := by
    rintro x ⟨y, hy, heq⟩
    have hx : f x ∈ K := heq ▸ y.property
    have hx' : x ∈ K := he ▸ (show x ∈ f ⁻¹' K from hx)
    exact ⟨⟨x, hx'⟩, h _ hx ((show (⟨f x, hx⟩ : K) = y from Subtype.ext heq.symm).symm ▸ hy), rfl⟩
  obtain ⟨y, hy⟩ := hn
  have hsub := closure_backwardSaturation_subset (hk.isClosedMap_subtypeVal _ hs) hi
    (singleton_subset_iff.mpr (mem_image_of_mem Subtype.val hy))
  apply eq_univ_of_forall
  intro x
  obtain ⟨z, hz, heq⟩ := hsub (hb _ y.property x.property)
  exact (show z = x from Subtype.ext heq) ▸ hz

/-- Small circles at one point imply small circles at every point of
a compact completely invariant set with all backward orbits dense. -/
theorem circleAccumulation_eq_univ_of_backwardSaturation [MetrizableSpace X]
    (hf : Continuous f) (ho : IsOpenMap f) (hfin : ∀ y, (f ⁻¹' {y}).Finite)
    (hk : IsCompact K) (he : f ⁻¹' K = K)
    (hb : ∀ y ∈ K, K ⊆ closure (backwardSaturation f {y}))
    (h : (circleAccumulation K).Nonempty) : circleAccumulation K = univ := by
  have := isCompact_iff_compactSpace.mp hk
  have hm : MapsTo f K K := he.ge
  have hc : Continuous (Subtype.map f hm) := hf.subtype_map hm
  apply eq_univ_of_backwardSaturation hk.isClosed he hb isClosed_circleAccumulation h
  intro x _ hx
  exact mem_circleAccumulation_of_open_closed hc (isOpenMap_restrict_of_preimage_eq ho he hm)
    hc.isClosedMap (finite_fibres_subtype_map hm hfin) (x := x) hx

end TopologyByExample
