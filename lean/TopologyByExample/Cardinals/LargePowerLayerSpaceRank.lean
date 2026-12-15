/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerLayerSpaceBounds
public import TopologyByExample.Cardinals.CoreCoverage

/-!
# The order of the layered first-countable space

The number of points forces the density by the bound on the cardinality
of first-countable Hausdorff spaces. A discrete summand fixes both
cellularity and Lindelöf degree without increasing density or character.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Cardinals.Layers

variable {κ μ : Cardinal.{0}}

namespace Point

theorem mk_point (s : Scheme κ μ) : #(Point s) = μ := by
  have h := s.countable_le.trans s.le
  have e : Point s ≃ List ℕ × (s.A ⊕ s.S) :=
    ⟨fun x ↦ (x.tag, x.label), fun x ↦ ⟨x.1, x.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  apply le_antisymm
  · rw [mk_congr e, mk_prod, mk_sum, lift_id, lift_id, lift_id, lift_id, s.mk_A]
    exact Cardinal.mul_le_of_le h (mk_le_aleph0.trans h)
      ((add_le_add le_rfl (s.mk_S.trans s.le)).trans_eq (Cardinal.add_eq_self h))
  refine s.mk_A.ge.trans ?_
  exact mk_le_of_injective (f := fun a : s.A ↦ (⟨[], .inl a⟩ : Point s))
    fun _ _ he ↦ Sum.inl.inj (congrArg label he)

instance (s : Scheme κ μ) : Infinite (Point s) :=
  aleph0_le_mk_iff.mp (by rw [mk_point]; exact s.countable_le.trans s.le)

theorem card_eq (s : Scheme κ μ) : card (Point s) = μ :=
  (card_eq_mk _).trans (mk_point s)

theorem density_eq (s : Scheme 𝔠 (Order.succ 𝔠)) :
    density (Point s) = Order.succ 𝔠 := by
  refine le_antisymm ((density_le_card _).trans_eq (card_eq s)) (Order.succ_le_of_lt ?_)
  by_contra! h
  have hc := card_le_density_pow_character (Point s)
  rw [card_eq, character_eq] at hc
  exact (Order.lt_succ (𝔠 : Cardinal.{0})).not_ge
    (hc.trans ((power_le_power_right h).trans_eq continuum_power_aleph0))

theorem weight_eq (s : Scheme κ μ) (hd : density (Point s) = μ) : weight (Point s) = μ := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    (hd.ge.trans (density_le_weight _))
  rw [card_eq, character_eq, max_eq_left (s.countable_le.trans s.le)]

end Point

/-- The six values of the layered space with a discrete summand. -/
theorem vec (s : Scheme κ μ) (hd : density (Point s) = μ) :
    classicSixVec (Point s ⊕ DiscreteCard κ) =
      ![κ, μ, μ, κ, ℵ₀, μ] := by
  have := DiscreteCard.infinite s.countable_le
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, Point.cellularity_le, hd,
    Point.weight_eq s hd, Point.lindelofDegree_le, Point.character_eq, Point.card_eq,
    DiscreteCard.cellularity_eq s.countable_le, DiscreteCard.density_eq s.countable_le,
    DiscreteCard.weight_eq s.countable_le, DiscreteCard.lindelofDegree_eq s.countable_le,
    DiscreteCard.character_eq, DiscreteCard.card_eq s.countable_le, s.le]

end TopologyByExample.Cardinals.Layers

namespace TopologyByExample.Cardinals.BranchTests

open Layers

/-- A scheme suffices for a first-countable realisation of the last GCH order. -/
theorem rank_of_scheme (s : Scheme 𝔠 (Order.succ 𝔠)) : Coverage.Realised Coverage.smallDegree := by
  have := DiscreteCard.infinite (aleph0_le_continuum : ℵ₀ ≤ (𝔠 : Cardinal.{0}))
  refine ⟨Point s ⊕ DiscreteCard 𝔠, inferInstance, inferInstance, inferInstance, ?_⟩
  have he : classicEightVec (Point s ⊕ DiscreteCard 𝔠) = fun i ↦
      succChain ((![0, 1, 1, 2, 2, 1, 0, 2] : Fin 8 → ℕ) i) := by
    funext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun (vec s (Point.density_eq s)) 0
    · exact congrFun (vec s (Point.density_eq s)) 1
    · exact congrFun (vec s (Point.density_eq s)) 2
    · exact congrFun (vec s (Point.density_eq s)) 3
    · exact congrFun (vec s (Point.density_eq s)) 4
    · exact congrFun (vec s (Point.density_eq s)) 5
  rw [he, denseRank8_comp_strictMono succChain_strictMono]
  rfl

assert_standard_axioms rank_of_scheme

end TopologyByExample.Cardinals.BranchTests
