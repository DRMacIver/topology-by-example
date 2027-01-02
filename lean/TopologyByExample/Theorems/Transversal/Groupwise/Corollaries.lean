/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Groupwise.Product
import TopologyByExample.Theorems.UniverseProperties.ReapingGroupwiseDensity

/-!
# Product tests with just the bounding number as a threshold

The groupwise density bound is automatic with countably many failures
of cofinite capture on every row. Under 𝔟 ≤ 𝔤 it is automatic for all
products below the bounding number.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)] [Nonempty (∀ i, Y i)]

/-- Countably many factors without cofinite capture on every row suffice
for the unrestricted product criterion in ZFC. -/
theorem unrestrictedFull_pi_iff_of_countable_exceptions
    (hc : {i | ¬∀ y : Y i, AllRowsAt y}.Countable) :
    UnrestrictedFullTransversalDichotomy (∀ i, Y i) ↔
      (∀ i, UnrestrictedFullTransversalDichotomy (Y i)) ∧
      #{i : I | NontrivialTopology (Y i)} < boundingNumber :=
  unrestrictedFull_pi_iff_of_groupwise fun _ ↦
    hc.le_aleph0.trans_lt aleph0_lt_groupwiseDensityNumber

/-- The ordinary product criterion with countably many factors
without cofinite capture on every row. -/
theorem full_pi_iff_of_countable_exceptions
    (hc : {i | ¬∀ y : Y i, AllRowsAt y}.Countable) :
    FullTransversalDichotomy (∀ i, Y i) ↔
      ((∀ i, UnrestrictedFullTransversalDichotomy (Y i)) ∧
        #{i : I | NontrivialTopology (Y i)} < boundingNumber) ∨
      ∃ i, FullTransversalDichotomy (Y i) ∧
        ¬HasNontrivialConvergentSequence (∀ j : {j // j ≠ i}, Y j.val) :=
  full_pi_iff_of_groupwise fun _ ↦ hc.le_aleph0.trans_lt aleph0_lt_groupwiseDensityNumber

/-- Under 𝔟 ≤ 𝔤 every nonempty product has the unrestricted criterion. -/
theorem unrestrictedFull_pi_iff_of_bounding_le_groupwise
    (h : boundingNumber ≤ groupwiseDensityNumber) :
    UnrestrictedFullTransversalDichotomy (∀ i, Y i) ↔
      (∀ i, UnrestrictedFullTransversalDichotomy (Y i)) ∧
      #{i : I | NontrivialTopology (Y i)} < boundingNumber :=
  unrestrictedFull_pi_iff_of_groupwise fun hb ↦ allRows_failures_le.trans_lt (hb.trans_le h)

/-- Under 𝔟 ≤ 𝔤 every nonempty product has the ordinary criterion. -/
theorem full_pi_iff_of_bounding_le_groupwise (h : boundingNumber ≤ groupwiseDensityNumber) :
    FullTransversalDichotomy (∀ i, Y i) ↔
      ((∀ i, UnrestrictedFullTransversalDichotomy (Y i)) ∧
        #{i : I | NontrivialTopology (Y i)} < boundingNumber) ∨
      ∃ i, FullTransversalDichotomy (Y i) ∧
        ¬HasNontrivialConvergentSequence (∀ j : {j // j ≠ i}, Y j.val) :=
  full_pi_iff_of_groupwise fun hb ↦ allRows_failures_le.trans_lt (hb.trans_le h)

end TopologyByExample.Alpha
