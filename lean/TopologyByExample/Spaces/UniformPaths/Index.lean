/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Nat.Sqrt
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
# Indices and labels for a uniformly pathwise connected continuum

We need a convergent sequence of parameters and a compact family of labels over it.
The isolated indices carry successively longer constant blocks of each label of a dense
sequence. At the limiting index the fibre of labels is the full unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.UniformPaths

open scoped OnePoint unitInterval

/-- Parameter space for a convergent sequence. -/
abbrev K := OnePoint ℕ

/-- Heights of turns, with the limiting height zero. -/
def rate (i : K) := i.elim 0 (fun n => 1 / ((n : ℝ) + 1))

@[simp] lemma rate_nat (n : ℕ) : rate n = 1 / ((n : ℝ) + 1) := rfl

@[simp] lemma rate_infty : rate ∞ = 0 := rfl

@[fun_prop] lemma continuous_rate : Continuous rate :=
  (OnePoint.continuous_iff_from_nat _).2 tendsto_one_div_add_atTop_nhds_zero_nat

lemma rate_pos (n : ℕ) : 0 < rate n := by rw [rate_nat]; positivity

lemma rate_nonneg (i : K) : 0 ≤ rate i := by
  cases i
  · exact le_rfl
  · exact (rate_pos _).le

lemma rate_injective : Injective rate := by
  rintro (_ | i) (_ | j) h
  · rfl
  · exact ((rate_pos j).ne h).elim
  · exact ((rate_pos i).ne h.symm).elim
  · change 1 / ((i : ℝ) + 1) = 1 / ((j : ℝ) + 1) at h
    simp only [one_div, inv_inj, add_left_inj, Nat.cast_inj] at h
    exact congrArg OnePoint.some h

lemma countable_K : Countable K := inferInstanceAs (Countable (Option ℕ))

lemma isolated_index (n : ℕ) : IsOpen ({(n : K)} : Set K) := by
  simpa using OnePoint.isOpenMap_coe _ (isOpen_discrete ({n} : Set ℕ))

lemma tendsto_index : Tendsto (fun n : ℕ => (n : K)) atTop (𝓝 ∞) :=
  (OnePoint.continuous_iff_from_nat _).1 continuous_id

/-- A label at each isolated index. -/
def label (n : ℕ) : I := denseSeq I (Nat.unpair n.sqrt).1

/-- Each label of the dense sequence occurs on arbitrarily long blocks arbitrarily far out. -/
theorem label_block (M : ℝ) (N k : ℕ) :
    ∃ n : ℕ, N ≤ n ∧ ∀ j : ℕ, |(j : ℝ) - ((n : ℝ) + 1/2)| ≤ M →
      label j = denseSeq I k := by
  obtain ⟨m, hm⟩ := exists_nat_gt M
  let a := Nat.pair k (N + m)
  have ha : N + m ≤ a := Nat.right_le_pair _ _
  have hM : M < (a : ℝ) := hm.trans_le (by exact_mod_cast Nat.le_trans (Nat.le_add_left m N) ha)
  refine ⟨a * a + a, by omega, fun j hj => ?_⟩
  obtain ⟨hl, hu⟩ := abs_le.mp hj
  push_cast at hl hu
  have he : a = Nat.sqrt j := by
    apply Nat.eq_sqrt.mpr
    constructor
    · suffices (a : ℝ) * a ≤ j from by exact_mod_cast this
      linarith
    · suffices (j : ℝ) < (a + 1 : ℝ) * (a + 1) from by exact_mod_cast this
      linarith
  simp [label, ← he, a, Nat.unpair_pair]

/-- Compact index set of spokes. -/
def slots : Set (K × I) :=
  {x | ∀ n : ℕ, x.1 = n → x.2 = label n}

/-- A spoke has an index and a label. -/
abbrev Slot := ↥slots

instance : CompactSpace Slot := by
  have hs : slots = ⋂ n : ℕ, {x : K × I | x.1 ≠ n} ∪ {x | x.2 = label n} := by
    ext x
    simp [slots, or_iff_not_imp_left]
  apply isCompact_iff_compactSpace.mp
  rw [hs]
  refine IsClosed.isCompact (isClosed_iInter fun n => IsClosed.union ?_ ?_)
  · exact ((isolated_index n).preimage continuous_fst).isClosed_compl
  · exact isClosed_eq continuous_snd continuous_const

/-- The unique spoke with isolated index n. -/
def finiteSlot (n : ℕ) : Slot := ⟨(n, label n), fun _ e => by
  rw [OnePoint.coe_injective e]⟩

/-- The limit spokes with arbitrary labels. -/
def limitSlot (a : I) : Slot := ⟨(∞, a), fun n e => (OnePoint.infty_ne_coe n e).elim⟩

lemma slot_surjective : Surjective (fun p : Slot => p.val.1) := by
  rintro (_ | n)
  · exact ⟨limitSlot 0, rfl⟩
  · exact ⟨finiteSlot n, rfl⟩

lemma eq_finiteSlot {p : Slot} {n : ℕ} (e : p.val.1 = n) : p = finiteSlot n :=
  Subtype.ext (Prod.ext e (p.property _ e))

lemma isolated_slot (n : ℕ) : IsOpen ({finiteSlot n} : Set Slot) := by
  have h : {finiteSlot n} = (fun p : Slot => p.val.1) ⁻¹' {(n : K)} :=
    Set.ext fun p => ⟨by rintro (rfl : p = finiteSlot n); rfl, eq_finiteSlot⟩
  rw [h]
  exact (isolated_index n).preimage (continuous_subtypeVal.fst)

end TopologyByExample.UniformPaths
