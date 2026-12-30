/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrefixLayers.Rays
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Point-countable families of clopen sets on nonseparable lines

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

open Cardinal WeakPPoints

theorem stage_uncountable : Uncountable Stage :=
  aleph0_lt_mk_iff.mp (aleph0_lt_aleph_one.trans_eq (mk_index ℵ₁).symm)

/-- Choose a left-separated sequence of length ω₁. -/
theorem centres (h : ¬SeparableSpace K) :
    ∃ x : Stage → K, ∀ i, x i ∉ closure (x '' Iio i) := by
  classical
  have next (i : Stage) (f : ∀ j, j < i → K) :
      ∃ x, x ∉ closure (range fun j : Iio i ↦ f j j.property) := by
    have : Countable (Iio i) := ((countable_before i).mono Iio_subset_Iic_self).to_subtype
    by_contra! he
    exact h ⟨_, countable_range _, he⟩
  choose step hp using next
  let x : Stage → K := wellFounded_lt.fix step
  have hx (i) : x i = step i (fun j _ ↦ x j) := WellFounded.fix_eq _ _ _
  refine ⟨x, fun i ↦ ?_⟩
  rw [hx i, image_eq_range]
  exact hp i (fun j _ ↦ x j)

variable [LinearOrder K] [OrderTopology K] [HereditarilyLindelofSpace K]

/-- Convex neighbourhoods make the sequence point-countable.
In a zero-dimensional line these can be shrunk to clopen sets. -/
theorem regions [ZeroDimensionalSpace K] (h : ¬SeparableSpace K) :
    ∃ V : Stage → Set K, (∀ i, IsClopen (V i)) ∧ (∀ i, (V i).Nonempty) ∧
      ∀ y, {i | y ∈ V i}.Countable := by
  obtain ⟨x, hx⟩ := centres h
  choose U ho hc hm he using fun i ↦ exists_isOpen_ordConnected_mem_subset
    isClosed_closure.isOpen_compl (show x i ∈ (closure (x '' Iio i))ᶜ from hx i)
  have ha (i j) (hij : i < j) : x i ∉ U j := fun hi ↦
    he j hi (subset_closure (mem_image_of_mem x hij))
  choose V hv hV hs using fun i ↦ exists_isClopen_mem_of_isOpen (ho i) (hm i)
  exact ⟨V, hv, fun i ↦ ⟨x i, hV i⟩, fun y ↦
    (countable_across x U hc hm ha y).mono fun i hi ↦ hs i hi⟩

end

end TopologyByExample.PrefixLayers
