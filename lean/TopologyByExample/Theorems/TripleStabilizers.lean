/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateFiniteTests
public import TopologyByExample.Theorems.TripleDetect
public import TopologyByExample.Theorems.TripleCompact
public import TopologyByExample.Theorems.TriplePaths

/-!
# Two fixed markers preserve the trace of an open set

The original space is the unique nonsingleton path component. A homeomorphism
fixing the two markers associated with an open set preserves its trace there.
Since a compact set has only finitely many points outside that component,
fixing a finite set controls any compact-open test at the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TripleSpace

open Space

variable {X : Type} [TopologicalSpace X] [T1Space X] [PathConnectedSpace X] [Nontrivial X]

private theorem image_old (e : Space X ≃ₜ Space X) (x : X) :
    e (old x) ∈ range old := by
  obtain ⟨y, hy⟩ := exists_ne x
  by_contra hn
  have h := ((PathConnectedSpace.joined x y).map old_embedding.continuous).map e.continuous
  exact hy (Space.old.inj (e.injective (eq_of_joined hn h)))

private theorem preserve (e : Space X ≃ₜ Space X) (U : Set X) (ho : IsOpen U)
    (hp : e (left (Homeomorph.refl X, ∅)) = left (Homeomorph.refl X, ∅))
    (hq : e (right U) = right U) (x : X) (hx : x ∈ U) : e (old x) ∈ old '' U := by
  obtain ⟨y, hy⟩ := image_old e x
  refine ⟨y, (detect U ho y).mpr ?_, hy⟩
  obtain ⟨A, B, C, ha, hb, hc, hxa, hpb, hqc, he⟩ := (detect U ho x).mp hx
  refine ⟨e.symm ⁻¹' A, e.symm ⁻¹' B, e.symm ⁻¹' C, ha.preimage e.symm.continuous,
    hb.preimage e.symm.continuous, hc.preimage e.symm.continuous, ?_, ?_, ?_, ?_⟩
  · rwa [mem_preimage, hy, e.symm_apply_apply]
  · rwa [mem_preimage, e.symm_apply_eq.mpr hp.symm]
  · rwa [mem_preimage, e.symm_apply_eq.mpr hq.symm]
  · rw [← preimage_inter, ← preimage_inter, he, preimage_empty]

/-- The private extension of the incidence space has continuous group operations. -/
theorem privateCompactOpen : CompactOpenHomeoGroup (PrivateExtension (Space X)) := by
  apply PrivateExtension.compactOpen_of_compact_tests
  intro K hk U ho hku
  let V := old ⁻¹' U
  refine ⟨insert (left (Homeomorph.refl X, ∅)) (insert (right V) (K \ range old)),
    ((compact_outside hk).insert _).insert _, ?_⟩
  intro e he z hz
  by_cases h : z ∈ range old
  · obtain ⟨x, rfl⟩ := h
    exact image_preimage_subset old U
      (preserve e V (ho.preimage old_embedding.continuous) (he _ (Or.inl rfl))
        (he _ (Or.inr (Or.inl rfl))) x (hku hz))
  rw [he z (Or.inr (Or.inr ⟨hz, h⟩))]
  exact hku hz

end TopologyByExample.TripleSpace
