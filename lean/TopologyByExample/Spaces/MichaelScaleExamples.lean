/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleTests
public import TopologyByExample.Spaces.MichaelScaleProducts

/-!
# Two Michael scales with contrasting category behaviour

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open Cardinal CardinalCharacteristics CoverGames

/-- In each explicit example, every code has an odd position. -/
theorem full_odd : ∀ x ∈ full.family.codes, ∃ i, x (2 * i + 1) = true :=
  change_odd _ _

theorem thin_odd : ∀ x ∈ thinScale.family.codes, ∃ i, x (2 * i + 1) = true :=
  change_odd _ _

theorem full_cofinal (h : boundingNumber = dominatingNumber) : IsDominating (range full.seq) :=
  standard.dominates_change _ (standard_dominates h)

theorem thin_cofinal (h : boundingNumber = dominatingNumber) :
    IsDominating (range thinScale.seq) :=
  standard.dominates_change _ (standard_dominates h)

theorem uncountable_of_size {I : Type} (hi : #I = 𝔠) : Uncountable I :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_eq hi.symm)

theorem first_le : #WideDiscrete.First ≤ 𝔠 :=
  WideDiscrete.mk_first.trans_le aleph_one_le_continuum

theorem Scale.full_card (s : Scale) (I : Type) (hi : #I = 𝔠) :
    #(s.Power I) = 2 ^ 𝔠 := by
  have := uncountable_of_size hi
  rw [s.infinite_card, hi]

/-- Productively Lindelöf spaces of size ℵ₁ are ω-Menger in ZFC. -/
theorem omega_menger_aleph_one {X : Type*} [TopologicalSpace X]
    (h : ProductivelyLindelof X) (hc : #X = ℵ₁) : Wins .omega .fin .sequence X := by
  obtain ⟨e⟩ : Nonempty (WideDiscrete.First ≃ X) := lift_mk_eq'.mp (by
    rw [WideDiscrete.mk_first, hc, lift_aleph, lift_aleph, Ordinal.lift_one, Ordinal.lift_one])
  let : TopologicalSpace WideDiscrete.First := induced e inferInstance
  have he : WideDiscrete.First ≃ₜ X :=
    { e with
      continuous_toFun := continuous_induced_dom
      continuous_invFun := continuous_induced_rng.mpr (by
        exact continuous_id.congr (fun x ↦ (e.apply_symm_apply x).symm)) }
  exact (wins_iff he).mp (omega_menger_small WideDiscrete.mk_first.le
    (h.image he.symm.continuous he.symm.surjective))

end TopologyByExample.MichaelScale
