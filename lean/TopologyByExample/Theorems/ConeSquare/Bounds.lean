/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Pack
public import TopologyByExample.Theorems.ConeSquare.Control
import TopologyByExample.Theorems.ConeSquare.Uniform
import TopologyByExample.Theorems.UnknotControl

/-!
# Finite-coordinate estimates for the two collapses

A change of the cube coordinates has little effect when the initial
coordinates are fixed or when the height is small. For the joint collapse
the second possibility allows the two rotations to overlap near the
common zero set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare.Taper

attribute [local instance] cubeMetric

variable {X : Type*} [MetricSpace X] {h : X → I}

/-- Agreement on a finite prefix of a sequence. -/
def Agree (n : ℕ) (q r : Q) : Prop := ∀ i < n, q i = r i

/-- A shorter prefix agrees as well. -/
theorem Agree.mono {m n : ℕ} {q r : Q} (h : Agree n q r) (hm : m ≤ n) :
    Agree m q r := fun i hi ↦ h i (hi.trans_le hm)

private theorem project_bound (h : X → I) {ε : ℝ} (hε : 0 < ε) :
    ∃ n : ℕ, ∃ δ > 0, ∀ x q r, (h x : ℝ) < δ ∨ Agree n q r →
      dist (project h (x, q)) (project h (x, r)) < ε := by
  have ho : IsOpen {z : Q × Q | dist z.1 z.2 < ε} :=
    isOpen_lt (continuous_fst.dist continuous_snd) continuous_const
  obtain ⟨D, δ, hδ, hm⟩ := Unknot.close_of_diagonal ho
    (fun q ↦ (dist_self q).trans_lt hε)
  obtain ⟨n, hn⟩ := D.exists_nat_subset_range
  refine ⟨n, δ, hδ, fun x q r hd ↦ ?_⟩
  rw [Subtype.dist_eq, Prod.dist_eq, max_lt_iff]
  refine ⟨(dist_self _).trans_lt hε, hm _ _ fun i hi ↦ ?_⟩
  change |((h x * q i : I) : ℝ) - (h x * r i : I)| < δ
  rcases hd with hl | hp
  · have hq : ((h x * q i : I) : ℝ) < δ :=
      lt_of_le_of_lt (show ((h x * q i : I) : ℝ) ≤ h x from unitInterval.mul_le_left) hl
    have hr : ((h x * r i : I) : ℝ) < δ :=
      lt_of_le_of_lt (show ((h x * r i : I) : ℝ) ≤ h x from unitInterval.mul_le_left) hl
    exact abs_sub_lt_iff.mpr ⟨(sub_le_self _ (unitInterval.nonneg _)).trans_lt hq,
      (sub_le_self _ (unitInterval.nonneg _)).trans_lt hr⟩
  · rw [hp _ (Finset.mem_range.mp (hn hi)), sub_self, abs_zero]
    exact hδ

/-- For the square, compare the height and the prefixes on each side
separately. -/
theorem out_bound (h : X → I) {ε : ℝ} (hε : 0 < ε) :
    ∃ n : ℕ, ∃ δ > 0, ∀ (x : X × X) (q r : Q × Q),
      ((h x.1 : ℝ) < δ ∨ Agree n q.1 r.1) →
      ((h x.2 : ℝ) < δ ∨ Agree n q.2 r.2) →
      dist (out h (x, q)) (out h (x, r)) < ε := by
  obtain ⟨n, δ, hδ, hm⟩ := project_bound h hε
  refine ⟨n, δ, hδ, fun x q r h₁ h₂ ↦ ?_⟩
  rw [Prod.dist_eq, max_lt_iff]
  exact ⟨hm _ _ _ h₁, hm _ _ _ h₂⟩

private theorem agree_dist {ε : ℝ} (hε : 0 < ε) :
    ∃ n : ℕ, ∀ q r, Agree n q r → dist q r < ε := by
  obtain ⟨n, hn⟩ := prefix_control hε
  refine ⟨n, fun q r he ↦ hn q r (funext fun i ↦ ?_)⟩
  rw [split_prefix, split_prefix]
  exact he i i.isLt

/-- For the joint collapse it suffices to control the larger height or
both prefixes together. -/
theorem pack_bound [CompactSpace X] (hh : Continuous h) {ε : ℝ} (hε : 0 < ε) :
    ∃ n : ℕ, ∃ δ > 0, ∀ (x : X × X) (q r : Q × Q),
      (joint h x : ℝ) < δ ∨ (Agree n q.1 r.1 ∧ Agree n q.2 r.2) →
      dist (pack h (x, q)) (pack h (x, r)) < ε := by
  obtain ⟨_, δ, hδ, ht⟩ := project_bound (joint h) hε
  obtain ⟨η, hη, hu⟩ := uniform_error (continuous_pack hh) hε
  obtain ⟨n, hn⟩ := agree_dist hη
  refine ⟨n, δ, hδ, fun x q r hd ↦ ?_⟩
  rcases hd with hd | ⟨h₁, h₂⟩
  · exact ht _ _ _ (.inl hd)
  · apply hu
    rw [Prod.dist_eq, dist_self, Prod.dist_eq, max_lt_iff, max_lt_iff]
    exact ⟨hη, hn _ _ h₁, hn _ _ h₂⟩

/-- A continuously parametrized family of homeomorphisms of the two
unscaled cubes descends through their joint collapse. -/
theorem pack_move [CompactSpace X] (hh : Continuous h)
    (f : X × X → Q × Q ≃ₜ Q × Q)
    (hf : Continuous fun z : Domain X ↦ f z.1 z.2) :
    ∃ e : Taper (joint h) ≃ₜ Taper (joint h),
      ∀ z : Domain X, e (pack h z) = pack h (z.1, f z.1 z.2) := by
  let g := fun z : Domain X ↦ (z.1, f z.1 z.2)
  have hs : Surjective g := fun z ↦ ⟨(z.1, (f z.1).symm z.2),
    Prod.ext rfl ((f z.1).apply_symm_apply _)⟩
  refine same_fibres (continuous_pack hh) (pack_surjective h)
    ((continuous_pack hh).comp (continuous_fst.prodMk hf)) ((pack_surjective h).comp hs) ?_
  rintro ⟨x, q⟩ ⟨y, r⟩
  change pack h (x, q) = pack h (y, r) ↔ pack h (x, f x q) = pack h (y, f y r)
  rw [pack_eq, pack_eq]
  apply and_congr_right
  intro hxy
  change x = y at hxy
  subst y
  exact or_congr Iff.rfl (f x).injective.eq_iff.symm

end TopologyByExample.ConeSquare.Taper
