/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerFreshPoints
public import Mathlib.Data.Rat.Denumerable

/-!
# Actual disjoint dense families of regular Cantor coordinates

The strip construction uses countably many disjoint dense rows of Cantor
coordinates, all avoiding the countable set of one-sided isolated coordinates.
A separate bijective rational enumeration supplies distinct dense row heights.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Conj5CantorCenters

open MillerPlane

/-- A countable forbidden set cannot cover any nonempty open Cantor window. -/
theorem exists_cantor_point_avoiding_countable {F U : Set cantorSet}
    (hF : F.Countable) (hU : IsOpen U) (hUn : U.Nonempty) : ∃ x ∈ U, x ∉ F := by
  by_contra h
  push Not at h
  have hc : U.Countable := hF.mono h
  have hb : #U ≤ ℵ₀ := mk_le_aleph0_iff.mpr hc.to_subtype
  rw [cardinal_open_cantor hU hUn] at hb
  exact aleph0_lt_continuum.not_ge hb

/-- There are pairwise disjoint dense rows of coordinates with two-sided Cantor accumulation. -/
theorem exists_centerFamily :
    ∃ b : ℕ × ℕ → cantorSet, Function.Injective b ∧
      (∀ row, DenseRange (fun n ↦ b (row, n))) ∧
      ∀ p, b p ∉ exceptionalCoordinates := by
  let : Nonempty cantorSet := ⟨cantorSetHomeomorphNatToBool.symm (fun _ ↦ false)⟩
  obtain ⟨U, hU, _, _⟩ := (isBasis_countableBasis cantorSet).exists_nonempty_subset
    (Set.univ_nonempty : (univ : Set cantorSet).Nonempty) isOpen_univ
  let : Nonempty (countableBasis cantorSet) := ⟨⟨U, hU⟩⟩
  obtain ⟨basis, hbasis⟩ := exists_surjective_nat (countableBasis cantorSet)
  have step (n : ℕ) (old : ∀ m, m < n → cantorSet) :
      ∃ p ∈ (basis (Nat.unpair n).2).val, p ∉ exceptionalCoordinates ∧
        ∀ m (hm : m < n), p ≠ old m hm := by
    obtain ⟨p, hp, hpF⟩ := exists_cantor_point_avoiding_countable
      (countable_exceptionalCoordinates.union
        (countable_range (fun m : Iio n ↦ old m.val m.property)))
      (isOpen_of_mem_countableBasis (basis (Nat.unpair n).2).property)
      (nonempty_of_mem_countableBasis (basis (Nat.unpair n).2).property)
    refine ⟨p, hp, fun h ↦ hpF (Or.inl h), ?_⟩
    intro m hm he
    exact hpF (Or.inr ⟨⟨m, hm⟩, he.symm⟩)
  let f : ℕ → cantorSet := Nat.lt_wfRel.wf.fix fun n old ↦ (step n old).choose
  have hf (n : ℕ) : f n ∈ (basis (Nat.unpair n).2).val ∧
      f n ∉ exceptionalCoordinates ∧ ∀ m < n, f n ≠ f m := by
    have he : f n = (step n (fun m _ ↦ f m)).choose := WellFounded.fix_eq _ _ n
    rw [he]
    exact (step n (fun m _ ↦ f m)).choose_spec
  have hfi : Function.Injective f := by
    intro m n he
    rcases lt_trichotomy m n with hlt | heq | hlt
    · exact ((hf n).2.2 m hlt he.symm).elim
    · exact heq
    · exact ((hf m).2.2 n hlt he).elim
  let b (p : ℕ × ℕ) := f (Nat.pair p.1 p.2)
  refine ⟨b, ?_, ?_, fun p ↦ (hf _).2.1⟩
  · intro p q he
    have hpq := congrArg Nat.unpair (hfi he)
    simpa using hpq
  · intro row
    apply (isBasis_countableBasis cantorSet).dense_iff.mpr
    intro V hV _
    obtain ⟨n, hn⟩ := hbasis ⟨V, hV⟩
    refine ⟨b (row, n), ?_, mem_range_self n⟩
    simpa [b, hn] using (hf (Nat.pair row n)).1

/-- The chosen two-dimensional family of strip coordinates. -/
def centerFamily : ℕ × ℕ → cantorSet := exists_centerFamily.choose

/-- No two entries of the coordinate family coincide. -/
theorem centerFamily_injective : Function.Injective centerFamily :=
  exists_centerFamily.choose_spec.1

/-- Every row of the chosen family is dense in the Cantor set. -/
theorem centerFamily_dense_row (row : ℕ) : DenseRange (fun n ↦ centerFamily (row, n)) :=
  exists_centerFamily.choose_spec.2.1 row

/-- Every chosen coordinate accumulates from both sides within Cantor space. -/
theorem centerFamily_regular (p : ℕ × ℕ) : centerFamily p ∉ exceptionalCoordinates :=
  exists_centerFamily.choose_spec.2.2 p

/-- A bijective enumeration of rational row heights as real numbers. -/
def rowHeight (n : ℕ) : ℝ := ((Denumerable.eqv ℚ).symm n : ℚ)

/-- The rational row heights are distinct. -/
theorem rowHeight_injective : Function.Injective rowHeight :=
  Rat.cast_injective.comp (Denumerable.eqv ℚ).symm.injective

/-- The chosen heights enumerate exactly the rational points of the real line. -/
theorem range_rowHeight : range rowHeight = range ((↑) : ℚ → ℝ) := by
  ext x
  constructor
  · rintro ⟨n, rfl⟩
    exact ⟨(Denumerable.eqv ℚ).symm n, rfl⟩
  · rintro ⟨q, rfl⟩
    exact ⟨Denumerable.eqv ℚ q, by simp [rowHeight]⟩

/-- The row heights are dense in the real line. -/
theorem rowHeight_dense : DenseRange rowHeight := by
  change Dense (range rowHeight)
  rw [range_rowHeight]
  exact Rat.denseRange_cast

end TopologyByExample.Conj5CantorCenters
