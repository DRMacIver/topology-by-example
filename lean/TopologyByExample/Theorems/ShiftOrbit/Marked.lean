/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.DiscreteSubset

/-!
# Matching clopen patches with prescribed discrete points

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

namespace Patches

variable {X I : Type*} [TopologicalSpace X] {p q : I → X} {x y : X}

/-- An indexed family of distinct marked points forming a closed discrete set. -/
structure Marked (p : I → X) : Prop where
  /-- Distinct indices stand for distinct points. -/
  inj : Injective p
  /-- The marked set is closed. -/
  closed : IsClosed (range p)
  /-- Each marked point is isolated in the marked set. -/
  discrete : IsDiscrete (range p)

/-- A pair of points is admissible when both are unmarked or they
carry the same index. -/
def Related (p q : I → X) (x y : X) : Prop := ∀ i, x = p i ↔ y = q i

omit [TopologicalSpace X] in
theorem Related.symm (h : Related p q x y) : Related q p y x := fun i ↦ (h i).symm

/-- The unmatched open sets have corresponding marked points. -/
structure Rest (p q : I → X) where
  /-- The unused part of the source. -/
  u : Set X
  /-- The unused part of the target. -/
  v : Set X
  /-- Both parts are open. -/
  hu : IsOpen u
  /-- The unused target is open. -/
  hv : IsOpen v
  /-- The unused source is nonempty. -/
  nu : u.Nonempty
  /-- The unused target is nonempty. -/
  nv : v.Nonempty
  /-- Marked points are unused in pairs. -/
  sync : ∀ i, p i ∈ u ↔ q i ∈ v

/-- An open patch around any point can avoid every other mark. -/
theorem Marked.patch (h : Marked p) (x : X) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ ∀ i, p i ∈ W → p i = x := by
  by_cases hx : x ∈ range p
  · obtain ⟨W, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp h.discrete x hx
    exact ⟨W, ho, (show x ∈ W ∩ range p from he.symm ▸ mem_singleton x).1,
      fun i hi ↦ mem_singleton_iff.mp (he ▸ (show p i ∈ W ∩ range p from
        ⟨hi, mem_range_self _⟩))⟩
  exact ⟨_, h.closed.isOpen_compl, hx, fun _ hi ↦ (hi (mem_range_self _)).elim⟩

variable (hc : ¬ HasIsolatedPoint X)
include hc

/-- Each nonempty open set still has an unmarked point. -/
theorem Marked.spare (h : Marked p) {U : Set X} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ z ∈ U, z ∉ range p := by
  by_contra! hs
  obtain ⟨z, hz⟩ := hn
  obtain ⟨W, hw, hm, he⟩ := h.patch z
  have e : U ∩ W = {z} := by
    refine eq_singleton_iff_unique_mem.mpr ⟨⟨hz, hm⟩, fun y hy ↦ ?_⟩
    obtain ⟨i, rfl⟩ := hs y hy.1
    exact he i hy.2
  exact hc ⟨z, e ▸ ho.inter hw⟩

theorem Rest.choose (r : Rest p q) (hp : Marked p) (hq : Marked q)
    (h : Related p q x y) :
    ∃ a ∈ r.u, ∃ b ∈ r.v, Related p q a b ∧ (x ∈ r.u → a = x) ∧ (y ∈ r.v → b = y) := by
  obtain ⟨c, hu, hc'⟩ := hp.spare hc r.hu r.nu
  obtain ⟨d, hv, hd⟩ := hq.spare hc r.hv r.nv
  by_cases hx : x ∈ r.u <;> by_cases hy : y ∈ r.v
  · exact ⟨x, hx, y, hy, h, fun _ ↦ rfl, fun _ ↦ rfl⟩
  · refine ⟨x, hx, d, hv, fun i ↦ ⟨fun e ↦ ?_, fun e ↦ (hd ⟨i, e.symm⟩).elim⟩,
      fun _ ↦ rfl, fun h ↦ (hy h).elim⟩
    exact (hy (((h i).mp e).symm ▸ (r.sync i).mp (e ▸ hx))).elim
  · refine ⟨c, hu, y, hy, fun i ↦ ⟨fun e ↦ (hc' ⟨i, e.symm⟩).elim, fun e ↦ ?_⟩,
      fun h ↦ (hx h).elim, fun _ ↦ rfl⟩
    exact (hx (((h i).mpr e).symm ▸ (r.sync i).mpr (e ▸ hy))).elim
  exact ⟨c, hu, d, hv, fun i ↦ ⟨fun e ↦ (hc' ⟨i, e.symm⟩).elim, fun e ↦ (hd ⟨i, e.symm⟩).elim⟩,
    fun h ↦ (hx h).elim, fun h ↦ (hy h).elim⟩

variable [T1Space X]

/-- Shrink a neighbourhood, keeping room for another step. -/
theorem Marked.room (h : Marked p) {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ W ⊆ U ∧ (U \ W).Nonempty ∧
      ∀ i, p i ∈ W → p i = x := by
  obtain ⟨a, ha, he⟩ : ∃ a ∈ U, a ≠ x := by
    by_contra! hn
    exact hc ⟨x, (eq_singleton_iff_unique_mem.mpr ⟨hx, hn⟩) ▸ ho⟩
  obtain ⟨V, hv, hm, hs⟩ := h.patch x
  refine ⟨(U ∩ V) \ {a}, (ho.inter hv).sdiff isClosed_singleton,
    ⟨⟨hx, hm⟩, Ne.symm he⟩, sdiff_subset.trans inter_subset_left, ⟨a, ha, ?_⟩,
    fun i hi ↦ hs i hi.1.2⟩
  exact fun h ↦ h.2 rfl

end Patches

end TopologyByExample.ShiftOrbit
