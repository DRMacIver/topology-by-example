/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Uncountable.Bounds
public import TopologyByExample.Theorems.Transversal.Uncountable.Colouring

/-!
# First failure of the partial dichotomy at the first uncountable power

If the bounding number is the first uncountable cardinal, a
countable k-network suffices for the lower bound on the threshold.
Otherwise use the safe set obtained by recursion on the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.UncountableCutoff

open Paths

open Cardinal hiding univ
open CardinalCharacteristics

/-- Every uncountable index set smaller than the continuum admits
a model passing at countable powers and failing on that index set. -/
theorem exists_model {I : Type} (hi : ℵ₀ < #I) (hc : #I < 𝔠) : Nonempty (Model I) := by
  have he : #Path = 𝔠 := by change #(ℕ → Bool) = 𝔠; simp
  let b : I ↪ Path := (hc.le.trans_eq he.symm).some
  obtain ⟨a, ha⟩ := exists_rich hi hc (codedPair b)
  obtain ⟨f, hf⟩ := exists_scale
  exact ⟨⟨b, a, ha, f, hf⟩⟩

/-- In ZFC one can prescribe ℵ₁ as the first failure of the partial
dichotomy while all the full thresholds are the bounding number. -/
theorem exists_cutoff :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Infinite X ∧ T2Space X ∧
      FrechetUrysohnSpace X ∧ AlmostDiscreteSpace X ∧ ¬Space .four X ∧
      (∀ x : X, AllRowsAt x) ∧ PartialTransversalDichotomy X ∧
      ∀ I : Type, (PartialTransversalDichotomy (I → X) ↔ #I < ℵ₁) ∧
        (FullTransversalDichotomy (I → X) ↔ #I < boundingNumber) ∧
        (UnrestrictedFullTransversalDichotomy (I → X) ↔ #I < boundingNumber) ∧
        ((∀ x : I → X, AllRowsAt x) ↔ #I < boundingNumber) := by
  by_cases hb : boundingNumber = ℵ₁
  · have hi : Infinite First := Infinite.of_injective (fun n : ℕ ↦ ((origin.1, n) : First))
      fun _ _ h ↦ congrArg Prod.snd h
    exact ⟨First, _, inferInstance, hi, inferInstance, inferInstance, inferInstance,
      first_not_four, first_all, first_partial, fun I ↦ ⟨first_iff hb I, thresholds first_all I⟩⟩
  have hc := (lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm hb)).trans_le
    boundingNumber_le_continuum
  let I := (ℵ₁ : Cardinal.{0}).ord.ToType
  have hi : #I = ℵ₁ := mk_ord_toType _
  obtain ⟨M⟩ := exists_model (aleph0_lt_aleph_one.trans_eq hi.symm) (hi.trans_lt hc)
  exact ⟨M.X, _, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    M.not_four, M.all_rows, M.partial_base, fun J ↦ ⟨M.partial_iff hi J, thresholds M.all_rows J⟩⟩

end TopologyByExample.Alpha.Transversal.UncountableCutoff
