/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceEmbedding
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Baire.Lemmas

/-!
# The isolated part of an integer extension

The added copy of the integers is the set of isolated points and is
contained in every dense set. This also gives the Baire property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem complement : (range (old (M := M)))ᶜ = range added := by
  ext p
  cases p <;> simp [mem_range]

theorem discrete : IsDiscrete (range (added (M := M))) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨n, rfl⟩
  exact ⟨_, M.singleton_open n, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self n))⟩

theorem contained {D : Set M.Space} (hd : Dense D) : range added ⊆ D := by
  rintro _ ⟨n, rfl⟩
  obtain ⟨p, hp, h⟩ := hd.inter_open_nonempty _ (M.singleton_open n) (singleton_nonempty _)
  exact mem_singleton_iff.mp hp ▸ h

theorem isolated : {p : M.Space | IsOpen {p}} = range added := by
  refine Subset.antisymm ?_ ?_
  · intro p hp
    obtain ⟨q, hq, h⟩ := M.integers_dense.inter_open_nonempty _ hp (singleton_nonempty _)
    exact mem_singleton_iff.mp hq ▸ h
  rintro _ ⟨n, rfl⟩
  exact M.singleton_open n

instance : HasIsolatedPoint M.Space := ⟨_, M.singleton_open 0⟩

instance : BaireSpace M.Space where
  baire_property _ _ h := M.integers_dense.mono fun _ hp ↦
    mem_iInter.mpr fun n ↦ M.contained (h n) hp

theorem not_discrete [Nonempty X] : ¬ DiscreteTopology M.Space := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  have hp : old x ∈ range (added (M := M)) := by
    rw [← M.isolated]
    exact isOpen_discrete ({old x} : Set M.Space)
  obtain ⟨_, he⟩ := hp
  cases he

theorem not_totally_disconnected [PreconnectedSpace X] [Nontrivial X] :
    ¬ TotallyDisconnectedSpace M.Space := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  exact hxy (M.old_injective ((isPreconnected_range M.old_continuous).subsingleton
    (mem_range_self x) (mem_range_self y)))

end TopologyByExample.MooreTraces.Data
