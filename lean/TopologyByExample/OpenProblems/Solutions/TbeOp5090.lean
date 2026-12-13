/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# TBE-OP-5090: finite homeomorphism group and open orbits force homogeneity in $T_0$ spaces

We disprove
`FrontierMined.HomeomorphismGroupsRowMUA3x077FiniteHomeomorphismGroupAndNotHomogeneousAnHC090CA`:
a $T_0$ space with a finite homeomorphism group and open homeomorphism orbits is discrete, hence
homogeneous. Fix a point `x`; its orbit `O` is open and finite. If `y = g x` lies in `O`, is
distinct from `x`, and every open set containing `x` contains `y`, then iterating the
specialization `g x ⤳ x` along the finite order of `g` gives `x ⤳ g x`, so `x` and `y` are
inseparable, contradicting $T_0$. Hence each `y ∈ O \ {x}` is excluded by an open neighbourhood
of `x`, and `{x}` is the intersection of `O` with finitely many open sets.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5090

open Set Topology TopologyByExample TopologyByExample.OpenProblems TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.FrontierMined

/-- In a `T₀` space with a finite homeomorphism group and open orbits, every point is isolated. -/
theorem isOpen_singleton_of_finiteHomeo_openOrbits {X : Type} [TopologicalSpace X] [T0Space X]
    [FiniteHomeomorphismGroup X] [OpenOrbitsSpace X] (x : X) : IsOpen ({x} : Set X) := by
  have htor : TorsionHomeomorphismGroup X := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  set O : Set X := {y | ∃ h : X ≃ₜ X, h x = y} with hO
  have hOfin : O.Finite := by
    have : Finite (X ≃ₜ X) := FiniteHomeomorphismGroup.out
    convert finite_range (fun h : X ≃ₜ X ↦ h x) using 1
    ext y
    simp [hO]
  have hsep : ∀ y ∈ O \ {x}, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ y ∉ V := by
    rintro y ⟨⟨g, rfl⟩, hne⟩
    by_contra hcon
    push Not at hcon
    have hs : g x ⤳ x := specializes_iff_forall_open.2 fun s hs hxs ↦ hcon s hs hxs
    have hstep : ∀ k : ℕ, (g : X → X)^[k + 1] x ⤳ (g : X → X)^[k] x := fun k ↦ by
      have := hs.map (g.continuous.iterate k)
      rwa [← Function.iterate_succ_apply] at this
    have hchain : ∀ k : ℕ, (g : X → X)^[k + 1] x ⤳ g x := by
      intro k
      induction k with
      | zero => exact specializes_rfl
      | succ k ih => exact (hstep (k + 1)).trans ih
    obtain ⟨n, hn, hiter⟩ := htor.out g
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt hn
    have h1 : x ⤳ g x := by
      have := hchain m
      rw [show m + 1 = 0 + m + 1 by omega, hiter] at this
      exact this
    exact hne (mem_singleton_iff.2 (h1.antisymm hs).symm.eq)
  choose! V hVo hxV hyV using hsep
  have heq : ({x} : Set X) = O ∩ ⋂ y ∈ O \ {x}, V y := by
    ext z
    simp only [mem_singleton_iff, mem_inter_iff, mem_iInter]
    constructor
    · rintro rfl
      exact ⟨⟨Homeomorph.refl X, rfl⟩, fun y hy ↦ hxV y hy⟩
    · rintro ⟨hzO, hz⟩
      by_contra hzx
      exact hyV z ⟨hzO, hzx⟩ (hz z ⟨hzO, hzx⟩)
  rw [heq]
  exact (OpenOrbitsSpace.out x).inter ((hOfin.sdiff).isOpen_biInter fun y hy ↦ hVo y hy)

/-- TBE-OP-5090 fails: a `T₀` space with a finite homeomorphism group and open orbits is discrete,
hence homogeneous. -/
theorem disproved :
    ¬HomeomorphismGroupsRowMUA3x077FiniteHomeomorphismGroupAndNotHomogeneousAnHC090CA := by
  rintro ⟨X, _, _, hnh, _, _⟩
  have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.2
    isOpen_singleton_of_finiteHomeo_openOrbits
  classical
  exact hnh ⟨fun a b ↦ ⟨discreteHomeomorph (Equiv.swap a b), by simp [discreteHomeomorph]⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5090
