/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.LiftAlgebra

/-!
# Finite truth tables in a Boolean algebra

Any binary function determined by finitely many tests in a Boolean
algebra belongs to the same algebra. For each accepted pattern take
the product of its literals. These products have disjoint support,
so their sum is the desired function.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Lift

variable {B : Set Potential} {ι : Type*}

theorem BinaryAlgebra.prod_mem (h : BinaryAlgebra B) (s : Finset ι)
    (g : ι → Potential) (hg : ∀ i, g i ∈ B) : ∏ i ∈ s, g i ∈ B := by
  classical
  induction s using Finset.induction_on with
  | empty => rw [Finset.prod_empty]; exact h.const_mem 1
  | @insert i s hi ih =>
    rw [Finset.prod_insert hi]
    exact h.mul_mem (hg i) ih

theorem BinaryAlgebra.sum_mem (h : BinaryAlgebra B) (s : Finset ι)
    (g : ι → Potential) (hg : ∀ i, g i ∈ B) : ∑ i ∈ s, g i ∈ B := by
  classical
  induction s using Finset.induction_on with
  | empty => rw [Finset.sum_empty]; exact h.const_mem 0
  | @insert i s hi ih =>
    rw [Finset.sum_insert hi]
    exact h.add_mem (hg i) ih

variable [Fintype ι]

/-- Record the responses to a finite family of tests. -/
def pattern (g : ι → Potential) (x : Point) (i : ι) : Scalar := g i x

/-- The test for having exactly the given pattern. -/
def term (g : ι → Potential) (p : ι → Scalar) : Potential :=
  ∏ i, (1 + (g i + (fun _ ↦ p i)))

theorem term_one (g : ι → Potential) (x : Point) : term g (pattern g x) x = 1 := by
  rw [term, Finset.prod_apply]
  refine Finset.prod_eq_one fun i _ ↦ ?_
  change 1 + (g i x + g i x) = (1 : Scalar)
  rw [ZModModule.add_self, add_zero]

theorem term_zero (g : ι → Potential) {x : Point} {p : ι → Scalar} (h : p ≠ pattern g x) :
    term g p x = 0 := by
  classical
  obtain ⟨i, hi⟩ : ∃ i, p i ≠ g i x := by
    by_contra! he
    exact h (funext he)
  rw [term, Finset.prod_apply]
  refine Finset.prod_eq_zero (Finset.mem_univ i) ?_
  change 1 + (g i x + p i) = (0 : Scalar)
  rcases bit_cases (g i x) with hg | hg <;> rcases bit_cases (p i) with hp | hp <;>
    simp [hp, hg, ZModModule.add_self] at hi ⊢

omit [Fintype ι] in
theorem BinaryAlgebra.truth_table [Finite ι] (h : BinaryAlgebra B) (g : ι → Potential)
    (hg : ∀ i, g i ∈ B) {f : Potential} (hf : ∀ x y, pattern g x = pattern g y → f x = f y) :
    f ∈ B := by
  classical
  let := Fintype.ofFinite ι
  let Q := pattern g '' {x | f x = 1}
  let s := (Set.toFinite Q).toFinset
  have he : f = ∑ p ∈ s, term g p := by
    funext x
    rw [Finset.sum_apply]
    by_cases hx : pattern g x ∈ s
    · obtain ⟨y, hy, hxy⟩ := (Set.toFinite Q).mem_toFinset.mp hx
      rw [Finset.sum_eq_single_of_mem _ hx (fun _ _ hn ↦ term_zero _ hn), term_one]
      exact (hf x y hxy.symm).trans hy
    · have hn : f x ≠ 1 := fun he ↦ hx ((Set.toFinite Q).mem_toFinset.mpr ⟨x, he, rfl⟩)
      rw [(bit_cases (f x)).resolve_right hn]
      exact (Finset.sum_eq_zero fun p hp ↦ term_zero g (fun e ↦ hx (e ▸ hp))).symm
  rw [he]
  exact h.sum_mem s _ fun p ↦ h.prod_mem Finset.univ _ fun i ↦
    h.add_mem (h.const_mem 1) (h.add_mem (hg i) (h.const_mem (p i)))

end Lift

end TopologyByExample.ConnectedCuts.Boolean
