/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.BasedValues

/-!
# Lifting reduced realizations in projective cohomology

The homogeneous classes of the degree-one classifier are
multiples of powers of its fundamental class. Reduced
realizations correspond to compatible linear functionals via
these coefficients. Apply the functional lifting theorem.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Generators

namespace Generators.Functional

variable {P : Generators}

theorem mono_pure (p : ℕ) (r : F) : Pure p (mono p r).val := by
  rcases F_cases r with rfl | rfl
  · rw [map_zero]
    exact fun _ _ ↦ rfl
  · rw [mono_apply, one_smul]
    exact power_pure _

/-- Realization given by coefficient functionals. -/
def values (f : P.Functional) : P.Values (Space 1) where
  val n := (mono n).comp (f.form n)
  pure n _ := mono_pure n _
  natural a x := f.natural a x

theorem values_val (f : P.Functional) (n : ℕ) (x : P.V n) :
    f.values.val n x = mono n (f.form n x) := rfl

theorem based (f : P.Functional) : f.values.Based := fun x ↦ by
  rw [values_val, f.zero, map_zero]

theorem coefficient (A : P.Values (Space 1)) (n : ℕ) (x : P.V n) :
    ∃ r, mono n r = A.val n x := by
  rcases Space.projective_scalar n _ (A.pure n x) with h | h
  · exact ⟨0, (map_zero _).trans h.symm⟩
  · exact ⟨1, by rw [mono_apply, one_smul, h]⟩

theorem represent (A : P.Values (Space 1)) (ha : A.Based) :
    ∃ f : P.Functional, ∀ n x, mono n (f.form n x) = A.val n x := by
  choose c hc using coefficient A
  let forms : P.Forms := fun n ↦
    { toFun := c n
      map_add' := fun x y ↦ mono_injective n (by rw [hc, map_add, map_add, hc, hc])
      map_smul' := fun r x ↦ mono_injective n (by
        rw [hc, map_smul, map_smul, hc, RingHom.id_apply]) }
  have hf (n : ℕ) (x : P.V n) : mono n (forms n x) = A.val n x := hc n x
  refine ⟨⟨forms, ?_, ?_⟩, hf⟩
  · intro x
    exact mono_injective _ (by rw [hf, ha x, map_zero])
  · intro p j x
    exact mono_injective _ (by rw [hf, ← mono_square, hf, A.natural])

end Generators.Functional

theorem Space.projective_resolves : Resolves (Space 1) := by
  intro D hd i A ha hk
  obtain ⟨f, hf⟩ := Functional.represent A ha
  have ht : Kills f (D.delta (i + 1)) := by
    intro p x
    exact Functional.mono_injective p (by rw [hf, hk p x, map_zero])
  obtain ⟨g, hg⟩ := Functional.lift (hd i) ht
  exact ⟨g.values, g.based, fun n x ↦ by rw [Functional.values_val, hg, hf]⟩

end TopologyByExample.CellLike
