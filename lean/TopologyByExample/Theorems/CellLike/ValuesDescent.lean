/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ValuesKernel

/-!
# Descent along a map injective in cohomology

When a basis of the subspace spanned by a realization consists
of restrictions, so does each generator. Choose preimages and
extend to all operations. Injectivity identifies the spans and
detects all the relations in the descended realization.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X Y : SSet.{0}} {I : Type*} {g : Y ⟶ X}

theorem Family.independent_of_pull {U : Family X I} {n : ℕ}
    (h : (U.pull g).Independent n) : U.Independent n := by
  intro s hs e
  exact h hs (by rw [U.total_pull, e, map_zero])

namespace Generators.Values

variable {P : Generators} {U : Family X I} (B : P.Values Y)

theorem descend (hg : Injective (act g))
    (h : ∀ n, (U.pull g).span n = LinearMap.range (B.val n)) :
    ∃ A : P.Values X, (∀ n x, act g (A.val n x) = B.val n x) ∧
      ∀ n, U.span n = LinearMap.range (A.val n) := by
  have ht (n : ℕ) (x : P.V n) : ∃ y ∈ U.span n, act g y = B.val n x := by
    rw [← Family.span_pull, h]
    exact ⟨x, rfl⟩
  choose v hv he using fun i ↦ ht (P.deg i) (P.gen i)
  let A := of P v
  have ha (i : P.I) : Pure (P.deg i) (v i).val := U.span_pure (hv i)
  have hgen (i : P.I) : (A.pull g).gen.val i = B.gen.val i := by
    change act g (A.gen.val i) = _
    rw [show A.gen.val i = v i from of_gen _ ha i]
    exact he i
  have hA (n : ℕ) (x : P.V n) : act g (A.val n x) = B.val n x := gen_ext hgen x
  refine ⟨A, hA, fun n ↦ ?_⟩
  ext z
  constructor
  · intro hz
    have h' : act g z ∈ (U.pull g).span n := (U.span_pull g).mpr ⟨z, hz, rfl⟩
    rw [h] at h'
    obtain ⟨x, hx⟩ := h'
    exact ⟨x, hg ((hA n x).trans hx)⟩
  · rintro ⟨x, rfl⟩
    obtain ⟨y, hy, ey⟩ := ht n x
    rwa [hg ((hA n x).trans ey.symm)]

end Generators.Values

namespace Generators.Block

variable {P Q : Generators} (U : P.Block) {V : Family X U.Index} {u : Q.Map P}
  {B : P.Values Y}

theorem range_pull (h : V.pull g = U.family B)
    (he : ∀ n, U.part n = LinearMap.range (u.atDegree n)) (n : ℕ) :
    (V.pull g).span n = LinearMap.range ((B.pre u).val n) := by
  rw [h, U.span, he, ← LinearMap.range_comp]
  rfl

end Generators.Block

end TopologyByExample.CellLike
