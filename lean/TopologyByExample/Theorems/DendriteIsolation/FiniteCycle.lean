/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Dynamics.PeriodicPts.Lemmas
public import Mathlib.Data.Set.Function

/-!
# Periodic return under surjectivity on a finite subset

A map whose image of a finite subset contains that subset has a positive
iterate fixing it pointwise. Use a section and periodicity of finite
permutations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.DendriteIsolation

/-- If the image of a finite set contains it then a positive iterate of
the map fixes that set pointwise. -/
theorem return_on_finite {X : Type*} {A : Set X} {f : X → X}
    (ha : A.Finite) (hf : SurjOn f A A) : ∃ n : ℕ, ∀ x ∈ A, f^[n+1] x = x := by
  classical
  let _ := ha.fintype
  choose g hg using fun x : A ↦ show ∃ y : A, f y.val = x.val by
    obtain ⟨y, hy, he⟩ := hf x.property
    exact ⟨⟨y, hy⟩, he⟩
  have hi : Injective g := fun x y he ↦ Subtype.ext ((hg x).symm.trans
    ((congrArg (fun z : A ↦ f z.val) he).trans (hg y)))
  have he (n) (x : A) : f^[n] (g^[n] x).val = x.val := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [iterate_succ_apply, iterate_succ_apply' g, hg]
      exact ih
  have hp := injective_iff_iterate_factorial_card_eq_id.mp hi
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.factorial_pos (Fintype.card A)).ne'
  rw [hn] at hp
  refine ⟨n, fun x hx ↦ ?_⟩
  have hx' := he (n+1) ⟨x, hx⟩
  rwa [hp] at hx'

end TopologyByExample.DendriteIsolation
