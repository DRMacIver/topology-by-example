/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Ordinal.Topology
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Order.OrderIsoNat
public import Mathlib.Topology.Order.MonotoneConvergence

/-!
# The ordinals up to `ω₁ · ω` of countable cofinality

Let `X` be the subspace of the ordinal space consisting of the ordinals `α ≤ ω₁ · ω` of countable
cofinality: it is obtained from `ω₁ · ω + 1` by deleting the points `ω₁ · (n + 1)`, which have
cofinality `ω₁`. Then `X` is a Hausdorff, completely normal space (a subspace of a linearly
ordered space), it is sequentially compact, and it is not weakly locally compact.

* Every sequence of ordinals has a subsequence that is either nonincreasing, hence converging to
  its least value, or strictly increasing, hence converging to its supremum, which has countable
  cofinality and so lies in `X`.
* A compact neighbourhood of the top point `ω₁ · ω` would contain all points of `X` in some
  interval `(l, ω₁ · ω]`; being compact it is closed in the ordinals, so it would contain a
  deleted point `ω₁ · (n + 1) > l`, which is a limit of successor ordinals in that interval.

The space is defined in `Type 1` and then transported to a homeomorphic copy in `Type`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Ordinal Cardinal Order

namespace TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals

/-- The ordinals `α ≤ ω₁ · ω` of countable cofinality, as a set of ordinals. -/
def carrierSet : Set Ordinal.{0} := {α | α ≤ ω₁ * ω ∧ α.cof ≤ ℵ₀}

/-- Membership in `carrierSet`. -/
theorem mem_carrierSet {α : Ordinal.{0}} : α ∈ carrierSet ↔ α ≤ ω₁ * ω ∧ α.cof ≤ ℵ₀ := Iff.rfl

/-- The ordinals `α ≤ ω₁ · ω` of countable cofinality, with the subspace topology. -/
abbrev Big : Type 1 := carrierSet

/-- The ordinal `ω₁ · ω` has countable cofinality. -/
theorem cof_omega_one_mul_omega0 : (ω₁ * ω : Ordinal.{0}).cof = ℵ₀ := by
  rw [cof_mul (omega_pos 1).ne' isSuccLimit_omega0.isSuccPrelimit, cof_omega0]

/-- The top point `ω₁ · ω` of `Big`. -/
def top : Big := ⟨ω₁ * ω, le_rfl, cof_omega_one_mul_omega0.le⟩

/-- The points `ω₁ · (n + 1)` have uncountable cofinality. -/
theorem aleph0_lt_cof_omega_one_mul (n : ℕ) : ℵ₀ < (ω₁ * ((n : Ordinal.{0}) + 1)).cof := by
  rw [mul_add_one, cof_add _ (omega_pos 1).ne', cof_omega_one]
  exact aleph0_lt_aleph_one

/-- `Big` is sequentially compact. -/
theorem big_seqCompactSpace : SeqCompactSpace Big := by
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq (· < ·)
    (fun n ↦ (x n : Ordinal.{0}))
  · -- a strictly increasing subsequence converges to its supremum
    set f : ℕ → Ordinal.{0} := fun n ↦ (x (g n) : Ordinal.{0})
    have hf : StrictMono f := fun m n h ↦ hg m n h
    have hmem : (⨆ n, f n) ∈ carrierSet :=
      ⟨Ordinal.iSup_le fun n ↦ (mem_carrierSet.mp (x (g n)).property).1,
        by rw [cof_iSup hf, cof_nat]⟩
    refine ⟨⟨_, hmem⟩, mem_univ _, g, g.strictMono, ?_⟩
    rw [tendsto_subtype_rng]
    exact tendsto_atTop_ciSup hf.monotone bddAbove_of_small
  · -- a nonincreasing subsequence is antitone and converges to its least value
    set f : ℕ → Ordinal.{0} := fun n ↦ (x (g n) : Ordinal.{0})
    have hf : Antitone f := fun m n h ↦ by
      rcases h.lt_or_eq with h | h
      · exact not_lt.mp (hg m n h)
      · rw [h]
    obtain ⟨k, hk⟩ : (⨅ n, f n) ∈ range f := csInf_mem (range_nonempty f)
    refine ⟨x (g k), mem_univ _, g, g.strictMono, ?_⟩
    rw [tendsto_subtype_rng]
    have := tendsto_atTop_ciInf hf (OrderBot.bddBelow _)
    rwa [← hk] at this

/-- The point `ω₁ · ω` has no compact neighbourhood in `Big`. -/
theorem big_not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Big := by
  intro h
  obtain ⟨K, hK, hKn⟩ := h.exists_compact_mem_nhds top
  obtain ⟨U, hU, hUK⟩ := (mem_nhds_subtype _ _ _).mp hKn
  obtain ⟨l, hl, hlU⟩ := exists_Ioc_subset_of_mem_nhds hU ⟨0, mul_pos (omega_pos 1) omega0_pos⟩
  -- a deleted point `β = ω₁ · (n + 1)` above `l`
  have hω : (ω₁ : Ordinal.{0}) ≠ 0 := (omega_pos 1).ne'
  have hq : l / ω₁ < ω := (lt_mul_iff_div_lt hω).mp hl
  obtain ⟨n, hn⟩ := lt_omega0.mp hq
  set β : Ordinal.{0} := ω₁ * ((n : Ordinal.{0}) + 1) with hβ
  have hlβ : l < β := by
    have := lt_mul_succ_div l hω
    rwa [hn, succ_eq_add_one] at this
  have hβc : β < ω₁ * ω := by
    rw [hβ, mul_lt_mul_iff_right₀ (omega_pos 1)]
    exact_mod_cast natCast_lt_omega0 (n + 1)
  have hcof := aleph0_lt_cof_omega_one_mul n
  have hlim : IsSuccLimit β := one_lt_cof_iff.mp (one_lt_aleph0.trans hcof)
  -- `β` lies in the closure of the image of `K`
  have hcl : β ∈ closure (Subtype.val '' K) := by
    rw [mem_closure_iff_nhds]
    intro V hV
    obtain ⟨m, hm, hmV⟩ := exists_Ioc_subset_of_mem_nhds hV ⟨l, hlβ⟩
    set γ := max l m + 1
    have hγβ : γ < β := hlim.add_one_lt (max_lt hlβ hm)
    have hγl : l < γ := (le_max_left l m).trans_lt (lt_add_one _)
    have hγm : m < γ := (le_max_right l m).trans_lt (lt_add_one _)
    have hγX : γ ∈ carrierSet := ⟨(hγβ.trans hβc).le, by rw [cof_add_one]; exact one_le_aleph0⟩
    refine ⟨γ, hmV ⟨hγm, hγβ.le⟩, ⟨γ, hγX⟩, hUK ?_, rfl⟩
    exact hlU ⟨hγl, (hγβ.trans hβc).le⟩
  have hcomp : IsCompact (Subtype.val '' K) := hK.image continuous_subtypeVal
  obtain ⟨y, _, hy⟩ := hcomp.isClosed.closure_subset hcl
  have hy2 : (y : Ordinal.{0}) ∈ carrierSet := y.property
  have : β.cof ≤ ℵ₀ := hy ▸ (mem_carrierSet.mp hy2).2
  exact absurd hcof (not_lt.mpr this)

/-- `Big` is small, being a set of ordinals bounded by `ω₁ · ω`. -/
instance : Small.{0} Big :=
  small_subset (s := Iic (ω₁ * ω)) (t := carrierSet) fun _ h ↦ (mem_carrierSet.mp h).1

/-- A homeomorphic copy of `Big` in `Type`. -/
def Space : Type := Shrink.{0} Big

/-- The topology of `Space`, transported from `Big`. -/
instance : TopologicalSpace Space := TopologicalSpace.induced (equivShrink Big).symm inferInstance

/-- `Space` is homeomorphic to `Big`. -/
def homeomorph : Space ≃ₜ Big :=
  Equiv.toHomeomorphOfIsInducing (X := Space) (equivShrink Big).symm
    (Topology.IsInducing.induced _)

/-- `Space` is Hausdorff and completely normal, being a subspace of the ordinals. -/
instance : T5Space Space := homeomorph.isEmbedding.t5Space

/-- `Space` is sequentially compact. -/
instance : SeqCompactSpace Space := by
  have := big_seqCompactSpace
  refine ⟨?_⟩
  rw [homeomorph.isInducing.isSeqCompact_iff, image_univ, homeomorph.range_coe]
  exact isSeqCompact_univ

/-- `Space` is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Space := fun _ ↦
  big_not_weaklyLocallyCompactSpace homeomorph.symm.isClosedEmbedding.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals
