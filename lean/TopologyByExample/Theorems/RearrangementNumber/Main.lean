/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues, David R. MacIver
-/
module

public import TopologyByExample.Theorems.RearrangementNumber.CategoryBound
public import TopologyByExample.Theorems.RearrangementNumber.RiemannBaire

/-!
# The uniformity of the meagre ideal is at most the rearrangement number

Both cardinals have their literal definitions: `nonM` uses nonmeagre subsets
of the real line, and `rr` uses rearranging families of permutations of ℕ.
All preceding construction and category lemmas have been proved over mathlib.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Main.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.RearrangementNumber

/-- The defining minimum of the rearrangement number has an actual witness. -/
theorem exists_rearranging_family_of_cardinal_rr :
    ∃ P : Set (Equiv.Perm ℕ), IsRearranging P ∧ #P = rr := by
  have hnonempty : {κ : Cardinal |
      ∃ P : Set (Equiv.Perm ℕ), IsRearranging P ∧ #P = κ}.Nonempty :=
    ⟨#(Set.univ : Set (Equiv.Perm ℕ)), Set.univ, isRearranging_univ, rfl⟩
  exact csInf_mem hnonempty

/-- The uniformity of the meagre ideal on the real line is at most the
rearrangement number. There are no additional hypotheses. -/
theorem nonM_le_rr : nonM ≤ rr := by
  obtain ⟨P, hP, hcard⟩ := exists_rearranging_family_of_cardinal_rr
  exact (nonM_le_cardinal_of_isRearranging hP).trans_eq hcard

end TopologyByExample.RearrangementNumber
