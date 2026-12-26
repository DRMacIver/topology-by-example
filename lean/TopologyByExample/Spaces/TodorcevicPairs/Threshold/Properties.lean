/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Threshold
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Submetrizable

/-!
# Cardinal bounds for Todorčević's finite-power examples

The diagonal of the upper power gives a sharp lower bound on the size of a network
of the original space. The sheet and scale coordinates alone already distinguish
points and induce a coarser metrizable topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Cardinal Order Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.TodorcevicPairs.Threshold

local notation "Γ" => BoundingIndex
variable {n : ℕ}

instance (n : ℕ) : Uncountable (Space n) :=
  aleph0_lt_mk_iff.mp (aleph0_lt_boundingNumber.trans_eq (cardinality n).symm)

instance (n : ℕ) : SubmetrizableSpace (Space n) := by
  let code (p : Space n) (k : ℕ) := read p (.inl k)
  have hc : Continuous code := continuous_pi fun k ↦
    (continuous_apply (.inl k)).comp inducing.continuous
  have hi : Function.Injective code := by
    rintro ⟨i, a⟩ ⟨j, b⟩ h
    have he : i = j := Fin.ext (congrFun h 0)
    have hr : a = b := Scale.injective (funext fun k ↦ congrFun h (k + 1))
    rw [he, hr]
  refine ⟨_, continuous_iff_le_induced.mp hc, ?_⟩
  let : TopologicalSpace (Space n) := induced code inferInstance
  exact (IsEmbedding.induced hi).metrizableSpace

/-- The test at a rank defines a clopen set. -/
theorem isClopen_test (a : Γ) : IsClopen {x : Space n | test x a = 1} :=
  (isClopen_discrete {1}).preimage ((continuous_apply (.inr a)).comp inducing.continuous)

/-- For the parameter zero each rank is the only point passing its own test. -/
theorem discrete_zero : DiscreteTopology (Space 0) := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  rintro ⟨i, a⟩
  have h : ({⟨i, a⟩} : Set (Space 0)) = {x : Space 0 | test x a = 1} := by
    ext ⟨j, b⟩
    have hall (k l : Fin (0 + 1)) : k = l := Fin.ext (by omega)
    change Space.mk j b = Space.mk i a ↔ test (Space.mk j b) a = 1
    rw [test_eq_one, Space.mk.injEq]
    exact ⟨fun h ↦ Or.inl h.2, fun h ↦ ⟨hall j i, h.resolve_right (not_not.mpr (hall _ _))⟩⟩
  exact h.symm ▸ (isClopen_test a).isOpen

private theorem uncountable_diagonal (n : ℕ) : ¬(diagonal n).Countable := by
  intro h
  exact aleph0_lt_boundingNumber.not_ge
    ((cardinality_diagonal n).symm.trans_le (le_aleph0_iff_set_countable.mpr h))

/-- Countable spread fails in the upper power. -/
theorem not_countableSpread_power (n : ℕ) : ¬CountableSpread (Fin (n + 1) → Space n) :=
  fun h ↦ uncountable_diagonal n (h.out _ (isDiscrete_diagonal n))

/-- The closed discrete diagonal prevents the upper power from being Lindelöf. -/
theorem not_lindelof_power (n : ℕ) : ¬LindelofSpace (Fin (n + 1) → Space n) :=
  fun _ ↦ uncountable_diagonal n ((isClosed_diagonal n).isLindelof.countable_of_isDiscrete
    (isDiscrete_diagonal n))

/-- None of the spaces is σ-compact. -/
theorem not_sigmaCompact (n : ℕ) : ¬SigmaCompactSpace (Space n) :=
  fun _ ↦ not_lindelof_power n inferInstance

/-- None of the spaces is compact. -/
theorem not_compact (n : ℕ) : ¬CompactSpace (Space n) :=
  fun _ ↦ not_sigmaCompact n inferInstance

/-- A network has to distinguish the tuples of the diagonal. -/
theorem networkWeight (n : ℕ) : Cardinals.networkWeight (Space n) = boundingNumber := by
  apply le_antisymm
  · apply (Cardinals.networkWeight_le_card _).trans
    exact (Cardinals.card_le_iff aleph0_lt_boundingNumber.le).mpr (cardinality n).le
  obtain ⟨N, hn, hc⟩ := Cardinals.exists_network_mk_le_networkWeight (Space n)
  choose V hv hm hs using fun a i ↦ hn (row n a i) _ (isClopen_test a).isOpen
    ((test_eq_one _ _).mpr (Or.inl rfl))
  let code (a : Γ) (i : Fin (n + 1)) : N := ⟨V a i, hv a i⟩
  have hi : Function.Injective code := by
    intro a b h
    let i := label n (Scale.color b a)
    have he : V a i = V b i := congrArg Subtype.val (congrFun h i)
    have hb : row n b i ∈ V a i := he.symm ▸ hm b i
    exact ((test_eq_one _ _).mp (hs a i hb) |>.resolve_right fun h' ↦ h' rfl).symm
  apply cardinal_boundingIndex.symm.trans_le
  apply (mk_le_of_injective hi).trans
  rw [mk_arrow, lift_uzero, lift_uzero, mk_fin]
  exact power_nat_le_max.trans (max_le hc (Cardinals.aleph0_le_networkWeight _))

/-- The spaces have no countable network. -/
theorem not_countableNetwork (n : ℕ) : ¬CountableNetwork (Space n) :=
  fun _ ↦ aleph0_lt_boundingNumber.not_ge ((networkWeight n).symm.trans_le CountableNetwork.weight)

/-- The finite cylinders attain the same cardinal bound as arbitrary networks. -/
theorem weight (n : ℕ) : Cardinals.weight (Space n) = boundingNumber := by
  refine le_antisymm ?_ ((networkWeight n).symm.trans_le (Cardinals.networkWeight_le_weight _))
  let J := ℕ ⊕ Γ
  let W (p : Space n × Finset J) := {y : Space n | ∀ j ∈ p.2, read y j = read p.1 j}
  have hb : IsTopologicalBasis (range W) := by
    apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨p, rfl⟩
      have he : W p = ⋂ j ∈ p.2, {y | read y j = read p.1 j} :=
        Set.ext fun _ ↦ ⟨fun h ↦ mem_iInter₂.mpr h, fun h ↦ mem_iInter₂.mp h⟩
      rw [he]
      exact isOpen_biInter_finset fun j _ ↦ (isOpen_discrete {read p.1 j}).preimage
        ((continuous_apply j).comp inducing.continuous)
    · intro x U hx hu
      obtain ⟨F, hF⟩ := finite_tests inducing (hu.mem_nhds hx)
      exact ⟨W (x, F), mem_range_self _, fun _ _ ↦ rfl, fun y hy ↦ hF y hy⟩
  apply (Cardinals.weight_le_iff aleph0_lt_boundingNumber.le).mpr
  refine ⟨_, hb, mk_range_le.trans ?_⟩
  have hj : #J = boundingNumber := by
    dsimp [J]
    rw [mk_sum, mk_nat, cardinal_boundingIndex, lift_uzero, lift_uzero,
      add_eq_right aleph0_lt_boundingNumber.le aleph0_lt_boundingNumber.le]
  have : Infinite J := aleph0_le_mk_iff.mp (aleph0_lt_boundingNumber.le.trans_eq hj.symm)
  rw [mk_prod, lift_uzero, lift_uzero, mk_finset_of_infinite, hj, cardinality,
    mul_eq_self aleph0_lt_boundingNumber.le]

end TopologyByExample.TodorcevicPairs.Threshold
