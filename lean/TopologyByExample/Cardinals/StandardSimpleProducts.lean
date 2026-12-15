/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Cardinals.Bridges
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Discrete factors and the finite-support ordinal power

Projection onto the discrete factor bounds cellularity and Lindelöf
degree from below. In the finite-support ordinal power, each point
lies on a coordinate section, making the projection open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

private theorem mk_discReal : #(WithDiscreteTopology ℝ) = 𝔠 :=
  (mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real

private theorem cellularity_discReal_right (X : Type) [TopologicalSpace X] [Nonempty X] :
    𝔠 ≤ cellularity (X × WithDiscreteTopology ℝ) := by
  rw [← mk_discReal]
  exact (mk_le_card _).trans ((card_le_cellularity_of_discrete _).trans
    (cellularity_le_of_continuous_surjective continuous_snd Prod.snd_surjective))

theorem cellularity_rationals_discReal : 𝔠 ≤ cellularity (ℚ × WithDiscreteTopology ℝ) :=
  cellularity_discReal_right _

theorem cellularity_upper_discReal :
    𝔠 ≤ cellularity (WithUpper ℝ × WithDiscreteTopology ℝ) :=
  cellularity_discReal_right _

theorem lindelofDegree_upper_discReal :
    𝔠 ≤ lindelofDegree (WithUpper ℝ × WithDiscreteTopology ℝ) := by
  rw [← mk_discReal]
  refine (mk_le_card _).trans ((card_le_extent_of_discrete _).trans
    ((extent_le_lindelofDegree _).trans ?_))
  exact lindelofDegree_le_of_continuous_surjective continuous_snd Prod.snd_surjective

open FiniteSupportOrdinalPower

theorem weight_finOrdinalPower : weight Space ≤ ℵ₁ :=
  (weight_subtype_le {x : ℕ → Coord | ∃ n, ∀ i ≥ n, x i = base}).trans (weight_power_le
    (mk_nat.trans_le aleph0_lt_aleph_one.le) weight_omegaOnePlusOne)

private theorem open_ev : IsOpenMap (ev 0) := by
  intro U ho
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨n, hn⟩ := x.property
  let s (a : Coord) : Space := ⟨Function.update x.val 0 a, n + 1, fun i hi ↦ by
    rw [Function.update_of_ne (show i ≠ 0 by omega)]
    exact hn i (by omega)⟩
  have hs : Continuous s := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro i
    by_cases h : i = 0
    · simp only [h, Function.update_self]
      exact continuous_id
    simp only [Function.update_of_ne h]
    exact continuous_const
  have he : s (ev 0 x) = x := Subtype.ext (Function.update_eq_self _ _)
  refine Filter.mem_of_superset ((ho.preimage hs).mem_nhds
    (show ev 0 x ∈ s ⁻¹' U by rw [mem_preimage, he]; exact hx)) ?_
  exact fun a ha ↦ ⟨s a, ha, by simp [s, ev]⟩

theorem piCharacter_finOrdinalPower : ℵ₁ ≤ piCharacter Space :=
  piCharacter_omegaOnePlusOne.trans
    (piCharacter_le_of_isOpenMap open_ev (continuous_ev _) leftInverse_axis.surjective)

assert_standard_axioms piCharacter_finOrdinalPower
assert_standard_axioms lindelofDegree_upper_discReal

end TopologyByExample.Cardinals.Standard
