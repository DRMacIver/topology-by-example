/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidCubeQuotient.Quotient
public import TopologyByExample.Spaces.RigidCubeQuotient.Fibers
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PathToArc

/-!
# A large rigid dyadic continuum

Taking the unit interval for the coordinate space makes the cube and its quotient path connected
and locally path connected. Two coordinates that are constant on every fiber leave enough room
for an embedded square, so deleting countably many points still leaves nonconstant paths.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal

namespace TopologyByExample.RigidCubeQuotient

/-- The endpoints mark the coordinates in the interval cube. -/
def endpoints : Data unitInterval := ⟨0, 1, zero_ne_one, mk_unitInterval.le⟩

/-- The interval cube is a continuous image of a Cantor cube by grouping the coordinates. -/
theorem dyadic_interval_cube (J : Type) : DyadicSpace (J → unitInterval) := by
  have h : DyadicSpace unitInterval := CompactHausdorff.compact_metrizable_dyadic
  obtain ⟨_, _, he | ⟨I, f, hf, hs⟩⟩ := h.out
  · exact (he.false 0).elim
  let g (x : J × I → Bool) (j : J) := f fun i ↦ x (j, i)
  refine ⟨inferInstance, inferInstance, .inr ⟨J × I, g, ?_, ?_⟩⟩
  · exact continuous_pi fun j ↦ hf.comp (continuous_pi fun i ↦ continuous_apply (j, i))
  · intro y
    choose v hv using fun j ↦ hs (y j)
    exact ⟨fun p ↦ v p.1 p.2, funext hv⟩

/-- Two free coordinates give a copy of the square. For any countable set choose a vertical
segment missing it, using the value of the first coordinate. -/
private theorem no_countable_dispersion {X I : Type} [TopologicalSpace X]
    {q : (I → unitInterval) → X} (hq : Continuous q)
    (hfree : ∃ D : Set I, ¬ D.Countable ∧ ∀ x y, q x = q y → ∀ i ∈ D, x i = y i) :
    ¬HasCountableDispersionSet X := by
  classical
  obtain ⟨D, hD, he⟩ := hfree
  obtain ⟨i, hi, j, hj, hij⟩ := (show D.Infinite from fun h ↦ hD h.countable).nontrivial
  let read (z : X) := invFun q z i
  have hread (x : I → unitInterval) : read (q x) = x i := he _ _ (invFun_eq ⟨x, rfl⟩) i hi
  intro h
  obtain ⟨S, hS, htd⟩ := h.exists_set
  have hsub : ¬ Ioo (0 : unitInterval) 1 ⊆ read '' S :=
    fun hs ↦ UnitInterval.not_countable_Ioo zero_lt_one ((hS.image read).mono hs)
  obtain ⟨t, -, ht⟩ := not_subset.mp hsub
  let line (u : unitInterval) := update (fun _ : I ↦ u) i t
  have hline : Continuous line := (continuous_pi fun _ ↦ continuous_id).update i continuous_const
  have havoid : range (q ∘ line) ⊆ Sᶜ := by
    rintro _ ⟨u, rfl⟩ hu
    exact ht ⟨_, hu, (hread (line u)).trans (update_self _ _ _)⟩
  have hone := htd _ havoid (isPreconnected_range (hq.comp hline))
  have hsame : q (line 0) = q (line 1) := hone (mem_range_self _) (mem_range_self _)
  exact zero_ne_one (α := unitInterval) (by simpa [line, hij.symm] using he _ _ hsame j hj)

/-- The interval quotient of the labelled cube. -/
abbrev Continuum := endpoints.Space

namespace Continuum

/-- The quotient is rigid because its label sizes are topological invariants. -/
theorem rigid : RigidSpace Continuum := by
  have : DyadicSpace (Coord → unitInterval) := dyadic_interval_cube _
  exact endpoints.rigid_of_fiber_card
    (fiber_card endpoints.continuous_proj endpoints.surjective_proj endpoints.free endpoints.cut)

/-- Composing the cube presentation with the quotient gives dyadicity. -/
theorem dyadic : DyadicSpace Continuum := by
  obtain ⟨_, _, he | ⟨J, f, hf, hs⟩⟩ := (dyadic_interval_cube Coord).out
  · exact (he.false (fun _ ↦ 0)).elim
  exact ⟨inferInstance, inferInstance, .inr ⟨J, endpoints.proj ∘ f,
    endpoints.continuous_proj.comp hf, endpoints.surjective_proj.comp hs⟩⟩

/-- A large Cantor cube embeds using the reserved coordinates. -/
theorem large : 2 ^ 𝔠 < #Continuum := by
  obtain ⟨f, _, hi⟩ := endpoints.contains_cube
  have h := mk_le_of_injective hi
  rw [mk_arrow, lift_id, lift_id, mk_bool] at h
  exact RigidCellLabels.large_index.trans ((cantor _).trans_le h)

/-- A countable deletion still leaves some nonconstant paths. -/
theorem no_dispersion : ¬HasCountableDispersionSet Continuum :=
  no_countable_dispersion endpoints.continuous_proj endpoints.free

/-- Paths in the cube descend to paths in the quotient. -/
theorem pathConnected : PathConnectedSpace Continuum := by
  have : PathConnectedSpace unitInterval := UnitInterval.pathConnectedSpace
  exact endpoints.surjective_proj.pathConnectedSpace endpoints.continuous_proj

/-- A quotient of a locally path-connected space is locally path connected. -/
theorem locallyPathConnected : LocallyPathConnectedSpace Continuum := by
  have : PathConnectedSpace unitInterval := UnitInterval.pathConnectedSpace
  have : LocallyPathConnectedSpace unitInterval := UnitInterval.locallyPathConnectedSpace
  exact (IsQuotientMap.of_surjective_continuous endpoints.surjective_proj
    endpoints.continuous_proj).locallyPathConnectedSpace

end Continuum

end TopologyByExample.RigidCubeQuotient
