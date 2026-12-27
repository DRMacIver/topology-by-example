/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Separate
public import TopologyByExample.Theorems.CompactAbelian.PeterWeyl

/-!
# The additive dual and the primary elements of compact groups

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {K : Type} [CommGroup K] [TopologicalSpace K] {p : ℕ}

open OpenProblems.Solutions.CompactAbelian

/-- The discrete character group, written additively. -/
abbrev Dual (K : Type) [CommGroup K] [TopologicalSpace K] := Additive (Chars K)

/-- Evaluation in additive notation. -/
def ev (x : K) : Dual K →+ Angles := MonoidHom.toAdditive (evalHom x)

theorem ev_def (x : K) (a : Dual K) : ev x a = Additive.ofMul (a.toMul x) := rfl

@[simp] theorem ev_one (a : Dual K) : ev (1 : K) a = 0 :=
  congrArg Additive.ofMul (map_one a.toMul)

@[simp] theorem ev_div (x y : K) (a : Dual K) : ev (x / y) a = ev x a - ev y a :=
  congrArg Additive.ofMul (map_div a.toMul x y)

@[simp] theorem ev_pow (x : K) (a : Dual K) (n : ℕ) : ev (x ^ n) a = n • ev x a :=
  congrArg Additive.ofMul (map_pow a.toMul x n)

theorem primary_iff {x : K} : Primary p x ↔ ∀ a : Dual K, ev x a ∈ roots p := Iff.rfl

theorem continuous_ev (a : Dual K) : Continuous (fun x : K ↦ ev x a) := a.toMul.continuous

variable [CompactSpace K]

/-- Pontryagin duality on the discrete character group. -/
def point (f : Dual K →+ Angles) : K :=
  (CompactAbelian.exists_evaluation (A := K) (AddMonoidHom.toMultiplicative f)).choose

@[simp] theorem ev_point (f : Dual K →+ Angles) (a : Dual K) : ev (point f) a = f a :=
  ((CompactAbelian.exists_evaluation (A := K)
    (AddMonoidHom.toMultiplicative f)).choose_spec a.toMul).symm

variable [IsTopologicalGroup K] [T2Space K]

theorem eq_of_ev {x y : K} (h : ∀ a : Dual K, ev x a = ev y a) : x = y :=
  eq_of_chars (fun χ ↦ h (Additive.ofMul χ))

theorem exists_primary {y : K} (hy : y ≠ 1) :
    ∃ p : ℕ, p.Prime ∧ ∃ x : K, Primary p x ∧ x ≠ 1 := by
  obtain ⟨χ, hχ⟩ := charsSeparate_of_compact K _ hy
  have hne : Additive.ofMul χ ≠ 0 := fun h ↦ hχ (by
    rw [show χ = 1 from Additive.ofMul.injective h]; rfl)
  obtain ⟨p, hp, f, hf⟩ := detect_prime hne
  let g := (roots p).subtype.comp f
  refine ⟨p, hp, point g, primary_iff.mpr (fun a ↦ ?_), fun h ↦ hf (Subtype.ext ?_)⟩
  · rw [ev_point]
    exact (f a).property
  change g (Additive.ofMul χ) = (0 : Angles)
  rw [← ev_point, h, ev_one]

end TopologyByExample.MinimalPowers
