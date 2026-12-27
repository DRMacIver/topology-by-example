/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Samples
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.TietzeExtension
public import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.Linarith

/-!
# A ramp prescribed on each transversal

Along the selected sequence, arrange that the values of the ramp
visit a countable dense set infinitely often. Only the product of
these values and the shrinking width enters the extension problem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval
open scoped OnePoint

/-- Repeated visits to a dense sequence of values. -/
def visit (n : ℕ) := denseSeq I (Nat.unpair n).1

theorem visit_pair (i m : ℕ) : visit (Nat.pair i m) = denseSeq I i := by
  simp only [visit, Nat.unpair_pair]

/-- A family of ramps degenerating along the assigned code. -/
structure Profile (j : Transversal) where
  /-- The sequence on which the values are prescribed. -/
  seq : Samples j
  /-- Height at the start of the ramp. -/
  start : C(Codes, ℝ)
  /-- Width, allowed to drop to zero. -/
  width : C(Codes, ℝ)
  range_start : ∀ c, start c ∈ Icc (1 / 8) (3 / 4)
  range_width : ∀ c, width c ∈ Icc 0 (1 / 8)
  positive : ∀ c, c ≠ label j → 0 < width c
  realizes : ∀ n : ℕ,
    Ramp (start (seq.code n)) (width (seq.code n)) (seq.height n) (visit n)

variable {j : Transversal}

private theorem widths (j : Transversal) :
    ∃ b : C(Codes, ℝ), (∀ c, b c ∈ Icc 0 (1 / 8)) ∧ b (label j) = 0 ∧
      ∀ c, c ≠ label j → 0 < b c := by
  let _ := metrizableSpaceMetric Codes
  let b : C(Codes, ℝ) := ⟨fun c ↦ min (dist c (label j)) (1 / 8), by fun_prop⟩
  refine ⟨b, fun c ↦ ⟨le_min dist_nonneg (by norm_num), min_le_right _ _⟩, ?_,
    fun c hc ↦ lt_min (dist_pos.mpr hc) (by norm_num)⟩
  simp [b]

private theorem extension (s : Samples j) (b : C(Codes, ℝ)) (hb : ∀ c, b c ∈ Icc 0 (1 / 8))
    (he : b (label j) = 0) :
    ∃ a : C(Codes, ℝ), (∀ c, a c ∈ Icc (1 / 8) (3 / 4)) ∧
      ∀ n : ℕ, Ramp (a (s.code n)) (b (s.code n)) (s.height n) (visit n) := by
  let v : OnePoint ℕ → I := fun z ↦ z.elim 0 visit
  let g : OnePoint ℕ → ℝ := fun z ↦ (v z : ℝ) * b (s.code z)
  have hg (z : OnePoint ℕ) : g z ∈ Icc 0 (b (s.code z)) :=
    ⟨mul_nonneg (v z).property.1 (hb _).1, mul_le_of_le_one_left (hb _).1 (v z).property.2⟩
  have hc : Continuous g := by
    rw [OnePoint.continuous_iff_from_nat]
    have hz : g ∞ = 0 := by simp [g, v]
    have ht := (OnePoint.continuous_iff_from_nat _).mp (b.continuous.comp s.code.continuous)
    simp only [comp_apply, s.center, he] at ht
    rw [hz]
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht
      (fun n ↦ (hg n).1) (fun n ↦ (hg n).2)
  let f : C(OnePoint ℕ, ℝ) :=
    ⟨fun z ↦ s.height z - g z, (continuous_subtypeVal.comp s.height.continuous).sub hc⟩
  have hf (z : OnePoint ℕ) : f z ∈ Icc (1 / 8) (3 / 4) := by
    have h₁ : 1 / 4 ≤ (s.height z : ℝ) := (s.bound z).1
    have h₂ : (s.height z : ℝ) ≤ 3 / 4 := (s.bound z).2
    change (s.height z : ℝ) - g z ∈ _
    constructor <;> linarith [(hg z).1, (hg z).2, (hb (s.code z)).2]
  obtain ⟨a, ha, heq⟩ := f.exists_extension_forall_mem_of_isClosedEmbedding hf
    ⟨1 / 8, le_rfl, by norm_num⟩ (s.code.continuous.isClosedEmbedding s.distinct)
  refine ⟨a, ha, fun n ↦ Ramp.of_eq ?_⟩
  rw [show a (s.code n) = f n from congrFun heq n]
  exact (sub_add_cancel _ _).symm

theorem profiles (j : Transversal) : Nonempty (Profile j) := by
  obtain ⟨s⟩ := samples j
  obtain ⟨b, hb, h0, hp⟩ := widths j
  obtain ⟨a, ha, he⟩ := extension s b hb h0
  exact ⟨s, a, b, ha, hb, hp, he⟩

/-- Fix one family of ramps for each transversal. -/
def profile (j : Transversal) : Profile j := (profiles j).some

end TopologyByExample.SnakeDg
