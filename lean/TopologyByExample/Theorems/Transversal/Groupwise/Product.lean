/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Groupwise.Local
public import TopologyByExample.Theorems.Transversal.Product.Alternative

/-!
# Full transversals in products below the groupwise density number

Fewer than 𝔟 factors may be non-indiscrete. Among these, only the
factors failing cofinite capture on every row count towards 𝔤.
For the ordinary dichotomy the exceptional factor opposite a product
without nontrivial convergent sequences is still possible.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

private theorem proper_neighbourhoods_le (x : ∀ i, Y i) :
    #{i | 𝓝 (x i) ≠ ⊤} ≤ #{i : I | NontrivialTopology (Y i)} := by
  apply mk_le_mk_of_subset
  intro i hi
  rcases TopologicalSpace.indiscrete_or_nontrivial (Y i) with h | h
  · exact (hi (IndiscreteTopology.nhds_eq _)).elim
  exact h

/-- Every failure of cofinite capture on every row needs a
non-indiscrete factor. -/
theorem Transversal.allRows_failures_le :
    #{i | ¬∀ y : Y i, AllRowsAt y} ≤ #{i : I | NontrivialTopology (Y i)} := by
  apply mk_le_mk_of_subset
  intro i hi
  rcases TopologicalSpace.indiscrete_or_nontrivial (Y i) with h | h
  · exact (hi fun _ ↦ allRowsAt_of_nhds_top (IndiscreteTopology.nhds_eq _)).elim
  exact h

/-- Products of spaces with the unrestricted full dichotomy preserve
it below 𝔟 with fewer than 𝔤 failures of cofinite capture on every row. -/
theorem unrestrictedFull_pi_of_groupwise
    (hb : #{i : I | NontrivialTopology (Y i)} < boundingNumber)
    (hg : #{i | ¬∀ y : Y i, AllRowsAt y} < groupwiseDensityNumber)
    (h : ∀ i, UnrestrictedFullTransversalDichotomy (Y i)) :
    UnrestrictedFullTransversalDichotomy (∀ i, Y i) := by
  refine ⟨fun x ↦ unrestrictedFullAt_pi_of_groupwise x
    ((proper_neighbourhoods_le x).trans_lt hb) ?_ fun i ↦ (h i).out _⟩
  refine lt_of_le_of_lt (mk_le_mk_of_subset ?_) hg
  exact fun i hi he ↦ hi (he (x i))

/-- The number of failures of cofinite capture on every row in any
counterexample below 𝔟 is at least 𝔤. -/
theorem groupwise_le_of_not_full_pi
    (hb : #{i : I | NontrivialTopology (Y i)} < boundingNumber)
    (h : ∀ i, UnrestrictedFullTransversalDichotomy (Y i))
    (hf : ¬FullTransversalDichotomy (∀ i, Y i)) :
    groupwiseDensityNumber ≤ #{i | ¬∀ y : Y i, AllRowsAt y} :=
  le_of_not_gt fun hg ↦ hf (unrestrictedFull_pi_of_groupwise hb hg h).full

variable [Nonempty (∀ i, Y i)]

/-- Exact unrestricted product criterion when the 𝔟 bound entails
fewer than 𝔤 failures of cofinite capture on every row. -/
theorem unrestrictedFull_pi_iff_of_groupwise
    (hg : #{i : I | NontrivialTopology (Y i)} < boundingNumber →
      #{i | ¬∀ y : Y i, AllRowsAt y} < groupwiseDensityNumber) :
    UnrestrictedFullTransversalDichotomy (∀ i, Y i) ↔
      (∀ i, UnrestrictedFullTransversalDichotomy (Y i)) ∧
      #{i : I | NontrivialTopology (Y i)} < boundingNumber :=
  ⟨fun h ↦ ⟨h.of_pi, lt_of_not_ge fun hn ↦ (Grid.failure_pi hn).1 h.full⟩,
    fun h ↦ unrestrictedFull_pi_of_groupwise h.2 (hg h.2) h.1⟩

/-- The exact criterion for disjoint rows adds the possibility of one
ordinary full factor opposite a product without a nontrivial sequence. -/
theorem full_pi_iff_of_groupwise
    (hg : #{i : I | NontrivialTopology (Y i)} < boundingNumber →
      #{i | ¬∀ y : Y i, AllRowsAt y} < groupwiseDensityNumber) :
    FullTransversalDichotomy (∀ i, Y i) ↔
      ((∀ i, UnrestrictedFullTransversalDichotomy (Y i)) ∧
        #{i : I | NontrivialTopology (Y i)} < boundingNumber) ∨
      ∃ i, FullTransversalDichotomy (Y i) ∧
        ¬HasNontrivialConvergentSequence (∀ j : {j // j ≠ i}, Y j.val) := by
  classical
  constructor
  · intro h
    exact h.pi_alternative.imp_left fun hu ↦
      ⟨hu, lt_of_not_ge fun hn ↦ (Grid.failure_pi hn).1 h⟩
  rintro (hu | ⟨i, hi, hs⟩)
  · exact ((unrestrictedFull_pi_iff_of_groupwise hg).mpr hu).full
  exact (fullTransversalDichotomy_iff (Homeomorph.piSplitAt i Y)).mpr
    (hi.prod_of_no_sequence hs)

end TopologyByExample.Alpha
