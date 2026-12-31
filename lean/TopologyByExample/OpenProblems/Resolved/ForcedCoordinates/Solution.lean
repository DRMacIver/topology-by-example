/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ForcedCoordinates.Function
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# An ω-narrow topologizable group admitting no ℝ-factorizable topology

A homomorphism through which the test factors has to retain a noncommuting
pair at every index. Elements at different indices commute. Neighborhoods
witnessing noncommutation would now require uncountably many different
basic open sets in the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.ForcedCoordinates

theorem cross {i j : OmegaOne} (h : i ≠ j) :
    put i a * put j b = put j b * put i a := by
  apply Prod.ext
  · simp [put]
  funext k
  by_cases he : k = i
  · simp [put, he, Pi.mulSingle_eq_of_ne h]
  simp [put, Pi.mulSingle_eq_of_ne he]

theorem retained {H : Type} [Group H] (π : G →* H) (f : H → ℝ)
    (hf : ∀ x, test x = f (π x)) (i : OmegaOne) :
    π (put i a) * π (put i b) ≠ π (put i b) * π (put i a) := by
  intro h
  have hb : put i b * put i b = 1 := by
    rw [← put_mul, show b * b = 1 by decide]
    simp [put]
  have he : π (put i (b * a * b)) = π (put i a) := by
    rw [put_mul, put_mul, map_mul, map_mul, ← h, mul_assoc, ← map_mul, hb, map_one, mul_one]
  let x := translate (Finsupp.single i 1)
  have he' : test (x * put i (b * a * b)) = test (x * put i a) := by
    rw [hf, hf, map_mul, map_mul, he]
  have h₁ : b * a * b * a * (b * a * b)⁻¹ ≠ a := by decide
  rw [test_single, test_single, ite_eq_right h₁, ite_eq_left (mul_inv_cancel_right a a)] at he'
  exact one_ne_zero he'

theorem obstruction {H : Type} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [T2Space H] [SecondCountableTopology H]
    (π : G →* H) (f : H → ℝ) (hf : ∀ x, test x = f (π x)) : False := by
  obtain ⟨B, hc, -, hB⟩ := exists_countable_basis H
  let U (i : OmegaOne) := {x : H | x * π (put i b) ≠ π (put i b) * x}
  have hu (i) : IsOpen (U i) := isOpen_ne_fun (by fun_prop) (by fun_prop)
  choose V hv he hs using fun i ↦ hB.exists_subset_of_mem_open (retained π f hf i) (hu i)
  have hi : Function.Injective V := by
    intro i j e
    by_contra hn
    have h := hs j (e ▸ he i : π (put i a) ∈ V j)
    exact h (by rw [← map_mul, ← map_mul, cross hn])
  exact not_countable (α := OmegaOne)
    (countable_univ_iff.mp ((hc.mono (range_subset_iff.mpr hv)).preimage hi
      |>.mono fun i _ ↦ show V i ∈ range V from mem_range_self i))

/-- TBE-OP-2377 has a negative answer. -/
theorem op2377 :
    ¬ ArhangelskiiTkachenkoGroups2.OmegaNarrowAdmittingGroupAdmitsRFactorizableTopology := by
  intro h
  obtain ⟨t, ht, hh, hr⟩ := h G admits
  let := t
  obtain ⟨H, _, _, π, f, _, _, _, -, -, -, hf⟩ := hr test (cont t)
  exact obstruction π f hf

assert_standard_axioms op2377

end TopologyByExample.OpenProblems.Resolved.ForcedCoordinates
