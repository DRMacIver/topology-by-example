/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.Labels
public import TopologyByExample.Theorems.Transversal.Product.Coordinates
public import TopologyByExample.Theorems.Transversal.Product.WithoutSequence

/-!
# The full transversal dichotomy on nonempty products

The ordinary dichotomy is necessary in both factors. In a factor opposite
a convergent sequence of distinct points the test must allow all patterns
of overlap. These requirements suffice.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The unrestricted full dichotomy is equivalent to the two unrestricted
factor conditions on a nonempty product. -/
theorem unrestrictedFull_prod_iff [Nonempty X] [Nonempty Y] :
    UnrestrictedFullTransversalDichotomy (X × Y) ↔
      UnrestrictedFullTransversalDichotomy X ∧ UnrestrictedFullTransversalDichotomy Y :=
  ⟨fun h ↦ ⟨h.of_inducing (isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing,
    h.of_inducing (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing⟩,
    fun h ↦ h.1.prod h.2⟩

/-- Exact criterion for the full transversal dichotomy of a nonempty binary product. -/
theorem full_prod_iff [Nonempty X] [Nonempty Y] :
    FullTransversalDichotomy (X × Y) ↔
      FullTransversalDichotomy X ∧ FullTransversalDichotomy Y ∧
      (HasNontrivialConvergentSequence Y → UnrestrictedFullTransversalDichotomy X) ∧
      (HasNontrivialConvergentSequence X → UnrestrictedFullTransversalDichotomy Y) := by
  have hc := fullTransversalDichotomy_iff (Homeomorph.prodComm X Y)
  constructor
  · intro h
    exact ⟨h.of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
      h.of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X)),
      h.unrestricted_of_prod, (hc.mp h).unrestricted_of_prod⟩
  rintro ⟨hx, hy, h₁, h₂⟩
  by_cases hY : HasNontrivialConvergentSequence Y
  · by_cases hX : HasNontrivialConvergentSequence X
    · exact ((h₁ hY).prod (h₂ hX)).full
    exact hc.mpr (hy.prod_of_no_sequence hX)
  exact hx.prod_of_no_sequence hY

/-- Fullness of the square already tests the unrestricted condition. If
there are no distinct converging labels, even α₁ holds in the factor. -/
theorem full_square_iff_unrestricted :
    FullTransversalDichotomy (X × X) ↔ UnrestrictedFullTransversalDichotomy X := by
  refine ⟨fun h ↦ ?_, fun h ↦ (h.prod h).full⟩
  by_cases hs : HasNontrivialConvergentSequence X
  · exact h.unrestricted_of_prod hs
  exact (space_one_iff_two_unrestrictedFull.mp (of_no_sequence hs)).2

/-- Any α₁ factor containing a convergent sequence of distinct points
tests the unrestricted condition on the other factor. -/
theorem full_prod_iff_of_one_sequence (hy : Space .one Y)
    (hs : HasNontrivialConvergentSequence Y) :
    FullTransversalDichotomy (X × Y) ↔ UnrestrictedFullTransversalDichotomy X :=
  ⟨fun h ↦ h.unrestricted_of_prod hs,
    fun h ↦ (h.prod (space_one_iff_two_unrestrictedFull.mp hy).2).full⟩

open _root_.OnePoint in
/-- The ordinary convergent sequence tests the unrestricted full dichotomy. -/
theorem full_prod_onePoint_nat_iff :
    FullTransversalDichotomy (X × OnePoint ℕ) ↔ UnrestrictedFullTransversalDichotomy X := by
  have : FirstCountableTopology (OnePoint ℕ) := by
    constructor
    intro y
    cases y with
    | coe n => rw [nhds_coe_eq]; infer_instance
    | infty =>
      rw [nhds_infty_eq, coclosedCompact_eq_cocompact, cocompact_eq_cofinite]
      infer_instance
  apply full_prod_iff_of_one_sequence firstCountable
  refine ⟨((↑) : ℕ → OnePoint ℕ), ∞, coe_injective, ?_⟩
  rw [← Nat.cofinite_eq_atTop, ← cocompact_eq_cofinite, ← coclosedCompact_eq_cocompact]
  exact tendsto_coe_infty

/-- Within α₂ the full dichotomy after multiplication by a convergent sequence
detects α₁. -/
theorem one_iff_full_prod_onePoint_nat (h : Space .two X) :
    Space .one X ↔ FullTransversalDichotomy (X × OnePoint ℕ) := by
  rw [space_one_iff_two_unrestrictedFull, full_prod_onePoint_nat_iff]
  exact and_iff_right h

end TopologyByExample.Alpha
