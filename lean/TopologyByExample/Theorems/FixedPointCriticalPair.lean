/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointOnFlats
import Mathlib.Tactic.Abel

/-!
# Uniqueness of a projected collision on two affine flats

If two graph points with distinct first components coincide in
projection, their difference witnesses the borderline dimension of
the span of all differences. The direction spaces then have zero
intersection, and the projection is injective on their sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Module

namespace TopologyByExample.FixedPointIndex

variable {E : Type} [AddCommGroup E] [Module ℝ E] [FiniteDimensional ℝ E]
  {m k : ℕ}
local notation "SM" => Submodule ℝ (E × E)
local notation "Flat" => ((E × E) × SM)

/-- The projection with kernel N separates first components in
M, except possibly when M has the full allowed dimension and the
first projection is injective on the remaining kernel. -/
@[expose] def CriticalProjection (m : ℕ) (N M : SM) : Prop :=
  ∀ z ∈ M, z ∈ N → z.1 ≠ 0 → finrank ℝ M = m ∧
    ∀ v ∈ M, v ∈ N → v.1 = 0 → v = 0

/-- A subspace containing all differences between two affine flats. -/
@[expose] def flatSpan (p q : Flat) : SM :=
  (p.2 ⊔ q.2) ⊔ Submodule.span ℝ {p.1 - q.1}

theorem finrank_flatSpan_le (p q : Flat) :
    finrank ℝ (flatSpan p q) ≤ finrank ℝ (p.2 ⊔ q.2 : SM) + 1 := by
  have hs : finrank ℝ (Submodule.span ℝ {p.1 - q.1}) ≤ 1 :=
    (finrank_span_le_ncard _ (finite_singleton _)).trans (by simp)
  exact ((p.2 ⊔ q.2 : SM).finrank_add_le_finrank_add_finrank _).trans
    (Nat.add_le_add_left hs _)

/-- For each ordered pair of flats there is at most one collision
between points with distinct first components. Its existence forces
the equality in the dimension bound. -/
theorem CriticalProjection.pair {N : SM} {p q : Flat} (hk : 2 * k < m)
    (hp : finrank ℝ p.2 ≤ k) (hq : finrank ℝ q.2 ≤ k)
    (hs : CriticalProjection m N (p.2 ⊔ q.2)) (hw : CriticalProjection m N (flatSpan p q))
    {x y : E × E} (hx : x - p.1 ∈ p.2) (hy : y - q.1 ∈ q.2)
    (hxy : x - y ∈ N) (hne : x.1 ≠ y.1) :
    2 * k + 1 = m ∧
      ∀ u v : E × E, u - p.1 ∈ p.2 → v - q.1 ∈ q.2 → u - v ∈ N → x = u := by
  have hsd := p.2.finrank_add_le_finrank_add_finrank q.2
  have hwd := finrank_flatSpan_le p q
  have hz : x - y ∈ flatSpan p q := by
    have hu : x - p.1 - (y - q.1) ∈ p.2 ⊔ q.2 :=
      Submodule.sub_mem _ (Submodule.mem_sup_left hx) (Submodule.mem_sup_right hy)
    rw [show x - y = x - p.1 - (y - q.1) + (p.1 - q.1) by abel]
    exact Submodule.add_mem _ (Submodule.mem_sup_left hu)
      (Submodule.mem_sup_right (Submodule.subset_span rfl))
  obtain ⟨he, hker⟩ := hw _ hz hxy (sub_ne_zero.mpr hne)
  refine ⟨by omega, fun u v hu hv huv ↦ ?_⟩
  have hxu : x - u ∈ p.2 := by simpa using p.2.sub_mem hx hu
  have hyv : y - v ∈ q.2 := by simpa using q.2.sub_mem hy hv
  have hd : x - y - (u - v) ∈ p.2 ⊔ q.2 := by
    rw [show x - y - (u - v) = x - u - (y - v) by abel]
    exact Submodule.sub_mem _ (Submodule.mem_sup_left hxu) (Submodule.mem_sup_right hyv)
  have hn := N.sub_mem hxy huv
  have h₀ : (x - y - (u - v)).1 = 0 := by
    by_contra h
    have := (hs _ hd hn h).1
    omega
  have h₁ := hker _ (Submodule.mem_sup_left hd) hn h₀
  rw [show x - y - (u - v) = x - u - (y - v) by abel, sub_eq_zero] at h₁
  by_contra hne'
  have hi : x - u ∈ p.2 ⊓ q.2 := ⟨hxu, h₁.symm ▸ hyv⟩
  have hpos : 0 < finrank ℝ (p.2 ⊓ q.2 : SM) :=
    finrank_pos_iff_exists_ne_zero.mpr
      ⟨⟨_, hi⟩, fun h ↦ sub_ne_zero.mpr hne' (congrArg Subtype.val h)⟩
  have := p.2.finrank_sup_add_finrank_inf_eq q.2
  omega

end TopologyByExample.FixedPointIndex
