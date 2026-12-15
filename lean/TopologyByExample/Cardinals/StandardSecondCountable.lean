/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Operators.SmythPowerdomain.Countable
public import TopologyByExample.Spaces.LineWithDoubledRationals
public import TopologyByExample.Spaces.RationalKTopology
public import Mathlib.Topology.Order.IsLUB

/-!
# Underlying sets of second-countable examples

The two lines contain copies of the real set. In the upper Vietoris
hyperspace we code subsets of the naturals by compacta consisting of
selected terms of a convergent sequence together with its limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Filter Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

private theorem mk_bound (X : Type) [TopologicalSpace X] [T0Space X]
    [SecondCountableTopology X] : #X ≤ 𝔠 := by
  refine (mk_le_card X).trans ((card_le_two_pow_weight X).trans_eq ?_)
  rw [weight_eq_aleph0_iff.mpr (inferInstance : SecondCountableTopology X), two_power_aleph0]

/-- The rational K-topology retains the real carrier. -/
theorem mk_rationalK : #RationalKTopology = 𝔠 :=
  (mk_congr RationalKTopology.toReal).trans mk_real

open LineWithDoubledRationals in
/-- Doubling each rational leaves the size of the line unchanged. -/
theorem mk_doubledRationals : #LineWithDoubledRationals = 𝔠 := by
  have := LineWithDoubledRationals.t1Space
  have := LineWithDoubledRationals.secondCountableTopology
  refine le_antisymm (mk_bound _) (mk_real.ge.trans ?_)
  exact mk_le_of_injective (show Function.LeftInverse coord' lower' from coord'_lower').injective

/-- Compact nonempty subsets of the rationals can code arbitrary sets of naturals. -/
theorem mk_smythRat : #(SmythPowerdomain ℚ) = 𝔠 := by
  classical
  obtain ⟨u, hu, hpos, hlim⟩ := exists_seq_strictAnti_tendsto (0 : ℚ)
  let v (s : Set ℕ) (n : ℕ) := if n ∈ s then u n else 0
  have lim (s : Set ℕ) : Tendsto (v s) atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim ?_ ?_
    · intro n
      change 0 ≤ v s n
      unfold v
      split <;> simp [le_of_lt (hpos n)]
    · intro n
      unfold v
      split <;> simp [le_of_lt (hpos n)]
  let K (s : Set ℕ) : SmythPowerdomain ℚ :=
    ⟨insert 0 (range (v s)), insert_nonempty _ _, (lim s).isCompact_insert_range,
      SmythPowerdomain.isSaturated_of_t1Space _⟩
  have mem (s : Set ℕ) (n : ℕ) : u n ∈ (K s).val ↔ n ∈ s := by
    change u n ∈ insert 0 (range (v s)) ↔ _
    rw [mem_insert_iff, or_iff_right (hpos n).ne']
    constructor
    · rintro ⟨m, hm⟩
      by_cases h : m ∈ s
      · rw [show v s m = u m from ite_eq_left h] at hm
        exact hu.injective hm ▸ h
      · exact ((hpos n).ne ((show v s m = 0 from ite_eq_right h).symm.trans hm)).elim
    · intro h
      exact ⟨n, ite_eq_left h⟩
  have hi : Function.Injective K := by
    intro s t e
    ext n
    rw [← mem, ← mem t, e]
  have : T0Space (SmythPowerdomain ℚ) := SmythPowerdomain.t0Space
  have : SecondCountableTopology (SmythPowerdomain ℚ) := SmythPowerdomain.secondCountableTopology
  refine le_antisymm (mk_bound _) ?_
  simpa only [mk_set, mk_nat, two_power_aleph0] using mk_le_of_injective hi

end TopologyByExample.Cardinals.Standard
