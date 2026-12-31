/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Push

/-!
# Separating rational face levels after a small normal shift

Align the original levels with one fixed rational lattice. A shift
smaller than half a lattice step neither identifies two distinct
levels nor hits a stationary level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {w : X → Pt} {k : ℝ} {K : Set X}
  {σ τ : Signs} {V W C A D : Set X} {i j : Axis} {f g : Mask}

/-- The translated level of a face. -/
def offset (σ : Signs) (t : ℝ) (i : Axis) (z : ℝ) : ℝ :=
  z + t * stepSign (σ i z)

theorem offset_level (σ : Signs) (i : Axis) {z : ℝ} (ht : Level t) (hz : Level z) :
    Level (offset σ t i z) := by
  apply hz.add
  cases he : σ i z
  · simpa [stepSign] using ht.neg
  simpa [stepSign] using ht

/-- The moving levels stay separate from one another and from the fixed levels. -/
structure Separate (π : X → Pt) (S T : Set X) (σ : Signs) (t : ℝ) : Prop where
  inj (i : Axis) : InjOn (offset σ t i) (levels π T i)
  away (i : Axis) (z : ℝ) : z ∈ levels π T i → offset σ t i z ∉ levels π S i

theorem separate_fine (hp : Sheet π) (hs : Orthogonal π S) (ht : Orthogonal π T)
    (σ : Signs) : ∀ᶠ t in fine, Separate π S T σ t := by
  let L := fun i ↦ levels π S i ∪ levels π T i
  have hf (i : Axis) : (L i).Finite := (hs.finite_levels hp i).union (ht.finite_levels hp i)
  have hl (i : Axis) (z : ℝ) (hz : z ∈ L i) : Level z :=
    hz.elim (fun h ↦ hs.levels_level h) (fun h ↦ ht.levels_level h)
  have hv (i : Axis) : ∀ᶠ t in fine, ∀ a ∈ L i, ∀ b ∈ L i, dist a b ≤ 2 * t → a = b := by
    obtain ⟨r, -, hr, -, hg⟩ := spacing (hf i) (hl i) one_pos
    filter_upwards [eventually_small (half_pos hr)] with t he a ha b hb hd
    exact (hg a ha).equal (hg b hb) hr (by linarith [he.2.2])
  filter_upwards [eventually_all.mpr hv, eventually_pos] with t he ht'
  have hd (i : Axis) (a : ℝ) : dist a (offset σ t i a) = t := by
    rw [Real.dist_eq, offset, sub_add_cancel_left, abs_neg, abs_mul, abs_of_pos ht']
    cases σ i a <;> simp [stepSign]
  constructor
  · intro i a ha b hb hab
    apply he i _ (.inr ha) _ (.inr hb)
    have he' := dist_triangle_right a b (offset σ t i a)
    rw [hd, hab, hd] at he'
    linarith
  intro i z hz h'
  have he' := he i _ (.inr hz) _ (.inl h') (by rw [hd]; linarith)
  have := hd i z
  rw [← he', dist_self] at this
  exact ht'.ne this

theorem Separate.signs (h : Separate π S T σ t) (τ : Signs) :
    ∃ ρ : Signs, (∀ i, ∀ z ∈ levels π S i, ρ i z = τ i z) ∧
      (∀ i, ∀ z ∈ levels π T i, ρ i (offset σ t i z) = σ i z) := by
  classical
  refine ⟨fun i z ↦ if z ∈ levels π S i then τ i z else
    σ i (Function.invFunOn (offset σ t i) (levels π T i) z), fun _ _ hz ↦ ite_eq_left hz,
      fun i z hz ↦ ?_⟩
  dsimp only
  rw [ite_eq_right (h.away i z hz), (h.inj i).leftInvOn_invFunOn hz]

end TopologyByExample.FixedPointIndex.Cubical
