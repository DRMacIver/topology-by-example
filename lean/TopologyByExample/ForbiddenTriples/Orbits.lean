/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.GridProperties

/-!
# Permutations of cofinite spaces and open orbits

Any function constant on open orbits is continuous. Pseudocompactness therefore
bounds the number of orbits when they are open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.ForbiddenTriples

universe u

variable (X : Type u) [TopologicalSpace X]

/-- All permutations preserve the cofinite topology. The fixed point obstruction
therefore reduces to the corresponding one for a discrete space. -/
theorem s11_1 (h : HomeomorphismFixedPointProperty X) (hc : HasCofiniteTopology X)
    (hnt : Nontrivial X) : False := by
  have aux (e : Equiv.Perm X) : Continuous e := by
    refine continuous_def.mpr fun U hu ↦ (hc.out _).mpr ?_
    rintro ⟨x, hx⟩
    exact ((hc.out U).mp hu ⟨e x, hx⟩).preimage e.injective.injOn
  have hf (e : Equiv.Perm X) : ∃ x, e x = x :=
    h.out ⟨e, aux e, aux e.symm⟩
  let _ : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  have : HomeomorphismFixedPointProperty X := ⟨fun e ↦ hf e.toEquiv⟩
  exact (not_subsingleton X) HomeoGroups.discrete_hfpp_subsingleton

/-- Pseudocompactness forces a partition into open orbits to be finite. -/
theorem s12_1 (hp : PseudocompactSpace X) (ho : OpenOrbitsSpace X)
    (hn : ¬ FinitelyManyOrbitsSpace X) : False := by
  classical
  let Q := Quotient (homeoOrbitSetoid X)
  let q : X → Q := Quotient.mk _
  have : Infinite Q := ⟨fun h ↦ hn ⟨h⟩⟩
  let e : ℕ ↪ Q := Infinite.natEmbedding Q
  let f : Q → ℝ := Function.extend e (fun n ↦ (n : ℝ)) (fun _ ↦ 0)
  have hf : Continuous (f ∘ q) := by
    refine continuous_def.mpr fun U _ ↦ isOpen_iff_forall_mem_open.mpr ?_
    intro x hx
    refine ⟨_, ?_, ho.out x, Homeomorph.refl X, rfl⟩
    intro y hy
    have he : q x = q y := Quotient.sound hy
    change f (q y) ∈ U
    rw [← he]
    exact hx
  obtain ⟨r, hr⟩ := (hp.bddAbove_and_bddBelow_range ⟨_, hf⟩).1
  obtain ⟨n, hnr⟩ := exists_nat_gt r
  obtain ⟨x, hx⟩ := Quotient.exists_rep (e n)
  apply hnr.not_ge
  refine hr ⟨x, ?_⟩
  change f (q x) = (n : ℝ)
  rw [show q x = e n from hx]
  exact e.injective.extend_apply _ _ _

end TopologyByExample.ForbiddenTriples
