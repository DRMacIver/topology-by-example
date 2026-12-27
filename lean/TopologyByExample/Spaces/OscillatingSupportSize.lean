/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OscillatingSupportCube
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems

/-!
# Size and compact subspaces of the oscillating supports

Labels are coded by pairs of a countable ordinal and a real.
The Cantor retract attains the resulting upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set Topology

namespace TopologyByExample.OscillatingSupports

/-- The label set has cardinality at most the continuum. -/
theorem labels_le_continuum : #Label ≤ 𝔠 := by
  have hr : #OmegaOne ≤ 𝔠 := by
    change #(Ordinal.ToType (Ordinal.omega 1)) ≤ 𝔠
    rw [mk_toType, Ordinal.card_omega]
    exact aleph_one_le_continuum
  have hq : #Code = 𝔠 := by
    change #((ℕ × Bool × ℕ) → Bool) = 𝔠
    rw [← power_def, mk_bool, mk_eq_aleph0, two_power_aleph0]
  change #(OmegaOne × Code) ≤ 𝔠
  rw [mk_prod, lift_id, lift_id, hq]
  exact (mul_le_mul' hr le_rfl).trans_eq (mul_eq_self aleph0_le_continuum)

/-- A Cantor retract attains the cardinal bound on the set of rows. -/
theorem cardinality : #Space = 𝔠 := by
  obtain ⟨_, _, _, _, hi⟩ := cantor_retract
  refine le_antisymm ((mk_image_le.trans (mk_set_le _)).trans labels_le_continuum) ?_
  simpa only [← power_def, mk_nat, mk_bool, two_power_aleph0] using
    mk_le_of_injective hi.injective

/-- A Cantor subspace prevents scatteredness. -/
theorem not_scattered : ¬ScatteredSpace Space := by
  intro h
  obtain ⟨i, r, hi, hr, he⟩ := cantor_retract
  have hemb : IsEmbedding i := IsEmbedding.of_leftInverse he hr hi
  exact not_subsingleton Bool
    (scatteredSpace_pi_nat_iff.mp (CompactHausdorff.scattered_of_isEmbedding hemb))

/-- A sequence of successive unit vectors converges to zero in the Cantor retract. -/
theorem nontrivial_sequence : HasNontrivialConvergentSequence Space := by
  obtain ⟨i, _, hi, _, he⟩ := cantor_retract
  obtain ⟨f, x, hf, ht⟩ := (CompactHausdorff.countablePower_hasNontrivialConvergentSequence
    (X := Bool)).out
  exact ⟨i ∘ f, i x, he.injective.comp hf, (hi.tendsto x).comp ht⟩

end TopologyByExample.OscillatingSupports
