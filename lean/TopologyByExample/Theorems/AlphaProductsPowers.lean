/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsBound
public import TopologyByExample.Theorems.AlphaProductsHalf
public import TopologyByExample.Operators.CountablePower

/-!
# The α-properties of powers

For a power with at least two coordinates α₁.₅ is equivalent to α₁. More
generally, if a nonempty product separates the two properties, exactly one
factor does so and the product of the remaining factors has no nontrivial
convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.Alpha

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]
  {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]

/-- The alternative to α₁ allowed by α₁.₅ on a nonempty product. -/
theorem half_pi_iff [Nonempty (∀ i, Y i)] : Space .half (∀ i, Y i) ↔
    Space .one (∀ i, Y i) ∨ ∃ i, Space .half (Y i) ∧
      ¬HasNontrivialConvergentSequence (∀ j : {j // j ≠ i}, Y j.val) := by
  classical
  constructor
  · intro h
    by_cases ht : ∀ i, Space .one (Y i)
    · exact .inl (one_pi_of_small (small_of_four_pi (three_four (two_three (half_two h)))) ht)
    push Not at ht
    obtain ⟨i, hi⟩ := ht
    exact .inr ⟨i, of_pi h i, fun hs ↦ hi
      (one_of_half_prod ((space_iff (Homeomorph.piSplitAt i Y)).mp h) hs)⟩
  rintro (h | ⟨i, h, hs⟩)
  · exact one_half h
  exact (space_iff (Homeomorph.piSplitAt i Y)).mpr (half_prod_of_no_sequence h hs)

/-- On any power with at least two coordinates, α₁.₅ gives α₁. -/
theorem half_power_iff [Nontrivial I] : Space .half (I → X) ↔ Space .one (I → X) := by
  refine ⟨fun h ↦ ?_, one_half⟩
  rcases isEmpty_or_nonempty X with he | he
  · exact ⟨fun x ↦ isEmptyElim (x (Classical.arbitrary I))⟩
  rcases (half_pi_iff (Y := fun _ : I ↦ X)).mp h with ho | ⟨i, -, hs⟩
  · exact ho
  refine one_pi_of_small (small_of_four_pi (three_four (two_three (half_two h)))) ?_
  intro _
  apply of_no_sequence
  rintro ⟨s, x, hi, ht⟩
  obtain ⟨j, hj⟩ := exists_ne i
  exact hs ⟨fun n _ ↦ s n, fun _ ↦ x, fun _ _ he ↦ hi (congrFun he ⟨j, hj⟩),
    tendsto_pi_nhds.mpr fun _ ↦ ht⟩

/-- The countable power preserves and reflects α₁. -/
theorem one_power_nat_iff : Space .one (ℕ → X) ↔ Space .one X :=
  ⟨fun _ ↦ of_embedding isEmbedding_const_pi_nat, fun h ↦ one_pi fun _ ↦ h⟩

/-- The countable power has α₁.₅ exactly when the base has α₁. -/
theorem half_power_nat_iff : Space .half (ℕ → X) ↔ Space .one X :=
  half_power_iff.trans one_power_nat_iff

/-- The countable power preserves and reflects α₂. -/
theorem two_power_nat_iff : Space .two (ℕ → X) ↔ Space .two X :=
  ⟨fun _ ↦ of_embedding isEmbedding_const_pi_nat, fun h ↦ two_pi fun _ ↦ h⟩

/-- The countable power preserves and reflects α₃. -/
theorem three_power_nat_iff : Space .three (ℕ → X) ↔ Space .three X :=
  ⟨fun _ ↦ of_embedding isEmbedding_const_pi_nat, fun h ↦ three_pi fun _ ↦ h⟩

/-- The countable power reflects α₄. -/
theorem four_of_power_nat (h : Space .four (ℕ → X)) : Space .four X :=
  of_embedding isEmbedding_const_pi_nat

/-- Projection to a nonempty factor has a section which is an embedding. -/
theorem of_prod_left {k : Kind} [Nonempty Z] (h : Space k (X × Z)) : Space k X :=
  of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Z))

/-- The square embeds as sequences constant from the second term on. -/
theorem not_four_power_of_square (hn : ¬Space .four (X × X)) : ¬Space .four (ℕ → X) := by
  intro h
  let f (z : X × X) (n : ℕ) := if n = 0 then z.1 else z.2
  have hc : Continuous f := continuous_pi fun n ↦ by
    by_cases hn : n = 0
    · simpa only [f, ite_eq_left hn] using
        (continuous_fst : Continuous (Prod.fst : X × X → X))
    simpa only [f, ite_eq_right hn] using
      (continuous_snd : Continuous (Prod.snd : X × X → X))
  have he : IsEmbedding f :=
    ⟨.of_comp hc ((continuous_apply 0).prodMk (continuous_apply 1)) IsInducing.id,
      fun _ _ e ↦ Prod.ext (congrFun e 0) (congrFun e 1)⟩
  exact hn (of_embedding he)

end TopologyByExample.Alpha
