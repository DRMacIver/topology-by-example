/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.ReapingBounds
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Forcing.Principles.Coding
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Dominating and reaping bounds in the ambient universe

The internal bounds agree with ordinary cardinal inequalities. In particular the
hypothesis in the block construction expresses `𝔡 ≤ 𝔯`, with no assumption on
the size of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.Internal

open TransitiveModel Cardinal CardinalCharacteristics SetTheory UniverseCode MillerBridge
open scoped Filter

variable {I : ZFSet.{0}}

private noncomputable abbrev W := nat.maps nat

private theorem dominates {f g : ℕ → ℕ} :
    EventuallyLe (W.enc f) (W.enc g) ↔ f ≤ᶠ[Filter.atTop] g := by
  rw [EventuallyLe, Filter.EventuallyLE, Filter.eventually_atTop]
  refine nat.ex_iff.trans (exists_congr fun k ↦ nat.all_iff.trans
    (forall_congr' fun n ↦ imp_congr zfNat_subset_iff ?_))
  change apply (nat.graph nat f) (nat.enc n) ⊆ apply (nat.graph nat g) (nat.enc n) ↔ _
  rw [nat.apply_graph, nat.apply_graph]
  exact zfNat_subset_iff

private theorem dominates_family {D : Set (ℕ → ℕ)} :
    IsDominatingIn U (W.subsetCode D) ↔ IsDominating D := by
  have hsub : W.subsetCode D ⊆ omegaFunsIn U := W.subsetCode_subset D
  rw [IsDominatingIn, and_iff_right hsub]
  exact W.all_iff.trans (forall_congr' fun g ↦ W.ex_subset_iff.trans
    (exists_congr fun f ↦ and_congr_right' dominates))

/-- In the universe a dominating family injecting into `I` exists just when the
dominating number is at most the cardinality of `I`. -/
theorem DominatingLe.univ_iff :
    DominatingLe Set.univ I ↔ dominatingNumber ≤ ZFSet.card I := by
  constructor
  · rintro ⟨D, -, hi, hd⟩
    obtain ⟨D, rfl⟩ := (W.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hd.1)
    change HasInjectionIn U (W.subsetCode D) I at hi
    rw [hasInjectionIn_univ_iff, W.card_subsetCode] at hi
    exact (dominates_family.mp hd).dominatingNumber_le.trans hi
  · intro hd
    obtain ⟨D, hD, hc⟩ := exists_dominating_cardinal_eq
    refine ⟨W.subsetCode D, Set.mem_univ _, ?_, dominates_family.mpr hD⟩
    rwa [hasInjectionIn_univ_iff, W.card_subsetCode, hc]

private theorem infinite_preim {z : ZFSet.{0}} (hz : z ⊆ ZFSet.omega) :
    IsInfiniteSubOmega z ↔ {n : ℕ | nat.enc n ∈ z}.Infinite := by
  change IsInfiniteSubOmega z ↔ (nat.preim z).Infinite
  rw [← MillerBridge.infinite_iff]
  exact iff_of_eq (congrArg IsInfiniteSubOmega (nat.subsetCode_preim hz).symm)

private theorem splits {x y : Set ℕ} :
    (IsInfiniteSubOmega (R.enc y ∩ R.enc x) ∧ IsInfiniteSubOmega (R.enc y \ R.enc x)) ↔
      Splits x y := by
  have hy := mem_powersetIn_univ.mp (R.mem y)
  rw [infinite_preim (fun _ h ↦ hy (ZFSet.mem_inter.mp h).1),
    infinite_preim (fun _ h ↦ hy (ZFSet.mem_sdiff.mp h).1)]
  change ({n : ℕ | nat.enc n ∈ nat.subsetCode y ∩ nat.subsetCode x}.Infinite ∧
    {n : ℕ | nat.enc n ∈ nat.subsetCode y \ nat.subsetCode x}.Infinite) ↔ _
  simp only [ZFSet.mem_inter, ZFSet.mem_sdiff, nat.enc_mem]
  rfl

private theorem reaping_family {F : Set (Set ℕ)} :
    ((∀ y ∈ R.subsetCode F, IsInfiniteSubOmega y) ∧ ¬ HasSplitter U (R.subsetCode F)) ↔
      IsReapingFamily F := by
  rw [HasSplitter, R.ex_iff, IsReapingFamily]
  simp only [R.all_subset_iff, MillerBridge.infinite_iff, splits]

/-- In the universe a reaping family injecting into `I` exists just when the
reaping number is at most the cardinality of `I`. -/
theorem ReapingLe.univ_iff : ReapingLe Set.univ I ↔ reapingNumber ≤ ZFSet.card I := by
  rw [ReapingLe.iff_no_splitter (Set.mem_univ _)]
  constructor
  · rintro ⟨F, -, hi, hr⟩
    have hF : F ⊆ powersetIn U ZFSet.omega := fun y hy ↦ mem_powersetIn_univ.mpr (hr.1 y hy).1
    obtain ⟨F, rfl⟩ := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hF)
    change HasInjectionIn U (R.subsetCode F) I at hi
    rw [hasInjectionIn_univ_iff, R.card_subsetCode] at hi
    exact (reapingNumber_le_of_witness (reaping_family.mp hr)).trans hi
  · intro h
    obtain ⟨F, hF, hc⟩ := reapingNumber_exists_witness
    refine ⟨R.subsetCode F, Set.mem_univ _, ?_, reaping_family.mpr hF⟩
    rwa [hasInjectionIn_univ_iff, R.card_subsetCode, hc]

/-- Comparison in the model agrees with the usual cardinal comparison. -/
theorem DominatingLeReaping.univ_iff :
    DominatingLeReaping (Set.univ : Set ZFSet.{0}) ↔ dominatingNumber ≤ reapingNumber := by
  constructor
  · intro h
    obtain ⟨R, -, hc⟩ := reapingNumber_exists_witness
    have hr : ReapingLe Set.univ (MillerBridge.R.subsetCode R) :=
      ReapingLe.univ_iff.mpr (by rw [MillerBridge.R.card_subsetCode, hc])
    obtain ⟨B, hB, hi, hb⟩ := hr
    have hd := DominatingLe.univ_iff.mp ((h B hB hb).mono hB (Set.mem_univ _) hi)
    rwa [MillerBridge.R.card_subsetCode, hc] at hd
  · intro h B hB hb
    exact DominatingLe.univ_iff.mpr (h.trans
      (ReapingLe.univ_iff.mp ⟨B, hB, hasInjectionIn_refl hB, hb⟩))

assert_standard_axioms DominatingLeReaping.univ_iff

end TopologyByExample.Forcing.Internal
