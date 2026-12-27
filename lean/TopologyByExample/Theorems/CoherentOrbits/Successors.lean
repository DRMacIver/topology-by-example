/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentOrbits.Rank
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.AlexandrovDiscrete

/-!
# Recovering nonmaximal points from countably many strict successors

If the immediate successors are finite, semiregularity suffices. Otherwise
coherence ensures that any countably infinite subset of the immediate
successors determines the point as its greatest lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CoherentOrbits

open Set

variable {X : Type*} [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X]
attribute [local instance] specializationOrder

/-- A point has a least open neighbourhood. -/
theorem open_up (x : X) : IsOpen (Ici x) :=
  isOpen_iff_forall_specializes.mpr fun a b h hy ↦ (show a ⤳ b from h).trans hy

omit [AlexandrovDiscrete X] in
private theorem compact_up (x : X) : IsCompact (Ici x) := by
  have e : saturation {x} = Ici x := by
    ext y
    rw [saturation_singleton_eq, mem_ofPred_eq, specLE_iff_specializes]
    rfl
  exact e ▸ isCompact_saturation_singleton x

/-- A nonmaximal point is the greatest lower bound of its strict successors. -/
theorem le_of_le_strict [h : SemiregularSpace X] {x y z : X} (hz : x < z)
    (hy : ∀ a, x < a → y ≤ a) : y ≤ x := by
  obtain ⟨U, hU, hu, hus⟩ := h.isTopologicalBasis.mem_nhds_iff.mp
    ((open_up y).mem_nhds self_mem_Ici)
  have ho : IsOpen U := h.isTopologicalBasis.isOpen hU
  have mem {a : X} (ha : x < a) : a ∈ U := (show a ⤳ y from hy a ha).mem_open ho hu
  have hs : Ici x ⊆ closure U := by
    intro a ha
    rcases (mem_Ici.mp ha).eq_or_lt with rfl | ha
    · exact closure_mono (singleton_subset_iff.mpr (mem hz))
        (specLE_iff_specializes.mpr hz.le)
    exact subset_closure (mem ha)
  apply hus
  rw [← show interior (closure U) = U from hU]
  exact mem_interior.mpr ⟨Ici x, hs, open_up _, self_mem_Ici⟩

private def steps (x : X) : Set X := {a | x < a ∧ ∀ b, x < b → b ≤ a → b = a}

private theorem le_of_infinite_steps [h : CoherentSpace X] {x y : X} {B : Set X}
    (hs : B ⊆ steps x) (hi : B.Infinite) (hy : ∀ a ∈ B, y ≤ a) : y ≤ x := by
  by_contra hn
  have hk := h.isCompact_inter (Ici x) (Ici y)
    (compact_up x) (IsOpen.isSaturated (open_up x))
    (compact_up y) (IsOpen.isSaturated (open_up y))
  obtain ⟨t, ht, hc⟩ := hk.elim_nhds_subcover Ici fun a _ ↦
    (open_up a).mem_nhds self_mem_Ici
  refine hi (t.finite_toSet.subset fun a ha ↦ ?_)
  obtain ⟨b, hb, hba⟩ := mem_iUnion₂.mp (hc ⟨(hs ha).1.le, hy _ ha⟩)
  have hxb : x < b := (mem_Ici.mp (ht b hb).1).lt_of_ne fun he ↦
    hn (he.symm ▸ (ht b hb).2)
  rwa [← (hs ha).2 b hxb hba]

variable [SemiregularSpace X] [CoherentSpace X] [TorsionHomeomorphismGroup X]
  [FinitelyManyOrbitsSpace X]

/-- A nonmaximal point is determined by a nonempty countable set of strict successors. -/
theorem countable_glb {x z : X} (hz : x < z) :
    ∃ B : Set X, B.Nonempty ∧ B.Countable ∧ (∀ a ∈ B, x < a) ∧
      ∀ y, (∀ a ∈ B, y ≤ a) → y ≤ x := by
  by_cases hf : (steps x).Finite
  · obtain ⟨a, ha, -, h⟩ := exists_step hz
    refine ⟨steps x, ⟨a, ha, h⟩, hf.countable, fun _ ha ↦ ha.1, fun y hy ↦
      le_of_le_strict hz fun b hb ↦ ?_⟩
    obtain ⟨c, hc, hcb, h'⟩ := exists_step hb
    exact (hy c ⟨hc, h'⟩).trans hcb
  obtain ⟨B, hs, hc, hi⟩ := Infinite.exists_subset_countable_infinite hf
  exact ⟨B, hi.nonempty, hc, fun _ h ↦ (hs h).1, fun _ ↦ le_of_infinite_steps hs hi⟩

end TopologyByExample.CoherentOrbits
