/-
Copyright (c) 2026 Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman.
All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.FiniteCombinatorics

/-!
# Transport of bounded independence through injective homomorphisms

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/BoundedIndependentMap.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
the unused instance argument `[DecidableEq G]` was removed from
`boundedIndependent_of_image`; no other change.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped BigOperators

namespace TopologyByExample.Wallace
namespace FiniteCombinatorics

noncomputable section

universe u v

/-- Bounded independence is reflected by an injective additive homomorphism. -/
theorem boundedIndependent_of_image
    {G : Type u} {H : Type v} [AddCommGroup G] [AddCommGroup H]
    [DecidableEq H]
    (f : G →+ H) (hf : Function.Injective f)
    {M : ℕ} {X : Finset G}
    (himage : BoundedIndependent M (X.image f)) :
    BoundedIndependent M X := by
  classical
  intro c hc hsum x hx
  let d : H → ℤ := fun y ↦ c (Function.invFun f y)
  have hinv (z : G) : Function.invFun f (f z) = z :=
    Function.leftInverse_invFun hf z
  have hd (y : H) (hy : y ∈ X.image f) : Int.natAbs (d y) ≤ M := by
    obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hy
    simpa [d, hinv] using hc z hz
  have hsumImage : ∑ y ∈ X.image f, d y • y = 0 := by
    rw [Finset.sum_image]
    · calc
        ∑ z ∈ X, d (f z) • f z = f (∑ z ∈ X, c z • z) := by
          rw [map_sum]
          apply Finset.sum_congr rfl
          intro z hz
          simp only [map_zsmul, d, hinv]
        _ = 0 := by rw [hsum, map_zero]
    · exact hf.injOn
  have hzero := himage d hd hsumImage (f x) (Finset.mem_image_of_mem f hx)
  simpa [d, hinv] using hzero

end

end FiniteCombinatorics
end TopologyByExample.Wallace
