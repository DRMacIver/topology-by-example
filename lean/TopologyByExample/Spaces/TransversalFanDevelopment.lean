/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanSeparation
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.GridProperties

/-!
# Development and scatteredness

Beyond the level of an isolated point its star is a singleton.
The star of a tip is its own basic neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set Topology TopologicalSpace Space

variable {K : Type} (M : Data K)

theorem star (p : M.Space) (U : Set M.Space) (hu : U ∈ 𝓝 p) :
    ∃ k, ∀ q, p ∈ M.cell k q → M.cell k q ⊆ U := by
  cases p with
  | tip x =>
    obtain ⟨k, _, hk⟩ := (M.cell_basis _).mem_iff.mp hu
    refine ⟨k, ?_⟩
    rintro (y | u) hp
    · obtain rfl := tip_mem_basic.mp hp
      exact hk
    cases mem_singleton_iff.mp hp
  | node u =>
    refine ⟨u.n + 1, ?_⟩
    rintro (y | v) hp
    · exact (Nat.not_succ_le_self _ (node_mem_basic.mp hp).1).elim
    exact singleton_subset_iff.mpr ((mem_singleton_iff.mp hp) ▸ mem_of_mem_nhds hu)

theorem developable : Develop.Developable M.Space := ⟨M.cell, M.cell_open, M.star⟩

theorem moore : Develop.Moore M.Space :=
  ⟨⟨inferInstance, inferInstance⟩, M.developable⟩

theorem all_gdelta (Y : Set M.Space) : IsGδ Y := by
  let U (n : ℕ) := ⋃ p ∈ Y, M.cell n p
  refine isGδ_iff_eq_iInter_nat.mpr ⟨U, fun n ↦ isOpen_iUnion fun p ↦
    isOpen_iUnion fun _ ↦ (M.cell_open n p).1, ?_⟩
  apply Subset.antisymm
  · exact fun p hp ↦ mem_iInter.mpr fun n ↦ mem_iUnion₂.mpr ⟨p, hp, (M.cell_open n p).2⟩
  rintro (x | u) h
  · obtain ⟨p, hp, hx⟩ := mem_iUnion₂.mp (mem_iInter.mp h 0)
    cases p with
    | tip y => exact tip_mem_basic.mp hx ▸ hp
    | node v => cases mem_singleton_iff.mp hx
  obtain ⟨p, hp, hu⟩ := mem_iUnion₂.mp (mem_iInter.mp h (u.n + 1))
  cases p with
  | tip y => exact (Nat.not_succ_le_self _ (node_mem_basic.mp hu).1).elim
  | node v => exact mem_singleton_iff.mp hu ▸ hp

theorem gdelta : GDeltaSpace M.Space := ⟨fun {_} _ ↦ M.all_gdelta _⟩

theorem scattered : ScatteredSpace M.Space := by
  constructor
  intro D hd
  have hn (u : M.Node) : node u ∉ D := by
    intro hu
    obtain ⟨_, ⟨h, _⟩, hne⟩ := preperfect_iff_nhds.mp hd _ hu _
      ((M.isOpen_node u).mem_nhds rfl)
    exact hne h
  apply eq_empty_of_forall_notMem
  rintro (x | u) h
  · obtain ⟨p, ⟨hp, hp'⟩, hne⟩ := preperfect_iff_nhds.mp hd _ h _
      ((M.isOpen_basic x 0).mem_nhds rfl)
    cases p with
    | tip y => exact hne (congrArg tip (tip_mem_basic.mp hp))
    | node v => exact hn v hp'
  exact hn u h

end TopologyByExample.TransversalFans.Data
