/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Blend

/-!
# Orienting the shifted faces

The stationary and moving levels are now distinct. The new orientation
therefore makes sense on both families and the coordinate projection
remains injective on their combined active loci.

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
  {B E Q : Set X} {ρ : Signs} {p : Bits}

/-- The positions and orientations of the transported active loci. -/
structure Carry (π : X → Pt) (S T : Set X) (τ σ : Signs) (v : X → X)
    (ρ : Signs) : Prop where
  fixed (i : Axis) (x : X) : x ∈ locus π S i →
    Level (π (v x) i) ∧ ρ i (π (v x) i) = τ i (π x i)
  moved (i : Axis) (x : X) : x ∈ locus π T i →
    Level (π (v x) i) ∧ ρ i (π (v x) i) = σ i (π x i)
  inj (i : Axis) : InjOn π (v '' (locus π S i ∪ locus π T i))

theorem Push.carry (h : Push π S T σ w) (hp : Sheet π)
    (hs : Orthogonal π S) (ht : Orthogonal π T)
    (hi : ∀ i, InjOn π (locus π S i)) (hj : ∀ i, InjOn π (locus π T i))
    (τ : Signs) :
    ∀ᶠ t in fine, ∃ ρ, Carry π S T τ σ (move π w t) ρ := by
  have hv := h.field.small hp (hs.compact.union ht.compact)
  have ha := eventually_all.mpr (fun i ↦ h.field.injective hp (hs.locus_compact hp i) (hi i))
  have hb := eventually_all.mpr (fun i ↦ h.field.injective hp (ht.locus_compact hp i) (hj i))
  filter_upwards [hv, ha, hb, separate_fine hp hs ht σ] with t hu h₁ h₂ he
  obtain ⟨ρ, h₃, h₄⟩ := he.signs τ
  have hs' (i : Axis) (x : X) (hx : x ∈ locus π S i) : π (move π w t x) i = π x i := by
    have hx' := locus_subset hp hs.compact.isClosed i hx
    simp [hu.coord (Or.inl hx'), h.zero hx]
  have ht' (i : Axis) (x : X) (hx : x ∈ locus π T i) :
      π (move π w t x) i = offset σ t i (π x i) := by
    have hx' := locus_subset hp ht.compact.isClosed i hx
    simp [hu.coord (Or.inr hx'), h.shift hx, offset]
  refine ⟨ρ, fun i x hx ↦ ?_, fun i x hx ↦ ?_, fun i ↦ ?_⟩
  · rw [hs' i x hx]
    exact ⟨hs.level hx, h₃ i _ ⟨_, hx, rfl⟩⟩
  · rw [ht' i x hx]
    exact ⟨offset_level _ _ hu.rational (ht.level hx), h₄ i _ ⟨_, hx, rfl⟩⟩
  have hne (x : X) (hx : x ∈ locus π S i) (y : X) (hy : y ∈ locus π T i)
      (hz : π (move π w t x) = π (move π w t y)) : False := by
    have hz' := congrFun hz i
    rw [hs' i x hx, ht' i y hy] at hz'
    exact he.away i _ ⟨_, hy, rfl⟩ ⟨_, hx, hz'⟩
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hz
  rcases hx with hx | hx <;> rcases hy with hy | hy
  · exact h₁ i ⟨_, hx, rfl⟩ ⟨_, hy, rfl⟩ hz
  · exact (hne _ hx _ hy hz).elim
  · exact (hne _ hy _ hx hz.symm).elim
  exact h₂ i ⟨_, hx, rfl⟩ ⟨_, hy, rfl⟩ hz

end TopologyByExample.FixedPointIndex.Cubical
