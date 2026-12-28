/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CrossingLinear

/-!
# A realization on the total space of a principal extension

Descend the operations on the fibre to the total space using
the closed linear representatives. The resulting image algebra
acts freely on the cohomology of the total space.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators.Crossing

variable {S B E : SSet.{0}} {P : Generators} {k : S ⟶ B} {f : E ⟶ B}
  {A : P.Values B} (C : Crossing f A k) (hp : P.Starts 2)

variable {I : Type*} {W : Family B I} {Q : Generators}

include hp in
theorem descent (hr : A.Reduced) (ha : A.FreeOver W) (hw : (W.pull k).Basis)
    (hf : W.LocallyFinite) (s : Simplex 0 ⟶ S) {v : Q.Map P.loop}
    (he : ∀ n, A.surviving.part n = LinearMap.range (v.atDegree n)) :
    ∃ D : Q.Values E, D.Kernel v ∧ D.FreeOver (W.pull f) ∧
      ∀ n x, act C.rho (D.val n x) =
        act (snd S P.loop.space) (P.loop.universal.val n (v.atDegree n x)) := by
  have hi := C.injective hp hr ha hw
  let B := P.loop.universal.pull (snd S P.loop.space)
  have hb (n : ℕ) : Injective (B.val n) :=
    (act_snd_injective s _).comp (P.loop.universal_injective _)
  obtain ⟨D, hd, hd'⟩ := (B.pre v).descend hi
    (A.surviving.range_pull (C.linear_block hp hw.covers) he)
  simp only [Values.pre_val] at hd
  refine ⟨D, Values.of_pull (A := D) (u := v) (B := B) hi hb hd, ?_, ?_⟩
  · have hL : (C.linear hp hw.covers).LocallyFinite := A.surviving.classes_finite
    intro J U hu hi'
    refine D.free_over (W := W.pull f) hf hL ?_ hd' (C.linear_independent hp hw.covers s) U hu hi'
    rw [C.linear_simple hp hw.covers hi]
    exact C.basis hp hw.covers hr ha
  · intro n x
    have h := hd n x
    unfold B at h
    rw [Values.pull_val] at h
    exact h

end Generators.Crossing

end TopologyByExample.CellLike
