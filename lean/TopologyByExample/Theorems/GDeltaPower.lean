/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GDeltaLindelof

/-!
# Lindelöf Gδ modifications of countable powers

Without a focal point, boxes of proper open sets defeat every
countable selection by diagonalisation. A single focal point,
on the other hand, survives both powers and modification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The specialization relation determines the focal points. -/
theorem GDeltaModification.focal_iff :
    HasFocalPoint (GDeltaModification X) ↔ HasFocalPoint X := by
  constructor
  · intro h
    exact HasFocalPoint.map continuous_val surjective
  rintro ⟨p, hp⟩
  exact ⟨mk p, fun x ↦ specializes_iff.mpr (hp x.val)⟩

/-- A constant sequence at a focal point is focal. -/
theorem HasFocalPoint.power_iff : HasFocalPoint (ℕ → X) ↔ HasFocalPoint X := by
  constructor
  · intro h
    exact map (continuous_apply 0) (fun x ↦ ⟨fun _ ↦ x, rfl⟩)
  rintro ⟨p, hp⟩
  exact ⟨fun _ ↦ p, fun x ↦ specializes_pi.mpr fun n ↦ hp (x n)⟩

namespace LindelofGDeltaModification

/-- For nonempty spaces, countable powers have Lindelöf modification
exactly when the base has a focal point. -/
theorem power_iff [Nonempty X] :
    LindelofGDeltaModification (ℕ → X) ↔ HasFocalPoint X := by
  classical
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · by_contra hn
    have hex (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ y, y ∉ U := by
      by_contra! hc
      refine hn (HasFocalPoint.iff_unique_nhds.mpr ⟨x, fun V hv ↦ ?_⟩)
      obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
      exact eq_univ_of_forall fun y ↦ hu (hc U ho hx y)
    choose V ho hx y hy using hex
    let G (z : ℕ → X) := ⋂ n, eval n ⁻¹' V (z n)
    have hg (z) : IsGδ (G z) := IsGδ.iInter_of_isOpen fun n ↦
      (ho (z n)).preimage (continuous_apply n)
    have hc : ⋃₀ range G = univ := eq_univ_of_forall fun z ↦
      mem_sUnion.mpr ⟨_, mem_range_self z, mem_iInter.mpr fun i ↦ hx (z i)⟩
    obtain ⟨D, hd, ht, he⟩ := iff_covers.mp h _ (forall_mem_range.mpr hg) hc
    have hne : D.Nonempty := by
      by_contra! hD
      rw [hD, sUnion_empty] at he
      exact Set.univ_nonempty.ne_empty he.symm
    obtain ⟨f, rfl⟩ := ht.exists_eq_range hne
    choose z hz using fun n ↦ hd (mem_range_self n)
    let w : ℕ → X := fun n ↦ y (z n n)
    obtain ⟨_, ⟨i, rfl⟩, hm⟩ := mem_sUnion.mp (he.symm.subset (mem_univ w))
    exact hy (z i i) (mem_iInter.mp ((hz i).symm.subset hm) i)
  have := GDeltaModification.focal_iff.mpr (HasFocalPoint.power_iff.mpr h)
  have : CompactSpace (GDeltaModification (ℕ → X)) := HasFocalPoint.compact
  exact inferInstanceAs (LindelofSpace _)

end LindelofGDeltaModification

end TopologyByExample
