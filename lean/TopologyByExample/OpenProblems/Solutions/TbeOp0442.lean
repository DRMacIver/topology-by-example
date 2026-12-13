/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Matrix
import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Matching
import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Separation

/-!
# Spread and hereditary Lindelöf degree can increase on squaring Cₚ(X)

For a nonempty Tychonoff space `X` built using a matrix coloring on
`ω₂`, the hereditary Lindelöf degree of `Cₚ(X)` is at most `ℵ₁` while
the spread of its square exceeds `ℵ₁`. This answers Arhangel'skii's
questions recorded in Tkachuk, Vol. 2, Problems 4.4.13 and 4.4.14, and
the higher-cardinal questions adjoining Problems 18 and 19 in Chapter 31
of *Open Problems in Topology*.

The construction uses copies of the plane in a product of planes. The
coordinate maps on their own copies preserve a triangle, giving a large
discrete family in the square. For scalar functions, a single line in a
copy realizes any finite list of values. The coloring arranges that in a
long list of pointwise neighbourhoods a later function meets all the tests
of an earlier neighbourhood.

The combinatorial argument follows §1 of S. Shelah, *Colouring and
non-productivity of ℵ₂-c.c.* See the modules culminating in `Matrix`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo TkachukCpOpenProblems Opit1MobiOrderedCpMauldin
noncomputable section

/-- One space witnesses that the spread of the square can exceed even
the hereditary Lindelöf degree of the pointwise function space. -/
theorem exists_example :
    ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧ Nonempty X ∧
      topHereditaryLindelof (CpSpace X) ≤ ℵ₁ ∧
      ℵ₁ < topSpread (CpSpace X × CpSpace X) := by
  obtain ⟨c, hc⟩ := exists_matrixColor
  exact ⟨carrier c, inferInstance, inferInstance, ⟨point c (Classical.arbitrary Omega2) 0⟩,
    hL_le_of_hit (hit_of_matrix hc), spread_square c⟩

/-- Negative answer to TBE-OP-0442 for spread. -/
theorem disproved : ¬ CpSquareSpreadEqual := by
  intro h
  obtain ⟨X, t, ht, hn, hL, hs⟩ := exists_example
  rw [h X ht hn] at hs
  exact hs.not_ge (spread_le_hL.trans hL)

/-- Negative answer to TBE-OP-0441 for hereditary Lindelöf degree. -/
theorem disproved0441 : ¬ CpSquareHereditarilyLindelofDegreeEqual := by
  intro h
  obtain ⟨X, t, ht, hn, hL, hs⟩ := exists_example
  have he := hs.trans_le spread_le_hL
  rw [h X ht hn] at he
  exact he.not_ge hL

/-- The bound on hereditary Lindelöf degree fails already for `κ = ℵ₁` and
the second power (TBE-OP-3502). -/
theorem disproved3502 : ¬ CpHereditarilyLindelofHigherCardFinitePowers := by
  intro h
  obtain ⟨X, t, ht, _, hL, hs⟩ := exists_example
  have he := h ℵ₁ X aleph0_lt_aleph_one.le ht hL 2
  exact hs.not_ge ((spread_le_of_homeomorph Homeomorph.finTwoArrow.symm).trans
    (spread_le_hL.trans he))

/-- The bound on spread fails already for `κ = ℵ₁` and the second power
(TBE-OP-3503). -/
theorem disproved3503 : ¬ CpSpreadHigherCardFinitePowers := by
  intro h
  obtain ⟨X, t, ht, _, hL, hs⟩ := exists_example
  have he := h ℵ₁ X aleph0_lt_aleph_one.le ht (spread_le_hL.trans hL) 2
  exact hs.not_ge ((spread_le_of_homeomorph Homeomorph.finTwoArrow.symm).trans he)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0442
