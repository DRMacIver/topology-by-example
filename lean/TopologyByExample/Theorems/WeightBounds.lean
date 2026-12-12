/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.ManyOriginsCardinality

/-!
# Weight bounds from small underlying sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A countable space has at most continuum many subsets, so its weight is at most
the continuum. -/
theorem countable_weightAtMostContinuum [Countable X] : WeightAtMostContinuum X := by
  refine ⟨{U : Set X | IsOpen U}, isTopologicalBasis_of_isOpen_of_nhds
    (fun _ h ↦ h) (fun _ U hx ho ↦ ⟨U, ho, hx, Subset.rfl⟩), ?_⟩
  calc
    _ ≤ #(Set X) := mk_set_le _
    _ = 2 ^ #X := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

/-- The union of countable open neighbourhood bases is a basis. -/
theorem firstCountable_cardAtMostContinuum_weightAtMostContinuum [FirstCountableTopology X]
    (h : #X ≤ 𝔠) : WeightAtMostContinuum X := by
  choose U hU hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  let f : X × ULift.{u} ℕ → Set X := fun p ↦ U p.1 p.2.down
  refine ⟨range f, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact (hU p.1 p.2.down).2
  · intro x V hx ho
    obtain ⟨n, hn⟩ := (hb x).mem_iff.mp (ho.mem_nhds hx)
    exact ⟨U x n, ⟨(x, ⟨n⟩), rfl⟩, (hU x n).1, hn⟩
  · calc
      #(range f) ≤ #(X × ULift.{u} ℕ) := mk_range_le
      _ = #X * ℵ₀ := by simp [mk_prod]
      _ ≤ 𝔠 * 𝔠 := mul_le_mul' h aleph0_lt_continuum.le
      _ = 𝔠 := mul_eq_self aleph0_lt_continuum.le

omit [TopologicalSpace X] in
/-- Every space of cardinality $\aleph_1$ has cardinality at most the continuum. -/
theorem cardAtMostContinuum_of_aleph_one (h : #X = aleph 1) : #X ≤ 𝔠 :=
  h.trans_le aleph_one_le_continuum

open WithOrigins in
/-- Distinct origins need distinct basic sets inside their own sheets. -/
theorem ManyOriginsCardinality.not_weightAtMostContinuum :
    ¬ WeightAtMostContinuum (LineWithOrigins (Set ℝ)) := by
  rintro ⟨B, hB, hc⟩
  have h (i : Set ℝ) : ∃ b : B, (origin i : LineWithOrigins (Set ℝ)) ∈ b.val ∧
      b.val ⊆ range (chart i) := by
    obtain ⟨U, hu, h₁, h₂⟩ := hB.mem_nhds_iff.mp
      ((isOpen_range_chart (X := ℝ) (p := 0) i).mem_nhds (origin_mem_range_chart_iff.mpr rfl))
    exact ⟨⟨U, hu⟩, h₁, h₂⟩
  choose f hf hs using h
  have hinj : Function.Injective f := by
    intro i j hij
    exact origin_mem_range_chart_iff.mp (hs j (hij ▸ hf i))
  have hle := (mk_le_of_injective hinj).trans hc
  rw [mk_set, mk_real] at hle
  exact (cantor 𝔠).not_ge hle

/-- Pass to the one-point compactification to bound the weight of a locally compact
Hausdorff space by the continuum. -/
theorem weaklyLocallyCompact_t2_cardAtMostContinuum_weightAtMostContinuum
    [WeaklyLocallyCompactSpace X] [T2Space X] (h : #X ≤ 𝔠) : WeightAtMostContinuum X := by
  apply CompactHausdorff.onePoint_weightAtMostContinuum_iff_of_locallyCompact_t2.mp
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (CompactHausdorff.onePoint_cardinalityAtMostContinuum_iff.mpr h)

end TopologyByExample
