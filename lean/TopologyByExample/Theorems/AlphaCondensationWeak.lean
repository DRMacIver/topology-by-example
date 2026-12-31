/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakRankBox
public import TopologyByExample.Theorems.WeakSaturation
import all TopologyByExample.Theorems.WeakSaturation

/-!
# Finite intersections with a weak base

Use saturations of weak basic sets to detect sets meeting some
neighbourhood of each point in only finitely many points. Every such
set is finite if it lies in a relatively compact part of the space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X]

private theorem closed_union_of_hits {B : X → ℕ → Set X} (hm : ∀ y, Antitone (B y))
    (ho : ∀ U : Set X, IsOpen U ↔ ∀ y ∈ U, ∃ n, B y n ⊆ U)
    {S : Set X} (hs : ∀ y, ∃ n, (S ∩ saturation (B y n)).Finite) :
    IsClosed (⋃ z ∈ S, closure ({z} : Set X)) := by
  rw [← isOpen_compl_iff, ho]
  intro y hy
  obtain ⟨n, hn⟩ := hs y
  have hc := hn.isClosed_biUnion (f := fun z ↦ closure ({z} : Set X))
    (fun _ _ ↦ isClosed_closure)
  obtain ⟨k, hk⟩ := (ho _).mp hc.isOpen_compl y fun h ↦ hy (by
    obtain ⟨z, hz, hzy⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨z, hz.1, hzy⟩)
  refine ⟨max n k, fun p hp he ↦ ?_⟩
  obtain ⟨z, hz, hzp⟩ := mem_iUnion₂.mp he
  exact hk (hm y (le_max_right ..) hp) (mem_iUnion₂.mpr
    ⟨z, ⟨hz, mem_saturation_iff.mpr ⟨p, hm y (le_max_left ..) hp, hzp⟩⟩, hzp⟩)

/-- Use a decreasing family at each point to refine open sets and to
detect finite subsets of a relatively compact set. -/
theorem detection [Weak X] {K : Set X} (hk : WayBelowOpen K univ) :
    ∃ B : X → ℕ → Set X, (∀ y, Antitone (B y)) ∧
      (∀ U : Set X, IsOpen U → ∀ y ∈ U, ∃ n, B y n ⊆ U) ∧
      ∀ S ⊆ K, (∀ y, ∃ n, (S ∩ B y n).Finite) → S.Finite := by
  obtain ⟨B, hb, hm, ho⟩ := Weak.out (X := X)
  refine ⟨fun y n ↦ saturation (B y n), fun y _ _ h ↦ WeakLimits.sat_mono (hm y h), ?_, ?_⟩
  · intro U hu y hy
    obtain ⟨n, hn⟩ := (ho _).mp hu y hy
    exact ⟨n, sInter_subset_of_mem ⟨hu, hn⟩⟩
  intro S hS hs
  let L := {U : Set X | IsOpen U ∧ (S ∩ U).Finite}
  have hcov : univ ⊆ ⋃₀ L := by
    intro x _
    obtain ⟨n, hn⟩ := hs x
    let A := S \ saturation (B x n)
    have hc : IsClosed (⋃ z ∈ A, closure ({z} : Set X)) := by
      apply closed_union_of_hits hm ho
      intro y
      obtain ⟨i, hi⟩ := hs y
      exact ⟨i, hi.subset (inter_subset_inter sdiff_subset Subset.rfl)⟩
    refine mem_sUnion.mpr ⟨_, ⟨hc.isOpen_compl, hn.subset ?_⟩, ?_⟩
    · exact fun z hz ↦ ⟨hz.1, by_contra fun he ↦
        hz.2 (mem_iUnion₂.mpr ⟨z, ⟨hz.1, he⟩, subset_closure rfl⟩)⟩
    intro he
    obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp he
    exact hz.2 (mem_saturation_iff.mpr ⟨x, hb x n, hxz⟩)
  obtain ⟨F, hF, hf, h₁⟩ := hk.2 L (fun _ h ↦ h.1) hcov
  refine (hf.biUnion (t := fun U ↦ S ∩ U) fun U h ↦ (hF h).2).subset fun z hz ↦ ?_
  obtain ⟨U, hu, hzu⟩ := mem_sUnion.mp (h₁ (hS hz))
  exact mem_iUnion₂.mpr ⟨U, hu, hz, hzu⟩

end TopologyByExample.RadialMore.Weak
