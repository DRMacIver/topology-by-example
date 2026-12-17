/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
public import TopologyByExample.Theorems.CompactHausdorffBatch7Yakovlev
import all TopologyByExample.Theorems.CompactHausdorffBatch14PFA
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# The Dow–Juhász bound for Lindelöf spaces of countable tightness

The complements of the closed tails of an uncountable free sequence have
no countable subcover. In a Lindelöf space they cannot cover at all, so
countable tightness gives a contradiction. This extends the application of
the Dow–Juhász forcing argument from compact spaces to Lindelöf spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Cardinal TopologicalSpace
open TopologyByExample.SetTheory TopologyByExample.OrdinalCombinatorics
open scoped TopologyByExample

namespace TopologyByExample.CompactHausdorff

universe u

/-- In a Lindelöf space, an uncountable free sequence contradicts countable tightness. -/
theorem lindelof_not_countablyTight_of_free {X : Type u} [TopologicalSpace X]
    [LindelofSpace X] {x : OrdinalCombinatorics.OmegaOne → X}
    (hx : IsFreeSeq x) : ¬CountablyTightSpace X := by
  intro hct
  have hne_inter :
      (⋂ α : OrdinalCombinatorics.OmegaOne, closure (x '' Ici α)).Nonempty := by
    by_contra h
    let U (α : OrdinalCombinatorics.OmegaOne) := (closure (x '' Ici α))ᶜ
    have hcov : Set.univ ⊆ ⋃ α, U α := by
      intro z _
      by_contra hz
      exact h ⟨z, mem_iInter.mpr fun α ↦ by_contra fun hn ↦ hz (mem_iUnion.mpr ⟨α,hn⟩)⟩
    obtain ⟨s,hs,hsub⟩ := isLindelof_univ.elim_countable_subcover U
      (fun _ ↦ isClosed_closure.isOpen_compl) hcov
    obtain ⟨β,hβ⟩ := exists_bound_of_countable hs
    obtain ⟨α,hα,ha⟩ := mem_iUnion₂.mp (hsub (mem_univ (x β)))
    exact ha (subset_closure ⟨β,mem_Ici.mpr (hβ hα).le,rfl⟩)
  obtain ⟨z, hz⟩ := hne_inter
  have hz_range : z ∈ closure (range x) := by
    exact closure_mono (image_subset_range x _)
      (mem_iInter.mp hz (Classical.arbitrary OrdinalCombinatorics.OmegaOne))
  obtain ⟨C, hCsub, hCcnt, hzC⟩ := hct.out (range x) z hz_range
  have hidx_ex : ∀ y : C, ∃ α : OrdinalCombinatorics.OmegaOne, x α = y.val :=
    fun y ↦ hCsub y.property
  choose idx hidx using hidx_ex
  have hI_cnt : (range idx).Countable := by
    have : Countable C := hCcnt.to_subtype
    exact countable_range idx
  obtain ⟨β, hβ⟩ := exists_bound_of_countable hI_cnt
  have hCsub_Iio : C ⊆ x '' Iio β := by
    intro y hy
    exact ⟨idx ⟨y, hy⟩, hβ ⟨⟨y, hy⟩, rfl⟩, hidx ⟨y, hy⟩⟩
  have hz_left : z ∈ closure (x '' Iio β) := closure_mono hCsub_Iio hzC
  have hz_right : z ∈ closure (x '' Ici β) := mem_iInter.1 hz β
  exact disjoint_left.1 (hx β) hz_left hz_right

/-- Under PFA the weight bound applies to countably tight regular Hausdorff Lindelöf spaces. -/
theorem pfa_lindelof_tight_weight (hPFA : PFA) {X : Type u} [TopologicalSpace X]
    [RegularSpace X] [T2Space X] [LindelofSpace X] [CountablyTightSpace X]
    [hw : WeightAtMostContinuum X] : CardinalityAtMostContinuum X := by
  unfold CardinalityAtMostContinuum
  by_contra hlt
  push Not at hlt
  obtain ⟨B, hB, hBcard⟩ := hw.out
  obtain ⟨Y, hYcard, hB_inter, hA_inter⟩ :=
    exists_omega_closed_hull (Cardinal.aleph0_le_continuum) hBcard
  have hc_pow : (𝔠 : Cardinal.{u}) ^ (ℵ₀ : Cardinal.{u}) = 𝔠 := by
    rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]
  rw [hc_pow] at hYcard
  have hYne : Y ≠ Set.univ := by
    intro heq
    have : #X ≤ (𝔠 : Cardinal.{u}) := by simpa [heq] using hYcard
    exact not_lt_of_ge this hlt
  obtain ⟨z, hzY⟩ : ∃ z : X, z ∉ Y := by
    by_contra hall; push Not at hall
    exact hYne (eq_univ_iff_forall.2 hall)
  have : Small.{0} Y := by
    have hle : #Y ≤ #(ULift.{u, 0} (ℕ → Bool)) := by
      rw [Cardinal.mk_uLift, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
      simpa [← Cardinal.two_power_aleph0] using hYcard
    obtain ⟨f, hf⟩ := (Cardinal.le_def Y (ULift.{u, 0} (ℕ → Bool))).1 hle
    exact small_of_injective hf
  obtain ⟨x, hx⟩ := exists_freeSeq_of_hull_pfa hPFA hB hzY hB_inter hA_inter
  exact lindelof_not_countablyTight_of_free hx inferInstance

end TopologyByExample.CompactHausdorff
