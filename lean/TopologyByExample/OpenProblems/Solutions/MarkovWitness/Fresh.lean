/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.MarkovWitness.RowGroup

/-!
# Involutions commuting with finitely many prescribed elements

Choose a row outside the vector supports of the given elements. In that row choose a
column outside their finitely many remaining supports. The corresponding involution
commutes with all of them.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.MarkovWitness
noncomputable section

/-- The finite set of rows used by the grid vector. -/
def rows (x : G) : Finset ℕ := x.p.1.support.image Prod.fst

theorem coc_a_left_zero (x : G) (i : I) (hr : i.1 ∉ rows x) :
    coc (a i).p x.p = 0 := by
  classical
  simp only [coc, kernel, a, Finsupp.bilinearCombination_apply, Finsupp.linearCombination_single,
    one_smul, Pi.zero_apply, Finsupp.zero_apply]
  rw [Finsupp.linearCombination_apply, Finsupp.sum]
  apply Finset.sum_eq_zero
  intro j hj
  have hne : i.1 ≠ j.1 := fun he => hr (Finset.mem_image.mpr ⟨j, hj, he.symm⟩)
  simp [triangular, hne]

theorem coc_a_right_zero (x : G) (i : I) (hr : i.1 ∉ rows x)
    (ht : i.2 ∉ (x.p.2 i.1).support) : coc x.p (a i).p = 0 := by
  classical
  simp only [coc, kernel, a, Finsupp.bilinearCombination_apply, Finsupp.linearCombination_single,
    one_smul, Pi.add_apply, Finsupp.notMem_support_iff.mp ht, add_zero]
  rw [Finsupp.linearCombination_apply, Finsupp.sum, Finset.sum_apply]
  apply Finset.sum_eq_zero
  intro j hj
  have hne : j.1 ≠ i.1 := fun he => hr (Finset.mem_image.mpr ⟨j, hj, he⟩)
  simp [triangular, hne]

theorem fresh (F : Finset G) : ∃ b ∈ A, b * b = 1 ∧ b ∉ F ∧ ∀ g ∈ F, Commute b g := by
  classical
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (F.biUnion rows)
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset (F.biUnion fun g => (g.p.2 n).support)
  have hr : ∀ g ∈ F, n ∉ rows g := fun g hg h => hn (Finset.mem_biUnion.mpr ⟨g, hg, h⟩)
  refine ⟨a (n, j), ⟨(n, j), rfl⟩, a_invol _, ?_, ?_⟩
  · intro h
    apply hr _ h
    simp [rows, a]
  · intro g hg
    have ht : j ∉ (g.p.2 n).support := fun h => hj (Finset.mem_biUnion.mpr ⟨g, hg, h⟩)
    apply G.ext
    · simp [add_comm]
    · rw [mul_z, mul_z, coc_a_left_zero _ _ (hr _ hg), coc_a_right_zero _ _ (hr _ hg) ht]; abel

end
end TopologyByExample.OpenProblems.Solutions.MarkovWitness
