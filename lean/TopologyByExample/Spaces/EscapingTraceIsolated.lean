/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceEmbedding
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Baire.Lemmas

/-!
# The isolated part of the extension

The isolated integers are exactly the isolated points. Their density
forces every dense subspace to contain them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem added_injective : Function.Injective (added (M := M)) :=
  fun _ _ h ↦ Space.added.inj h

theorem contained {D : Set M.Space} (hd : Dense D) : range added ⊆ D :=
  range_subset_iff.mpr fun n ↦ hd.mem_of_isOpen_singleton (M.singleton_open n)

theorem isolated : {p : M.Space | IsOpen {p}} = range added := by
  refine Subset.antisymm ?_ ?_
  · exact fun _ hp ↦ M.integers_dense.mem_of_isOpen_singleton hp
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

end TopologyByExample.EscapingTraces.Data
