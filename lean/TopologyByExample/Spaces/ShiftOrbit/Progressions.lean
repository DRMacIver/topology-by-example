/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ShiftOrbit.Graphs

/-!
# Dense forward orbits of simultaneous translations

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open Polynomial

variable {I : Type}

/-- The product of translations at prescribed speeds. -/
def productShift (k : I → ℤ) : (I → Space) ≃ₜ (I → Space) :=
  Homeomorph.piCongrRight fun i ↦ translation (k i)

/-- The iterate of the product shift at time n. -/
theorem advance (k : I → ℤ) (x : I → Space) (n : ℕ) (i : I) :
    (productShift k)^[n] x i = point (point.symm (x i) + k i * n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [iterate_succ_apply']
    change translation (k i) ((productShift k)^[n] x i) = _
    rw [ih, translation_point, Nat.cast_succ, mul_add, mul_one]
    congr 1
    ac_rfl

/-- Distinct nonzero speeds force every forward orbit to be dense,
even for infinitely many coordinates. -/
theorem all_orbits_dense {k : I → ℤ} (hi : Injective k) (hn : ∀ i, k i ≠ 0)
    (x : I → Space) : DenseRange (fun n : ℕ ↦ (productShift k)^[n] x) := by
  let P (i : I) : Parameter := ⟨C (k i) * X, by simp, by simp [hn i]⟩
  have hp : Injective P := by
    intro i j he
    apply hi
    simpa [P] using congrArg (fun p : Parameter ↦ p.val.eval 1) he
  have h := dense_natural_tuple hp (fun i ↦ point.symm (x i))
  convert h using 1
  funext n i
  simp [advance, P]

/-- In particular each one-sided infinite arithmetic progression of
labels is dense. -/
theorem dense_progression (b k : ℤ) (hn : k ≠ 0) :
    DenseRange (fun n : ℕ ↦ point (b + k * n)) := by
  have hd := all_orbits_dense (k := fun _ : Unit ↦ k)
    (injective_of_subsingleton _) (fun _ ↦ hn) (fun _ ↦ point b)
  have hs : Surjective (fun u : Unit → Space ↦ u ()) := fun y ↦ ⟨fun _ ↦ y, rfl⟩
  simpa [comp_def, advance] using hs.denseRange.comp hd (continuous_apply ())

/-- Forward orbits of products of translations at distinct nonzero speeds, and one-sided
arithmetic progressions, are dense. -/
theorem dense_forward :
    (∀ (I : Type) (k : I → ℤ), Injective k → (∀ i, k i ≠ 0) →
      ∀ x : I → Space, DenseRange (fun n : ℕ ↦ (productShift k)^[n] x)) ∧
    ∀ b k : ℤ, k ≠ 0 → DenseRange (fun n : ℕ ↦ point (b + k * n)) :=
  ⟨fun _ _ hi hn ↦ all_orbits_dense hi hn, dense_progression⟩

end TopologyByExample.ShiftOrbit
