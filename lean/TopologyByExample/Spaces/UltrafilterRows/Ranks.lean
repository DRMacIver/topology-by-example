/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.SetTheory.Cardinal.Pigeonhole
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Enumerating countable closure requests on Cantor space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

open Cardinal

/-- The underlying compact space, in its original topology. -/
abbrev Points := ℕ → Bool

/-- The initial ordinal of the continuum as an ordered type. -/
abbrev Stage := continuum.{0}.ord.ToType

theorem mk_points : #Points = 𝔠 := by
  rw [Points, mk_arrow, lift_id, mk_nat, mk_bool, lift_aleph0, two_power_aleph0]

theorem mk_stage : #Stage = 𝔠 := mk_ord_toType _

/-- A well-ordering of the Cantor set with small proper initial segments. -/
def rank : Points ≃ Stage := Classical.choice (Cardinal.eq.mp (mk_points.trans mk_stage.symm))

theorem small (i : Stage) : #(Iio i) < 𝔠 := by
  simpa only [mk_stage] using Cardinal.mk_Iio_lt i (by simp [Stage])

/-- König's theorem suffices for strict bounds, including at singular continuum. -/
theorem bound {A : Set Stage} (ha : A.Countable) : ∃ i : Stage, ∀ j ∈ A, j < i := by
  have hc : ℵ₀ < Order.cof Stage := by
    unfold Stage
    rw [Ordinal.cof_toType, continuum]
    exact lt_cof_ord_power le_rfl one_lt_two
  by_contra! h
  exact hc.not_ge ((Order.cof_le h).trans (le_aleph0_iff_set_countable.mpr ha))

theorem mk_sequences {X : Type} (h : #X = 𝔠) : #(ℕ → X) = 𝔠 := by
  rw [mk_arrow, lift_id, mk_nat, lift_aleph0, h, continuum_power_aleph0]

/-- Each sequence of points receives a code below the continuum. -/
def code : (ℕ → Points) ≃ Stage :=
  Classical.choice (Cardinal.eq.mp ((mk_sequences mk_points).trans mk_stage.symm))

/-- The ordinary closed set where all the rows may be based. -/
def targets (q : ℕ → ℕ → Points) : Set Points := ⋂ i, closure (range (q i))

/-- A countable family of nonempty countable sets, with uncountably
many possible simultaneous limit points. -/
def Request := {q : ℕ → ℕ → Points // ¬ (targets q).Countable}

theorem many (q : Request) : 𝔠 ≤ #(targets q.val) := by
  have hc : IsClosed (targets q.val) := isClosed_iInter fun _ ↦ isClosed_closure
  have : PolishSpace Points := {}
  obtain ⟨f, hf, -, hi⟩ := hc.exists_nat_bool_injection_of_not_countable q.property
  rw [← mk_points]
  exact (mk_range_eq f hi).symm.le.trans (mk_le_mk_of_subset hf)

theorem enumerate : Nonempty (Request ↪ Stage) := by
  change #Request ≤ #Stage
  exact (mk_subtype_le _).trans_eq ((mk_sequences (mk_sequences mk_points)).trans mk_stage.symm)

end

end TopologyByExample.UltrafilterRows
