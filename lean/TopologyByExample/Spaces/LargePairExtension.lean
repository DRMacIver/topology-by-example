/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedCantorPairs.Connected
public import TopologyByExample.Theorems.OrderedCantorPairs.Network
public import TopologyByExample.Spaces.OrderedCantorPairs.KNetwork
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.CountableSpread

/-!
# A punctiform connected space with a compact open basis and no σ-locally finite network

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrderedCantorPairs.Cube

noncomputable section

open Extension Cardinal Function

/-- The Cantor cube of weight continuum. -/
abbrev K := ℝ → Bool

/-- The ordered pair extension of the Cantor cube of weight continuum. -/
abbrev Model := Extension K

instance : Nonempty Model := ⟨base fun _ ↦ false⟩

instance : Nontrivial Model := base_injective.nontrivial

theorem punctured (x : K) : (𝓝[≠] x).NeBot := by
  classical
  let f (i : ℝ) := update x i (!x i)
  have ht : Tendsto f cofinite (𝓝 x) := by
    refine tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [(finite_singleton j).compl_mem_cofinite] with i hi
    exact (update_of_ne (show j ≠ i from Ne.symm hi) _ _).symm
  have hf : Tendsto f cofinite (𝓝[≠] x) := by
    refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within f ht
      (Eventually.of_forall fun i hi ↦ ?_)
    have he := congrFun (show f i = x from hi) i
    simp [f] at he
  exact hf.neBot

theorem strong : StronglyConnectedSpace Model := by
  have := punctured
  exact Extension.strong

theorem punctiform : PunctiformSpace Model := by
  have := CantorCubeContinuum.zeroDimensionalSpace
  exact Extension.punctiform

theorem basis : PrespectralSpace Model := by
  have := CantorCubeContinuum.zeroDimensionalSpace
  exact Extension.prespectral

theorem locally_hausdorff : LocallyHausdorffSpace Model := by
  have := CantorCubeContinuum.zeroDimensionalSpace
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hu, hx, _, ht⟩ := compact_open_charts x
  exact ⟨U, hu.mem_nhds hx, inferInstance⟩

theorem separable : SeparableSpace Model := by
  have := punctured
  have := CantorCubeContinuum.separableSpace
  exact Extension.dense.separableSpace embedding.continuous

theorem not_network : ¬SigmaLocallyFiniteNetwork Model := by
  intro h
  have := network_iff.mp h
  have : CountableNetwork K := SigmaLocallyFiniteNetwork.countable_of_lindelof
  have : HereditarilySeparableSpace K := CountableNetwork.hereditarilySeparable
  have : CountableSpread K := countableSpread_of_hereditarilySeparable
  have : Countable ℝ := countable_of_countableSpread_power (X := Bool)
  exact not_countable_univ (α := ℝ) (countable_univ)

theorem not_t2 : ¬T2Space Model := by
  intro h
  have := punctured
  obtain ⟨x, y, hn⟩ := exists_pair_ne Model
  exact hn (Extension.constant id continuous_id x y)

theorem card_cube : #K = 2 ^ 𝔠 := by
  rw [show K = (ℝ → Bool) from rfl, mk_arrow, mk_bool, mk_real, lift_id, lift_id]

theorem tips : ∃ D : Set Model, IsClosed D ∧ IsDiscrete D ∧ 2 ^ 𝔠 ≤ #D := by
  choose y hy using fun x : K ↦ exists_ne x
  let f := fun x ↦ (⟨x, y x, (hy x).symm⟩ : Edge K)
  have hf : Injective f := fun _ _ he ↦ congrArg Edge.left he
  refine ⟨range tip, ?_, discrete_tips, ?_⟩
  · rw [← image_univ]
    exact closed_tips _
  rw [mk_range_eq _ tip_injective]
  exact card_cube.ge.trans (mk_le_of_injective hf)

theorem large_discrete : ∃ D : Set Model, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  obtain ⟨D, hd, hf, hc⟩ := tips
  exact ⟨D, hd, hf, (cantor _).le.trans hc⟩

theorem card : #Model = 2 ^ 𝔠 :=
  (Extension.cardinality (X := K)).trans card_cube

theorem dimension : CountableDimensionalSpace Model := by
  have := CantorCubeContinuum.zeroDimensionalSpace
  exact Extension.countable_dimension

end

end TopologyByExample.OrderedCantorPairs.Cube
