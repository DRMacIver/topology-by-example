/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.Small
public import TopologyByExample.Theorems.AlphaProductsPowers
import all TopologyByExample.Theorems.AlphaJoins.ProductBounds

/-!
# The exceptional factor in a product with the full dichotomy

The ordinary dichotomy forces the unrestricted form on every factor
except possibly one, and the complementary product in that case admits
no convergent sequence of distinct points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

open Cardinal hiding univ
open CardinalCharacteristics Transversal

variable {I : Type} {Y : I → Type*} [t : ∀ i, TopologicalSpace (Y i)]
  [Nonempty (∀ i, Y i)]

/-- A full product has the unrestricted dichotomy in every factor,
with at most one exception opposite a product without convergent
sequences of distinct points. -/
theorem FullTransversalDichotomy.pi_alternative
    (h : FullTransversalDichotomy (∀ i, Y i)) :
    (∀ i, UnrestrictedFullTransversalDichotomy (Y i)) ∨
      ∃ i, FullTransversalDichotomy (Y i) ∧
        ¬HasNontrivialConvergentSequence (∀ j : {j // j ≠ i}, Y j.val) := by
  classical
  by_cases ht : ∀ i, UnrestrictedFullTransversalDichotomy (Y i)
  · exact .inl ht
  push Not at ht
  obtain ⟨i, hi⟩ := ht
  let e := Homeomorph.piSplitAt i Y
  obtain ⟨z⟩ := ‹Nonempty (∀ i, Y i)›
  have hm := (fullTransversalDichotomy_iff e).mp h
  exact .inr ⟨i, hm.of_embedding (isEmbedding_prodMkLeft (e z).2),
    fun hs ↦ hi (hm.unrestricted_of_prod hs)⟩

/-- An exact criterion when the 𝔟 bound implies fewer than 𝔥 failures of α₁. -/
theorem full_pi_iff_of_bounds
    (hh : #{i : I | NontrivialTopology (Y i)} < boundingNumber →
      #{i | ¬Space .one (Y i)} < distributivityNumber) :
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
  rintro (⟨hu, hb⟩ | ⟨i, hi, hs⟩)
  · exact (unrestrictedFull_pi_of_bounds hb (hh hb) hu).full
  exact (fullTransversalDichotomy_iff (Homeomorph.piSplitAt i Y)).mpr
    (hi.prod_of_no_sequence hs)

/-- When 𝔥 = 𝔟 this tests arbitrary nonempty products. -/
theorem full_pi_iff_of_distributivity_eq (he : distributivityNumber = boundingNumber) :
    FullTransversalDichotomy (∀ i, Y i) ↔
      ((∀ i, UnrestrictedFullTransversalDichotomy (Y i)) ∧
        #{i : I | NontrivialTopology (Y i)} < boundingNumber) ∨
      ∃ i, FullTransversalDichotomy (Y i) ∧
        ¬HasNontrivialConvergentSequence (∀ j : {j // j ≠ i}, Y j.val) :=
  full_pi_iff_of_bounds fun hb ↦
    ((bound_failures (.inl rfl)).trans_lt hb).trans_eq he.symm

/-- Exact countable product criterion in ZFC. -/
theorem full_pi_iff [Countable I] :
    FullTransversalDichotomy (∀ i, Y i) ↔
      (∀ i, UnrestrictedFullTransversalDichotomy (Y i)) ∨
      ∃ i, FullTransversalDichotomy (Y i) ∧
        ¬HasNontrivialConvergentSequence (∀ j : {j // j ≠ i}, Y j.val) := by
  have hb : #{i : I | NontrivialTopology (Y i)} < boundingNumber :=
    mk_le_aleph0.trans_lt aleph0_lt_boundingNumber
  rw [full_pi_iff_of_bounds (fun _ ↦ mk_le_aleph0.trans_lt aleph0_lt_distributivityNumber),
    and_iff_left hb]

end TopologyByExample.Alpha
