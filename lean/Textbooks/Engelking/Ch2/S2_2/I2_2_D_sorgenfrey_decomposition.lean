import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_2.I2_2_4
import Engelking.Ch1.S1_2.I1_2_2

open Set Topology

namespace Engelking

/-- Engelking 2.2.D.sorgenfrey-decomposition. For every point `x` of the Sorgenfrey line and every
neighbourhood `U` of `x`, the Sorgenfrey line is the sum of two subspaces `X₁` and `X₂`, where
`x ∈ X₁ ⊆ U`. The sum is realised by the canonical map, which is the identity on each summand. -/
theorem sorgenfreyLine_exists_sum_decomposition_of_isNbhd (x : SorgenfreyLine)
    (U : Set SorgenfreyLine) (hU : IsNbhd x U) :
    ∃ X₁ X₂ : Set SorgenfreyLine, x ∈ X₁ ∧ X₁ ⊆ U ∧
      ∃ h : (Σ i : Fin 2, ↥(![X₁, X₂] i)) ≃ₜ SorgenfreyLine,
        ∀ (i : Fin 2) (p : ↥(![X₁, X₂] i)), h ⟨i, p⟩ = (p : SorgenfreyLine) := by
  -- Step 1: a basic interval `[x, q[` with `q` rational lies inside `U`. Since `U` is open it is
  -- a union of basic intervals, and one of them contains `x`; its left end is at most `x`.
  obtain ⟨hUopen, hxU⟩ := hU
  obtain ⟨A, hA, hUA⟩ := (isOpen_sorgenfreyLine_iff U).1 hUopen
  have hxA : (show ℝ from x) ∈ ⋃₀ A := by
    rw [← hUA]
    exact hxU
  obtain ⟨B, hBA, hxB⟩ := mem_sUnion.1 hxA
  obtain ⟨a, q, haq, rfl⟩ := hA hBA
  obtain ⟨hax, hxq⟩ := hxB
  have hsub : Ico (α := ℝ) x (q : ℝ) ⊆ (U : Set ℝ) := by
    intro w hw
    rw [hUA]
    exact mem_sUnion.2 ⟨Ico (α := ℝ) a (q : ℝ), hBA, ⟨hax.trans hw.1, hw.2⟩⟩
  -- Step 2: the decomposition is `X₁ = [x, q[` and `X₂ = K \ X₁`.
  have hclopen : @IsClopen SorgenfreyLine _ (Ico (α := ℝ) x (q : ℝ) : Set ℝ) :=
    sorgenfreyBase_isClopen _ ⟨(show ℝ from x), q, hxq, rfl⟩
  refine ⟨(Ico (α := ℝ) x (q : ℝ) : Set ℝ), (Ico (α := ℝ) x (q : ℝ) : Set ℝ)ᶜ, ⟨le_rfl, hxq⟩, hsub,
    ?_⟩
  -- Step 3: the topological sum of an open partition is the space (Proposition 2.2.4).
  refine homeomorph_sigma_subtype_of_isOpen_pairwiseDisjoint_iUnion_eq_univ
    (X := SorgenfreyLine) (S := Fin 2)
    (U := ![(Ico (α := ℝ) x (q : ℝ) : Set ℝ), (Ico (α := ℝ) x (q : ℝ) : Set ℝ)ᶜ])
    ?_ ?_ ?_
  · -- Both summands are open: the first is a basic interval, the second its complement.
    intro i
    fin_cases i
    · exact hclopen.isOpen
    · exact hclopen.isClosed.isOpen_compl
  · -- The two summands are disjoint.
    intro i j hij
    fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · exact disjoint_compl_right
    · exact disjoint_compl_left
    · exact absurd rfl hij
  · -- The summands cover the line.
    refine eq_univ_of_forall fun z => ?_
    by_cases hz : z ∈ (Ico (α := ℝ) x (q : ℝ) : Set ℝ)
    · exact mem_iUnion.2 ⟨0, hz⟩
    · exact mem_iUnion.2 ⟨1, hz⟩

end Engelking
