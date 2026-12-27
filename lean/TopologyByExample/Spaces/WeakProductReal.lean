/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductSizeExamples
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Three choices of a centre in a power of the pointed real line

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

open Cardinal

/-- The additive real line written multiplicatively. -/
def Line := Multiplicative ℝ

instance : TopologicalSpace Line := inferInstanceAs (TopologicalSpace ℝ)

instance : CommGroup Line := inferInstanceAs (CommGroup (Multiplicative ℝ))

instance : Nontrivial Line := inferInstanceAs (Nontrivial ℝ)

instance : IsTopologicalGroup Line := inferInstanceAs (IsTopologicalGroup (Multiplicative ℝ))

instance : MetrizableSpace Line := inferInstanceAs (MetrizableSpace ℝ)

instance : SigmaCompactSpace Line := inferInstanceAs (SigmaCompactSpace ℝ)

instance : ContractibleSpace Line := inferInstanceAs (ContractibleSpace ℝ)

/-- The real coordinates indexed by natural numbers. -/
def naturals : Set ℝ := range Nat.cast

theorem naturals_infinite : naturals.Infinite :=
  infinite_range_of_injective Nat.cast_injective

theorem naturals_small : #naturals < #ℝ := by
  rw [mk_real]
  exact (mk_range_le (f := (Nat.cast : ℕ → ℝ))).trans_lt
    (mk_nat.symm ▸ aleph0_lt_continuum)

end Switch

end TopologyByExample.WeakProduct
