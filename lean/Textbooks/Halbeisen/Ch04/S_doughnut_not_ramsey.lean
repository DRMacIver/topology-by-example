/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04
import Halbeisen.Ch04.S_infinite_colouring_no_homogeneous

/-!
# Halbeisen 4.S.doughnut_not_ramsey: families with the doughnut property but not the Ramsey property

The remark, which follows the definitions of the Ramsey property and the doughnut property, says that
under the Axiom of Choice there are families `𝒜 ⊆ [ω]^ω` with the doughnut property that do not have the
Ramsey property. The remark is stated without a proof, and it refers to the example given above it.
The one claim of the item is this existence statement, and it is stated here as the existence of such a
family in `Set (Set ℕ)`, with `HasDoughnutProperty` and `¬ HasRamseyProperty` from the chapter glossary.
Lean's logic includes choice, so the existence claim is stated without any extra hypothesis.

Not formalized: the item does not add any further claim, so no deferred parts are recorded. The
example that the remark refers to is not restated as a separate statement here.

No degenerate-case hypothesis is added, and no local definition is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- In `Fin 2`, a value other than `0` is `1`. -/
private theorem fin2_eq_one_of_ne_zero {u : Fin 2} (h : u ≠ 0) : u = 1 := by
  fin_cases u <;> simp_all

/-- Halbeisen 4.S.doughnut_not_ramsey. There is a family `𝒜 ⊆ [ω]^ω` which has the doughnut property
but does not have the Ramsey property. -/
theorem exists_doughnut_property_without_ramsey_property :
    ∃ 𝒜 : Set (Set ℕ), 𝒜 ⊆ infSubsets (univ : Set ℕ) ∧ HasDoughnutProperty 𝒜 ∧ ¬ HasRamseyProperty 𝒜 := by
  obtain ⟨π, hπ⟩ := exists_colouring_no_infinite_homogeneous
  -- the family: the infinite sets avoiding `0` to which the colouring `π` gives the colour `1`
  set 𝒜 : Set (Set ℕ) := {x | x ∈ infSubsets (univ : Set ℕ) ∧ (0 : ℕ) ∉ x ∧ π x = 1} with h𝒜
  have hmem : ∀ x : Set ℕ, x ∈ 𝒜 ↔ x.Infinite ∧ (0 : ℕ) ∉ x ∧ π x = 1 := by
    intro x
    rw [h𝒜, mem_ofPred_eq, mem_infSubsets_nat]
    exact ⟨fun hx => ⟨hx.1.2, hx.2.1, hx.2.2⟩, fun hx => ⟨⟨subset_univ _, hx.1⟩, hx.2.1, hx.2.2⟩⟩
  refine ⟨𝒜, fun x hx => ?_, ?_, ?_⟩
  · rw [hmem] at hx
    exact (mem_infSubsets_nat univ x).2 ⟨subset_univ _, hx.1⟩
  · -- the doughnut `[{0}, ω]^ω` consists of sets containing `0`, so it misses the family
    refine ⟨{0}, univ, ⟨subset_univ _, Infinite.sdiff infinite_univ (finite_singleton 0)⟩, Or.inr ?_⟩
    refine eq_empty_iff_forall_notMem.2 fun x hx => ?_
    obtain ⟨hd, hA⟩ := hx
    rw [mem_doughnut_iff] at hd
    rw [hmem] at hA
    exact hA.2.1 (hd.2.1 (mem_singleton 0))
  · rintro ⟨h, hh, c, hc⟩
    have hhinf : h.Infinite := ((mem_infSubsets_nat univ h).1 hh).2
    -- the infinite set `h \ {0}` avoids `0` and lies inside `h`
    have hh' : (h \ {0}).Infinite := hhinf.sdiff (finite_singleton 0)
    have hsub : h \ {0} ⊆ h := sdiff_subset
    -- by the choice of `π`, the infinite subsets of `h \ {0}` take both colours under `π`
    have hone : ∃ y ∈ infSubsets (h \ {0}), π y ≠ 0 := by
      by_contra hne
      exact hπ (h \ {0}) hh' ⟨0, fun y hy => by_contra fun h0 => hne ⟨y, hy, h0⟩⟩
    have hzero : ∃ y ∈ infSubsets (h \ {0}), π y ≠ 1 := by
      by_contra hne
      exact hπ (h \ {0}) hh' ⟨1, fun y hy => by_contra fun h1 => hne ⟨y, hy, h1⟩⟩
    obtain ⟨y1, hy1, hy1ne⟩ := hone
    obtain ⟨y0, hy0, hy0ne⟩ := hzero
    rw [mem_infSubsets_nat] at hy1 hy0
    have hy1h : y1 ∈ infSubsets h := (mem_infSubsets_nat h y1).2 ⟨hy1.1.trans hsub, hy1.2⟩
    have hy0h : y0 ∈ infSubsets h := (mem_infSubsets_nat h y0).2 ⟨hy0.1.trans hsub, hy0.2⟩
    have hy1zero : (0 : ℕ) ∉ y1 := fun h0 => (hy1.1 h0).2 rfl
    have hy0zero : (0 : ℕ) ∉ y0 := fun h0 => (hy0.1 h0).2 rfl
    have hm1 : y1 ∈ 𝒜 := (hmem y1).2 ⟨hy1.2, hy1zero, fin2_eq_one_of_ne_zero hy1ne⟩
    have hn0 : y0 ∉ 𝒜 := fun hm => hy0ne ((hmem y0).1 hm).2.2
    have e1 : ramseyColouring 𝒜 y1 = 1 := (ramseyColouring_eq_one_iff 𝒜 y1).2 hm1
    have e0 : ramseyColouring 𝒜 y0 = 0 := (ramseyColouring_eq_zero_iff 𝒜 y0).2 hn0
    have hc1 : ramseyColouring 𝒜 y1 = c := hc y1 hy1h
    have hc0 : ramseyColouring 𝒜 y0 = c := hc y0 hy0h
    have h10 : (1 : Fin 2) = 0 := by rw [← e1, hc1, ← e0, hc0]
    exact absurd h10 (by decide)

end Halbeisen
