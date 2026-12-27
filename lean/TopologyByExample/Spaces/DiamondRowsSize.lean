/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsPowers
public import TopologyByExample.Theorems.UltrametricPairs
public import TopologyByExample.Theorems.DowkerTransfers

/-!
# Size and closed copies of the row space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.DiamondRows

open Tsaban

namespace MatchedRun

variable (C : MatchedRun)

/-- The row space is uncountable, since otherwise it would have a
countable network and hence the D-property. -/
theorem uncountable : Uncountable C.Space := by
  rw [← not_countable_iff]
  intro hc
  have : CountableNetwork C.Space := CountableNetwork.of_countable
  have : SigmaLocallyFiniteNetwork C.Space := SigmaLocallyFiniteNetwork.of_countable
  exact C.not_vanDouwenDSpace vanDouwen_of_t1_sigmaLocallyFiniteNetwork

/-- There are exactly ℵ₁ distinct rows. -/
theorem card : #C.Space = ℵ₁ := by
  have := C.uncountable
  exact ((mk_range_le (f := C.toRun.x)).trans_eq card_Omega).antisymm
    (aleph_one_le_iff.mpr aleph0_lt_mk)

/-- Every nonempty power fails the D-property. -/
theorem not_d (J : Type) [Nonempty J] : ¬ VanDouwenDSpace (J → C.Space) := by
  obtain ⟨j⟩ := ‹Nonempty J›
  exact fun h ↦ C.not_vanDouwenDSpace (h.of_closedEmbedding
    (f := fun x _ ↦ x) (Function.LeftInverse.isClosedEmbedding (fun _ ↦ rfl)
      (continuous_apply j) (continuous_pi fun _ ↦ continuous_id)))

/-- A nonempty finite power has size ℵ₁. -/
theorem card_finite (J : Type) [Nonempty J] [Finite J] : #(J → C.Space) = ℵ₁ := by
  let := Fintype.ofFinite J
  rw [mk_arrow, lift_id, lift_id, C.card, mk_fintype, power_natCast,
    power_nat_eq aleph0_lt_aleph_one.le Fintype.card_pos]

/-- A countably infinite power has size continuum regardless of the
relationship between ℵ₁ and the continuum. -/
theorem card_infinite (J : Type) [Countable J] [Infinite J] : #(J → C.Space) = 𝔠 := by
  rw [mk_arrow, lift_id, lift_id, C.card, mk_eq_aleph0]
  apply le_antisymm
  · exact (power_le_power_right aleph_one_le_continuum).trans_eq continuum_power_aleph0
  · rw [← two_power_aleph0]
    exact power_le_power_right (ofNat_lt_aleph0.le.trans aleph0_lt_aleph_one.le)

end MatchedRun

/-- Every nonempty power of the diamond row space fails the D-property. -/
theorem Construction.not_d (C : Construction) (J : Type) [Nonempty J] :
    ¬ VanDouwenDSpace (J → C.Space) :=
  C.matched.not_d J

end TopologyByExample.DiamondRows
