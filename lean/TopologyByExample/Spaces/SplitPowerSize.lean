/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerWitness
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Size and first countability of split Cantor powers

The only data not recorded by the ordinary Cantor sequence are
the two sides at split points. Countable powers preserve the
continuum bound and the countable local bases.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open OpenProblems.Solutions.TbeOp0149 Cardinal

theorem cantor_card : #Cantor = 𝔠 := by
  change #(ℕ → Bool) = 𝔠
  rw [mk_arrow, lift_id, lift_id, mk_nat, mk_bool, two_power_aleph0]

namespace SplitSet

variable (A : SplitSet) (I : Type)

theorem first [Countable I] : FirstCountableTopology (I → A.Point) := by
  have : FirstCountableTopology A.Point :=
    ⟨fun p ↦ (nhds_basis_N p).isCountablyGenerated⟩
  infer_instance

theorem diagonal [Nonempty I] : IsEmbedding (fun p : A.Point ↦ fun _ : I ↦ p) := by
  refine ((continuous_pi fun _ ↦ continuous_id).isClosedEmbedding ?_).isEmbedding
  intro p q he
  exact congrFun he (Classical.arbitrary I)

theorem not_metric [Nonempty I] : ¬MetrizableSpace (I → A.Point) := by
  intro _
  exact not_metrizableSpace A.uncountable (A.diagonal I).metrizableSpace

theorem factor_card : #A.Point = 𝔠 := by
  have hu : Surjective (fun p : Cantor × Bool ↦
      OpenProblems.Solutions.TbeOp0149.mk (Y := A.Y) p.1 p.2) :=
    fun p ↦ ⟨(base p, side p), mk_base_side p⟩
  have hl : Surjective (base (Y := A.Y)) :=
    fun x ↦ ⟨OpenProblems.Solutions.TbeOp0149.mk x false, rfl⟩
  apply le_antisymm ((mk_le_of_surjective hu).trans ?_) (cantor_card.ge.trans
    (mk_le_of_surjective hl))
  rw [mk_prod, lift_id, lift_id, cantor_card, mk_bool, continuum_mul_ofNat]

variable [Nonempty I] [Countable I]

theorem card : #(I → A.Point) = 𝔠 := by
  apply le_antisymm _ (A.factor_card.ge.trans (mk_le_of_injective (A.diagonal I).injective))
  rw [mk_arrow, lift_id, lift_id, A.factor_card]
  exact (power_le_power_left continuum_ne_zero mk_le_aleph0).trans_eq
    continuum_power_aleph0

theorem card_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : #(I → A.Point) = ℵ₁ :=
  (A.card I).trans h

theorem card_not_ch (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : ¬#(I → A.Point) = ℵ₁ :=
  fun he ↦ h ((A.card I).symm.trans he)

end SplitSet

end TopologyByExample.SplitPower
