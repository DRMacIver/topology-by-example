/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# A diagonal obstruction to the Tukey equivalence in Pearl D16

The issue 46 disposition notes the obstruction from bounded countable subsets of ω₂.
For each natural number n, functions whose image has first coordinate n have bounded
values at n. Otherwise a sequence of their images would be bounded in the product
despite the original sequence being unbounded. Diagonalising against these bounds
contradicts the proposed map.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PearlTukeyDiagonal

/-- TBE-OP-3716. The antecedent is impossible for the pointwise order. -/
public theorem proved :
    PearlTopologyProceedings1.PearlD16TukeyEquivOmegaOmegaTwoImpliesBoxPara := by
  rintro ⟨_, T, hT⟩
  exfalso
  have hbound (n : ℕ) : ∃ m : ℕ, ∀ x, (T x).1 = n → x n < m := by
    by_contra! h
    choose f hf hk using h
    let ord : ℕ → Ordinal.{0} := fun k ↦ (T (f k)).2.val
    have hcof : #ℕ < (Ordinal.omega 2 : Ordinal.{0}).cof := by
      rw [show (2 : Ordinal.{0}) = 1 + 1 from one_add_one_eq_two.symm,
        cof_omega_add_one, mk_nat, aleph0_lt_aleph]
      positivity
    have hsup := Ordinal.iSup_lt_of_lt_cof (f := ord) hcof (fun k ↦ (T (f k)).2.property)
    obtain ⟨g, hg⟩ := hT (n, ⟨⨆ k, ord k, hsup⟩)
    have hle (k : ℕ) : k ≤ g n :=
      (hk k).trans (hg (f k) ⟨(hf k).le, le_ciSup (f := ord)
        ⟨Ordinal.omega 2, Set.forall_mem_range.mpr fun i ↦ (T (f i)).2.property.le⟩ k⟩ n)
    exact Nat.not_succ_le_self _ (hle (g n + 1))
  choose d hd using hbound
  exact (lt_irrefl _) (hd (T d).1 d rfl)

end TopologyByExample.OpenProblems.Resolved.PearlTukeyDiagonal
