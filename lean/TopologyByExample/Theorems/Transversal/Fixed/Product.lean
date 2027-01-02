/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Fixed.Labels
public import TopologyByExample.Theorems.Transversal.Groupwise.Local
import TopologyByExample.Theorems.UniverseProperties.ReapingGroupwiseDensity

/-!
# The two full dichotomies on a fixed product

When all factors satisfy the unrestricted full dichotomy, the product
satisfies it exactly when it satisfies the ordinary full dichotomy.
No cardinal bound is needed to compare the two conditions on the product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- The two full dichotomies agree at a product point if every coordinate
point has the unrestricted full dichotomy. -/
theorem fullAt_pi_iff_unrestricted_of_factors (x : ∀ i, Y i)
    (h : ∀ i, UnrestrictedFullAt (x i)) :
    FullAt x ↔ UnrestrictedFullAt x := by
  rcases {i | Nontrivial (Y i)}.infinite_or_finite with hi | hf
  · exact fullAt_pi_iff_unrestricted_of_infinite x hi
  have hc : {i | 𝓝 (x i) ≠ ⊤}.Countable := by
    apply hf.countable.mono
    intro i hi
    rcases subsingleton_or_nontrivial (Y i) with hs | hn
    · exact (hi (IndiscreteTopology.nhds_eq _)).elim
    exact hn
  have ha : {i | ¬AllRowsAt (x i)}.Countable := by
    apply hc.mono
    intro i hi he
    exact hi (allRowsAt_of_nhds_top he)
  exact ⟨fun _ ↦ unrestrictedFullAt_pi_of_groupwise x
    (hc.le_aleph0.trans_lt aleph0_lt_boundingNumber)
    (ha.le_aleph0.trans_lt aleph0_lt_groupwiseDensityNumber) h, fun hu ↦ hu.fullAt⟩

/-- A product of spaces satisfying the unrestricted full dichotomy retains it
if and only if the product satisfies the ordinary full dichotomy. -/
theorem full_pi_iff_unrestricted_of_factors
    (h : ∀ i, UnrestrictedFullTransversalDichotomy (Y i)) :
    FullTransversalDichotomy (∀ i, Y i) ↔ UnrestrictedFullTransversalDichotomy (∀ i, Y i) :=
  ⟨fun hf ↦ ⟨fun x ↦
    (fullAt_pi_iff_unrestricted_of_factors x fun i ↦ (h i).out _).mp (hf.out x)⟩,
    fun hu ↦ hu.full⟩

end TopologyByExample.Alpha
