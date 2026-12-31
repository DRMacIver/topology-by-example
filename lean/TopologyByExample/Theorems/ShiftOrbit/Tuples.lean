/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Generic
public import TopologyByExample.Theorems.ShiftOrbit.Simultaneous
public import TopologyByExample.Theorems.ShiftOrbit.Topology

/-!
# Simultaneous density in powers of the refined orbit

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open RigidTraces (Branch Free)
open BooleanLuzin (project)

variable {G I J : Type} [Group G] {L : J → I → G}

/-- All finitely prescribed coordinate conditions can be achieved by
moving along a single tuple of labels. -/
theorem Escapes.generic [Countable I] [Infinite J] (h : Escapes L) (e : G ≃ ℕ) :
    ∀ᶠ x in residual Branch, DenseRange (fun j i ↦ shift e (L j i) x) := by
  obtain ⟨B, hb, hn, hB⟩ := exists_countable_basis (I → Branch)
  let f (j : J) (x : Branch) (i : I) := shift e (L j i) x
  have cf (j : J) : Continuous (f j) :=
    continuous_pi fun _ ↦ (shift e _).continuous
  have hh : ∀ᶠ x in residual Branch, ∀ W ∈ B, ∃ j, f j x ∈ W := by
    refine (eventually_countable_ball hb).mpr fun W hw ↦ ?_
    have ho := hB.isOpen hw
    have hm : W.Nonempty := ne_empty_iff_nonempty.mp fun he ↦ hn (he ▸ hw)
    apply residual_of_dense_open
    · rw [show {x | ∃ j, f j x ∈ W} = ⋃ j, f j ⁻¹' W by ext; simp]
      exact isOpen_iUnion fun _ ↦ ho.preimage (cf _)
    refine dense_iff_inter_open.mpr fun U hu nu ↦ ?_
    obtain ⟨j, z, hz, he⟩ := (h.mixing e hu nu ho hm).exists
    exact ⟨z, hz, j, he⟩
  refine hh.mono fun x hx ↦ dense_iff_inter_open.mpr fun V hv ⟨y, hy⟩ ↦ ?_
  obtain ⟨W, hw, _, hs⟩ := hB.mem_nhds_iff.mp (hv.mem_nhds hy)
  obtain ⟨j, hj⟩ := hx W hw
  exact ⟨_, hs hj, j, rfl⟩

/-- Ordinary tuple density implies density in the product of lifts,
with no countability restriction on the coordinate set for this step. -/
theorem Action.dense_tuples (a : Action G) (r : Free)
    (hd : DenseRange (fun j i ↦ a.orbit (L j i))) :
    DenseRange (fun j i ↦ a.pt r (L j i)) := by
  classical
  refine dense_iff_inter_open.mpr fun W ho ⟨y, hy⟩ ↦ ?_
  obtain ⟨T, V, hv, hs⟩ := isOpen_pi_iff.mp ho y hy
  have patch (i : I) : ∃ U : Set Branch, IsOpen U ∧ U.Nonempty ∧
      (i ∈ T → project ⁻¹' U ⊆ V i) := by
    by_cases hi : i ∈ T
    · obtain ⟨U, hu, hn, hh⟩ := a.patch r (hv i hi).1 ⟨y i, (hv i hi).2⟩
      exact ⟨U, hu, hn, fun _ ↦ hh⟩
    exact ⟨univ, isOpen_univ, univ_nonempty, fun h ↦ (hi h).elim⟩
  choose U hu hn hh using patch
  choose x hx using hn
  have open_test : IsOpen (⋂ i ∈ T, {z : I → Branch | z i ∈ U i}) :=
    isOpen_biInter_finset fun i _ ↦ (hu i).preimage (continuous_apply i)
  obtain ⟨j, hj⟩ := hd.exists_mem_open open_test ⟨x, mem_iInter₂.mpr fun i _ ↦ hx i⟩
  refine ⟨_, hs ?_, j, rfl⟩
  exact fun i hi ↦ hh i hi (mem_iInter₂.mp hj i hi)

/-- Prescribe both a countable family of dense subsets and one dense
tuple with countably many coordinates. -/
theorem Escapes.exists_action [Countable G] [Infinite G] [Countable I] [Infinite J]
    (h : Escapes L) {F : Set (Set G)} (hc : F.Countable) (hi : ∀ B ∈ F, B.Infinite) :
    ∃ a : Action G, (∀ B ∈ F, Dense (a.orbit '' B)) ∧
      ∀ r, DenseRange (fun j i ↦ a.pt r (L j i)) := by
  let e : G ≃ ℕ := Classical.choice nonempty_equiv_of_countable
  obtain ⟨a, _, ha, hd⟩ := exists_action_extra e hc hi
    (fun t ↦ DenseRange (fun j i ↦ t (L j i))) (h.generic e)
  exact ⟨a, ha, fun r ↦ a.dense_tuples r hd⟩

/-- The same prescriptions for the shift action itself, in Baire space and in every lift. -/
theorem Escapes.exists_shift [Countable G] [Infinite G] [Countable I] [Infinite J]
    (h : Escapes L) (e : G ≃ ℕ) {F : Set (Set G)} (hc : F.Countable)
    (hi : ∀ B ∈ F, B.Infinite) :
    ∃ a : Action G, a.move = shift e ∧ (∀ B ∈ F, Dense (a.orbit '' B)) ∧
      DenseRange (fun j i ↦ a.orbit (L j i)) ∧
      ∀ r, (∀ B ∈ F, Dense (a.pt r '' B)) ∧ DenseRange (fun j i ↦ a.pt r (L j i)) := by
  obtain ⟨a, hm, ha, hd⟩ := exists_action_extra e hc hi
    (fun t ↦ DenseRange (fun j i ↦ t (L j i))) (h.generic e)
  exact ⟨a, hm, ha, hd, fun r ↦
    ⟨fun B hB ↦ (a.dense_iff r B).mpr (ha B hB), a.dense_tuples r hd⟩⟩

end TopologyByExample.ShiftOrbit
