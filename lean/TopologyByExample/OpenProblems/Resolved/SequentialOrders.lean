/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Resolved.ConeRecursion
import TopologyByExample.OpenProblems.Resolved.ConeSpace
import TopologyByExample.OpenProblems.Resolved.ConeTree

/-!
# Scattered compact sequential spaces of all sequential orders under CH

Assume CH. For every ordinal `α ≤ ω₁` there is a scattered compact Hausdorff sequential space of
sequential order `α`. Hence the statements of TBE-OP-0782 and TBE-OP-3035 are consistent; the
questions ask for proofs in ZFC.

For countable successor ordinals the space is a cone system: one starts with the well-founded tree
whose root has rank `α` and adds limits for all countable sets in `ω₁` steps. For limit ordinals it
is the one-point compactification of the sum of the spaces of smaller successor orders.

The existence of these spaces under CH is due to A. Baškirov (1974) and V. Kannan (1979); the
construction here is our own.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SequentialOrders

open Opit2Ch01To17 ConeSystem

/-- There is a scattered compact Hausdorff sequential space of sequential order `α`. -/
@[expose] def Realizes (α : Ordinal.{0}) : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    CompactSpace Y ∧ T2Space Y ∧ ScatteredSpace Y ∧ SequentialSpace Y ∧ HasExactSeqOrder Y α

theorem realizes_zero : Realizes 0 := by
  refine ⟨PUnit, inferInstance, inferInstance, inferInstance,
    ⟨fun S hS ↦ not_nonempty_iff_eq_empty.1 fun ⟨x, hx⟩ ↦ ?_⟩, inferInstance, fun A x hx F hF _ _ ↦
      hF ?_, fun β hβ ↦ (not_lt_bot hβ).elim⟩
  · obtain ⟨y, -, hy⟩ := accPt_iff_nhds.1 (hS x hx) univ univ_mem
    exact hy rfl
  · rwa [(isClosed_discrete A).closure_eq] at hx

/-- The countable successor ordinals are realized under CH. -/
theorem realizes_succ (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) {β : Ordinal.{0}}
    (hβ : β < Ordinal.omega 1) : Realizes (β + 1) := by
  obtain ⟨T, _, B, ρ, t, hB, ht, htop⟩ := Tree.exists_cones hβ
  obtain ⟨R, rk, hR, hrk, htop', hhit⟩ := exists_extension hCH hB
  have h1 : rk (.inl t) = β + 1 := (hrk t).trans ht
  have h2 : HasExactSeqOrder (Sp R) (β + 1) :=
    h1 ▸ Sp.hasExactSeqOrder hR hhit (htop' t htop)
      (h1 ▸ (Cardinal.isSuccLimit_omega 1).succ_lt hβ)
  exact ⟨Sp R, inferInstance, Sp.compactSpace hR, Sp.t2Space hR, Sp.scatteredSpace hR,
    sequentialSpace_of_forall h2.1, h2⟩

section Sum

variable {ι : Type} {Y : ι → Type} [∀ i, TopologicalSpace (Y i)]

/-- The embedding of a summand in the one-point compactification of the sum. -/
private def incl (i : ι) (y : Y i) : OnePoint (Σ i, Y i) := ((⟨i, y⟩ : Σ i, Y i) : OnePoint _)

private theorem isOpenEmbedding_incl (i : ι) : IsOpenEmbedding (incl (Y := Y) i) :=
  OnePoint.isOpenEmbedding_coe.comp IsOpenEmbedding.sigmaMk

private theorem scatteredSpace_sum [∀ i, ScatteredSpace (Y i)] :
    ScatteredSpace (OnePoint (Σ i, Y i)) := by
  refine ⟨fun S hS ↦ ?_⟩
  have h1 (i : ι) : incl i ⁻¹' S = ∅ := by
    refine ScatteredSpace.eq_empty_of_preperfect _ fun y hy ↦ accPt_iff_nhds.2 fun U hU ↦ ?_
    obtain ⟨_, ⟨⟨z, hz, rfl⟩, hzS⟩, hne⟩ := accPt_iff_nhds.1 (hS _ hy) (incl i '' U)
      ((isOpenEmbedding_incl i).image_mem_nhds.2 hU)
    exact ⟨z, ⟨hz, hzS⟩, fun h ↦ hne (h ▸ rfl)⟩
  have h2 : ∀ x ∈ S, x = OnePoint.infty := by
    intro x hx
    induction x using OnePoint.rec with
    | infty => rfl
    | coe z => exact ((h1 z.1).subset (show z.2 ∈ incl z.1 ⁻¹' S from hx)).elim
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨y, ⟨-, hy⟩, hne⟩ := accPt_iff_nhds.1 (hS x hx) univ univ_mem
  exact hne ((h2 y hy).trans (h2 x hx).symm)

/-- Points in infinitely many summands converge to the point at infinity. -/
private theorem tendsto_infty [∀ i, T2Space (Y i)] {i : ℕ → ι} (hi : Function.Injective i)
    (y : ∀ n, Y (i n)) :
    Tendsto (fun n ↦ incl (i n) (y n)) atTop (𝓝 OnePoint.infty) := by
  let _ : TopologicalSpace ι := ⊥
  have : DiscreteTopology ι := ⟨rfl⟩
  refine OnePoint.tendsto_coe_infty.comp ?_
  rw [coclosedCompact_eq_cocompact, ← Nat.cofinite_eq_atTop]
  refine (hasBasis_cocompact.tendsto_right_iff).2 fun C hC ↦ ?_
  have h1 : Continuous (Sigma.fst : (Σ i, Y i) → ι) :=
    continuous_sigma fun j ↦ continuous_const
  refine (((hC.image h1).finite_of_discrete).preimage hi.injOn).subset fun n hn ↦ ?_
  exact ⟨_, not_not.1 hn, rfl⟩

private theorem weaklyLocallyCompactSpace_sum [∀ i, CompactSpace (Y i)] :
    WeaklyLocallyCompactSpace (Σ i, Y i) :=
  ⟨fun z ↦ ⟨range (Sigma.mk z.1), isCompact_range continuous_sigmaMk,
    isOpen_range_sigmaMk.mem_nhds ⟨z.2, rfl⟩⟩⟩

end Sum

/-- Limits of realized ordinals are realized. -/
theorem realizes_limit {α : Ordinal.{0}} (h0 : α ≠ 0) (hlim : ∀ β < α, β + 1 < α)
    (h : ∀ β < α, Realizes (β + 1)) : Realizes α := by
  let ι : Type := α.ToType
  let o : ι → Ordinal.{0} := fun i ↦ (Ordinal.ToType.mk.symm i).val
  have ho (i : ι) : o i < α := (Ordinal.ToType.mk.symm i).property
  have hos {β : Ordinal.{0}} (hβ : β < α) : ∃ i, o i = β :=
    ⟨Ordinal.ToType.mk ⟨β, hβ⟩, by simp [o]⟩
  choose Y tY hYc hYt hYs _ hYo using fun i ↦ h (o i) (ho i)
  have : WeaklyLocallyCompactSpace (Σ i, Y i) := weaklyLocallyCompactSpace_sum
  have hle : ∀ A : Set (OnePoint (Σ i, Y i)), ∀ x ∈ closure A, InSeqClosureOrd A α x := by
    intro A x hx F hF0 hF1 hF2
    induction x using OnePoint.rec with
    | infty =>
      by_cases hA : OnePoint.infty ∈ A
      · exact seqClosure_mono hF1 hF2 bot_le (hF0 hA)
      have hI : {i | ∃ y, incl i y ∈ A}.Infinite := by
        intro hfin
        have h1 : IsClosed (⋃ i ∈ {i | ∃ y, incl i y ∈ A}, range (incl (Y := Y) i)) :=
          hfin.isClosed_biUnion fun i _ ↦
            (isCompact_range (isOpenEmbedding_incl i).continuous).isClosed
        have h2 : A ⊆ ⋃ i ∈ {i | ∃ y, incl i y ∈ A}, range (incl (Y := Y) i) := by
          intro z hz
          induction z using OnePoint.rec with
          | infty => exact (hA hz).elim
          | coe z => exact mem_iUnion₂.2 ⟨z.1, ⟨z.2, hz⟩, z.2, rfl⟩
        obtain ⟨i, -, y, hy⟩ := mem_iUnion₂.1 (closure_minimal h2 h1 hx)
        exact OnePoint.coe_ne_infty _ hy
      let e := hI.natEmbedding
      choose y hy using fun n ↦ (e n).property
      have h1 : OnePoint.infty ∈ F (0 + 1) := hF1 0 ⟨_, fun n ↦ hF0 (hy n),
        tendsto_infty (Subtype.val_injective.comp e.injective) y⟩
      exact seqClosure_mono hF1 hF2 (hlim 0 (bot_lt_iff_ne_bot.2 h0)).le h1
    | coe z =>
      obtain ⟨i, y⟩ := z
      have hi := isOpenEmbedding_incl (Y := Y) i
      have h1 : y ∈ closure (incl i ⁻¹' A) := by
        rw [← hi.isOpenMap.preimage_closure_eq_closure_preimage hi.continuous]
        exact hx
      refine seqClosure_mono hF1 hF2 (hlim _ (ho i)).le
        ((hYo i).1 _ y h1 (fun γ ↦ incl i ⁻¹' F γ) (preimage_mono hF0) ?_ ?_)
      · rintro γ y' ⟨s, hs, hlims⟩
        exact hF1 γ ⟨fun n ↦ incl i (s n), hs, (hi.continuous.tendsto y').comp hlims⟩
      · intro γ hγ hγ' y' hy'
        obtain ⟨β, hβ, hy'⟩ := mem_iUnion₂.1 hy'
        exact hF2 γ hγ hγ' (mem_iUnion₂.2 ⟨β, hβ, hy'⟩)
  refine ⟨OnePoint (Σ i, Y i), inferInstance, inferInstance, inferInstance, scatteredSpace_sum,
    sequentialSpace_of_forall hle, hle, fun β hβ ↦ ?_⟩
  obtain ⟨i, rfl⟩ := hos hβ
  have hi := isOpenEmbedding_incl (Y := Y) i
  obtain ⟨A, y, hy, hnot⟩ := (hYo i).2 (o i) (Order.lt_succ _)
  refine ⟨incl i '' A, incl i y, image_closure_subset_closure_image hi.continuous
    (mem_image_of_mem _ hy), fun hin ↦ hnot fun F hF0 hF1 hF2 ↦ ?_⟩
  refine (hi.injective.mem_set_image).1 (hin (fun γ ↦ incl i '' F γ) (image_mono hF0) ?_ ?_)
  · rintro γ x ⟨s, hs, hlims⟩
    choose s' hs' hss using hs
    obtain ⟨y', rfl⟩ : x ∈ range (incl (Y := Y) i) :=
      (isCompact_range hi.continuous).isClosed.mem_of_tendsto hlims
        (Eventually.of_forall fun n ↦ ⟨s' n, hss n⟩)
    refine mem_image_of_mem _ (hF1 γ ⟨s', hs', hi.isEmbedding.tendsto_nhds_iff.2 ?_⟩)
    exact hlims.congr fun n ↦ (hss n).symm
  · intro γ hγ hγ' x hx
    obtain ⟨β, hβ, y', hy', rfl⟩ := mem_iUnion₂.1 hx
    exact mem_image_of_mem _ (hF2 γ hγ hγ' (mem_iUnion₂.2 ⟨β, hβ, hy'⟩))

/-- Under CH every ordinal up to `ω₁` is the sequential order of a scattered compact Hausdorff
sequential space. -/
theorem realizes_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) {α : Ordinal.{0}}
    (hα : α ≤ Ordinal.omega 1) : Realizes α := by
  by_cases hlim : ∀ β < α, β + 1 < α
  · by_cases h0 : α = 0
    · exact h0 ▸ realizes_zero
    · exact realizes_limit h0 hlim fun β hβ ↦ realizes_succ hCH (hβ.trans_le hα)
  · push Not at hlim
    obtain ⟨β, hβ, hle⟩ := hlim
    obtain rfl : α = β + 1 := le_antisymm hle (Order.succ_le_of_lt hβ)
    exact realizes_succ hCH (hβ.trans_le hα)

/-- **TBE-OP-0782**, the positive half, under CH. -/
theorem op0782_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Opit2Ch01To17.DowCompactSequentialOrderRealizedByScattered :=
  fun _ hα _ ↦ realizes_of_ch hCH hα

/-- **TBE-OP-3035**, the positive half, under CH. -/
theorem op3035_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    CompactaAndHomogeneity.DowScatteredCompactSequentialOrderGtTwo := by
  obtain ⟨X, tX, h1, h2, h3, h4, -, h5⟩ := realizes_succ hCH (β := 2)
    ((Ordinal.natCast_lt_omega0 2).trans Ordinal.omega0_lt_omega_one)
  refine ⟨X, tX, h1, h2, h3, h4, fun h ↦ ?_⟩
  obtain ⟨A, x, hx, hnot⟩ := h5 2 (Order.lt_succ 2)
  refine hnot fun F hF0 hF1 _ ↦ ?_
  rw [← h A] at hx
  have h6 : seqClosureNat 1 A ⊆ F (0 + 1) := fun y ⟨s, hs, hlim⟩ ↦
    hF1 0 ⟨s, fun n ↦ hF0 (hs n), hlim⟩
  have h7 : (0 + 1 + 1 : Ordinal.{0}) = 2 := by norm_num
  obtain ⟨s, hs, hlim⟩ := hx
  exact h7 ▸ hF1 (0 + 1) ⟨s, fun n ↦ h6 (hs n), hlim⟩

end TopologyByExample.OpenProblems.Resolved.SequentialOrders

end
