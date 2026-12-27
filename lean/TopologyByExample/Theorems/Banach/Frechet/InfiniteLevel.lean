/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Seminorms
public import TopologyByExample.Theorems.Banach.Frechet.InverseLimit
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import TopologyByExample.Theorems.Banach.Frechet.DenseMap
import TopologyByExample.Theorems.Banach.AndersonKadec
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Fréchet spaces with an infinite-dimensional Banach completion

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach.Frechet

variable {X : Type*} [AddCommGroup X] [Module ℝ X]

theorem infinite_level_of_le {p q : Seminorm ℝ X}
    (h : p ≤ q) (hi : ¬ FiniteDimensional ℝ (Level p)) : ¬ FiniteDimensional ℝ (Level q) := by
  intro hf
  let f := (link h).toLinearMap
  have hs : Function.Surjective f := fun y ↦
    (LinearMap.range f).isClosed_of_finiteDimensional.closure_eq.subset (dense_link h y)
  exact hi (FiniteDimensional.of_surjective f hs)

variable [UniformSpace X] [IsUniformAddGroup X] [T2Space X] [CompleteSpace X] [SeparableSpace X]

/-- If a defining sequence begins with an infinite-dimensional level,
all its bonding maps are near-homeomorphisms. -/
theorem homeomorph_of_infinite_first {p : ℕ → Seminorm ℝ X} (hc : ∀ n, Continuous (p n))
    (hm : Monotone p) (hb : CofinalBalls p) (hi : ¬ FiniteDimensional ℝ (Level (p 0))) :
    Nonempty (X ≃ₜ Lines) := by
  let Y (n : ℕ) := Level (p n)
  let T (n : ℕ) : Y (n + 1) →L[ℝ] Y n := link (hm (Nat.le_succ n))
  have (n : ℕ) : SeparableSpace (Y n) := separable_level (hc n)
  have hinf (n : ℕ) : ¬ FiniteDimensional ℝ (Y n) :=
    infinite_level_of_le (hm (Nat.zero_le n)) hi
  have hn (n : ℕ) : IsNearHomeomorphism (T n) :=
    isNearHomeomorphism_of_denseRange (hinf _) (hinf _) (dense_link _)
  obtain ⟨e⟩ := homeomorph_of_inverse_sequence (Y := Y) (fun n ↦ project (p n)) (fun n ↦ T n)
    (closedEmbedding_project hc hb) (fun _ ↦ dense_project _) (fun _ ↦ link_lipschitz _)
    (fun _ ↦ link_project _) hn
  obtain ⟨i⟩ := homeomorph_realPower (hinf 0)
  exact ⟨e.trans i⟩

/-- One infinite-dimensional level suffices, by passing to a tail. -/
theorem homeomorph_of_infinite_level {p : ℕ → Seminorm ℝ X} (hc : ∀ n, Continuous (p n))
    (hm : Monotone p) (hb : CofinalBalls p) {k : ℕ}
    (hi : ¬ FiniteDimensional ℝ (Level (p k))) : Nonempty (X ≃ₜ Lines) :=
  homeomorph_of_infinite_first (fun n ↦ hc (k + n))
    (fun _ _ h ↦ hm (Nat.add_le_add_left h k)) (hb.shift hm k) hi

end TopologyByExample.Banach.Frechet
