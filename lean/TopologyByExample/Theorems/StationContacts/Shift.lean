/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationContacts.Width
public import TopologyByExample.Theorems.FixedPointAxisMotion
public import TopologyByExample.Theorems.FixedPointCancellation.Move
public import TopologyByExample.Theorems.FixedPointSweep.RuleInverse
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Opposing shifts along station lines

Move the first coordinate by a proper fraction of a Lipschitz function.
In the limiting pair of shifts, points with the same station are taken to
opposite sides of their station. One of them lies exactly on a grid line.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.StationContacts

open Sweep (Rules)
open Cancellation

variable {K U : Set V} {ε : ℝ}

/-- A small change of station with a finite family of affine formulas. -/
structure Shift (P : V ≃ₜ V) (U : Set V) (ε : ℝ) : Prop where
  /-- The change is confined to the given patch. -/
  inside : Inside P U
  /-- The change moves each point less than the tolerance. -/
  small : ∀ x, dist (P x) x < ε
  /-- The normal and height coordinates are preserved. -/
  level : ∀ x, (P x).2 = x.2
  /-- There is a finite family of affine formulas for the change. -/
  rules : Rules univ P

theorem Shift.maps {D : Set V} {P : V ≃ₜ V}
    (h : Shift P U ε) (hD : ∀ x ∈ D, x.2.1 = 0)
    (hU : ∀ x ∈ U, x.2.1 = 0 → x ∈ D) : MapsTo P D D := by
  intro p hp
  by_cases ho : p ∈ U
  · apply hU _ (h.inside.maps ho)
    rw [h.level, hD p hp]
  rwa [h.inside.fix ho]

private theorem strict {r : V → ℝ} (hr : LipschitzWith 1 r) {t : ℝ} (ht : |t| < 1)
    (z : ℝ × ℝ) : StrictMono (fun s ↦ s + t * r (s, z)) := by
  intro x y hxy
  have h := hr.dist_le_mul (x, z) (y, z)
  rw [NNReal.coe_one, one_mul, Prod.dist_eq, dist_self, max_eq_left dist_nonneg,
    Real.dist_eq, Real.dist_eq, abs_sub_comm x y, abs_of_pos (sub_pos.mpr hxy)] at h
  have hb := (mul_le_mul_of_nonneg_left h (abs_nonneg t)).trans_lt
    (mul_lt_of_lt_one_left (sub_pos.mpr hxy) ht)
  rw [← abs_mul, abs_lt] at hb
  dsimp only
  linarith
private theorem move {r : V → ℝ} (hr : LipschitzWith 1 r) (ha : Rules univ r)
    (hk : IsCompact K) (hU : K ⊆ U) (hs : ∀ x ∉ K, r x = 0)
    (hb : ∀ x, r x ∈ Ico 0 ε) {t : ℝ} (ht : |t| < 1) :
    ∃ P : V ≃ₜ V, Shift P U ε ∧ ∀ x, (P x).1 = x.1 + t * r x := by
  let g (p : V) := p.1 + t * r p
  have hc : Continuous g := continuous_fst.add (continuous_const.mul hr.continuous)
  have hd (p : V) : |g p - p.1| < ε := by
    unfold g
    rw [add_sub_cancel_left, abs_mul, abs_of_nonneg (hb p).1]
    exact (mul_le_of_le_one_left (hb p).1 ht.le).trans_lt (hb p).2
  obtain ⟨J, hJ, hfix⟩ := axis_isotopy hc (strict hr ht) (fun p ↦ (hd p).le)
  refine ⟨J.map 1, ⟨⟨K, hU, hk, fun x hx ↦ hfix _ _ ?_⟩, fun x ↦ ?_,
    fun x ↦ by rw [hJ], ?_⟩, fun x ↦ by rw [hJ]⟩
  · simp [g, hs _ hx]
  · rw [hJ, Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq]
    exact hd x
  have hx := Rules.identity (univ : Set V)
  exact ((hx.fst.plus (ha.mul t)).pair hx.snd).congr fun {x} _ ↦ hJ x

private theorem near {s d t ε δ : ℝ} (hd : d ∈ Ico 0 ε) (ht : t < 1)
    (he : (1 - t) * ε < δ) :
    dist (s + t * d) (s + d) < δ ∧ dist (s + -t * d) (s - d) < δ := by
  have h := mul_nonneg (sub_nonneg.mpr ht.le) hd.1
  have hh := (mul_lt_mul_of_pos_left hd.2 (sub_pos.mpr ht)).trans he
  rw [Real.dist_eq, Real.dist_eq, abs_lt, abs_lt]
  constructor <;> constructor <;> linarith

/-- Choose a finite set of levels before the error tolerance is known.
Two small changes of station make every pair with common station
come within that tolerance of a level on at least one side. -/
theorem stagger (hk : IsCompact K) (ho : IsOpen U) (hs : K ⊆ U) (he : 0 < ε) :
    ∃ A : Set ℝ, A.Finite ∧ ∀ δ : ℝ, 0 < δ →
      ∃ P Q : V ≃ₜ V, Shift P U ε ∧ Shift Q U ε ∧
        ∀ x ∈ K, ∀ y ∈ K, x.1 = y.1 → ∃ a ∈ A,
          dist (P x).1 a < δ ∨ dist (Q y).1 a < δ := by
  obtain ⟨A, r, S, ha, hn, hr, hr', hS, hU, hfix, hb, hf⟩ := grid_width hk ho hs he
  refine ⟨A, ha, fun δ hd ↦ ?_⟩
  obtain ⟨t, ht, ht'⟩ := exists_between (max_lt zero_lt_one
    (sub_lt_self (1 : ℝ) (div_pos hd he)))
  obtain ⟨ht₀, ht₁⟩ := max_lt_iff.mp ht
  have ht₂ := (lt_div_iff₀ he).mp (show 1 - t < δ / ε by linarith)
  have ht₃ : |t| < 1 := by rwa [abs_of_pos ht₀]
  obtain ⟨P, hP, hp⟩ := move hr hr' hS hU hfix hb ht₃
  obtain ⟨Q, hQ, hq⟩ := move hr hr' hS hU hfix hb (show |-t| < 1 by rwa [abs_neg])
  refine ⟨P, Q, hP, hQ, fun x hx y hy h ↦ ?_⟩
  obtain ⟨a, ha', e⟩ := ha.isCompact.exists_infDist_eq_dist hn x.1
  have hxy : r y = r x := by rw [hf y hy, hf x hx, h]
  refine ⟨a, ha', ?_⟩
  rw [hp, hq, hxy, ← h]
  obtain ⟨h₁, h₂⟩ := near (s := x.1) (hb x) ht' ht₂
  have hxa := (hf x hx).trans e
  rw [Real.dist_eq] at hxa
  rcases le_total x.1 a with hl | hl
  · rw [abs_of_nonpos (sub_nonpos.mpr hl)] at hxa
    rw [show x.1 + r x = a by linarith] at h₁
    exact Or.inl h₁
  rw [abs_of_nonneg (sub_nonneg.mpr hl)] at hxa
  rw [show x.1 - r x = a by linarith] at h₂
  exact Or.inr h₂

assert_standard_axioms stagger

end TopologyByExample.FixedPointIndex.StationContacts
