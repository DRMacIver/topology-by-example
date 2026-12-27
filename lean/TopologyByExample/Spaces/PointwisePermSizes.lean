/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermGraph
public import TopologyByExample.Spaces.PointwisePermDiscrete

/-!
# Counting permutations by their moved graphs

A moved graph contains no diagonal pair, so a fixed diagonal entry can
be used as a dummy when coding a countable graph by a sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal

namespace Data

variable (d : Data)

/-- The moved part of the graph with one padding entry. -/
def tagged (z : d.I) (g : d.Space) : Set (d.I × d.I) :=
  insert (z, z) ((fun x ↦ (x, d.act g x)) '' moved (d.act g))

theorem tagged_injective (z : d.I) : Function.Injective (d.tagged z) := by
  have he {g h : d.Space} (e : d.tagged z g = d.tagged z h)
      (x : d.I) (hx : d.act g x ≠ x) : d.act g x = d.act h x := by
    have hm : (x, d.act g x) ∈ d.tagged z h := by
      rw [← e]
      exact Or.inr ⟨x, hx, rfl⟩
    rcases hm with h | ⟨u, -, hu⟩
    · exact (hx ((congrArg Prod.snd h).trans (congrArg Prod.fst h).symm)).elim
    rw [Prod.mk.injEq] at hu
    exact hu.2.symm.trans (congrArg _ hu.1)
  intro g h e
  apply d.act_injective
  ext x
  by_cases hg : d.act g x = x
  · by_cases hh : d.act h x = x
    · exact hg.trans hh.symm
    exact (he e.symm x hh).symm
  exact he e x hg

theorem finitary_size (h : d.Finitary) : #d.Space = #d.I := by
  classical
  obtain ⟨z⟩ := (inferInstance : Nonempty d.I)
  have hf (g : d.Space) : (d.tagged z g).Finite := ((h g).image _).insert _
  have hi : Function.Injective (fun g ↦ (hf g).toFinset) :=
    fun _ _ e ↦ d.tagged_injective z (by
      simpa using congrArg (fun u : Finset (d.I × d.I) ↦ (u : Set (d.I × d.I))) e)
  exact le_antisymm ((mk_le_of_injective hi).trans d.graph_card.le) d.space_lower

theorem supported_bound (h : d.Supported) : #d.Space ≤ #d.I ^ ℵ₀ := by
  obtain ⟨z⟩ := (inferInstance : Nonempty d.I)
  have hc (g : d.Space) : (d.tagged z g).Countable := ((h g).image _).insert _
  choose f hf using fun g ↦ (hc g).exists_eq_range ⟨(z, z), Or.inl rfl⟩
  have hi : Function.Injective f := fun g k e ↦ d.tagged_injective z
    (by rw [hf g, hf k, e])
  have hs := mk_le_of_injective hi
  rwa [← power_def, mk_prod, lift_id, mul_eq_self (aleph0_le_mk d.I), mk_nat] at hs

theorem full_size (h : d.Full) : #d.Space = 2 ^ #d.I := by
  rw [← mk_perm_eq_two_power (α := d.I)]
  exact mk_congr (Equiv.ofBijective d.act ⟨d.act_injective, fun g ↦ ⟨d.ofPerm g (h g), rfl⟩⟩)

end Data

end TopologyByExample.PointwisePerm
