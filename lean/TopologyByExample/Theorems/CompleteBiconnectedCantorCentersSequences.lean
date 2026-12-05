/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCantorCenters
public import TopologyByExample.Theorems.CompleteBiconnectedCantorHomeomorphSequences

/-!
# Orienting a Cantor parametrization at a prescribed port

At a regular Cantor coordinate, every dense set has an injective sequence
approaching from the left. The relative homeomorphism construction can send
this sequence to a prescribed accumulating subset of the target dense set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter Metric

namespace TopologyByExample.Conj5CantorCenters

open MillerPlane Conj5CantorHomeomorph

/-- Every dense Cantor set accumulates from the left at each regular coordinate. -/
theorem mem_closure_left_dense {D : Set cantorSet} (hD : Dense D)
    {x : cantorSet} (hx : x ∉ exceptionalCoordinates) :
    x ∈ closure (D ∩ {z | (z : ℝ) < (x : ℝ)}) := by
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  obtain ⟨z, hz⟩ := exists_cantor_between_left hx (by linarith : (x : ℝ) - ε < x)
  let U : Set cantorSet := (Subtype.val : cantorSet → ℝ) ⁻¹' Ioo ((x : ℝ) - ε) x
  have hU : IsOpen U := isOpen_Ioo.preimage continuous_subtypeVal
  obtain ⟨y, hyU, hyD⟩ := hD.inter_open_nonempty U hU ⟨z, hz⟩
  refine ⟨y, ⟨hyD, hyU.2⟩, ?_⟩
  change dist (x : ℝ) y < ε
  rw [Real.dist_eq, abs_of_pos (sub_pos.mpr hyU.2)]
  linarith [hyU.1]

/-- A dense set supplies an injective left-approaching sequence at every regular coordinate. -/
theorem exists_left_sequence {D : Set cantorSet} (hD : Dense D)
    {x : cantorSet} (hx : x ∉ exceptionalCoordinates) :
    ∃ a : ℕ → cantorSet, Function.Injective a ∧
      (∀ n, a n ∈ D ∧ (a n : ℝ) < (x : ℝ)) ∧ Tendsto a atTop (𝓝 x) := by
  exact exists_injective_sequence_tendsto (mem_closure_left_dense hD hx)
    (fun h ↦ lt_irrefl (x : ℝ) h.2)

/-- The ternary Cantor set, as a space, has no isolated points. -/
theorem cantor_perfectSpace : PerfectSpace cantorSet := by
  constructor
  rw [preperfect_iff_nhds]
  intro x _ U hU
  obtain ⟨V, hVU, hVo, hxV⟩ := _root_.mem_nhds_iff.mp hU
  obtain ⟨y, hyV, hyx⟩ := exists_cantor_point_avoiding_countable
    (countable_singleton x) hVo ⟨x, hxV⟩
  exact ⟨y, ⟨hVU hyV, mem_univ _⟩, hyx⟩

/-- A prescribed dense-set accumulation can be approached from the left in the source Cantor set. -/
theorem exists_homeomorph_with_left_sequence {Y : Type*} [MetricSpace Y]
    [CompactSpace Y] [ZeroDimensionalSpace Y] [PerfectSpace Y] [Nonempty Y]
    {D : Set cantorSet} {E A : Set Y} (hD : Dense D) (hDc : D.Countable)
    (hE : Dense E) (hEc : E.Countable) {x : cantorSet} {y : Y}
    (hx : x ∉ exceptionalCoordinates) (hxD : x ∈ D) (hyE : y ∈ E)
    (hy : y ∈ closure A) (hyA : y ∉ A) (hAE : A ⊆ E) :
    ∃ (e : cantorSet ≃ₜ Y) (a : ℕ → cantorSet), e x = y ∧ e '' D = E ∧
      Function.Injective a ∧ (∀ n, a n ∈ D ∧ (a n : ℝ) < (x : ℝ) ∧ e (a n) ∈ A) ∧
      Tendsto a atTop (𝓝 x) := by
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let : TotallyDisconnectedSpace cantorSet :=
    totallyDisconnectedSpace_subtype_iff.mpr
      BernsteinMeagreReservoir.totallyDisconnected_cantorSet
  let : PerfectSpace cantorSet := cantor_perfectSpace
  let : Nonempty cantorSet := ⟨x⟩
  obtain ⟨a, hai, haD, ha⟩ := exists_left_sequence hD hx
  obtain ⟨b, hbi, hbA, hb⟩ := exists_injective_sequence_tendsto hy hyA
  have hax (n : ℕ) : a n ≠ x := by
    intro he
    exact lt_irrefl (x : ℝ) (he ▸ (haD n).2)
  have hby (n : ℕ) : b n ≠ y := fun he ↦ hyA (he ▸ hbA n)
  obtain ⟨e, hex, hea, heD⟩ := exists_homeomorph_sequences hD hDc hE hEc
    ha hb hai hbi hax hby ⟨fun _ ↦ hyE, fun _ ↦ hxD⟩
    (fun n ↦ ⟨fun _ ↦ hAE (hbA n), fun _ ↦ (haD n).1⟩)
  refine ⟨e, a, hex, heD, hai, fun n ↦ ⟨(haD n).1, (haD n).2, ?_⟩, ha⟩
  rw [hea n]
  exact hbA n

end TopologyByExample.Conj5CantorCenters
