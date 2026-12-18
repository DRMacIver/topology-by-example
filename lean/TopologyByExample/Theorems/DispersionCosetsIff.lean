/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionCosets
import TopologyByExample.Theorems.PolishSpacesOperators2
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Spaces.CWCircleBase

/-!
# Recognising all three products with a circle

Each of the three product types supports a topological group structure, admits a
countable dispersion set and has an infinite fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DispersionCosets

variable {X : Type*} [TopologicalSpace X]

private theorem converse {Y : Type} [TopologicalSpace Y] [MetrizableSpace Y] [Nonempty Y]
    [Countable Y] (hy : AdmitsTopologicalGroupStructure Y) (e : X ≃ₜ Circle × Y) :
    T2Space X ∧ FirstCountableTopology X ∧ AdmitsTopologicalGroupStructure X ∧
      HasCountableDispersionSet X ∧ ¬FiniteFundamentalGroupSpace X := by
  have : MetrizableSpace X := e.isEmbedding.metrizableSpace
  have : AdmitsTopologicalGroupStructure Circle := ⟨inferInstance, inferInstance⟩
  have : HasCountableDispersionSet Circle := PolishSpaces.circle_hasCountableDispersionSet
  refine ⟨inferInstance, inferInstance,
    (Homeomorph.admitsTopologicalGroupStructure_iff e).mpr
      PolishSpaces.prod_admitsTopologicalGroupStructure,
    (Homeomorph.hasCountableDispersionSet_iff e).mpr
      PolishSpaces.prod_hasCountableDispersionSet_of_cds_countable_td, fun h ↦ ?_⟩
  exact CWManifolds.circle_not_finiteFundamentalGroup
    (CWComplexes.prod_finiteFundamentalGroup_iff.mp
      ((Homeomorph.finiteFundamentalGroupSpace_iff e).mp h)).1

/-- The full product classification, including the converse for every finite size. -/
theorem products_iff :
    (T2Space X ∧ FirstCountableTopology X ∧ AdmitsTopologicalGroupStructure X ∧
      HasCountableDispersionSet X ∧ ¬FiniteFundamentalGroupSpace X) ↔
    (∃ n : ℕ, Nonempty (X ≃ₜ Circle × Fin (n + 1))) ∨
      Nonempty (X ≃ₜ Circle × ℕ) ∨ Nonempty (X ≃ₜ Circle × ℚ) := by
  constructor
  · rintro ⟨_, _, ⟨g, ht⟩, _, h⟩
    exact products (loop_of_not_finite h)
  · rintro (⟨n, ⟨e⟩⟩ | h | h)
    · exact converse PolishSpaces.discrete_countable_nonempty_admitsTopologicalGroupStructure e
    · obtain ⟨e⟩ := h
      exact converse PolishSpaces.discrete_countable_nonempty_admitsTopologicalGroupStructure e
    · obtain ⟨e⟩ := h
      let : Group ℚ := inferInstanceAs (Group (Multiplicative ℚ))
      exact converse
        ⟨this, { continuous_mul := continuous_add, continuous_inv := continuous_neg }⟩ e

end TopologyByExample.DispersionCosets
