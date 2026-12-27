/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FreeExtension

/-!
# Subsystems of a free unstable module

Kernels, images and upper truncations are stable under the
operations. These subsystems need not themselves be free.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators

variable {P Q R : Generators} {p q n : ℕ}

/-- All generators have degree at least n. -/
def Starts (P : Generators) (n : ℕ) : Prop := ∀ i, n ≤ P.deg i

theorem Starts.zero (h : P.Starts n) (hp : p < n) (x : P.V p) : x = 0 :=
  vanish (fun i ↦ hp.trans_le (h i)) x

/-- A homogeneous system of subspaces preserved by the operations. -/
structure Stable (P : Generators) where
  /-- The subspace in each degree. -/
  part : ∀ p, Submodule F (P.V p)
  closed : ∀ {p q} (a : SqOp p q) {x}, x ∈ part p → P.apply a x ∈ part q

namespace Stable

/-- Degreewise kernel. -/
def ker (f : P.Map Q) : P.Stable where
  part p := LinearMap.ker (f.atDegree p)
  closed a x hx := by
    rw [LinearMap.mem_ker] at *
    rw [f.natural, hx, map_zero]

/-- Degreewise image. -/
def image (f : P.Map Q) : Q.Stable where
  part p := LinearMap.range (f.atDegree p)
  closed a x hx := by
    obtain ⟨y, rfl⟩ := hx
    exact ⟨P.apply a y, f.natural a y⟩

theorem mem_ker {f : P.Map Q} {x : P.V p} : x ∈ (ker f).part p ↔ f.atDegree p x = 0 :=
  LinearMap.mem_ker

theorem mem_image {f : P.Map Q} {x : Q.V p} :
    x ∈ (image f).part p ↔ ∃ y, f.atDegree p y = x := Iff.rfl

/-- Keep only degrees at least n. -/
def truncate (U : P.Stable) (n : ℕ) : P.Stable where
  part p := if n ≤ p then U.part p else ⊥
  closed := by
    intro p q a x hx
    by_cases hp : n ≤ p
    · rw [ite_eq_left hp] at hx
      by_cases hq : n ≤ q
      · rw [ite_eq_left hq]
        exact U.closed a hx
      · rw [a.zero_of_lt (by omega), apply_zero]
        exact Submodule.zero_mem _
    · rw [ite_eq_right hp, Submodule.mem_bot] at hx
      rw [hx, map_zero]
      exact Submodule.zero_mem _

theorem trunc_below (U : P.Stable) (h : p < n) : (U.truncate n).part p = ⊥ :=
  ite_eq_right h.not_ge

theorem trunc_above (U : P.Stable) (h : n ≤ p) : (U.truncate n).part p = U.part p :=
  ite_eq_left h

theorem trunc_le (U : P.Stable) (n p : ℕ) : (U.truncate n).part p ≤ U.part p := by
  rcases le_or_gt n p with h | h
  · rw [U.trunc_above h]
  · rw [U.trunc_below h]
    exact bot_le

end Stable

end Generators

end TopologyByExample.CellLike
