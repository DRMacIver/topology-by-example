/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Rows
public import TopologyByExample.Theorems.BooleanSierpinski.Tuples
public import TopologyByExample.Theorems.BooleanTrace.Hurewicz
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli

/-!
# Hereditary Hurewicz selection from null-set avoidance

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

open BooleanTrace SelectionPrinciples

variable {S : Set ℝ}

/-- Finite selections eventually cover all the common points of open
families in a power, apart from tuples projecting into a null set. -/
theorem ae_selection (hf : volume S ≠ ∞) (n : ℕ) {I : ℕ → Type}
    (U : ∀ k, I k → Set (Fin n → Space S)) (ho : ∀ k i, IsOpen (U k i)) :
    ∃ F : ∀ k, Finset (I k), ∀ᵐ x ∂volume, ∀ t, project ∘ t = x →
      (∀ k, ∃ i, t ∈ U k i) → ∀ᶠ k in atTop, ∃ i ∈ F k, t ∈ U k i := by
  classical
  obtain ⟨ε, hε, he⟩ := ENNReal.exists_pos_sum_of_countable' one_ne_zero ℕ
  choose F N hn hm using fun k ↦ finite_row hf (U k) (ho k) (hε k)
  have hfin : (∑' k, volume (N k)) ≠ ∞ :=
    ne_top_of_le_ne_top ((he.trans ENNReal.one_lt_top).ne) (tsum_le_tsum fun k ↦ (hn k).le)
  have ha := (ae_eventually_notMem hfin).and (ae_all_iff.mpr hm)
  refine ⟨F, ?_⟩
  filter_upwards [ha] with x ⟨hh, hr⟩ t ht hu
  filter_upwards [hh] with k hk
  exact hr k hk t ht (hu k)

/-- Null-set avoidance gives selection off the coordinate exceptions. -/
theorem selection_away (hf : volume S ≠ ∞) (hs : NullTuples S) (n : ℕ) :
    EventuallyFiniteAway (Space S) n := by
  intro I U ho
  obtain ⟨F, ha⟩ := ae_selection hf n U ho
  obtain ⟨C, hc, h⟩ := hs.away (project_injective (S := S)) mem_base ha
  exact ⟨F, C, hc, fun t ht hC ↦ h t ht hC t rfl⟩

/-- The coordinate exceptions can be removed by induction on the tuple length. -/
theorem selection (hf : volume S ≠ ∞) (hs : NullTuples S) (n : ℕ) :
    EventuallyFinite (Fin n → Space S) :=
  eventuallyFinite_power (selection_away hf hs) n

/-- Every subspace of every finite power is Hurewicz. -/
theorem hurewicz_subspace (hf : volume S ≠ ∞) (hs : NullTuples S)
    (n : ℕ) (T : Set (Fin n → Space S)) : Hurewicz T :=
  EventuallyFinite.subspace (selection hf hs n) T

/-- The original space is ω-Hurewicz. -/
theorem omegaHurewicz (hf : volume S ≠ ∞) (hs : NullTuples S) : OmegaHurewicz (Space S) :=
  EventuallyFinite.omega (selection hf hs)

/-- In particular the space is hereditarily Lindelöf. -/
theorem hereditarilyLindelof (hf : volume S ≠ ∞) (hs : NullTuples S) :
    HereditarilyLindelofSpace (Space S) :=
  EventuallyFinite.hereditarilyLindelof (EventuallyFinite.of_power (selection hf hs))

/-- The countable power retains hereditary Lindelöfness. -/
theorem countablePower (hf : volume S ≠ ∞) (hs : NullTuples S) :
    HereditarilyLindelofSpace (ℕ → Space S) :=
  EventuallyFinite.countablePower (selection hf hs)

end TopologyByExample.BooleanSierpinski
