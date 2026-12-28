/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import all TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Spaces.PengWuPowers.Simultaneous

/-!
# A colouring of pairs of countable ordinals realising all patterns on pairs

There is a colouring `c` of the pairs of countable ordinals by two colours such that for every
uncountable set `A` of ordinals, every uncountable family `B` of pairwise disjoint pairs and
every pattern `χ` some `α ∈ A` and `{β₀ < β₁} ∈ B` with `α < β₀` satisfy `c(α, β₀) = χ₀` and
`c(α, β₁) = χ₁`. So the avoidance principle in Moore's question on `1 × 2` patterns is refuted
in ZFC.

The colour of `(α, β)` records whether the value at `α` of the column with index `β` in the
construction of Peng and Wu is positive. Those columns come from Moore's oscillation function
and a family of independent angles. Their theorem on simultaneous values, applied to the two unit
vectors of the plane, gives a row and a pair of columns whose values lie in any prescribed open
quadrant.

## References

* J. T. Moore, *A solution to the L space problem*, J. Amer. Math. Soc. 19 (2006).
* Y. Peng and L. Wu, *A Lindelöf group with non-Lindelöf square*, Adv. Math. 325 (2018).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology
open TopologyByExample.PengWuPowers

namespace TopologyByExample.OpenProblems.Resolved.PairPatterns

/-- The colour of a pair: whether the value of the second index's column at the first index is
positive. -/
public noncomputable def colour (a b : OmegaOne) : Bool := decide (0 < column 2 b a)

/-- The half line of a colour. -/
private def side (x : Bool) : Set ℝ := if x then Ioi 0 else Iio 0

private theorem side_open (x : Bool) : IsOpen (side x) := by
  cases x
  · exact isOpen_Iio
  · exact isOpen_Ioi

private theorem side_nonempty (x : Bool) : (side x).Nonempty := by
  cases x
  · exact ⟨-1, by simp [side]⟩
  · exact ⟨1, by simp [side]⟩

private theorem colour_of_side {a b : OmegaOne} {x : Bool} (h : column 2 b a ∈ side x) :
    colour a b = x := by
  cases x
  · exact decide_eq_false (not_lt.mpr (le_of_lt (show column 2 b a < 0 from h)))
  · exact decide_eq_true (show 0 < column 2 b a from h)

/-- The two unit vectors, as vectors of multipliers. -/
private noncomputable def axes : Fin 2 → Fin 2 → coeff := fun j i ↦ if i = j then unit else 0

private theorem sample_axes (j : Fin 2) (a : OmegaOne) :
    sample (axes j) a = Pi.single j 1 := by
  funext i
  by_cases h : i = j
  · subst h
    simp [sample, axes, unit]
  · simp [sample, axes, h]

/-- The colouring realises every pattern on every uncountable set of ordinals and uncountable
family of pairs with distinct first members. -/
public theorem exists_pattern (A : Set OmegaOne) (B : Set (OmegaOne × OmegaOne)) (χ : Bool × Bool)
    (hA : ¬A.Countable) (hB : ¬B.Countable) (hlt : ∀ p ∈ B, p.1 < p.2)
    (hd : ∀ p ∈ B, ∀ q ∈ B, p ≠ q → p.1 ≠ q.1) :
    ∃ a ∈ A, ∃ p ∈ B, a < p.1 ∧ colour a p.1 = χ.1 ∧ colour a p.2 = χ.2 := by
  have ha : CofinalTuples ((fun a (_ : Fin 1) ↦ a) '' A) := by
    intro γ
    by_contra! h
    refine hA ((OmegaOne.countable_Iic γ).mono fun a h' ↦ ?_)
    obtain ⟨_, hi⟩ := h _ (mem_image_of_mem _ h')
    exact hi
  have hb : CofinalTuples ((fun p : OmegaOne × OmegaOne ↦ ![p.1, p.2]) '' B) := by
    intro γ
    by_contra! h
    have hi : InjOn Prod.fst B := fun p hp q hq he ↦ by_contra fun hn ↦ hd p hp q hq hn he
    refine hB (countable_of_injective_of_countable_image hi
      ((OmegaOne.countable_Iic γ).mono ?_))
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨i, hi⟩ := h _ (mem_image_of_mem _ hp)
    fin_cases i
    · exact hi
    · exact (hlt p hp).le.trans hi
  have ho : IsOpen {x : Fin 2 → ℝ | x 0 ∈ side χ.1 ∧ x 1 ∈ side χ.2} :=
    ((side_open _).preimage (continuous_apply 0)).inter
      ((side_open _).preimage (continuous_apply 1))
  obtain ⟨_, ⟨a, hA', rfl⟩, _, ⟨p, hp, rfl⟩, hab, hu⟩ := simultaneous (n := 2) ha hb
    (by rintro _ - i j h; exact absurd h (by omega))
    (by
      rintro _ ⟨p, hp, rfl⟩ i j h
      fin_cases i <;> fin_cases j <;> first | exact absurd h (by decide) | exact hlt p hp)
    axes (fun _ ↦ {x : Fin 2 → ℝ | x 0 ∈ side χ.1 ∧ x 1 ∈ side χ.2}) (fun _ ↦ ho) (by
      intro a _ i
      obtain ⟨x, hx⟩ := side_nonempty χ.1
      obtain ⟨y, hy⟩ := side_nonempty χ.2
      refine ⟨![x, y], ⟨hx, hy⟩, ?_⟩
      have h (j : Fin 2) : (Pi.single j 1 : Fin 2 → ℝ) ∈
          Submodule.span ℝ (range fun j ↦ sample (axes j) (a i)) :=
        Submodule.subset_span ⟨j, sample_axes j _⟩
      have he : (![x, y] : Fin 2 → ℝ) = x • Pi.single 0 1 + y • Pi.single 1 1 := by
        funext i
        fin_cases i <;> simp
      rw [he]
      exact Submodule.add_mem _ (Submodule.smul_mem _ _ (h 0)) (Submodule.smul_mem _ _ (h 1)))
  have hu0 := hu 0
  simp only [sample_axes, mem_ofPred_eq] at hu0
  refine ⟨a, hA', p, hp, hab 0, colour_of_side ?_, colour_of_side ?_⟩
  · simpa using hu0.1
  · simpa using hu0.2

/-- Moore's avoidance principle for `1 × 2` patterns fails in ZFC: the colouring `colour`
realises every pattern on every uncountable set and uncountable family of disjoint pairs. -/
public theorem op1299 : ¬SpmAndArxivSurveys.MoorePfaPairColoringAvoidingPattern := by
  intro h
  obtain ⟨A, B, χ, hA, hB, hlt, hd, h⟩ := h colour
  obtain ⟨a, ha, p, hp, hap, h₁, h₂⟩ := exists_pattern A B χ hA hB hlt
    fun p hp q hq hn ↦ (hd p hp q hq hn).1
  exact (h a ha p hp hap).elim (fun h ↦ h h₁) (fun h ↦ h h₂)

end TopologyByExample.OpenProblems.Resolved.PairPatterns
