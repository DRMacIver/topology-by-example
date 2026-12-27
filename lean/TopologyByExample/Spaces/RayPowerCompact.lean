/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerBasis
public import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Least elements and compactness in closed-ray powers

A least element provides a least point in every cylinder. A compact
neighbourhood projects onto the alphabet in each unused coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace WithUpperSet

variable {I A : Type} [LinearOrder A]

theorem compact (h : ∃ a : A, IsBot a) : CompactSpace (Space I A) := by
  let _ := ClosedRayTopologies.compactSpace h
  infer_instance

theorem compact_cylinder (h : ∃ a : A, IsBot a) (x : Space I A) (F : Finset I) :
    IsCompact (cylinder x F) := by
  classical
  obtain ⟨a, ha⟩ := h
  let y (i : I) := if i ∈ F then x i else toUpperSet a
  have hy : y ∈ cylinder x F := by
    intro i hi
    simp [y, hi]
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc hy)
  refine ⟨{j}, fun z hz ↦ mem_iUnion₂.mpr
    ⟨j, Finset.mem_singleton_self j, upper (ho j) ?_ hj⟩⟩
  intro i
  by_cases hi : i ∈ F
  · simpa [y, hi] using hz i hi
  · simpa [y, hi] using (show toUpperSet a ≤ z i from ha _)

theorem locally_compact (h : ∃ a : A, IsBot a) :
    LocallyCompactSpace (Space I A) :=
  .of_hasBasis cylinders fun x F _ ↦ compact_cylinder h x F

theorem image_cylinder {x : Space I A} {F : Finset I} {i : I} (hi : i ∉ F) :
    (fun z ↦ z i) '' cylinder x F = univ := by
  classical
  refine eq_univ_of_forall fun a ↦ ⟨fun j ↦ if j = i then a else x j, ?_, by simp⟩
  intro j hj
  have hji : j ≠ i := fun he ↦ hi (he ▸ hj)
  simp [hji]

theorem bot_of_compact_nhds [Infinite I] [Nonempty A] {x : Space I A}
    {K : Set (Space I A)} (hk : IsCompact K) (hm : K ∈ 𝓝 x) : ∃ a : A, IsBot a := by
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨F, hs⟩ := small hm
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset F
  have he : (fun z ↦ z i) '' K = univ :=
    eq_univ_of_univ_subset ((image_cylinder hi).symm.subset.trans (image_mono hs))
  have hc : CompactSpace (WithUpperSet A) := ⟨he ▸ hk.image (continuous_apply i)⟩
  rcases Topology.IsUpperSet.compactSpace_iff.mp hc with he | h
  · exact (he.false (toUpperSet a)).elim
  · exact h

theorem bot_of_weakly [Infinite I] [Nonempty A] (h : WeaklyLocallyCompactSpace (Space I A)) :
    ∃ a : A, IsBot a := by
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨K, hk, hm⟩ := h.exists_compact_mem_nhds fun _ ↦ toUpperSet a
  exact bot_of_compact_nhds hk hm

theorem weakly_iff [Infinite I] [Nonempty A] :
    WeaklyLocallyCompactSpace (Space I A) ↔ ∃ a : A, IsBot a := by
  refine ⟨bot_of_weakly, fun h ↦ ?_⟩
  let _ := locally_compact (I := I) h
  infer_instance

theorem compact_iff [Infinite I] [Nonempty A] :
    CompactSpace (Space I A) ↔ ∃ a : A, IsBot a :=
  ⟨fun _ ↦ bot_of_weakly (I := I) inferInstance, compact⟩

theorem locally_compact_iff [Infinite I] [Nonempty A] :
    LocallyCompactSpace (Space I A) ↔ ∃ a : A, IsBot a :=
  ⟨fun _ ↦ bot_of_weakly (I := I) inferInstance, locally_compact⟩

end TopologyByExample.RayPowers
