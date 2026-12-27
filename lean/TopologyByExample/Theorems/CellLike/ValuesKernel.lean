/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LiftedIndependent
public import TopologyByExample.Theorems.CellLike.LoopMap
public import TopologyByExample.Theorems.CellLike.FiniteLift

/-!
# Realizations of the relations of a free system

A realization with precisely the kernel of a given map has
reduced image, since the target free system has injective top
operation. The space surviving in a principal extension is
the image of the loop of any presentation of the kernel.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators.Values

variable {P Q R : Generators} {X Y : SSet.{0}} {n : ℕ}
  {A : P.Values X} {u : P.Map Q} {v : R.Map P}

/-- The realized operations satisfy exactly the relations in the target. -/
def Kernel (A : P.Values X) (u : P.Map Q) : Prop :=
  ∀ n x, A.val n x = 0 ↔ u.atDegree n x = 0

theorem Kernel.reduced (h : A.Kernel u) : A.Reduced := by
  intro n x he
  rw [← A.square, h, u.natural] at he
  rw [h]
  apply Q.top_injective n
  rwa [map_zero]

theorem Kernel.surviving (h : A.Kernel u)
    (hc : ∀ n x, u.atDegree n (v.atDegree n x) = 0) (hf : ∀ n, Fills v u n) (n : ℕ) :
    A.surviving.part n = LinearMap.range (v.loop.atDegree n) := by
  ext y
  constructor
  · intro hy
    obtain ⟨x, hx, rfl⟩ := A.mem_surviving.mp hy
    obtain ⟨z, rfl⟩ := hf _ x ((h _ _).mp hx)
    exact ⟨_, v.loop_down z⟩
  · rintro ⟨z, rfl⟩
    obtain ⟨t, rfl⟩ := R.down_surjective n z
    exact A.mem_surviving.mpr ⟨_, (h _ _).mpr (hc _ t), (v.loop_down t).symm⟩

theorem of_pull {B : Q.Values Y} {g : Y ⟶ X} (hg : Injective (act g))
    (hb : ∀ n, Injective (B.val n))
    (he : ∀ n x, act g (A.val n x) = B.val n (u.atDegree n x)) : A.Kernel u := by
  intro n x
  rw [← hg.eq_iff, he, map_zero, ← map_zero (B.val n), (hb n).eq_iff]

theorem pre_kernel (B : Q.Values X) (hb : ∀ n, Injective (B.val n)) (u : P.Map Q) :
    (B.pre u).Kernel u := by
  intro n x
  rw [pre_val, ← map_zero (B.val n), (hb n).eq_iff]

end Generators.Values

end TopologyByExample.CellLike
