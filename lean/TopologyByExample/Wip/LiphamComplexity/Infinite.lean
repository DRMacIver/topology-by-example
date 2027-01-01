/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Data.Set.Countable
import Mathlib.Tactic.Choose

/-!
# Countable refinement by infinite sets

For a family of sets indexed by Baire space we look for countably many infinite
sets such that every member of the family contains at least one. On a subfamily
for which this fails, there are only finitely many elements unavoidable in
the sense of the associated σ-ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter PiNat

namespace TopologyByExample.LiphamComplexity
namespace Refinement

/-- Baire space parametrises the members of each nonempty analytic family. -/
abbrev Param := ℕ → ℕ

variable {Y : Type*} {T : Param → Set Y}

/-- The sets with parameters in `P` are refined by countably many infinite sets. -/
def Small (T : Param → Set Y) (P : Set Param) : Prop :=
  ∃ B : Set (Set Y), B.Countable ∧ (∀ A ∈ B, A.Infinite) ∧ ∀ z ∈ P, ∃ A ∈ B, A ⊆ T z

theorem Small.mono {P Q : Set Param} (h : Small T Q) (hp : P ⊆ Q) : Small T P := by
  obtain ⟨B, hb, hi, hh⟩ := h
  exact ⟨B, hb, hi, fun z hz ↦ hh z (hp hz)⟩

theorem Small.union {P Q : Set Param} (h : Small T P) (h' : Small T Q) :
    Small T (P ∪ Q) := by
  obtain ⟨B, hb, hi, hh⟩ := h
  obtain ⟨C, hc, hj, hk⟩ := h'
  refine ⟨B ∪ C, hb.union hc, fun A h ↦ h.elim (hi A) (hj A), ?_⟩
  rintro z (hz | hz)
  · obtain ⟨A, ha, hs⟩ := hh z hz
    exact ⟨A, .inl ha, hs⟩
  · obtain ⟨A, ha, hs⟩ := hk z hz
    exact ⟨A, .inr ha, hs⟩

theorem small_iUnion {ι : Type*} [Countable ι] {P : ι → Set Param}
    (h : ∀ i, Small T (P i)) : Small T (⋃ i, P i) := by
  choose B hb hi hh using h
  refine ⟨⋃ i, B i, countable_iUnion hb, fun A ha ↦ ?_, fun z hz ↦ ?_⟩
  · obtain ⟨i, h⟩ := mem_iUnion.mp ha
    exact hi i A h
  · obtain ⟨i, h⟩ := mem_iUnion.mp hz
    obtain ⟨A, ha, hs⟩ := hh i z h
    exact ⟨A, mem_iUnion.mpr ⟨i, ha⟩, hs⟩

theorem small_of_common {P : Set Param} {A : Set Y} (h : A.Infinite)
    (ha : ∀ z ∈ P, A ⊆ T z) : Small T P :=
  ⟨{A}, countable_singleton _, by simpa using h, fun z hz ↦ ⟨_, mem_singleton _, ha z hz⟩⟩

theorem nonempty_of_positive {P : Set Param} (hp : ¬Small T P) : P.Nonempty := by
  by_contra! h
  apply hp
  exact ⟨∅, countable_empty, fun _ h ↦ h.elim, fun z hz ↦ (h.subset hz).elim⟩

theorem positive_sdiff {P Q : Set Param} (hp : ¬Small T P) (hq : Small T Q) :
    ¬Small T (P \ Q) :=
  fun h ↦ hp ((h.union hq).mono (subset_sdiff_union _ _))

/-- A positive subfamily has only finitely many elements whose avoidance would
leave a small subfamily. -/
def forced (T : Param → Set Y) (P : Set Param) : Set Y :=
  {y | Small T {z ∈ P | y ∉ T z}}

theorem finite_forced {P : Set Param} (hp : ¬Small T P) : (forced T P).Finite := by
  by_contra hn
  obtain ⟨A, ha, hc, hi⟩ := (show (forced T P).Infinite from hn).exists_subset_countable_infinite
  have : Countable A := hc.to_subtype
  let V (y : A) := {z ∈ P | y.val ∉ T z}
  have hv : Small T (⋃ y, V y) := small_iUnion fun y ↦ ha y.property
  apply positive_sdiff hp hv (small_of_common hi ?_)
  intro z hz y hy
  by_contra he
  exact hz.2 (mem_iUnion.mpr ⟨⟨y, hy⟩, hz.1, he⟩)

/-- For any open cover, some member cuts out a positive set. -/
theorem positive_open {P : Set Param} (hp : ¬Small T P)
    {ι : Type*} (U : ι → Set Param) (ho : ∀ i, IsOpen (U i))
    (hcov : P ⊆ ⋃ i, U i) : ∃ i, ¬Small T (P ∩ U i) := by
  obtain ⟨I, hi, he⟩ := TopologicalSpace.isOpen_iUnion_countable U ho
  rw [← he] at hcov
  have : Countable I := hi.to_subtype
  by_contra! hn
  refine hp ((small_iUnion (fun i : I ↦ hn i.val)).mono fun z hz ↦ ?_)
  obtain ⟨i, h, hu⟩ := mem_iUnion₂.mp (hcov hz)
  exact mem_iUnion.mpr ⟨⟨i, h⟩, hz, hu⟩

/-- A node is any positive set of parameters. -/
abbrev Node (T : Param → Set Y) := {P : Set Param // ¬Small T P}

/-- A refinement within a parameter cylinder. -/
def Refines (n : ℕ) (p q : Node T) : Prop :=
  q.val ⊆ p.val ∧ ∃ z, q.val ⊆ cylinder z (n + 1)

theorem shorten {P : Set Param} (hp : ¬Small T P) (n : ℕ) :
    ∃ q : Node T, q.val ⊆ P ∧ ∃ z, q.val ⊆ cylinder z (n + 1) := by
  obtain ⟨z, hz⟩ := positive_open hp (fun z ↦ cylinder z (n + 1))
    (fun z ↦ isOpen_cylinder _ z _) (fun x _ ↦ mem_iUnion.mpr ⟨x, self_mem_cylinder _ _⟩)
  exact ⟨⟨_, hz⟩, inter_subset_left, z, inter_subset_right⟩

end Refinement
end TopologyByExample.LiphamComplexity
