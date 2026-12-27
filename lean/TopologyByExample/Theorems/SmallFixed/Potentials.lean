/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallFixed.Cones
public import TopologyByExample.Slices.FiniteT0.FiniteT0FullFixedPointCoboundary
import TopologyByExample.Slices.FiniteT0.UpperBoundMaps

/-!
# Potentials from transitions between middle points

Common bounds above and below a pair give a well-defined transition
between middle points for any group labelling satisfying the cocycle
equations. A cone on each of the three sides of a subdivided triangle
is enough to give the equation on its outer boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FinitePoset.SmallFixed

open EdgePath

variable {P : Type*} [PartialOrder P] {G : Type*} [Group G]
variable {L : Edge P → G} {d : P → P → G} {x y z a b : P}

/-- Transition values computed at a common lower or upper bound. -/
structure Transitions (L : Edge P → G) (d : P → P → G) : Prop where
  low : ∀ x ∈ body P, ∀ y ∈ body P, ∀ a, a ≤ x → a ≤ y →
    d x y = (eps L a x)⁻¹ * eps L a y
  high : ∀ x ∈ body P, ∀ y ∈ body P, ∀ b, x ≤ b → y ≤ b →
    d x y = eps L x b * (eps L y b)⁻¹

theorem compare (hL : IsCocycle L) (h₁ : a ≤ x) (h₂ : a ≤ y) (k₁ : x ≤ b) (k₂ : y ≤ b) :
    (eps L a x)⁻¹ * eps L a y = eps L x b * (eps L y b)⁻¹ := by
  rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, eq_mul_inv_iff_mul_eq, eps_mul hL h₁ k₁,
    eps_mul hL h₂ k₂]

theorem Shared.transitions (s : Shared P) (hL : IsCocycle L) :
    ∃ d, Transitions L d := by
  classical
  have pick (x y : P) : ∃ a, x ∈ body P → y ∈ body P → a ≤ x ∧ a ≤ y := by
    by_cases h : x ∈ body P ∧ y ∈ body P
    · obtain ⟨a, hx, hy⟩ := s.left x h.1 y h.2
      exact ⟨a, fun _ _ ↦ ⟨hx.2, hy.2⟩⟩
    exact ⟨x, fun hx hy ↦ (h ⟨hx, hy⟩).elim⟩
  choose u hu using pick
  let d (x y : P) := (eps L (u x y) x)⁻¹ * eps L (u x y) y
  have high (x : P) (hx : x ∈ body P) (y : P) (hy : y ∈ body P)
      (b : P) (h₁ : x ≤ b) (h₂ : y ≤ b) : d x y = eps L x b * (eps L y b)⁻¹ :=
    compare hL (hu x y hx hy).1 (hu x y hx hy).2 h₁ h₂
  refine ⟨d, ?_, high⟩
  intro x hx y hy a h₁ h₂
  obtain ⟨b, k₁, k₂⟩ := s.right x hx y hy
  exact (high x hx y hy b k₁.2 k₂.2).trans (compare hL h₁ h₂ k₁.2 k₂.2).symm

namespace Transitions

variable (t : Transitions L d)
include t

theorem along (hx : x ∈ body P) (hy : y ∈ body P) (e : x ≤ y) :
    d x y = eps L x y := by
  rw [t.low x hx y hy x le_rfl e, eps_self, inv_one, one_mul]

theorem cone (hx : x ∈ body P) (hy : y ∈ body P) (hz : z ∈ body P)
    (h : flat x y z) : d x y * d y z = d x z := by
  rcases h with ⟨a, -, h₁, h₂, h₃⟩|⟨b, -, h₁, h₂, h₃⟩
  · rw [t.low x hx y hy a h₁ h₂, t.low y hy z hz a h₂ h₃, t.low x hx z hz a h₁ h₃,
      mul_assoc, mul_inv_cancel_left]
  rw [t.high x hx y hy b h₁ h₂, t.high y hy z hz b h₂ h₃, t.high x hx z hz b h₁ h₃,
    mul_assoc, inv_mul_cancel_left]

theorem cycle (q : Cones P) (hx : x ∈ body P) (hy : y ∈ body P) (hz : z ∈ body P) :
    d x y * d y z = d x z := by
  rcases q.fill _ hx _ hy _ hz with e|⟨w, hw, h₁, h₂, h₃⟩
  · exact t.cone hx hy hz e
  apply mul_right_cancel (b := d z w)
  rw [mul_assoc, t.cone hy hz hw h₂, t.cone hx hy hw h₁, t.cone hx hz hw h₃]

theorem fit [Finite P] (s : Layered P) (q : Cones P) {u : P}
    (hu : u ∈ body P) (x : P) :
    ∃ g, (∀ y ∈ body P, x ≤ y → g * eps L x y = d u y) ∧
         (∀ y ∈ body P, y ≤ x → d u y * eps L y x = g) := by
  rcases cases_points x with h|h|h
  · obtain ⟨z, hz, e⟩ := s.body_above h
    refine ⟨d u z * (eps L x z)⁻¹, fun y hy he ↦ ?_, fun y hy he ↦ ?_⟩
    · rw [mul_assoc, ← t.low _ hz _ hy _ e he, t.cycle q hu hz hy]
    exact (hy.1 (h.mono he)).elim
  · obtain ⟨z, hz, e⟩ := s.body_below h
    refine ⟨d u z * eps L z x, fun y hy he ↦ ?_, fun y hy he ↦ ?_⟩
    · exact (hy.2 (h.mono he)).elim
    rw [← t.cycle q hu hy hz, t.high _ hy _ hz _ he e, mul_assoc, mul_assoc,
      inv_mul_cancel, mul_one]
  refine ⟨d u x, fun y hy he ↦ ?_, fun y hy he ↦ ?_⟩
  · rw [← t.along h hy he, t.cycle q hu h hy]
  rw [← t.along hy h he, t.cycle q hu hy h]

end Transitions

theorem Layered.between (s : Layered P) (e : x < y) : ∃ z ∈ body P, x ≤ z ∧ z ≤ y := by
  by_cases h : IsMin x
  · by_cases h' : IsMax y
    · exact s.factor _ _ h h' e.le
    exact ⟨y, ⟨not_isMin_of_lt e, h'⟩, e.le, le_rfl⟩
  exact ⟨x, ⟨h, not_isMax_of_lt e⟩, le_rfl, e.le⟩

variable [Finite P]

theorem Layered.coboundaries (s : Layered P) (q : Cones P) : CocyclesAreCoboundaries P := by
  intro G _ L hL
  obtain ⟨d, hd⟩ := q.transitions hL
  obtain ⟨u, hu⟩ := (ncard_pos (toFinite _)).mp (lt_of_lt_of_le (by decide : 0 < 3) s.three)
  choose g left right using hd.fit s q hu
  refine ⟨g, ?_⟩
  rintro ⟨⟨x, y⟩, h⟩
  obtain ⟨z, hz, h₁, h₂⟩ := s.between h
  change L ⟨(x, y), h⟩ = (g x)⁻¹ * g y
  rw [← eps_of_lt L h, ← eps_mul hL h₁ h₂, eq_inv_mul_iff_mul_eq, ← mul_assoc,
    left x z hz h₁, right y z hz h₂]

theorem Layered.simplyConnected [TopologicalSpace P] [Topology.IsUpperSet P]
    (s : Layered P) (q : Cones P) : SimplyConnectedSpace P := by
  have := s.big
  have : FixedPointProperty P := fixedPointProperty_iff.mpr s.fp
  have := UpperBound.preconnectedSpace_of_fixedPointProperty P
  exact simplyConnectedSpace_of_cocyclesAreCoboundaries (s.coboundaries q)

/-- A fixed-point core with at most ten points is simply connected. -/
theorem Core.simplyConnected [TopologicalSpace P] [Topology.IsUpperSet P]
    (s : Core P) (hc : Nat.card P ≤ 10) : SimplyConnectedSpace P :=
  (s.layered (by omega)).simplyConnected (s.cones hc)

end TopologyByExample.FinitePoset.SmallFixed
