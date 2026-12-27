/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ProductCellularity
public import TopologyByExample.Cardinals.MetricDensity

/-!
# Recovering the number of coordinates from a product

A continuous injection into a product of metric spaces bounds the
number of nontrivial input coordinates. Continuity at a single point
already suffices. Cardinalities are floored at the countable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.Cardinals

universe u v

universe w z

variable {I : Type u} {J : Type v}

private theorem coordinates_bound (s : J × ℕ → Finset I)
    (h : ∀ i, ∃ a, i ∈ s a) : lift.{v} (card I) ≤ lift.{u} (card J) := by
  have he : (⋃ a, (s a : Set I)) = Set.univ :=
    eq_univ_of_forall fun i ↦ mem_iUnion.mpr (h i)
  have hh := mk_iUnion_le_lift (fun a ↦ (s a : Set I))
  rw [he, Cardinal.mk_univ, mk_prod, lift_uzero, mk_nat, lift_aleph0, lift_mul, lift_aleph0] at hh
  have hk : ℵ₀ ≤ lift.{u} (card J) := aleph0_le_lift.mpr (aleph0_le_card J)
  rw [card, lift_max, lift_aleph0]
  refine max_le hk (hh.trans ((mul_le_mul' ?_ ?_).trans_eq (mul_eq_self hk)))
  · exact (mul_le_mul' (lift_le.mpr (mk_le_card J)) hk).trans_eq (mul_eq_self hk)
  · exact ciSup_le' fun a ↦ (show lift.{v} #(s a : Set I) ≤ ℵ₀ by simp).trans hk

theorem lift_card_le_of_injective_pi {X : I → Type w} {Y : J → Type z}
    [∀ i, TopologicalSpace (X i)] [∀ i, Nontrivial (X i)] [∀ j, MetricSpace (Y j)]
    {f : (∀ i, X i) → ∀ j, Y j} {x : ∀ i, X i} (hf : ContinuousAt f x)
    (hi : Function.Injective f) : lift.{v} (card I) ≤ lift.{u} (card J) := by
  classical
  let r (n : ℕ) := 1 / (n + 1 : ℝ)
  have hp (n) : 0 < r n := by unfold r; positivity
  have h (a : J × ℕ) : ∃ s : Finset I, ∀ y : ∀ i, X i, (∀ i ∈ s, y i = x i) →
      dist (f y a.1) (f x a.1) < r a.2 :=
    finite_coordinates_of_mem_nhds
      (Metric.tendsto_nhds.mp (((continuous_apply a.1).tendsto _).comp hf) _ (hp a.2))
  choose s hs using h
  apply coordinates_bound s
  intro i
  by_contra! hn
  obtain ⟨v, hv⟩ := exists_ne (x i)
  let y := Function.update x i v
  have he : f y = f x := by
    ext j
    refine eq_of_forall_dist_le fun ε hε ↦ ?_
    obtain ⟨n, hε⟩ := exists_nat_one_div_lt hε
    apply le_trans _ hε.le
    exact (hs (j, n) y fun k hk ↦ Function.update_of_ne
      (fun e : k = i ↦ hn (j, n) (e ▸ hk)) _ _).le
  exact hv ((Function.update_self i v x).symm.trans (congrFun (hi he) i))

/-- A homeomorphism between powers of nontrivial metric spaces preserves
the number of factors, with all countable cardinals identified. -/
theorem lift_card_of_power_homeomorph {X : Type w} {Y : Type z}
    [MetricSpace X] [MetricSpace Y] [Nontrivial X] [Nontrivial Y]
    (e : (I → X) ≃ₜ (J → Y)) : lift.{v} (card I) = lift.{u} (card J) :=
  le_antisymm (lift_card_le_of_injective_pi (x := fun _ ↦ Classical.arbitrary X)
    e.continuous.continuousAt e.injective)
    (lift_card_le_of_injective_pi (x := fun _ ↦ Classical.arbitrary Y)
      e.symm.continuous.continuousAt e.symm.injective)

end TopologyByExample.Cardinals
