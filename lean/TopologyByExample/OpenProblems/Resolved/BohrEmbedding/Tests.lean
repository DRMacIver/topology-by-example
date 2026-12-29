/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrEmbedding.Maps

/-!
# Finite colours from local tests

A character tuple has finite image in exponent four. Thus if a map
is constant on all pairwise differences along an infinite sequence,
its common value agrees with its value at zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrEmbedding

open BohrRetract

variable {I D : Type} [AddCommGroup D] {r : ℕ}

/-- Evaluate a tuple with values in the finite group of fourth roots. -/
def samples (hD : ∀ x : D, 4 • x = 0) (y : Fin r → Dual D) (x : D) (i : Fin r) : Fourth :=
  ⟨y i x, by rw [← map_nsmul, hD, map_zero]⟩

theorem same_samples {y : Fin r → Dual D} {x z : D} {hD : ∀ x : D, 4 • x = 0}
    (he : samples hD y x = samples hD y z) : x - z ∈ K y := by
  apply mem_K.mpr
  intro i
  rw [map_sub, sub_eq_zero]
  exact congrArg Subtype.val (congrFun he i)

theorem Matches.constant {f : D → ℕ →₀ ZMod 4} (hf : Matches f)
    (hD : ∀ x : D, 4 • x = 0) (v : ℕ → D) {w : ℕ →₀ ZMod 4}
    (hw : ∀ i j, i < j → f (v i - v j) = w) : w = f 0 := by
  ext n
  obtain ⟨r, y, hy⟩ := hf.coordinate 0 n
  have he : ∃ i j, i < j ∧ samples hD y (v i) = samples hD y (v j) := by
    by_contra! h
    refine not_injective_infinite_finite (fun i ↦ samples hD y (v i)) (fun i j he ↦ ?_)
    exact le_antisymm (le_of_not_gt fun h' ↦ h _ _ h' he.symm)
      (le_of_not_gt fun h' ↦ h _ _ h' he)
  obtain ⟨i, j, hij, he⟩ := he
  simpa only [zero_add, hw i j hij] using hy _ (same_samples he)

theorem Matches.local_colour {f : D → I →₀ ZMod 2} (hf : Matches f)
    (hD : ∀ x : D, 4 • x = 0) (b : D) (i : I) :
    ∃ (c : D → ℕ) (L : AddSubgroup D),
      (∀ x z, c x = c z → x - z ∈ L) ∧
      ∀ x ∈ L, f x i = f 0 i ∧ f (b + x) i = f b i := by
  obtain ⟨r, y, hy⟩ := hf.coordinate 0 i
  obtain ⟨s, z, hz⟩ := hf.coordinate b i
  obtain ⟨e, he⟩ := Countable.exists_injective_nat ((Fin r → Fourth) × (Fin s → Fourth))
  refine ⟨fun x ↦ e (samples hD y x, samples hD z x), K y ⊓ K z, fun x v h ↦ ?_,
    fun x hx ↦ ⟨by simpa only [zero_add] using hy x hx.1, hz x hx.2⟩⟩
  obtain ⟨h₁, h₂⟩ := Prod.mk.inj (he h)
  exact ⟨same_samples h₁, same_samples h₂⟩

end TopologyByExample.OpenProblems.Resolved.BohrEmbedding
