/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Order.CompleteLatticeIntervals
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Separation.Basic
public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.Axioms.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Spaces.CompactHausdorff.Bundle02
public import TopologyByExample.Spaces.CompactHausdorff.Bundle10
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.General.Bundle21
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorff.Bundle06
public import TopologyByExample.Theorems.CompactHausdorff.Bundle07
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Separation

/-!
# `TopologyByExample.Spaces.CompactHausdorff.Bundle11`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CompactHausdorffBatch7NyikosBella
section _Consolidated_001

/-!
# Batch 7 Parcel B (Part 3): Nyikos–Bella `CH` radial scattered separable compactum

Under the continuum hypothesis (`𝔠 = ℵ₁`), this file constructs a modified Franklin–Rajagopalan
compactification `NyikosBellaChRadial.Space hCH` (`OnePoint (ℕ ⊕ OmegaOne)`) resolving all six
frontier triples of Cluster 5 (`#31–#33, #40–#42`) and the scattered radial separable cell
`Sep ∧ Sc ∧ ¬hSep ∧ ¬t≤ω ∧ Rad ∧ ¬T₅*`.

By transfinite recursion on `α : OmegaOne` using a `CH`-enumeration `E : OmegaOne → Set ℕ`, we
simultaneously construct a strictly almost-increasing `ω₁`-cotower `C : OmegaOne → Set ℕ` and
auxiliary almost-disjoint sets `R : OmegaOne → Set ℕ` such that:
* `(C α ∩ R β).Finite` for all `α, β : OmegaOne`;
* every finite union `C α ∪ ⋃ γ ∈ F, R γ` is co-infinite;
* whenever a subset `S ⊆ ℕ` has `(S \ C α).Infinite` for all `α : OmegaOne`, there is an infinite
  subset `R' ⊆ S` almost disjoint from every `C α` (hence converging to `∞` in `OnePoint L`).

With the Franklin–Rajagopalan locally compact topology on `L := ℕ ⊕ OmegaOne`, every point of `L`
is first countable, and at `∞` every subset of `ℕ` accumulating at `∞` contains an `ω`-sequence
converging to `∞` while every subset of `OmegaOne` accumulating at `∞` is cofinal and gives an
`ω₁`-sequence converging to `∞`. Thus `OnePoint L` is radial, scattered, separable,
zero-dimensional, compact Hausdorff, not countably tight, not hereditarily separable, and
(by `ch_compact_t2_separable_completelyNormal_countablyTight`) not completely normal.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function Order
open scoped TopologyByExample OnePoint

namespace TopologyByExample

namespace NyikosBellaChRadial

/-! ### Part 1: Recursive `CH` construction of the cotower `C` and witnesses `R` -/

/-- Pick two strictly increasing interleaving sequences `a, b : ℕ → ℕ` such that
`a m, b m ∈ S m` for every `m : ℕ`, given that each `S m` is infinite. -/
private theorem exists_interleaving_seqs (S : ℕ → Set ℕ) (hS : ∀ m, (S m).Infinite) :
    ∃ a b : ℕ → ℕ,
      StrictMono a ∧ StrictMono b ∧ Disjoint (range a) (range b) ∧
      (∀ m, a m ∈ S m) ∧ (∀ m, b m ∈ S m) := by
  classical
  have hgt : ∀ (m k : ℕ), ∃ n ∈ S m, k < n := fun m k ↦
    (hS m).exists_gt k
  let step : ℕ → ℕ × ℕ → ℕ × ℕ := fun m prev ↦
    let a := Classical.choose (hgt (m + 1) prev.2)
    let b := Classical.choose (hgt (m + 1) a)
    (a, b)
  let base : ℕ × ℕ :=
    let a0 := Classical.choose (hgt 0 0)
    let b0 := Classical.choose (hgt 0 a0)
    (a0, b0)
  let p : ℕ → ℕ × ℕ := Nat.rec base step
  have hp_lt : ∀ m, (p m).1 < (p m).2 := by
    intro m
    cases m with
    | zero => exact (Classical.choose_spec (hgt 0 (Classical.choose (hgt 0 0)))).2
    | succ m =>
      exact (Classical.choose_spec (hgt (m + 1) (Classical.choose (hgt (m + 1) (p m).2)))).2
  have hp_step : ∀ m, (p m).2 < (p (m + 1)).1 := fun m ↦
    (Classical.choose_spec (hgt (m + 1) (p m).2)).2
  have ha_mem : ∀ m, (p m).1 ∈ S m := by
    intro m
    cases m with
    | zero => exact (Classical.choose_spec (hgt 0 0)).1
    | succ m => exact (Classical.choose_spec (hgt (m + 1) (p m).2)).1
  have hb_mem : ∀ m, (p m).2 ∈ S m := by
    intro m
    cases m with
    | zero => exact (Classical.choose_spec (hgt 0 (Classical.choose (hgt 0 0)))).1
    | succ m =>
      exact (Classical.choose_spec (hgt (m + 1) (Classical.choose (hgt (m + 1) (p m).2)))).1
  have ha_mono : StrictMono (fun m ↦ (p m).1) :=
    strictMono_nat_of_lt_succ fun m ↦ (hp_lt m).trans (hp_step m)
  have hb_mono : StrictMono (fun m ↦ (p m).2) :=
    strictMono_nat_of_lt_succ fun m ↦ (hp_step m).trans (hp_lt (m + 1))
  have hdisj : Disjoint (range fun m ↦ (p m).1) (range fun m ↦ (p m).2) := by
    rw [disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    dsimp only at hj
    rcases lt_trichotomy i j with hij | rfl | hji
    · have h1 : (p i).1 < (p j).1 := ha_mono hij
      have h2 : (p j).1 < (p j).2 := hp_lt j
      omega
    · exact (hp_lt i).ne hj.symm
    · have h1 : (p j).2 < (p (j + 1)).1 := hp_step j
      have h2 : (p (j + 1)).1 ≤ (p i).1 := ha_mono.monotone (Nat.succ_le_of_lt hji)
      omega
  exact ⟨fun m ↦ (p m).1, fun m ↦ (p m).2, ha_mono, hb_mono, hdisj, ha_mem, hb_mem⟩

/-- Given a countable almost-increasing chain `c` and a countable family `r` of sets on `ℕ` such
that every `c n ∩ r k` is finite and every `(⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k)` is co-infinite,
there exist a set `C ⊆ ℕ` and an infinite complement witness `D₂ ⊆ Cᶜ` such that `C` almost
contains every `c n` with infinite difference, is almost disjoint from every `r k`, and `D₂` is
almost disjoint from every `r k`. -/
private theorem exists_cotower_step (c r : ℕ → Set ℕ)
    (hcr : ∀ n k, (c n ∩ r k).Finite)
    (hcoinf : ∀ m, (((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k))ᶜ).Infinite) :
    ∃ C D₂ : Set ℕ,
      C.Infinite ∧ D₂.Infinite ∧ Disjoint C D₂ ∧
      (∀ n, (c n \ C).Finite) ∧ (∀ n, (C \ c n).Infinite) ∧
      (∀ k, (C ∩ r k).Finite) ∧ (∀ k, (D₂ ∩ r k).Finite) := by
  obtain ⟨a, b, ha_mono, hb_mono, hab_disj, ha_mem, hb_mem⟩ :=
    exists_interleaving_seqs (fun m ↦ ((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k))ᶜ) hcoinf
  let D₁ : Set ℕ := range a
  let D₂ : Set ℕ := range b
  let C' : Set ℕ := ⋃ n : ℕ, c n \ ((⋃ k ≤ n, r k) ∪ (b '' {j : ℕ | j < n}))
  let C : Set ℕ := C' ∪ D₁
  have hD₁_inf : D₁.Infinite := infinite_range_of_injective ha_mono.injective
  have hD₂_inf : D₂.Infinite := infinite_range_of_injective hb_mono.injective
  have hD₁_c : ∀ n, (D₁ ∩ c n).Finite := fun n ↦ by
    refine ((Set.finite_lt_nat n).image a).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hmc⟩
    refine ⟨m, ?_, rfl⟩
    by_contra hlt
    exact ha_mem m (Or.inl (mem_iUnion₂.2 ⟨n, le_of_not_gt hlt, hmc⟩))
  have hD₁_r : ∀ k, (D₁ ∩ r k).Finite := fun k ↦ by
    refine ((Set.finite_lt_nat k).image a).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hmr⟩
    refine ⟨m, ?_, rfl⟩
    by_contra hlt
    exact ha_mem m (Or.inr (mem_iUnion₂.2 ⟨k, le_of_not_gt hlt, hmr⟩))
  have hD₂_r : ∀ k, (D₂ ∩ r k).Finite := fun k ↦ by
    refine ((Set.finite_lt_nat k).image b).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hmr⟩
    refine ⟨m, ?_, rfl⟩
    by_contra hlt
    exact hb_mem m (Or.inr (mem_iUnion₂.2 ⟨k, le_of_not_gt hlt, hmr⟩))
  have hCD₂_disj : Disjoint C D₂ := by
    rw [disjoint_left]
    rintro x (hxC' | hxD₁) ⟨m, rfl⟩
    · rcases mem_iUnion.1 hxC' with ⟨n, hnc, hnot⟩
      by_cases hnm : n ≤ m
      · exact hb_mem m (Or.inl (mem_iUnion₂.2 ⟨n, hnm, hnc⟩))
      · exact hnot (Or.inr ⟨m, lt_of_not_ge hnm, rfl⟩)
    · exact disjoint_left.1 hab_disj hxD₁ ⟨m, rfl⟩
  have hc_sub : ∀ n, (c n \ C).Finite := fun n ↦ by
    have hsub : c n \ C ⊆ (⋃ k ≤ n, c n ∩ r k) ∪ (b '' {j : ℕ | j < n}) := by
      intro x ⟨hxc, hxC⟩
      by_contra hnot
      apply hxC
      refine Or.inl (mem_iUnion.2 ⟨n, hxc, ?_⟩)
      rintro (hxR | hxb)
      · obtain ⟨k, hkn, hxk⟩ := mem_iUnion₂.1 hxR
        exact hnot (Or.inl (mem_iUnion₂.2 ⟨k, hkn, hxc, hxk⟩))
      · exact hnot (Or.inr hxb)
    exact (((finite_le_nat n).biUnion fun k _ ↦ hcr n k).union
      ((Set.finite_lt_nat n).image b)).subset hsub
  have hC_diff_c : ∀ n, (C \ c n).Infinite := fun n ↦
    (hD₁_inf.sdiff (hD₁_c n)).mono (s := D₁ \ (D₁ ∩ c n)) (t := C \ c n) fun x hx ↦
      ⟨Or.inr hx.1, fun hxc ↦ hx.2 ⟨hx.1, hxc⟩⟩
  have hC_r : ∀ k, (C ∩ r k).Finite := fun k ↦ by
    have hC'_r : (C' ∩ r k).Finite := by
      have hsub : C' ∩ r k ⊆ ⋃ n < k, c n ∩ r k := by
        rintro x ⟨hxC', hxr⟩
        rcases mem_iUnion.1 hxC' with ⟨n, hnc, hnot⟩
        have hnk : n < k := by
          by_contra hge
          exact hnot (Or.inl (mem_iUnion₂.2 ⟨k, le_of_not_gt hge, hxr⟩))
        exact mem_iUnion₂.2 ⟨n, hnk, hnc, hxr⟩
      exact ((Set.finite_lt_nat k).biUnion fun n _ ↦ hcr n k).subset hsub
    have hEq : C ∩ r k = (C' ∩ r k) ∪ (D₁ ∩ r k) := union_inter_distrib_right C' D₁ (r k)
    rw [hEq]
    exact hC'_r.union (hD₁_r k)
  exact ⟨C, D₂, hD₁_inf.mono subset_union_right, hD₂_inf, hCD₂_disj, hc_sub, hC_diff_c, hC_r, hD₂_r⟩

/-- Given a set `E ⊆ ℕ`, a set `C ⊆ ℕ`, and a countable family `r : ℕ → Set ℕ` such that
`E \ (C ∪ ⋃ k ≤ m, r k)` is infinite for every `m`, pick an infinite subset `R ⊆ E \ C` and a
disjoint infinite witness `V ⊆ (C ∪ R)ᶜ`, both almost disjoint from every `r k`. -/
private theorem exists_witness_step (E C : Set ℕ) (r : ℕ → Set ℕ)
    (hinf : ∀ m, (E \ (C ∪ ⋃ k ≤ m, r k)).Infinite) :
    ∃ R V : Set ℕ,
      R ⊆ E ∧ R.Infinite ∧ Disjoint R C ∧ V.Infinite ∧ Disjoint (C ∪ R) V ∧
      (∀ k, (R ∩ r k).Finite) ∧ (∀ k, (V ∩ r k).Finite) := by
  obtain ⟨u, v, hu_mono, hv_mono, huv_disj, hu_mem, hv_mem⟩ :=
    exists_interleaving_seqs (fun m ↦ E \ (C ∪ ⋃ k ≤ m, r k)) hinf
  refine ⟨range u, range v, ?_, infinite_range_of_injective hu_mono.injective, ?_,
    infinite_range_of_injective hv_mono.injective, ?_, ?_, ?_⟩
  · rintro _ ⟨m, rfl⟩; exact (hu_mem m).1
  · rw [disjoint_left]; rintro _ ⟨m, rfl⟩ hC; exact (hu_mem m).2 (Or.inl hC)
  · rw [disjoint_left]
    rintro x (hxC | hxR) ⟨m, rfl⟩
    · exact (hv_mem m).2 (Or.inl hxC)
    · exact disjoint_left.1 huv_disj hxR ⟨m, rfl⟩
  · intro k
    refine ((Set.finite_lt_nat k).image u).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hmr⟩
    refine ⟨m, ?_, rfl⟩
    by_contra hlt
    exact (hu_mem m).2 (Or.inr (mem_iUnion₂.2 ⟨k, le_of_not_gt hlt, hmr⟩))
  · intro k
    refine ((Set.finite_lt_nat k).image v).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hmr⟩
    refine ⟨m, ?_, rfl⟩
    by_contra hlt
    exact (hv_mem m).2 (Or.inr (mem_iUnion₂.2 ⟨k, le_of_not_gt hlt, hmr⟩))

/-- `CH`-enumeration of `Set ℕ` indexed by `OmegaOne`. -/
private theorem exists_surjective_setNat (hCH : Cardinal.continuum.{0} = aleph 1) :
    ∃ E : OmegaOne → Set ℕ, Surjective E := by
  have hΩ : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
  have hmk : #(Set ℕ) = #OmegaOne := by
    rw [Cardinal.mk_set, Cardinal.mk_denumerable, Cardinal.two_power_aleph0, hCH, hΩ]
  obtain ⟨e⟩ := Cardinal.eq.1 hmk
  exact ⟨e.symm, e.symm.surjective⟩

/-- Data produced by the `CH` transfinite recursion: an `ω₁`-cotower `C` and almost-disjoint
witness sets `R` handling all subsets of `ℕ`. -/
structure CotowerData where
  /-- The `ω₁`-cotower on `ℕ`. -/
  C : OmegaOne → Set ℕ
  /-- The auxiliary almost-disjoint subsets of `ℕ`. -/
  R : OmegaOne → Set ℕ
  /-- Each `C α` is infinite. -/
  C_infinite : ∀ α, (C α).Infinite
  /-- Each `C α` is co-infinite. -/
  C_coinfinite : ∀ α, (C α)ᶜ.Infinite
  /-- Almost-increasingness: `α < β → (C α \ C β).Finite`. -/
  C_almostSubset : ∀ {α β}, α < β → (C α \ C β).Finite
  /-- Strict growth: `α < β → (C β \ C α).Infinite`. -/
  C_strict : ∀ {α β}, α < β → (C β \ C α).Infinite
  /-- Every `C α` is almost disjoint from every `R β`. -/
  C_inter_R_finite : ∀ α β, (C α ∩ R β).Finite
  /-- Every subset `S ⊆ ℕ` with `(S \ C α).Infinite` for all `α` contains an infinite subset
  almost disjoint from all `C α`. -/
  exists_ad_subset : ∀ S : Set ℕ, (∀ α, (S \ C α).Infinite) →
    ∃ R' ⊆ S, R'.Infinite ∧ ∀ α, (R' ∩ C α).Finite

open scoped Classical in
/-- Single recursive step for the cotower `C α`. -/
private def mkStageC (c r : ℕ → Set ℕ) : Set ℕ :=
  if h : (∀ n k, (c n ∩ r k).Finite) ∧
      (∀ m, (((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k))ᶜ).Infinite) then
    Classical.choose (exists_cotower_step c r h.1 h.2)
  else Set.univ

open scoped Classical in
/-- Single recursive step for the almost-disjoint witness `R α`. -/
private def mkStageR (E C : Set ℕ) (r : ℕ → Set ℕ) : Set ℕ :=
  if h : ∀ m, (E \ (C ∪ ⋃ k ≤ m, r k)).Infinite then
    Classical.choose (exists_witness_step E C r h)
  else ∅

/-- Single recursive stage building `(C α, R α)` from the target set `E` and enumerations
`c, r : ℕ → Set ℕ` of earlier cotower and witness sets. -/
private def mkStageStep (E : Set ℕ) (c r : ℕ → Set ℕ) : Set ℕ × Set ℕ :=
  let C := mkStageC c r
  (C, mkStageR E C r)

private theorem mkStageStep_fst {E : Set ℕ} {c r : ℕ → Set ℕ}
    (hcr : ∀ n k, (c n ∩ r k).Finite)
    (hcoinf : ∀ m, (((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k))ᶜ).Infinite) :
    (mkStageStep E c r).1 = Classical.choose (exists_cotower_step c r hcr hcoinf) := by
  dsimp only [mkStageStep, mkStageC]
  split_ifs with h
  · rfl
  · exact False.elim (h ⟨hcr, hcoinf⟩)

private theorem mkStageStep_snd_pos {E : Set ℕ} {c r : ℕ → Set ℕ}
    (hE : ∀ m, (E \ ((mkStageStep E c r).1 ∪ ⋃ k ≤ m, r k)).Infinite) :
    (mkStageStep E c r).2 =
      Classical.choose (exists_witness_step E (mkStageStep E c r).1 r hE) := by
  dsimp only [mkStageStep, mkStageR] at hE ⊢
  split_ifs
  rfl

private theorem mkStageStep_snd_neg {E : Set ℕ} {c r : ℕ → Set ℕ}
    (hE : ¬∀ m, (E \ ((mkStageStep E c r).1 ∪ ⋃ k ≤ m, r k)).Infinite) :
    (mkStageStep E c r).2 = ∅ := by
  dsimp only [mkStageStep, mkStageR] at hE ⊢
  split_ifs
  rfl

/-- Helper packaging the final `exists_ad_subset` witness property from the recursive invariant. -/
private theorem ad_subset_of_stage_inv {E C R : OmegaOne → Set ℕ} (hE : Surjective E)
    (hCR : ∀ α β, (C α ∩ R β).Finite)
    (hstage : ∀ α, (∀ F : Finset (Iio α), (E α \ (C α ∪ ⋃ γ ∈ F, R γ.val)).Infinite) →
      R α ⊆ E α ∧ (R α).Infinite) :
    ∀ S : Set ℕ, (∀ α, (S \ C α).Infinite) →
      ∃ R' ⊆ S, R'.Infinite ∧ ∀ α, (R' ∩ C α).Finite := by
  intro S hS
  obtain ⟨α, hEα⟩ := hE S
  by_cases hall : ∀ F : Finset (Iio α), (E α \ (C α ∪ ⋃ γ ∈ F, R γ.val)).Infinite
  · obtain ⟨hRE, hRinf⟩ := hstage α hall
    exact ⟨R α, hEα ▸ hRE, hRinf, fun β ↦ by rw [inter_comm]; exact hCR β α⟩
  · push Not at hall
    obtain ⟨F, hFfin⟩ := hall
    rw [hEα] at hFfin
    have hex : ∃ γ ∈ F, (S ∩ R γ.val).Infinite := by
      by_contra hnone
      push Not at hnone
      have hsub : S \ C α ⊆ (S \ (C α ∪ ⋃ γ ∈ F, R γ.val)) ∪ ⋃ γ ∈ F, (S ∩ R γ.val) := by
        intro x ⟨hxS, hxC⟩
        by_cases hxR : x ∈ ⋃ γ ∈ F, R γ.val
        · obtain ⟨γ, hγF, hxγ⟩ := mem_iUnion₂.1 hxR
          exact Or.inr (mem_iUnion₂.2 ⟨γ, hγF, hxS, hxγ⟩)
        · exact Or.inl ⟨hxS, fun h ↦ h.elim hxC hxR⟩
      exact hS α ((hFfin.union (F.finite_toSet.biUnion fun γ hγ ↦ hnone γ hγ)).subset hsub)
    obtain ⟨γ, _, hγinf⟩ := hex
    refine ⟨S ∩ R γ.val, inter_subset_left, hγinf, fun β ↦ ?_⟩
    exact (hCR β γ.val).subset fun x ⟨⟨_, hxR⟩, hxC⟩ ↦ ⟨hxC, hxR⟩

/-- Under `CH`, a `CotowerData` exists by transfinite recursion on `OmegaOne`. -/
theorem exists_cotowerData (hCH : Cardinal.continuum.{0} = aleph 1) :
    Nonempty CotowerData := by
  classical
  obtain ⟨E, hE⟩ := exists_surjective_setNat hCH
  let mkStage (α : OmegaOne) (f : ∀ β < α, Set ℕ × Set ℕ) : Set ℕ × Set ℕ :=
    have hIio_cnt : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    let enum : ℕ → Option (Iio α) :=
      if hne : Nonempty (Iio α) then
        fun n ↦ some (Classical.choose (exists_surjective_nat (Iio α)) n)
      else fun _ ↦ none
    let c : ℕ → Set ℕ := fun n ↦
      match enum n with | none => ∅ | some β => (f β.val (mem_Iio.1 β.property)).1
    let r : ℕ → Set ℕ := fun n ↦
      match enum n with | none => ∅ | some β => (f β.val (mem_Iio.1 β.property)).2
    mkStageStep (E α) c r
  let pair : OmegaOne → Set ℕ × Set ℕ := wellFounded_lt.fix mkStage
  have hpair_eq : ∀ α, pair α = mkStage α (fun β _ ↦ pair β) := wellFounded_lt.fix_eq mkStage
  let C : OmegaOne → Set ℕ := fun α ↦ (pair α).1
  let R : OmegaOne → Set ℕ := fun α ↦ (pair α).2
  -- Inductive invariant maintained up to stage `α`.
  have hinv : ∀ α : OmegaOne,
      (C α).Infinite ∧
      (∀ β < α, (C β \ C α).Finite ∧ (C α \ C β).Infinite) ∧
      (∀ β < α, (C α ∩ R β).Finite) ∧
      Disjoint (R α) (C α) ∧
      (∀ F : Finset (Iic α), ((C α ∪ ⋃ γ ∈ F, R γ.val)ᶜ).Infinite) ∧
      ((∀ F : Finset (Iio α), (E α \ (C α ∪ ⋃ γ ∈ F, R γ.val)).Infinite) →
        R α ⊆ E α ∧ (R α).Infinite) := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hIio_cnt : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
      let enum : ℕ → Option (Iio α) :=
        if hne : Nonempty (Iio α) then
          fun n ↦ some (Classical.choose (exists_surjective_nat (Iio α)) n)
        else fun _ ↦ none
      let c : ℕ → Set ℕ := fun n ↦ match enum n with | none => ∅ | some β => C β.val
      let r : ℕ → Set ℕ := fun n ↦ match enum n with | none => ∅ | some β => R β.val
      have hpair_step : pair α = mkStageStep (E α) c r := hpair_eq α
      have henum_surj : ∀ β : Iio α, ∃ n, enum n = some β := fun β ↦ by
        have hne : Nonempty (Iio α) := ⟨β⟩
        simp only [enum, hne, ↓reduceDIte]
        obtain ⟨n, hn⟩ := Classical.choose_spec (exists_surjective_nat (Iio α)) β
        exact ⟨n, congrArg some hn⟩
      have hCR_prev : ∀ β < α, ∀ γ < α, (C β ∩ R γ).Finite := by
        intro β hβα γ hγα
        rcases lt_trichotomy γ β with hlt | rfl | hgt
        · exact (ih β hβα).2.2.1 γ hlt
        · rw [inter_comm, (ih γ hγα).2.2.2.1.inter_eq]; exact finite_empty
        · have hsub : C β ∩ R γ ⊆ C β \ C γ := fun x ⟨hxC, hxR⟩ ↦
            ⟨hxC, fun hxCγ ↦ disjoint_left.1 (ih γ hγα).2.2.2.1 hxR hxCγ⟩
          exact ((ih γ hγα).2.1 β hgt).1.subset hsub
      have hcr : ∀ n k, (c n ∩ r k).Finite := by
        intro n k
        dsimp only [c, r]
        cases h1 : enum n with
        | none => simp
        | some β =>
          cases h2 : enum k with
          | none => simp
          | some γ => exact hCR_prev β.val (mem_Iio.1 β.property) γ.val (mem_Iio.1 γ.property)
      have hcoinf : ∀ m, (((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k))ᶜ).Infinite := by
        intro m
        by_cases hne : Nonempty (Iio α)
        · let idxOf : ℕ → Iio α := fun n ↦ Classical.choose (exists_surjective_nat (Iio α)) n
          have hcn : ∀ n, c n = C (idxOf n).val := fun n ↦ by
            simp only [c, enum, hne, ↓reduceDIte, idxOf]
          have hrn : ∀ k, r k = R (idxOf k).val := fun k ↦ by
            simp only [r, enum, hne, ↓reduceDIte, idxOf]
          let Sfin : Finset (Iio α) := (Finset.Iic m).image idxOf
          have hSne : Sfin.Nonempty :=
            ⟨idxOf 0, Finset.mem_image_of_mem _ (Finset.mem_Iic.2 (Nat.zero_le m))⟩
          let βmax : Iio α := Sfin.max' hSne
          have hβmax_lt : βmax.val < α := mem_Iio.1 βmax.property
          let F : Finset (Iic βmax.val) :=
            Sfin.attach.image fun γ ↦
              ⟨γ.val.val, mem_Iic.2 (Finset.le_max' Sfin γ.val γ.property)⟩
          have hbase : ((C βmax.val ∪ ⋃ γ ∈ F, R γ.val)ᶜ).Infinite :=
            (ih βmax.val hβmax_lt).2.2.2.2.1 F
          have hdiff_fin : (((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k)) \
              (C βmax.val ∪ ⋃ γ ∈ F, R γ.val)).Finite := by
            have hsub : ((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k)) \ (C βmax.val ∪ ⋃ γ ∈ F, R γ.val) ⊆
                ⋃ n ≤ m, (c n \ C βmax.val) := by
              intro x ⟨hxU, hxnot⟩
              rcases hxU with hxC | hxR
              · obtain ⟨n, hnm, hxn⟩ := mem_iUnion₂.1 hxC
                exact mem_iUnion₂.2 ⟨n, hnm, hxn, fun h ↦ hxnot (Or.inl h)⟩
              · obtain ⟨k, hkm, hxk⟩ := mem_iUnion₂.1 hxR
                rw [hrn k] at hxk
                exfalso
                apply hxnot
                refine Or.inr (mem_iUnion₂.2 ⟨⟨(idxOf k).val, mem_Iic.2
                  (Finset.le_max' Sfin (idxOf k)
                    (Finset.mem_image_of_mem _ (Finset.mem_Iic.2 hkm)))⟩, ?_, hxk⟩)
                exact Finset.mem_image.2
                  ⟨⟨idxOf k, Finset.mem_image_of_mem _ (Finset.mem_Iic.2 hkm)⟩,
                    Finset.mem_attach _ _, rfl⟩
            refine ((finite_le_nat m).biUnion fun n hn ↦ ?_).subset hsub
            rw [hcn n]
            have hle : (idxOf n).val ≤ βmax.val :=
              Finset.le_max' Sfin (idxOf n) (Finset.mem_image_of_mem _ (Finset.mem_Iic.2 hn))
            rcases eq_or_lt_of_le hle with hEq | hlt
            · rw [hEq, Set.sdiff_self]; exact finite_empty
            · exact ((ih βmax.val hβmax_lt).2.1 (idxOf n).val hlt).1
          have hsub_compl : (C βmax.val ∪ ⋃ γ ∈ F, R γ.val)ᶜ \
              (((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k)) \ (C βmax.val ∪ ⋃ γ ∈ F, R γ.val)) ⊆
              ((⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k))ᶜ := fun x hx hxU ↦ hx.2 ⟨hxU, hx.1⟩
          exact (hbase.sdiff hdiff_fin).mono hsub_compl
        · have hempty : (⋃ n ≤ m, c n) ∪ (⋃ k ≤ m, r k) = ∅ := by
            ext x
            simp only [c, r, enum, hne, ↓reduceDIte, mem_union, mem_iUnion, mem_empty_iff_false,
              exists_prop, and_false, exists_false, or_self]
          rw [hempty, compl_empty]
          exact infinite_univ
      have hC_eq_step : C α = (mkStageStep (E α) c r).1 := congrArg Prod.fst hpair_step
      have hR_eq_step : R α = (mkStageStep (E α) c r).2 := congrArg Prod.snd hpair_step
      have hC_def : C α = Classical.choose (exists_cotower_step c r hcr hcoinf) :=
        hC_eq_step.trans (mkStageStep_fst hcr hcoinf)
      have hC_spec := Classical.choose_spec (exists_cotower_step c r hcr hcoinf)
      obtain ⟨D₂, hCinf, hD₂inf, hCD₂, hc_sub, hC_diff, hC_r, hD₂_r⟩ := hC_spec
      rw [← hC_def] at hCinf hCD₂ hc_sub hC_diff hC_r
      have hC_prev : ∀ β < α, (C β \ C α).Finite ∧ (C α \ C β).Infinite := fun β hβα ↦ by
        obtain ⟨n, hn⟩ := henum_surj ⟨β, mem_Iio.2 hβα⟩
        exact ⟨(show c n = C β by simp [c, hn]) ▸ hc_sub n,
          (show c n = C β by simp [c, hn]) ▸ hC_diff n⟩
      have hC_Rprev : ∀ β < α, (C α ∩ R β).Finite := fun β hβα ↦ by
        obtain ⟨k, hk⟩ := henum_surj ⟨β, mem_Iio.2 hβα⟩
        exact (show r k = R β by simp [r, hk]) ▸ hC_r k
      have hD₂_Rprev : ∀ β < α, (D₂ ∩ R β).Finite := fun β hβα ↦ by
        obtain ⟨k, hk⟩ := henum_surj ⟨β, mem_Iio.2 hβα⟩
        exact (show r k = R β by simp [r, hk]) ▸ hD₂_r k
      by_cases hE_inf : ∀ m, (E α \ ((mkStageStep (E α) c r).1 ∪ ⋃ k ≤ m, r k)).Infinite
      · have hR_def : R α =
            Classical.choose (exists_witness_step (E α) (mkStageStep (E α) c r).1 r hE_inf) :=
          hR_eq_step.trans (mkStageStep_snd_pos hE_inf)
        obtain ⟨V, hRE, hRinf, hRC, hVinf, hCRV, hR_r, hV_r⟩ :=
          Classical.choose_spec (exists_witness_step (E α) (mkStageStep (E α) c r).1 r hE_inf)
        rw [← hR_def] at hRE hRinf hRC hCRV hR_r
        rw [← hC_eq_step] at hRC hCRV
        refine ⟨hCinf, hC_prev, hC_Rprev, hRC, ?_, fun _ ↦ ⟨hRE, hRinf⟩⟩
        intro F
        have hV_R : (V ∩ ⋃ γ ∈ F, R γ.val).Finite := by
          have hEq : V ∩ ⋃ γ ∈ F, R γ.val = ⋃ γ ∈ F, (V ∩ R γ.val) := inter_iUnion₂ _ _
          rw [hEq]
          refine F.finite_toSet.biUnion fun γ _ ↦ ?_
          rcases eq_or_lt_of_le (mem_Iic.1 γ.property) with hEq' | hlt
          · rw [hEq']
            have hdisj : Disjoint V (R α) := (hCRV.mono_left subset_union_right).symm
            rw [hdisj.inter_eq]; exact finite_empty
          · obtain ⟨k, hk⟩ := henum_surj ⟨γ.val, mem_Iio.2 hlt⟩
            have hrk : r k = R γ.val := by simp [r, hk]
            exact hrk ▸ hV_r k
        refine (hVinf.sdiff hV_R).mono fun x hx hxU ↦ ?_
        rcases hxU with hxC | hxR
        · exact disjoint_left.1 hCRV (Or.inl hxC) hx.1
        · exact hx.2 ⟨hx.1, hxR⟩
      · have hR_def : R α = ∅ := hR_eq_step.trans (mkStageStep_snd_neg hE_inf)
        refine ⟨hCinf, hC_prev, hC_Rprev, by rw [hR_def]; exact empty_disjoint _, ?_, ?_⟩
        · intro F
          have hD₂_R : (D₂ ∩ ⋃ γ ∈ F, R γ.val).Finite := by
            have hEq : D₂ ∩ ⋃ γ ∈ F, R γ.val = ⋃ γ ∈ F, (D₂ ∩ R γ.val) := inter_iUnion₂ _ _
            rw [hEq]
            refine F.finite_toSet.biUnion fun γ _ ↦ ?_
            rcases eq_or_lt_of_le (mem_Iic.1 γ.property) with hEq' | hlt
            · rw [hEq', hR_def, inter_empty]; exact finite_empty
            · exact hD₂_Rprev γ.val hlt
          refine (hD₂inf.sdiff hD₂_R).mono fun x hx hxU ↦ ?_
          rcases hxU with hxC | hxR
          · exact disjoint_left.1 hCD₂ hxC hx.1
          · exact hx.2 ⟨hx.1, hxR⟩
        · intro hall
          exfalso; apply hE_inf; intro m; rw [← hC_eq_step]
          by_cases hne : Nonempty (Iio α)
          · let idxOf : ℕ → Iio α := fun n ↦ Classical.choose (exists_surjective_nat (Iio α)) n
            let F : Finset (Iio α) := (Finset.Iic m).image idxOf
            have hEq : (⋃ k ≤ m, r k) = ⋃ γ ∈ F, R γ.val := by
              ext x
              simp only [r, enum, hne, ↓reduceDIte, mem_iUnion, exists_prop, F, Finset.mem_image,
                Finset.mem_Iic, idxOf]
              exact ⟨fun ⟨k, hkm, hxk⟩ ↦ ⟨idxOf k, ⟨k, hkm, rfl⟩, hxk⟩,
                by rintro ⟨_, ⟨k, hkm, rfl⟩, hxk⟩; exact ⟨k, hkm, hxk⟩⟩
            rw [hEq]; exact hall F
          · rw [show (⋃ k ≤ m, r k) = ∅ by ext x; simp [r, enum, hne]]; simpa using hall ∅
  -- Package `CotowerData`.
  have hCR_all : ∀ α β, (C α ∩ R β).Finite := fun α β ↦ by
    rcases lt_trichotomy β α with hlt | rfl | hgt
    · exact (hinv α).2.2.1 β hlt
    · rw [inter_comm, (hinv β).2.2.2.1.inter_eq]; exact finite_empty
    · have hsub : C α ∩ R β ⊆ C α \ C β := fun x ⟨hxC, hxR⟩ ↦
        ⟨hxC, fun hxCβ ↦ disjoint_left.1 (hinv β).2.2.2.1 hxR hxCβ⟩
      exact ((hinv β).2.1 α hgt).1.subset hsub
  exact ⟨⟨C, R, fun α ↦ (hinv α).1, fun α ↦ by simpa using (hinv α).2.2.2.2.1 ∅,
    fun h ↦ ((hinv _).2.1 _ h).1, fun h ↦ ((hinv _).2.1 _ h).2, hCR_all,
    ad_subset_of_stage_inv hE hCR_all fun α ↦ (hinv α).2.2.2.2.2⟩⟩

/-- Chosen `CotowerData` under `CH`. -/
def data (hCH : Cardinal.continuum.{0} = aleph 1) : CotowerData :=
  Classical.choice (exists_cotowerData hCH)

/-! ### Part 2: Locally compact Franklin–Rajagopalan-type space `LocalSpace D` -/

/-- The locally compact underlying space `ℕ ⊕ OmegaOne` built from a `CotowerData`. -/
def LocalSpace (_ : CotowerData) : Type := ℕ ⊕ OmegaOne

namespace LocalSpace

variable {D : CotowerData}

/-- Natural number point. -/
@[match_pattern] def nat (n : ℕ) : LocalSpace D := Sum.inl n

/-- Ordinal index point. -/
@[match_pattern] def idx (α : OmegaOne) : LocalSpace D := Sum.inr α

/-- Recursor for `LocalSpace D` matching `nat n` and `idx α`. -/
@[elab_as_elim, induction_eliminator, cases_eliminator]
protected def rec {C : LocalSpace D → Sort*} (nat : ∀ n, C (nat n))
    (idx : ∀ α, C (idx α)) : ∀ x : LocalSpace D, C x
  | Sum.inl n => nat n
  | Sum.inr α => idx α

theorem nat_injective : Injective (nat : ℕ → LocalSpace D) := Sum.inl_injective
theorem idx_injective : Injective (idx : OmegaOne → LocalSpace D) := Sum.inr_injective
@[simp] theorem nat_inj {m n : ℕ} : (nat m : LocalSpace D) = nat n ↔ m = n := nat_injective.eq_iff
@[simp] theorem idx_inj {α β : OmegaOne} : (idx α : LocalSpace D) = idx β ↔ α = β :=
  idx_injective.eq_iff
@[simp] theorem nat_ne_idx (n : ℕ) (α : OmegaOne) : (nat n : LocalSpace D) ≠ idx α := nofun
@[simp] theorem idx_ne_nat (n : ℕ) (α : OmegaOne) : (idx α : LocalSpace D) ≠ nat n := nofun

/-- Lower cotower on `WithBot OmegaOne`. -/
def lowC (D : CotowerData) : WithBot OmegaOne → Set ℕ
  | ⊥ => ∅
  | (γ : OmegaOne) => D.C γ

@[simp] theorem lowC_bot : lowC D ⊥ = ∅ := rfl
@[simp] theorem lowC_coe (γ : OmegaOne) : lowC D γ = D.C γ := rfl

theorem lowC_almostSubset {g g' : WithBot OmegaOne} (h : g ≤ g') :
    (lowC D g \ lowC D g').Finite := by
  induction g with
  | bot => simp
  | coe γ =>
    induction g' with
    | bot => exact absurd h (by simp)
    | coe δ =>
      rcases eq_or_lt_of_le (WithBot.coe_le_coe.1 h) with rfl | hlt
      · simp
      · exact D.C_almostSubset hlt

theorem C_almostSubset_le {α β : OmegaOne} (h : α ≤ β) : (D.C α \ D.C β).Finite := by
  rcases eq_or_lt_of_le h with rfl | hlt
  · simp
  · exact D.C_almostSubset hlt

/-- Basic open-compact neighbourhood `B(g, α, F)` of `idx α`. -/
def basic (D : CotowerData) (g : WithBot OmegaOne) (α : OmegaOne) (F : Finset ℕ) :
    Set (LocalSpace D) :=
  idx '' {β : OmegaOne | g < β ∧ β ≤ α} ∪ nat '' ((D.C α \ lowC D g) \ F)

@[simp] theorem idx_mem_basic {g : WithBot OmegaOne} {α β : OmegaOne} {F : Finset ℕ} :
    idx β ∈ basic D g α F ↔ g < β ∧ β ≤ α := by
  simp [basic]

@[simp] theorem nat_mem_basic {g : WithBot OmegaOne} {α : OmegaOne} {F : Finset ℕ} {n : ℕ} :
    nat n ∈ basic D g α F ↔ n ∈ D.C α ∧ n ∉ lowC D g ∧ n ∉ F := by
  simp [basic, and_assoc]

theorem basic_anti {g : WithBot OmegaOne} {α : OmegaOne} {F F' : Finset ℕ} (h : F ⊆ F') :
    basic D g α F' ⊆ basic D g α F := by
  intro x hx
  cases x with
  | nat n =>
    simp only [nat_mem_basic] at hx ⊢
    exact ⟨hx.1, hx.2.1, fun hn ↦ hx.2.2 (h hn)⟩
  | idx β => simpa using hx

theorem exists_basic_subset {g g' : WithBot OmegaOne} {α β : OmegaOne}
    (hg : g ≤ g') (hβα : β ≤ α) (F : Finset ℕ) :
    ∃ F' : Finset ℕ, F ⊆ F' ∧ basic D g' β F' ⊆ basic D g α F := by
  classical
  have hfin : ((D.C β \ D.C α) ∪ (lowC D g \ lowC D g')).Finite :=
    (C_almostSubset_le hβα).union (lowC_almostSubset hg)
  refine ⟨F ∪ hfin.toFinset, Finset.subset_union_left, fun x hx ↦ ?_⟩
  cases x with
  | nat n =>
    simp only [nat_mem_basic, Finset.mem_union, Set.Finite.mem_toFinset, mem_union, Set.mem_sdiff,
      not_or, not_and, not_not] at hx ⊢
    obtain ⟨hβ, hg', hF, h1, h2⟩ := hx
    exact ⟨h1 hβ, fun h ↦ hg' (h2 h), hF⟩
  | idx γ =>
    simp only [idx_mem_basic] at hx ⊢
    exact ⟨hg.trans_lt hx.1, hx.2.trans hβα⟩

/-- Neighbourhood filters for `LocalSpace D`. -/
def nhdsFilter (D : CotowerData) : LocalSpace D → Filter (LocalSpace D)
  | Sum.inl n => pure (nat n)
  | Sum.inr α => ⨅ (p : WithBot OmegaOne × Finset ℕ) (_ : p.1 < α), 𝓟 (basic D p.1 α p.2)

theorem hasBasis_nhdsFilter_idx (α : OmegaOne) :
    (nhdsFilter D (idx α)).HasBasis (fun p : WithBot OmegaOne × Finset ℕ ↦ p.1 < α)
      fun p ↦ basic D p.1 α p.2 := by
  classical
  refine hasBasis_biInf_principal' (fun p hp q hq ↦ ?_) ⟨(⊥, ∅), WithBot.bot_lt_coe α⟩
  obtain ⟨F₁, -, h₁⟩ := exists_basic_subset (D := D) (le_max_left p.1 q.1) le_rfl p.2 (α := α)
  obtain ⟨F₂, -, h₂⟩ := exists_basic_subset (D := D) (le_max_right p.1 q.1) le_rfl q.2 (α := α)
  exact ⟨(max p.1 q.1, F₁ ∪ F₂), max_lt hp hq,
    (basic_anti Finset.subset_union_left).trans h₁, (basic_anti Finset.subset_union_right).trans h₂⟩

theorem basic_mem_nhdsFilter {g : WithBot OmegaOne} {α : OmegaOne} {F : Finset ℕ}
    {x : LocalSpace D} (hx : x ∈ basic D g α F) : basic D g α F ∈ nhdsFilter D x := by
  rcases x with n | β
  · exact mem_pure.2 hx
  · change idx β ∈ basic D g α F at hx
    rw [idx_mem_basic] at hx
    obtain ⟨F', -, hF'⟩ := exists_basic_subset (D := D) le_rfl hx.2 F (g := g)
    exact mem_of_superset ((hasBasis_nhdsFilter_idx β).mem_of_mem (i := (g, F')) hx.1) hF'

instance instTopologicalSpace (D : CotowerData) : TopologicalSpace (LocalSpace D) :=
  .mkOfNhds (nhdsFilter D)

theorem nhds_eq_nhdsFilter (x : LocalSpace D) : 𝓝 x = nhdsFilter D x := by
  refine TopologicalSpace.nhds_mkOfNhds _ _ (fun x ↦ ?_) fun x s hs ↦ ?_
  · rcases x with n | α
    · exact le_rfl
    · exact pure_le_iff.2 fun s hs ↦ by
        obtain ⟨p, hp, hps⟩ := (hasBasis_nhdsFilter_idx α).mem_iff.1 hs
        exact hps (idx_mem_basic.2 ⟨hp, le_rfl⟩)
  · rcases x with n | α
    · exact eventually_pure.2 hs
    · obtain ⟨p, hp, hps⟩ := (hasBasis_nhdsFilter_idx α).mem_iff.1 hs
      filter_upwards [(hasBasis_nhdsFilter_idx α).mem_of_mem hp] with y hy
      exact mem_of_superset (basic_mem_nhdsFilter hy) hps

theorem hasBasis_nhds_idx (α : OmegaOne) :
    (𝓝 (idx α : LocalSpace D)).HasBasis (fun p : WithBot OmegaOne × Finset ℕ ↦ p.1 < α)
      fun p ↦ basic D p.1 α p.2 := by
  rw [nhds_eq_nhdsFilter]; exact hasBasis_nhdsFilter_idx α

theorem isOpen_singleton_nat (n : ℕ) : IsOpen ({nat n} : Set (LocalSpace D)) :=
  isOpen_iff_mem_nhds.2 fun x hx ↦ by
    rw [mem_singleton_iff.1 hx, nhds_eq_nhdsFilter]; exact mem_pure.2 rfl

theorem isOpen_image_nat (S : Set ℕ) : IsOpen (nat '' S : Set (LocalSpace D)) := by
  have hEq : (nat '' S : Set (LocalSpace D)) = ⋃ n ∈ S, {nat n} := by
    ext x; simp [eq_comm]
  rw [hEq]
  exact isOpen_biUnion fun n _ ↦ isOpen_singleton_nat n

theorem isOpen_basic (g : WithBot OmegaOne) (α : OmegaOne) (F : Finset ℕ) :
    IsOpen (basic D g α F) :=
  isOpen_iff_mem_nhds.2 fun _ hx ↦ by rw [nhds_eq_nhdsFilter]; exact basic_mem_nhdsFilter hx

/-- `LocalSpace D` is Hausdorff. -/
instance instT2Space (D : CotowerData) : T2Space (LocalSpace D) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hnat : ∀ (n : ℕ) (α : OmegaOne), ∃ u v : Set (LocalSpace D), IsOpen u ∧ IsOpen v ∧
      nat n ∈ u ∧ idx α ∈ v ∧ Disjoint u v := fun n α ↦
    ⟨{nat n}, basic D ⊥ α {n}, isOpen_singleton_nat n, isOpen_basic ⊥ α {n}, rfl,
      idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, le_rfl⟩, by simp⟩
  have hidx : ∀ {α β : OmegaOne}, α < β → ∃ u v : Set (LocalSpace D), IsOpen u ∧ IsOpen v ∧
      idx α ∈ u ∧ idx β ∈ v ∧ Disjoint u v := fun {α β} hlt ↦ by
    refine ⟨basic D ⊥ α ∅, basic D α β ∅, isOpen_basic _ _ _, isOpen_basic _ _ _,
      idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, le_rfl⟩,
      idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 hlt, le_rfl⟩, disjoint_left.2 ?_⟩
    rintro (n | γ) hx hx'
    · change nat n ∈ basic D ⊥ α ∅ at hx
      change nat n ∈ basic D α β ∅ at hx'
      simp only [nat_mem_basic, lowC_coe] at hx hx'
      exact hx'.2.1 hx.1
    · change idx γ ∈ basic D ⊥ α ∅ at hx
      change idx γ ∈ basic D α β ∅ at hx'
      simp only [idx_mem_basic, WithBot.coe_lt_coe] at hx hx'
      exact (hx'.1.trans_le hx.2).false
  rcases x with m | α <;> rcases y with n | β
  · exact ⟨{nat m}, {nat n}, isOpen_singleton_nat m, isOpen_singleton_nat n, rfl, rfl,
      disjoint_singleton.2 hxy⟩
  · exact hnat m β
  · obtain ⟨u, v, hu, hv, h1, h2, hd⟩ := hnat n α
    exact ⟨v, u, hv, hu, h2, h1, hd.symm⟩
  · rcases lt_or_gt_of_ne (fun h ↦ hxy (congrArg idx h)) with hlt | hgt
    · exact hidx hlt
    · obtain ⟨u, v, hu, hv, h1, h2, hd⟩ := hidx hgt
      exact ⟨v, u, hv, hu, h2, h1, hd.symm⟩

/-- `LocalSpace D` is first countable at every point. -/
instance instFirstCountableTopology (D : CotowerData) : FirstCountableTopology (LocalSpace D) := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | nat n => rw [nhds_eq_nhdsFilter]; exact Filter.isCountablyGenerated_pure _
  | idx α =>
    have hcnt : ({p : WithBot OmegaOne × Finset ℕ | p.1 < α}).Countable := by
      have hsub : {p : WithBot OmegaOne × Finset ℕ | p.1 < α} ⊆
          (insert (⊥ : WithBot OmegaOne) (((↑) : OmegaOne → WithBot OmegaOne) '' Iio α)) ×ˢ
            (Set.univ : Set (Finset ℕ)) := by
        rintro ⟨g, F⟩ hg
        refine ⟨?_, mem_univ F⟩
        induction g with
        | bot => exact mem_insert _ _
        | coe γ => exact mem_insert_of_mem _ ⟨γ, mem_Iio.2 (WithBot.coe_lt_coe.1 hg), rfl⟩
      exact (((OmegaOne.countable_Iio α).image _).insert _ |>.prod countable_univ).mono hsub
    exact (Filter.HasCountableBasis.mk (hasBasis_nhds_idx (D := D) α) hcnt).isCountablyGenerated

/-- `downSet D α = basic D ⊥ α ∅`. -/
def downSet (D : CotowerData) (α : OmegaOne) : Set (LocalSpace D) := basic D ⊥ α ∅

theorem isOpen_downSet (α : OmegaOne) : IsOpen (downSet D α) := isOpen_basic ⊥ α ∅

/-- Every `downSet D α` is compact, by well-founded induction on `α : OmegaOne`. -/
theorem isCompact_downSet (α : OmegaOne) : IsCompact (downSet D α) := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    rw [isCompact_iff_finite_subcover]
    intro ι U hUo hcov
    have hαmem : idx α ∈ ⋃ i, U i := hcov (idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, le_rfl⟩)
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 hαmem
    obtain ⟨⟨g, F⟩, hgα, hsub⟩ := (hasBasis_nhds_idx α).mem_iff.1 ((hUo i₀).mem_nhds hi₀)
    have hfin : IsCompact (nat '' ((F : Set ℕ) ∩ D.C α) : Set (LocalSpace D)) :=
      ((F.finite_toSet.inter_of_left _).image nat).isCompact
    have hrest : ∃ L ⊆ downSet D α, IsCompact L ∧ downSet D α ⊆ basic D g α F ∪ L := by
      induction g with
      | bot =>
        refine ⟨nat '' ((F : Set ℕ) ∩ D.C α), ?_, hfin, ?_⟩
        · rintro _ ⟨n, ⟨_, hnC⟩, rfl⟩; exact nat_mem_basic.2 ⟨hnC, by simp, by simp⟩
        · rintro (n | β) hx
          · change nat n ∈ downSet D α at hx
            have hnC : n ∈ D.C α := (nat_mem_basic.1 hx).1
            by_cases hnF : n ∈ F
            · exact Or.inr ⟨n, ⟨hnF, hnC⟩, rfl⟩
            · exact Or.inl (nat_mem_basic.2 ⟨hnC, by simp, hnF⟩)
          · change idx β ∈ downSet D α at hx
            exact Or.inl (idx_mem_basic.2 ⟨WithBot.bot_lt_coe β, (idx_mem_basic.1 hx).2⟩)
      | coe γ =>
        have hγα : γ < α := WithBot.coe_lt_coe.1 hgα
        refine ⟨(downSet D γ \ nat '' (D.C α)ᶜ) ∪ nat '' ((F : Set ℕ) ∩ D.C α),
          union_subset ?_ ?_, ((ih γ hγα).diff (isOpen_image_nat _)).union hfin, ?_⟩
        · rintro (n | β) ⟨hxγ, hxnot⟩
          · change nat n ∈ downSet D α
            refine nat_mem_basic.2 ⟨?_, by simp, by simp⟩
            by_contra hnC
            exact hxnot ⟨n, hnC, rfl⟩
          · change idx β ∈ downSet D γ at hxγ
            exact idx_mem_basic.2 ⟨WithBot.bot_lt_coe β, (idx_mem_basic.1 hxγ).2.trans hγα.le⟩
        · rintro _ ⟨n, ⟨_, hnC⟩, rfl⟩; exact nat_mem_basic.2 ⟨hnC, by simp, by simp⟩
        · rintro (n | β) hx
          · change nat n ∈ downSet D α at hx
            have hnC : n ∈ D.C α := (nat_mem_basic.1 hx).1
            by_cases hnγ : n ∈ D.C γ
            · refine Or.inr (Or.inl ⟨nat_mem_basic.2 ⟨hnγ, by simp, by simp⟩, ?_⟩)
              rintro ⟨m, hm, hEq⟩
              exact hm ((Sum.inl.inj hEq) ▸ hnC)
            · by_cases hnF : n ∈ F
              · exact Or.inr (Or.inr ⟨n, ⟨hnF, hnC⟩, rfl⟩)
              · exact Or.inl (nat_mem_basic.2 ⟨hnC, hnγ, hnF⟩)
          · change idx β ∈ downSet D α at hx
            have hβα : β ≤ α := (idx_mem_basic.1 hx).2
            by_cases hβγ : β ≤ γ
            · refine Or.inr (Or.inl ⟨idx_mem_basic.2 ⟨WithBot.bot_lt_coe β, hβγ⟩, ?_⟩)
              rintro ⟨_, _, hEq⟩; exact Sum.inl_ne_inr hEq
            · exact Or.inl (idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (lt_of_not_ge hβγ), hβα⟩)
    obtain ⟨L, hLsub, hLk, hLcov⟩ := hrest
    obtain ⟨t, ht⟩ := hLk.elim_finite_subcover U hUo (hLsub.trans hcov)
    classical
    refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
    rcases hLcov hx with hxB | hxL
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hsub hxB⟩
    · obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.1 (ht hxL)
      exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hit, hxi⟩

/-- `LocalSpace D` is weakly locally compact, hence locally compact (since it is Hausdorff). -/
instance instLocallyCompactSpace (D : CotowerData) : LocallyCompactSpace (LocalSpace D) := by
  have : WeaklyLocallyCompactSpace (LocalSpace D) := ⟨fun x ↦ by
    cases x with
    | nat n =>
      exact ⟨{nat n}, isCompact_singleton, (isOpen_singleton_nat n).mem_nhds rfl⟩
    | idx α =>
      exact ⟨downSet D α, isCompact_downSet α,
        (isOpen_downSet α).mem_nhds (idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, le_rfl⟩)⟩⟩
  infer_instance

/-- Every compact subset of `LocalSpace D` has its ordinal indices bounded by some `α` and its
natural numbers contained in `D.C α ∪ F` for some finite `F ⊆ ℕ`. -/
theorem exists_compact_bound {K : Set (LocalSpace D)} (hK : IsCompact K) :
    ∃ (α : OmegaOne) (F : Finset ℕ), K ⊆ downSet D α ∪ nat '' (F : Set ℕ) := by
  classical
  let U : LocalSpace D → Set (LocalSpace D)
    | Sum.inl n => {nat n}
    | Sum.inr α => downSet D α
  have hUo : ∀ x, IsOpen (U x) := by
    intro x; cases x with
    | nat n => exact isOpen_singleton_nat n
    | idx α => exact isOpen_downSet α
  have hcov : K ⊆ ⋃ x, U x := fun x _ ↦ mem_iUnion.2 ⟨x, by
    cases x with
    | nat n => rfl
    | idx α => exact idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, le_rfl⟩⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
  let α : OmegaOne := t.sup fun x ↦ match x with | Sum.inl _ => ⊥ | Sum.inr β => β
  let extra : LocalSpace D → Set ℕ
    | Sum.inl n => {n}
    | Sum.inr β => D.C β \ D.C α
  have hfin_nat : (⋃ x ∈ t, extra x).Finite := by
    refine t.finite_toSet.biUnion fun x hx ↦ ?_
    cases x with
    | nat n => exact finite_singleton n
    | idx β => exact C_almostSubset_le (Finset.le_sup (f := fun x : LocalSpace D ↦
        match x with | Sum.inl _ => (⊥ : OmegaOne) | Sum.inr β => β) hx)
  refine ⟨α, hfin_nat.toFinset, fun x hx ↦ ?_⟩
  obtain ⟨y, hyt, hxy⟩ := mem_iUnion₂.1 (ht hx)
  cases y with
  | nat n =>
    have hxn : x = nat n := hxy
    subst hxn
    refine Or.inr ⟨n, hfin_nat.mem_toFinset.2 (mem_iUnion₂.2 ⟨nat n, hyt, rfl⟩), rfl⟩
  | idx β =>
    have hβα : β ≤ α := Finset.le_sup (f := fun x : LocalSpace D ↦
      match x with | Sum.inl _ => (⊥ : OmegaOne) | Sum.inr β => β) hyt
    cases x with
    | nat m =>
      have hmβ : m ∈ D.C β := (nat_mem_basic.1 hxy).1
      by_cases hmα : m ∈ D.C α
      · exact Or.inl (nat_mem_basic.2 ⟨hmα, by simp, by simp⟩)
      · exact Or.inr ⟨m, hfin_nat.mem_toFinset.2
          (mem_iUnion₂.2 ⟨idx β, hyt, hmβ, hmα⟩), rfl⟩
    | idx γ =>
      exact Or.inl (idx_mem_basic.2 ⟨WithBot.bot_lt_coe γ, (idx_mem_basic.1 hxy).2.trans hβα⟩)

/-- `LocalSpace D` is scattered. -/
theorem scatteredSpace (D : CotowerData) : ScatteredSpace (LocalSpace D) := by
  rw [scatteredSpace_iff_exists_isolated]
  intro S hSne
  by_cases hnat : ∃ n : ℕ, nat n ∈ S
  · obtain ⟨n, hn⟩ := hnat
    exact ⟨nat n, hn, {nat n}, (isOpen_singleton_nat n).mem_nhds rfl, by simp⟩
  · let T : Set OmegaOne := {α : OmegaOne | idx α ∈ S}
    have hidx_ne : T.Nonempty := by
      obtain ⟨x, hx⟩ := hSne
      cases x with
      | nat n => exact False.elim (hnat ⟨n, hx⟩)
      | idx α => exact ⟨α, hx⟩
    let α₀ : OmegaOne := wellFounded_lt.min T hidx_ne
    have hα₀_mem : idx α₀ ∈ S := wellFounded_lt.min_mem T hidx_ne
    refine ⟨idx α₀, hα₀_mem, downSet D α₀, (isOpen_downSet α₀).mem_nhds
      (idx_mem_basic.2 ⟨WithBot.bot_lt_coe α₀, le_rfl⟩), ?_⟩
    intro x ⟨hmem, hS⟩
    cases x with
    | nat n => exact False.elim (hnat ⟨n, hS⟩)
    | idx β =>
      have hle : β ≤ α₀ := (idx_mem_basic.1 hmem).2
      have hnotlt : ¬β < α₀ := fun hlt ↦ wellFounded_lt.not_lt_min T hS hlt
      exact congrArg idx (le_antisymm hle (le_of_not_gt hnotlt))

/-- Every basic neighbourhood of `idx α` contains a natural number. -/
theorem dense_range_nat (D : CotowerData) : Dense (range (nat : ℕ → LocalSpace D)) := by
  refine dense_iff_inter_open.2 fun U hUo ⟨x, hx⟩ ↦ ?_
  cases x with
  | nat n => exact ⟨nat n, hx, n, rfl⟩
  | idx α =>
    obtain ⟨⟨g, F⟩, hgα, hsub⟩ := (hasBasis_nhds_idx α).mem_iff.1 (hUo.mem_nhds hx)
    have hinf : (D.C α \ lowC D g).Infinite := by
      cases g with
      | bot => simpa using D.C_infinite α
      | coe γ => exact D.C_strict (WithBot.coe_lt_coe.1 hgα)
    obtain ⟨n, ⟨hnC, hng⟩, hnF⟩ := (hinf.sdiff F.finite_toSet).nonempty
    exact ⟨nat n, hsub (nat_mem_basic.2 ⟨hnC, hng, hnF⟩), n, rfl⟩

end LocalSpace

/-! ### Part 3: One-point compactification `NyikosBellaChRadial.Space hCH` -/

/-- The Nyikos–Bella `CH` modified Franklin–Rajagopalan compactification. -/
def Space (hCH : Cardinal.continuum.{0} = aleph 1) : Type :=
  OnePoint (LocalSpace (data hCH))

instance instTopologicalSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    TopologicalSpace (Space hCH) :=
  inferInstanceAs (TopologicalSpace (OnePoint (LocalSpace (data hCH))))

theorem compactSpace (hCH : Cardinal.continuum.{0} = aleph 1) : CompactSpace (Space hCH) :=
  inferInstanceAs (CompactSpace (OnePoint (LocalSpace (data hCH))))

theorem t2Space (hCH : Cardinal.continuum.{0} = aleph 1) : T2Space (Space hCH) :=
  inferInstanceAs (T2Space (OnePoint (LocalSpace (data hCH))))

theorem nonempty (hCH : Cardinal.continuum.{0} = aleph 1) : Nonempty (Space hCH) :=
  ⟨(∞ : OnePoint (LocalSpace (data hCH)))⟩

theorem nontrivial (hCH : Cardinal.continuum.{0} = aleph 1) : Nontrivial (Space hCH) :=
  ⟨⟨(∞ : OnePoint (LocalSpace (data hCH))),
    ((LocalSpace.nat 0 : LocalSpace (data hCH)) : OnePoint _),
    OnePoint.infty_ne_coe _⟩⟩

private theorem scatteredSpace_onePoint (D : CotowerData) :
    ScatteredSpace (OnePoint (LocalSpace D)) := by
  rw [scatteredSpace_iff_exists_isolated]
  intro S hSne
  let L := LocalSpace D
  by_cases hsub : (S ∩ range ((↑) : L → OnePoint L)).Nonempty
  · let T : Set L := ((↑) : L → OnePoint L) ⁻¹' S
    have hTne : T.Nonempty := by rcases hsub with ⟨_, hS, x, rfl⟩; exact ⟨x, hS⟩
    obtain ⟨x₀, hx₀T, U, hU, hUsub⟩ :=
      scatteredSpace_iff_exists_isolated.1 (LocalSpace.scatteredSpace D) T hTne
    obtain ⟨W, hWU, hWo, hx₀W⟩ := mem_nhds_iff.1 hU
    have hWpre : ((↑) : L → OnePoint L) ⁻¹' (((↑) : L → OnePoint L) '' W) = W :=
      preimage_image_eq W OnePoint.coe_injective
    refine ⟨(x₀ : OnePoint L), hx₀T, ((↑) : L → OnePoint L) '' W,
      ((OnePoint.isOpen_iff_of_notMem
          (by rintro ⟨_, _, h⟩; exact OnePoint.coe_ne_infty _ h)).2
          (by rw [hWpre]; exact hWo)).mem_nhds
          ⟨x₀, hx₀W, rfl⟩, ?_⟩
    rintro _ ⟨⟨x, hxW, rfl⟩, hxS⟩
    exact congrArg ((↑) : L → OnePoint L) (hUsub ⟨hWU hxW, hxS⟩)
  · have hSinf : S = {(∞ : OnePoint L)} := by
      ext z
      constructor
      · intro hz
        cases z with
        | infty => rfl
        | coe x => exact False.elim (hsub ⟨(x : OnePoint L), hz, x, rfl⟩)
      · rintro rfl
        obtain ⟨z, hz⟩ := hSne
        cases z with
        | infty => exact hz
        | coe x => exact False.elim (hsub ⟨(x : OnePoint L), hz, x, rfl⟩)
    subst hSinf
    exact ⟨(∞ : OnePoint L), rfl, Set.univ, univ_mem, by rw [univ_inter]⟩

theorem scatteredSpace (hCH : Cardinal.continuum.{0} = aleph 1) : ScatteredSpace (Space hCH) :=
  scatteredSpace_onePoint (data hCH)

theorem zeroDimensionalSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    ZeroDimensionalSpace (Space hCH) := by
  have := compactSpace hCH
  have := t2Space hCH
  have := scatteredSpace hCH
  have : TotallyDisconnectedSpace (Space hCH) := ScatteredSpace.totallyDisconnectedSpace
  have : TotallySeparatedSpace (Space hCH) := inferInstance
  exact SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

theorem separableSpace (hCH : Cardinal.continuum.{0} = aleph 1) : SeparableSpace (Space hCH) := by
  let D := data hCH
  let L := LocalSpace D
  let N : Set (Space hCH) := range fun n : ℕ ↦ ((LocalSpace.nat n : L) : OnePoint L)
  refine ⟨⟨N, countable_range _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  cases x with
  | some y =>
    have hV : IsOpen (((↑) : L → OnePoint L) ⁻¹' U) := hUo.preimage OnePoint.continuous_coe
    obtain ⟨z, hzV, n, rfl⟩ := (LocalSpace.dense_range_nat D).inter_open_nonempty _ hV ⟨y, hxU⟩
    exact ⟨((LocalSpace.nat n : L) : OnePoint L), hzV, n, rfl⟩
  | none =>
    obtain ⟨K, ⟨_, hKk⟩, hKsub⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 (hUo.mem_nhds hxU)
    obtain ⟨α, F, hKF⟩ := LocalSpace.exists_compact_bound hKk
    obtain ⟨n, hnC, hnF⟩ := ((D.C_coinfinite α).sdiff F.finite_toSet).nonempty
    have hnotK : (LocalSpace.nat n : L) ∉ K := fun h ↦ by
      rcases hKF h with h1 | ⟨m, hmF, hEq⟩
      · exact hnC (LocalSpace.nat_mem_basic.1 h1).1
      · exact hnF ((Sum.inl.inj hEq) ▸ hmF)
    exact ⟨((LocalSpace.nat n : L) : OnePoint L), hKsub (Or.inl ⟨_, hnotK, rfl⟩), n, rfl⟩

/-- `Space hCH` is radial. -/
theorem radialSpace (hCH : Cardinal.continuum.{0} = aleph 1) : RadialSpace (Space hCH) := by
  classical
  let D := data hCH
  let L := LocalSpace D
  refine RadialSpace.of_net fun A x hx ↦ ?_
  cases x with
  | some y =>
    -- Every finite point `↑y` has a countable neighbourhood basis, so an `ω`-sequence suffices.
    have hcg : (𝓝 (y : OnePoint L)).IsCountablyGenerated := by
      have : Filter.map ((↑) : L → OnePoint L) (𝓝 y) = 𝓝 (y : OnePoint L) :=
        OnePoint.isOpenEmbedding_coe.map_nhds_eq y
      rw [← this]; infer_instance
    obtain ⟨U, hU⟩ := Filter.exists_antitone_basis (𝓝 (y : OnePoint L))
    have hpick : ∀ n : ℕ, ∃ a ∈ A, a ∈ U n := fun n ↦ by
      obtain ⟨a, haU, haA⟩ := mem_closure_iff_nhds.1 hx (U n) (hU.mem n)
      exact ⟨a, haA, haU⟩
    choose a haA haU using hpick
    exact ⟨ℕ, inferInstance, inferInstance, inferInstance, a, haA,
      hU.tendsto_right_iff.2 fun n _ ↦
        eventually_ge_atTop n |>.mono fun m hm ↦ hU.antitone hm (haU m)⟩
  | none =>
    by_cases hinf : (∞ : OnePoint L) ∈ A
    · exact ⟨ℕ, inferInstance, inferInstance, inferInstance, fun _ ↦ (∞ : OnePoint L),
        fun _ ↦ hinf, tendsto_const_nhds⟩
    let S : Set ℕ := {n : ℕ | ((LocalSpace.nat n : L) : OnePoint L) ∈ A}
    let T : Set OmegaOne := {α : OmegaOne | ((LocalSpace.idx α : L) : OnePoint L) ∈ A}
    by_cases hT_unb : ∀ β : OmegaOne, ∃ α ∈ T, β < α
    · -- Case 1: `T` is cofinal in `OmegaOne`; build a cofinal `ω₁`-net in `T`.
      let g : OmegaOne → OmegaOne := fun β ↦ Classical.choose (hT_unb β)
      have hg_spec : ∀ ξ, g ξ ∈ T ∧ ξ < g ξ := fun ξ ↦ Classical.choose_spec (hT_unb ξ)
      refine ⟨OmegaOne, inferInstance, inferInstance, inferInstance,
        fun ξ ↦ ((LocalSpace.idx (g ξ) : L) : OnePoint L), fun ξ ↦ (hg_spec ξ).1, ?_⟩
      refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
      obtain ⟨α, F, hKF⟩ := LocalSpace.exists_compact_bound hK.2
      filter_upwards [eventually_ge_atTop α] with ξ hξ
      refine Or.inl ⟨LocalSpace.idx (g ξ), fun hmem ↦ ?_, rfl⟩
      rcases hKF hmem with h1 | ⟨_, _, hEq⟩
      · exact (hξ.trans_lt (hg_spec ξ).2).not_ge (LocalSpace.idx_mem_basic.1 h1).2
      · exact Sum.inl_ne_inr hEq
    · -- Case 2: `T` is bounded above by some `β₀`; then `(S \ D.C α).Infinite` for all `α`.
      push Not at hT_unb
      obtain ⟨β₀, hβ₀⟩ := hT_unb
      have hS_inf : ∀ α : OmegaOne, (S \ D.C α).Infinite := by
        intro α hfin
        let γ : OmegaOne := max α β₀
        have hK_fin : (S \ D.C γ).Finite :=
          (hfin.union (LocalSpace.C_almostSubset_le (le_max_left α β₀))).subset fun n ⟨hnS, hnγ⟩ ↦
            if hnα : n ∈ D.C α then Or.inr ⟨hnα, hnγ⟩ else Or.inl ⟨hnS, hnα⟩
        let K : Set L := LocalSpace.downSet D γ ∪ LocalSpace.nat '' (S \ D.C γ)
        have hKk : IsCompact K :=
          (LocalSpace.isCompact_downSet γ).union (hK_fin.image LocalSpace.nat).isCompact
        have hnhd : (((↑) : L → OnePoint L) '' Kᶜ ∪ {∞} : Set (OnePoint L)) ∈ 𝓝 ∞ :=
          OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKk.isClosed, hKk⟩
        obtain ⟨z, hz, hzA⟩ := mem_closure_iff_nhds.1 hx _ hnhd
        rcases hz with ⟨y, hyK, rfl⟩ | rfl
        · rcases y with n | δ
          · by_cases hnγ : n ∈ D.C γ
            · exact hyK (Or.inl (LocalSpace.nat_mem_basic.2 ⟨hnγ, by simp, by simp⟩))
            · exact hyK (Or.inr ⟨n, ⟨hzA, hnγ⟩, rfl⟩)
          · have hδ : δ ≤ β₀ := hβ₀ δ hzA
            exact hyK (Or.inl (LocalSpace.idx_mem_basic.2
              ⟨WithBot.bot_lt_coe δ, hδ.trans (le_max_right α β₀)⟩))
        · exact hinf hzA
      obtain ⟨R', hR'S, hR'inf, hR'ad⟩ := D.exists_ad_subset S hS_inf
      have hne : ∀ k : ℕ, ∃ n ∈ R', k < n := fun k ↦ hR'inf.exists_gt k
      let seq : ℕ → ℕ := Nat.rec (Classical.choose (hne 0))
        fun _ prev ↦ Classical.choose (hne prev)
      have hseq_mem : ∀ m, seq m ∈ R' := by
        intro m; cases m with
        | zero => exact (Classical.choose_spec (hne 0)).1
        | succ m => exact (Classical.choose_spec (hne (seq m))).1
      have hseq_mono : StrictMono seq :=
        strictMono_nat_of_lt_succ fun m ↦ (Classical.choose_spec (hne (seq m))).2
      refine ⟨ℕ, inferInstance, inferInstance, inferInstance,
        fun m ↦ ((LocalSpace.nat (seq m) : L) : OnePoint L),
        fun m ↦ hR'S (hseq_mem m), ?_⟩
      refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
      obtain ⟨α, F, hKF⟩ := LocalSpace.exists_compact_bound hK.2
      have hbad : ({m : ℕ | seq m ∈ D.C α ∪ (F : Set ℕ)}).Finite := by
        have hfin : (R' ∩ (D.C α ∪ (F : Set ℕ))).Finite := by
          rw [inter_union_distrib_left]
          exact (hR'ad α).union (F.finite_toSet.inter_of_right R')
        exact (hfin.preimage hseq_mono.injective.injOn).subset fun m hm ↦ ⟨hseq_mem m, hm⟩
      obtain ⟨M, hM⟩ := hbad.bddAbove
      filter_upwards [eventually_ge_atTop (M + 1)] with m hm
      refine Or.inl ⟨LocalSpace.nat (seq m), fun hmem ↦ ?_, rfl⟩
      have hnot : seq m ∉ D.C α ∪ (F : Set ℕ) := fun h ↦ by
        have hle : m ≤ M := hM h
        omega
      rcases hKF hmem with h1 | ⟨k, hkF, hEq⟩
      · exact hnot (Or.inl (LocalSpace.nat_mem_basic.1 h1).1)
      · exact hnot (Or.inr ((Sum.inl.inj hEq) ▸ hkF))

theorem not_countablyTightSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    ¬CountablyTightSpace (Space hCH) := by
  intro hct
  let D := data hCH
  let L := LocalSpace D
  let infPt : Space hCH := (∞ : OnePoint L)
  let A : Set (Space hCH) := range fun α : OmegaOne ↦ ((LocalSpace.idx α : L) : OnePoint L)
  have hinf_cl : infPt ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨K, ⟨_, hKk⟩, hKsub⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hU
    obtain ⟨α, F, hKF⟩ := LocalSpace.exists_compact_bound hKk
    refine ⟨((LocalSpace.idx (Order.succ α) : L) : OnePoint L),
      hKsub (Or.inl ⟨_, fun hmem ↦ ?_, rfl⟩), Order.succ α, rfl⟩
    rcases hKF hmem with h1 | ⟨_, _, hEq⟩
    · exact (Order.lt_succ α).not_ge (LocalSpace.idx_mem_basic.1 h1).2
    · exact Sum.inl_ne_inr hEq
  obtain ⟨C, hCA, hCcnt, hinfC⟩ := hct.out A infPt hinf_cl
  let I : Set OmegaOne := {α : OmegaOne | ((LocalSpace.idx α : L) : OnePoint L) ∈ C}
  have hIcnt : I.Countable := hCcnt.preimage (OnePoint.coe_injective.comp Sum.inr_injective)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hIcnt
  let K : Set L := LocalSpace.downSet D β
  have hKk : IsCompact K := LocalSpace.isCompact_downSet β
  have hnhd : (((↑) : L → OnePoint L) '' Kᶜ ∪ {∞} : Set (OnePoint L)) ∈ 𝓝 infPt :=
    OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKk.isClosed, hKk⟩
  obtain ⟨z, hz, hzC⟩ := mem_closure_iff_nhds.1 hinfC _ hnhd
  obtain ⟨α, rfl⟩ := hCA hzC
  rcases hz with ⟨y, hyK, hyEq⟩ | hEq
  · have hy : y = LocalSpace.idx α := OnePoint.coe_injective hyEq
    subst hy
    exact hyK (LocalSpace.idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, hβ hzC⟩)
  · exact OnePoint.coe_ne_infty _ hEq

theorem not_hereditarilySeparableSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    ¬HereditarilySeparableSpace (Space hCH) := by
  intro hhs
  let D := data hCH
  let L := LocalSpace D
  let A : Set (Space hCH) := range fun α : OmegaOne ↦ ((LocalSpace.idx α : L) : OnePoint L)
  have : SeparableSpace A := hhs.out A
  obtain ⟨E, hEcnt, hEdense⟩ := exists_countable_dense A
  let I : Set OmegaOne := {α : OmegaOne | ∃ e ∈ E, e.val = ((LocalSpace.idx α : L) : OnePoint L)}
  have hIcnt : I.Countable := by
    have hinj : Injective (fun α : OmegaOne ↦ ((LocalSpace.idx α : L) : OnePoint L)) :=
      OnePoint.coe_injective.comp Sum.inr_injective
    have hsub : I ⊆ (fun α : OmegaOne ↦ ((LocalSpace.idx α : L) : OnePoint L)) ⁻¹'
        (Subtype.val '' E) := by
      rintro α ⟨e, heE, heEq⟩; exact ⟨e, heE, heEq⟩
    exact ((hEcnt.image Subtype.val).preimage hinj).mono hsub
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hIcnt
  let γ : OmegaOne := Order.succ β
  let U : Set (Space hCH) := ((↑) : L → OnePoint L) '' LocalSpace.basic D β γ ∅
  have hUpre : ((↑) : L → OnePoint L) ⁻¹' U = LocalSpace.basic D β γ ∅ :=
    preimage_image_eq _ OnePoint.coe_injective
  have hUo : IsOpen U :=
    (OnePoint.isOpen_iff_of_notMem (by rintro ⟨_, _, h⟩; exact OnePoint.coe_ne_infty _ h)).2
      (hUpre ▸ LocalSpace.isOpen_basic β γ ∅)
  have hγ_mem : (⟨((LocalSpace.idx γ : L) : OnePoint L), γ, rfl⟩ : A) ∈ Subtype.val ⁻¹' U :=
    ⟨LocalSpace.idx γ,
      LocalSpace.idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (Order.lt_succ β), le_rfl⟩, rfl⟩
  obtain ⟨e, heU, heE⟩ := hEdense.inter_open_nonempty (Subtype.val ⁻¹' U)
    (hUo.preimage continuous_subtypeVal) ⟨_, hγ_mem⟩
  rcases e.property with ⟨α, hα⟩
  rcases heU with ⟨y, hyB, hyEq⟩
  have hy : y = LocalSpace.idx α := OnePoint.coe_injective (hyEq.trans hα.symm)
  subst hy
  have hβα : β < α := WithBot.coe_lt_coe.1 (LocalSpace.idx_mem_basic.1 hyB).1
  have hαβ : α ≤ β := hβ ⟨e, heE, hα.symm⟩
  exact hβα.not_ge hαβ

theorem not_completelyNormalSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    ¬CompletelyNormalSpace (Space hCH) := by
  intro hcn
  have := compactSpace hCH
  have := t2Space hCH
  have := separableSpace hCH
  exact not_countablyTightSpace hCH
    (CompactHausdorff.ch_compact_t2_separable_completelyNormal_countablyTight hCH)

theorem cardinalityAtMostContinuum (hCH : Cardinal.continuum.{0} = aleph 1) :
    #(Space hCH) ≤ 𝔠 := by
  change #(Option (ℕ ⊕ OmegaOne)) ≤ 𝔠
  have hΩ : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
  have h1 : #(ℕ ⊕ OmegaOne) ≤ 𝔠 := by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_denumerable, hΩ]
    exact (add_le_add Cardinal.aleph0_lt_continuum.le (hCH ▸ le_rfl)).trans
      (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le
  rw [Cardinal.mk_option]
  exact (add_le_add h1 (one_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)).trans
    (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le

theorem weightAtMostContinuum (hCH : Cardinal.continuum.{0} = aleph 1) :
    WeightAtMostContinuum (Space hCH) := by
  have := compactSpace hCH
  have := t2Space hCH
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum hCH)

end NyikosBellaChRadial

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompactHausdorffBatch7Track1
section _Consolidated_002

/-!
# Batch 7 Track 1: Dyadic closed-Gδ reflection, non-orderable products, and Fedorchuk cones

This file establishes three results for the Compact Hausdorff spaces study:

1. **Dyadic reflection along closed `G_δ` subsets and uniform-height cones** (ZFC):
   * `TopologyByExample.CompactHausdorff.dyadicSpace_of_isClosed_isGδ`: every closed `G_δ`
     subspace of a dyadic compactum is dyadic.
   * `TopologyByExample.CompactHausdorff.dyadic_of_uniformCone_dyadic`: if `UniformCone X` is
     dyadic, then `X` is dyadic. Together with `MeasureAlgebraTwoToC.Space`, this gives
     `UniformCone MeasureAlgebraTwoToC.Space` as a ZFC witness for
     `ccc ∧ Conv ∧ βℕ ∧ C ∧ ¬w≤c ∧ ¬Sep`.
2. **Non-orderability of products with countable infinite compacta** (ZFC):
   * `TopologyByExample.CompactHausdorff.product_not_linearlyOrderable_left` and `..._right`:
     if `X` is compact, Hausdorff, separable, and non-metrizable, and `Y` is compact, Hausdorff,
     countable, and infinite, then `X × Y` is not linearly orderable. Applied to
     `DoubleArrow × (ω + 1)`, this resolves the final remaining profile of both `T₆*` (25/25)
     and `hPar` (57/57) in ZFC.
3. **Pointed cones and Fedorchuk cones** (ZFC construction + `◇` instantiations):
   * `TopologyByExample.PointedCone X Y y₀`: the quotient `(X × Y) / (X × {y₀})` realized as
     `Option (X × {y : Y // y ≠ y₀})`. When `Y` is compact, Hausdorff, connected, separable,
     and admits no nontrivial convergent sequence (such as `ConnectedFedorchuk.Space h` under `◇`),
     `PointedCone X Y y₀` turns any compact Hausdorff `ccc` non-`Conv` space `X` containing `βℕ`
     into a connected compact Hausdorff `ccc` non-`Conv` space containing `βℕ` with the same
     separability and weight regime as `X`.
   * Instantiated on `StoneCechNaturals`, `MeasureAlgebraStoneSpace.Space`, and
     `MeasureAlgebraTwoToC.Space`, this resolves all three remaining conditional `βℕ` profiles,
     completing the entire `βℕ` layer (47/47).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function

namespace TopologyByExample

universe u v

/-! ## Part 1: Closed `G_δ` subsets of dyadic spaces and `UniformCone` reflection -/

namespace CompactHausdorff

section DyadicReflection

/-- Every closed `G_δ` subset of a Cantor cube `ι → Bool` is either empty or a continuous image
of a Cantor cube indexed by a type in the same universe `u`. -/
private theorem exists_cantor_surjection_of_closed_isGδ_cantorCube {ι : Type u}
    {A : Set (ι → Bool)} (hAc : IsClosed A) (hAg : IsGδ A) (hAne : A.Nonempty) :
    ∃ (κ : Type u) (g : (κ → Bool) → A), Continuous g ∧ Surjective g := by
  classical
  obtain ⟨U, hUo, hUcnt, rfl⟩ := hAg
  have hcover : ∀ V : Set (ι → Bool), IsOpen V → (⋂₀ U) ⊆ V →
      ∃ (F : Finset ι) (W : Set (ι → Bool)),
        (∀ a b : ι → Bool, (∀ i ∈ F, a i = b i) → (a ∈ W ↔ b ∈ W)) ∧
        (⋂₀ U) ⊆ W ∧ W ⊆ V := by
    intro V hVo hsub
    have hcyl : ∀ a ∈ ⋂₀ U, ∃ F : Finset ι,
        {b : ι → Bool | ∀ i ∈ F, b i = a i} ⊆ V := by
      intro a ha
      have hnhd : V ∈ 𝓝 a := hVo.mem_nhds (hsub ha)
      rw [nhds_pi, Filter.mem_pi'] at hnhd
      rcases hnhd with ⟨F, t, ht, hFt⟩
      refine ⟨F, fun b hb ↦ hFt fun i hi ↦ ?_⟩
      rw [hb i hi]
      exact mem_of_mem_nhds (ht i)
    choose F hF using hcyl
    let C : (a : ⋂₀ U) → Set (ι → Bool) := fun a ↦
      {b : ι → Bool | ∀ i ∈ F a.val a.property, b i = a.val i}
    have hCopen : ∀ a : ⋂₀ U, IsOpen (C a) := by
      intro a
      have hEq : C a = ⋂ i ∈ F a.val a.property, (fun b : ι → Bool ↦ b i) ⁻¹' {a.val i} := by
        ext b; simp [C]
      rw [hEq]
      exact isOpen_biInter_finset fun i _ ↦ (isOpen_discrete _).preimage (continuous_apply i)
    have hcov : (⋂₀ U) ⊆ ⋃ a : ⋂₀ U, C a := fun a ha ↦
      mem_iUnion.2 ⟨⟨a, ha⟩, fun _ _ ↦ rfl⟩
    obtain ⟨t, ht⟩ := hAc.isCompact.elim_finite_subcover C hCopen hcov
    refine ⟨t.biUnion fun a ↦ F a.val a.property, ⋃ a ∈ t, C a, ?_, ht, ?_⟩
    · intro a b hab
      simp only [mem_iUnion, C, mem_ofPred_eq]
      constructor
      · rintro ⟨c, hc, hac⟩
        exact ⟨c, hc, fun i hi ↦ by rw [← hab i (Finset.mem_biUnion.2 ⟨c, hc, hi⟩)]; exact hac i hi⟩
      · rintro ⟨c, hc, hbc⟩
        exact ⟨c, hc, fun i hi ↦ by rw [hab i (Finset.mem_biUnion.2 ⟨c, hc, hi⟩)]; exact hbc i hi⟩
    · exact iUnion₂_subset fun c _ ↦ hF c.val c.property
  have hpick : ∀ V : U, ∃ (F : Finset ι) (W : Set (ι → Bool)),
      (∀ a b : ι → Bool, (∀ i ∈ F, a i = b i) → (a ∈ W ↔ b ∈ W)) ∧
      (⋂₀ U) ⊆ W ∧ W ⊆ V.val :=
    fun V ↦ hcover V.val (hUo V.val V.property) (sInter_subset_of_mem V.property)
  choose F W hWdep hAW hWV using hpick
  let C : Set ι := ⋃ V : U, (F V : Set ι)
  have hCcnt : C.Countable := by
    have : Countable U := hUcnt.to_subtype
    exact countable_iUnion fun V ↦ (F V).countable_toSet
  have hAdep : ∀ a b : ι → Bool, (∀ i ∈ C, a i = b i) → (a ∈ ⋂₀ U ↔ b ∈ ⋂₀ U) := by
    intro a b hab
    constructor
    · intro ha
      refine mem_sInter.2 fun V hVU ↦ hWV ⟨V, hVU⟩ ?_
      refine (hWdep ⟨V, hVU⟩ a b fun i hi ↦ hab i (mem_iUnion.2 ⟨⟨V, hVU⟩, hi⟩)).1 ?_
      exact hAW ⟨V, hVU⟩ ha
    · intro hb
      refine mem_sInter.2 fun V hVU ↦ hWV ⟨V, hVU⟩ ?_
      refine (hWdep ⟨V, hVU⟩ a b fun i hi ↦ hab i (mem_iUnion.2 ⟨⟨V, hVU⟩, hi⟩)).2 ?_
      exact hAW ⟨V, hVU⟩ hb
  let projC : (ι → Bool) → (C → Bool) := fun a i ↦ a i.val
  have hprojC_cont : Continuous projC := continuous_pi fun i ↦ continuous_apply i.val
  let K : Set (C → Bool) := projC '' (⋂₀ U)
  have hKc : IsClosed K := (hAc.isCompact.image hprojC_cont).isClosed
  have hKne : Nonempty K := by
    obtain ⟨a, ha⟩ := hAne
    exact ⟨⟨projC a, a, ha, rfl⟩⟩
  have : Countable C := hCcnt.to_subtype
  have : SecondCountableTopology (C → Bool) := inferInstance
  have : CompactSpace K := isCompact_iff_compactSpace.1 hKc.isCompact
  have : SecondCountableTopology K := inferInstance
  have : T2Space K := inferInstance
  have : RegularSpace K := inferInstance
  have : MetrizableSpace K := TopologicalSpace.metrizableSpace_of_t3_secondCountable K
  have hKdy : DyadicSpace K := compact_metrizable_dyadic
  rcases hKdy.out.2.2 with hKemp | ⟨μ, gK, hgK_cont, hgK_surj⟩
  · exact False.elim (hKemp.false (Classical.arbitrary K))
  let κ : Type u := μ ⊕ {i : ι // i ∉ C}
  let g : (κ → Bool) → (⋂₀ U) := fun z ↦
    ⟨fun i ↦ if hi : i ∈ C then (gK (fun m ↦ z (Sum.inl m))).val ⟨i, hi⟩
             else z (Sum.inr ⟨i, hi⟩), by
      obtain ⟨a, haA, haEq⟩ := (gK (fun m ↦ z (Sum.inl m))).property
      refine (hAdep a _ fun i hi ↦ ?_).1 haA
      simp only [hi, ↓reduceDIte, ← haEq]
      rfl⟩
  refine ⟨κ, g, ?_, ?_⟩
  · refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    by_cases hi : i ∈ C
    · simp only [hi, ↓reduceDIte]
      have h1 : Continuous (fun z : κ → Bool ↦ fun m : μ ↦ z (Sum.inl m)) :=
        continuous_pi fun m : μ ↦ continuous_apply (Sum.inl m : κ)
      exact (continuous_apply ⟨i, hi⟩).comp (continuous_subtypeVal.comp (hgK_cont.comp h1))
    · simp only [hi, ↓reduceDIte]
      exact continuous_apply (Sum.inr (⟨i, hi⟩ : {i : ι // i ∉ C}) : κ)
  · rintro ⟨a, haA⟩
    obtain ⟨w, hw⟩ := hgK_surj ⟨projC a, a, haA, rfl⟩
    refine ⟨fun s ↦ match s with | Sum.inl m => w m | Sum.inr j => a j.val, Subtype.ext ?_⟩
    funext i
    dsimp only [g]
    by_cases hi : i ∈ C
    · simp only [hi, ↓reduceDIte, hw]
      rfl
    · simp only [hi, ↓reduceDIte]

/-- Every closed `G_δ` subspace of a dyadic compactum is dyadic. -/
theorem dyadicSpace_of_isClosed_isGδ {X : Type u} [TopologicalSpace X] [hX : DyadicSpace X]
    {S : Set X} (hSc : IsClosed S) (hSg : IsGδ S) : DyadicSpace S := by
  have : CompactSpace X := hX.out.1
  have : T2Space X := hX.out.2.1
  have hSK : CompactSpace S := isCompact_iff_compactSpace.1 hSc.isCompact
  have hST2 : T2Space S := inferInstance
  by_cases hSne : S.Nonempty
  · rcases hX.out.2.2 with hXemp | ⟨ι, f, hf_cont, hf_surj⟩
    · obtain ⟨x, _⟩ := hSne
      exact False.elim (hXemp.false x)
    · have hAc : IsClosed (f ⁻¹' S) := hSc.preimage hf_cont
      have hAg : IsGδ (f ⁻¹' S) := hSg.preimage hf_cont
      have hAne : (f ⁻¹' S).Nonempty := by
        obtain ⟨x, hxS⟩ := hSne
        obtain ⟨a, rfl⟩ := hf_surj x
        exact ⟨a, hxS⟩
      obtain ⟨κ, g, hg_cont, hg_surj⟩ :=
        exists_cantor_surjection_of_closed_isGδ_cantorCube hAc hAg hAne
      let h : (κ → Bool) → S := fun z ↦ ⟨f (g z).val, (g z).property⟩
      refine ⟨hSK, hST2, Or.inr ⟨κ, h, ?_, ?_⟩⟩
      · exact Continuous.subtype_mk (hf_cont.comp (continuous_subtypeVal.comp hg_cont)) _
      · rintro ⟨x, hxS⟩
        obtain ⟨a, rfl⟩ := hf_surj x
        obtain ⟨z, hz⟩ := hg_surj ⟨a, hxS⟩
        refine ⟨z, Subtype.ext ?_⟩
        exact congrArg (fun p : f ⁻¹' S ↦ f p.val) hz
  · rw [not_nonempty_iff_eq_empty] at hSne
    refine ⟨hSK, hST2, Or.inl ?_⟩
    exact ⟨fun s ↦ by subst hSne; exact s.property⟩

/-- Reflection of dyadicity from the uniform-height cone: if `UniformCone X` is dyadic, then `X`
is dyadic. -/
theorem dyadic_of_uniformCone_dyadic {X : Type u} [TopologicalSpace X]
    [hC : DyadicSpace (UniformCone X)] : DyadicSpace X := by
  have hS_eq : range (UniformCone.base : X → UniformCone X) =
      UniformCone.height ⁻¹' {(1 : ℝ)} := UniformCone.range_base
  have hSc : IsClosed (range (UniformCone.base : X → UniformCone X)) :=
    UniformCone.isClosedEmbedding_base.isClosed_range
  have hSg : IsGδ (range (UniformCone.base : X → UniformCone X)) := by
    rw [hS_eq]
    have h1 : ({(1 : ℝ)} : Set ℝ) =
        ⋂ n : ℕ, Ioo (1 - 1 / ((n : ℝ) + 1)) (1 + 1 / ((n : ℝ) + 1)) := by
      ext r
      simp only [mem_singleton_iff, mem_iInter, mem_Ioo]
      constructor
      · rintro rfl n
        have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
        exact ⟨by linarith, by linarith⟩
      · intro hr
        by_contra hne
        have hpos : 0 < |r - 1| := abs_pos.2 (sub_ne_zero.2 hne)
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
        have hnr := hr n
        have habs : |r - 1| < 1 / ((n : ℝ) + 1) :=
          abs_lt.2 ⟨by linarith [hnr.1], by linarith [hnr.2]⟩
        exact hn.not_gt habs
    rw [h1, preimage_iInter]
    exact IsGδ.iInter fun n ↦ (isOpen_Ioo.preimage UniformCone.continuous_height).isGδ
  have hSdy : DyadicSpace (range (UniformCone.base : X → UniformCone X)) :=
    dyadicSpace_of_isClosed_isGδ hSc hSg
  exact (Homeomorph.dyadicSpace_iff
    UniformCone.isClosedEmbedding_base.isEmbedding.toHomeomorph).2 hSdy

end DyadicReflection

/-! ## Part 2: Non-orderability of products with countable infinite compacta -/

section ProductNotLinearlyOrderable

/-- In a linearly ordered topological space, every open neighborhood of a point contains an open
order-convex neighborhood that is a finite intersection of open rays. -/
private theorem exists_open_ordConnected_subset {K : Type*} [tK : TopologicalSpace K]
    [LinearOrder K] [OrderTopology K] {U : Set K} (hU : IsOpen U) {y : K} (hy : y ∈ U) :
    ∃ (A B : Finset K),
      (∀ a ∈ A, a < y) ∧ (∀ b ∈ B, y < b) ∧
      ((⋂ a ∈ A, Ioi a) ∩ (⋂ b ∈ B, Iio b)) ⊆ U := by
  classical
  have hgen : TopologicalSpace.GenerateOpen
      {s : Set K | ∃ a, s = Ioi a ∨ s = Iio a} U := by
    have ht : tK = TopologicalSpace.generateFrom {s : Set K | ∃ a, s = Ioi a ∨ s = Iio a} :=
      OrderTopology.topology_eq_generate_intervals
    rw [ht] at hU
    exact hU
  have hmain : ∀ V : Set K,
      TopologicalSpace.GenerateOpen {s : Set K | ∃ a, s = Ioi a ∨ s = Iio a} V →
      ∀ z ∈ V, ∃ (A B : Finset K),
        (∀ a ∈ A, a < z) ∧ (∀ b ∈ B, z < b) ∧
        ((⋂ a ∈ A, Ioi a) ∩ (⋂ b ∈ B, Iio b)) ⊆ V := by
    intro V hV
    induction hV with
    | basic s hs =>
      intro z hz
      rcases hs with ⟨a, rfl | rfl⟩
      · refine ⟨{a}, ∅, ?_, ?_, ?_⟩
        · intro a' ha'; simpa [Finset.mem_singleton.1 ha'] using hz
        · intro b hb; exact False.elim (Finset.notMem_empty b hb)
        · intro w hw; exact (mem_iInter₂.1 hw.1) a (Finset.mem_singleton_self a)
      · refine ⟨∅, {a}, ?_, ?_, ?_⟩
        · intro a' ha'; exact False.elim (Finset.notMem_empty a' ha')
        · intro b hb; simpa [Finset.mem_singleton.1 hb] using hz
        · intro w hw; exact (mem_iInter₂.1 hw.2) a (Finset.mem_singleton_self a)
    | univ =>
      intro z _
      exact ⟨∅, ∅, fun _ h ↦ False.elim (Finset.notMem_empty _ h),
        fun _ h ↦ False.elim (Finset.notMem_empty _ h), fun _ _ ↦ trivial⟩
    | inter s t _ _ ihs iht =>
      intro z hz
      obtain ⟨A₁, B₁, hA₁, hB₁, hsub₁⟩ := ihs z hz.1
      obtain ⟨A₂, B₂, hA₂, hB₂, hsub₂⟩ := iht z hz.2
      refine ⟨A₁ ∪ A₂, B₁ ∪ B₂, ?_, ?_, ?_⟩
      · intro a ha
        rcases Finset.mem_union.1 ha with h | h
        · exact hA₁ a h
        · exact hA₂ a h
      · intro b hb
        rcases Finset.mem_union.1 hb with h | h
        · exact hB₁ b h
        · exact hB₂ b h
      · intro w hw
        refine ⟨hsub₁ ⟨mem_iInter₂.2 fun a ha ↦
            (mem_iInter₂.1 hw.1) a (Finset.mem_union_left _ ha),
          mem_iInter₂.2 fun b hb ↦ (mem_iInter₂.1 hw.2) b (Finset.mem_union_left _ hb)⟩,
          hsub₂ ⟨mem_iInter₂.2 fun a ha ↦ (mem_iInter₂.1 hw.1) a (Finset.mem_union_right _ ha),
          mem_iInter₂.2 fun b hb ↦ (mem_iInter₂.1 hw.2) b (Finset.mem_union_right _ hb)⟩⟩
    | sUnion S _ ih =>
      intro z hz
      rcases mem_sUnion.1 hz with ⟨s, hsS, hzs⟩
      obtain ⟨A, B, hA, hB, hsub⟩ := ih s hsS z hzs
      exact ⟨A, B, hA, hB, hsub.trans (subset_sUnion_of_mem hsS)⟩
  exact hmain U hgen y hy

/-- In a compact linearly ordered topological space, every clopen set is a finite union of
pairwise disjoint order-convex clopen sets. -/
private theorem exists_finite_ordConnected_clopen_partition {K : Type*} [TopologicalSpace K]
    [LinearOrder K] [OrderTopology K] [CompactSpace K] {U : Set K} (hU : IsClopen U) :
    ∃ (n : ℕ) (I : Fin n → Set K),
      (∀ j, IsClopen (I j)) ∧
      (∀ j, (I j).OrdConnected) ∧
      (∀ j₁ j₂, j₁ ≠ j₂ → Disjoint (I j₁) (I j₂)) ∧
      U = ⋃ j, I j := by
  classical
  let Rel : K → K → Prop := fun x y ↦ Icc (min x y) (max x y) ⊆ U
  have hRel_refl : ∀ x ∈ U, Rel x x := fun x hx y hy ↦ by
    have : y = x := le_antisymm (by simpa using hy.2) (by simpa using hy.1)
    exact this ▸ hx
  have hRel_symm : ∀ {x y : K}, Rel x y → Rel y x := fun h ↦ by
    simpa only [Rel, min_comm, max_comm] using h
  have hRel_trans : ∀ {x y z : K}, Rel x y → Rel y z → Rel x z := by
    intro x y z hxy hyz w hw
    rcases le_total w y with hwy | hyw
    · rcases min_le_iff.1 hw.1 with hxw | hzw
      · exact hxy ⟨le_trans (min_le_left x y) hxw, le_trans hwy (le_max_right x y)⟩
      · exact hyz ⟨le_trans (min_le_right y z) hzw, le_trans hwy (le_max_left y z)⟩
    · rcases le_max_iff.1 hw.2 with hwx | hwz
      · exact hxy ⟨le_trans (min_le_right x y) hyw, le_trans hwx (le_max_left x y)⟩
      · exact hyz ⟨le_trans (min_le_left y z) hyw, le_trans hwz (le_max_right y z)⟩
  let cls : K → Set K := fun x ↦ {y : K | Rel x y}
  have hcls_sub : ∀ x ∈ U, cls x ⊆ U := fun x hx y hy ↦
    hy ⟨min_le_right x y, le_max_right x y⟩
  have hcls_open : ∀ x ∈ U, IsOpen (cls x) := by
    intro x hx
    rw [isOpen_iff_mem_nhds]
    intro y hy
    have hyU : y ∈ U := hcls_sub x hx hy
    obtain ⟨A, B, hA, hB, hABU⟩ := exists_open_ordConnected_subset hU.2 hyU
    let V : Set K := (⋂ a ∈ A, Ioi a) ∩ (⋂ b ∈ B, Iio b)
    have hVo : IsOpen V :=
      (isOpen_biInter_finset fun a _ ↦ isOpen_Ioi).inter
        (isOpen_biInter_finset fun b _ ↦ isOpen_Iio)
    have hyV : y ∈ V := ⟨mem_iInter₂.2 hA, mem_iInter₂.2 hB⟩
    have hVconv : V.OrdConnected :=
      (ordConnected_biInter fun _ _ ↦ ordConnected_Ioi).inter
        (ordConnected_biInter fun _ _ ↦ ordConnected_Iio)
    refine Filter.mem_of_superset (hVo.mem_nhds hyV) fun z hz ↦ ?_
    refine hRel_trans hy fun w hw ↦ hABU ?_
    rcases le_total y z with hyz | hzy
    · rw [min_eq_left hyz, max_eq_right hyz] at hw
      exact hVconv.out hyV hz hw
    · rw [min_eq_right hzy, max_eq_left hzy] at hw
      exact hVconv.out hz hyV hw
  have hcls_conv : ∀ x, (cls x).OrdConnected := fun x ↦ ⟨fun y hy z hz w hw ↦ by
    have hyz : Rel y z := hRel_trans (hRel_symm hy) hz
    have hwy : Rel y w := fun u hu ↦ by
      have hmin : min y z ≤ min y w := le_min (min_le_left y z) (le_trans (min_le_left y z) hw.1)
      have hmax : max y w ≤ max y z := max_le (le_max_left y z) (le_trans hw.2 (le_max_right y z))
      exact hyz ⟨le_trans hmin hu.1, le_trans hu.2 hmax⟩
    exact hRel_trans hy hwy⟩
  have hcov : U ⊆ ⋃ x : U, cls x.val := fun x hx ↦
    mem_iUnion.2 ⟨⟨x, hx⟩, hRel_refl x hx⟩
  obtain ⟨t, ht⟩ := hU.1.isCompact.elim_finite_subcover (fun x : U ↦ cls x.val)
    (fun x ↦ hcls_open x.val x.property) hcov
  -- Deduplicate the finite set of distinct equivalence classes `{cls x.val | x ∈ t}`.
  let S : Finset (Set K) := t.image (fun x : U ↦ cls x.val)
  let e : Fin S.card ≃ S := S.equivFin.symm
  refine ⟨S.card, fun j ↦ (e j).val, ?_, ?_, ?_, ?_⟩
  · intro j
    obtain ⟨x, _, hxEq⟩ := Finset.mem_image.1 (e j).property
    have hej : (e j).val = cls x.val := hxEq.symm
    have hOpen : IsOpen (e j).val := hej ▸ hcls_open x.val x.property
    have hClosed : IsClosed (e j).val := by
      have hCompl : (e j).val = U \ ⋃ k ∈ (Finset.univ.erase j), (e k).val := by
        ext z
        simp only [Set.mem_sdiff, mem_iUnion, Finset.mem_erase, Finset.mem_univ, and_true,
          not_exists]
        constructor
        · intro hz
          have hxz : Rel x.val z := by rw [hej] at hz; exact hz
          refine ⟨hcls_sub x.val x.property hxz, fun k hkj hzk ↦ ?_⟩
          obtain ⟨y, _, hyEq⟩ := Finset.mem_image.1 (e k).property
          have hek : (e k).val = cls y.val := hyEq.symm
          have hyz : Rel y.val z := by rw [hek] at hzk; exact hzk
          have hEq : cls x.val = cls y.val := by
            ext w
            exact ⟨fun hxw ↦ hRel_trans hyz (hRel_trans (hRel_symm hxz) hxw),
              fun hyw ↦ hRel_trans hxz (hRel_trans (hRel_symm hyz) hyw)⟩
          exact hkj (e.injective (Subtype.ext (by rw [hek, hej, hEq])))
        · rintro ⟨hzU, hnot⟩
          obtain ⟨y, hyt, hzy⟩ := mem_iUnion₂.1 (ht hzU)
          have hmemS : cls y.val ∈ S := Finset.mem_image.2 ⟨y, hyt, rfl⟩
          let k : Fin S.card := e.symm ⟨cls y.val, hmemS⟩
          have hkEq : (e k).val = cls y.val := congrArg Subtype.val (e.apply_symm_apply _)
          by_cases hkj : k = j
          · rw [← hkj, hkEq]; exact hzy
          · exact False.elim (hnot k hkj (by rw [hkEq]; exact hzy))
      rw [hCompl]
      refine hU.1.sdiff (isOpen_biUnion fun k _ ↦ ?_)
      obtain ⟨y, _, hyEq⟩ := Finset.mem_image.1 (e k).property
      have hek : (e k).val = cls y.val := hyEq.symm
      rw [hek]
      exact hcls_open y.val y.property
    exact ⟨hClosed, hOpen⟩
  · intro j
    obtain ⟨x, _, hxEq⟩ := Finset.mem_image.1 (e j).property
    have hej : (e j : Set K) = cls x.val := hxEq.symm
    change (e j : Set K).OrdConnected
    rw [hej]
    exact hcls_conv x.val
  · intro j₁ j₂ hne
    rw [disjoint_left]
    intro z hz₁ hz₂
    obtain ⟨x₁, _, hx₁⟩ := Finset.mem_image.1 (e j₁).property
    obtain ⟨x₂, _, hx₂⟩ := Finset.mem_image.1 (e j₂).property
    have he1 : (e j₁ : Set K) = cls x₁.val := hx₁.symm
    have he2 : (e j₂ : Set K) = cls x₂.val := hx₂.symm
    have h1 : Rel x₁.val z := by change z ∈ (e j₁ : Set K) at hz₁; rw [he1] at hz₁; exact hz₁
    have h2 : Rel x₂.val z := by change z ∈ (e j₂ : Set K) at hz₂; rw [he2] at hz₂; exact hz₂
    have hEq : cls x₁.val = cls x₂.val := by
      ext w
      exact ⟨fun hw ↦ hRel_trans h2 (hRel_trans (hRel_symm h1) hw),
        fun hw ↦ hRel_trans h1 (hRel_trans (hRel_symm h2) hw)⟩
    exact hne (e.injective (Subtype.ext (by rw [he1, he2, hEq])))
  · apply Subset.antisymm
    · intro z hzU
      obtain ⟨y, hyt, hzy⟩ := mem_iUnion₂.1 (ht hzU)
      have hmemS : cls y.val ∈ S := Finset.mem_image.2 ⟨y, hyt, rfl⟩
      refine mem_iUnion.2 ⟨e.symm ⟨cls y.val, hmemS⟩, ?_⟩
      simpa only [Equiv.apply_symm_apply] using hzy
    · refine iUnion_subset fun j ↦ ?_
      obtain ⟨x, _, hxEq⟩ := Finset.mem_image.1 (e j).property
      have hej : (e j).val = cls x.val := hxEq.symm
      rw [hej]
      exact hcls_sub x.val x.property

/-- A clopen subset of a compact LOTS separates only finitely many jump pairs `a ⋖ b`. -/
private theorem finite_jumps_separated_by_clopen {X : Type u} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] [CompactSpace X] {C : Set X} (hC : IsClopen C) :
    ({p : X × X | p.1 ⋖ p.2 ∧ ((p.1 ∈ C ∧ p.2 ∉ C) ∨ (p.1 ∉ C ∧ p.2 ∈ C))}).Finite := by
  obtain ⟨n, I, hIclop, hIconv, _, hCeq⟩ := exists_finite_ordConnected_clopen_partition hC
  have hleft : ({p : X × X | p.1 ⋖ p.2 ∧ p.1 ∈ C ∧ p.2 ∉ C}).Finite := by
    have hsub : {p : X × X | p.1 ⋖ p.2 ∧ p.1 ∈ C ∧ p.2 ∉ C} ⊆
        ⋃ j : Fin n, {p : X × X | p.1 ⋖ p.2 ∧ p.1 ∈ I j ∧ p.2 ∉ I j} := by
      rintro ⟨a, b⟩ ⟨hab, haC, hbC⟩
      rw [hCeq] at haC hbC
      obtain ⟨j, haj⟩ := mem_iUnion.1 haC
      exact mem_iUnion.2 ⟨j, hab, haj, fun hbj ↦ hbC (mem_iUnion.2 ⟨j, hbj⟩)⟩
    refine (Set.finite_iUnion fun j : Fin n ↦ ?_).subset hsub
    refine Set.Subsingleton.finite fun p₁ hp₁ p₂ hp₂ ↦ ?_
    have hmax : ∀ {p : X × X}, p.1 ⋖ p.2 → p.1 ∈ I j → p.2 ∉ I j → ∀ x ∈ I j, x ≤ p.1 := by
      intro p hcov hp1 hp2 x hx
      by_contra hlt
      push Not at hlt
      have hle : p.2 ≤ x := by
        rcases le_or_gt p.2 x with h | h
        · exact h
        · exact False.elim (hcov.2 hlt h)
      exact hp2 ((hIconv j).out hp1 hx ⟨hcov.1.le, hle⟩)
    have h1 : p₁.1 = p₂.1 :=
      le_antisymm (hmax hp₂.1 hp₂.2.1 hp₂.2.2 p₁.1 hp₁.2.1)
        (hmax hp₁.1 hp₁.2.1 hp₁.2.2 p₂.1 hp₂.2.1)
    have h2 : p₁.2 = p₂.2 := by
      have hcov₁ : p₁.1 ⋖ p₁.2 := hp₁.1
      have hcov₂ : p₁.1 ⋖ p₂.2 := h1 ▸ hp₂.1
      rcases lt_trichotomy p₁.2 p₂.2 with hlt | heq | hgt
      · exact False.elim (hcov₂.2 hcov₁.1 hlt)
      · exact heq
      · exact False.elim (hcov₁.2 hcov₂.1 hgt)
    exact Prod.ext h1 h2
  have hright : ({p : X × X | p.1 ⋖ p.2 ∧ p.1 ∉ C ∧ p.2 ∈ C}).Finite := by
    have hsub : {p : X × X | p.1 ⋖ p.2 ∧ p.1 ∉ C ∧ p.2 ∈ C} ⊆
        ⋃ j : Fin n, {p : X × X | p.1 ⋖ p.2 ∧ p.1 ∉ I j ∧ p.2 ∈ I j} := by
      rintro ⟨a, b⟩ ⟨hab, haC, hbC⟩
      rw [hCeq] at haC hbC
      obtain ⟨j, hbj⟩ := mem_iUnion.1 hbC
      exact mem_iUnion.2 ⟨j, hab, fun haj ↦ haC (mem_iUnion.2 ⟨j, haj⟩), hbj⟩
    refine (Set.finite_iUnion fun j : Fin n ↦ ?_).subset hsub
    refine Set.Subsingleton.finite fun p₁ hp₁ p₂ hp₂ ↦ ?_
    have hmin : ∀ {p : X × X}, p.1 ⋖ p.2 → p.1 ∉ I j → p.2 ∈ I j → ∀ x ∈ I j, p.2 ≤ x := by
      intro p hcov hp1 hp2 x hx
      by_contra hlt
      push Not at hlt
      have hle : x ≤ p.1 := by
        rcases le_or_gt x p.1 with h | h
        · exact h
        · exact False.elim (hcov.2 h hlt)
      exact hp1 ((hIconv j).out hx hp2 ⟨hle, hcov.1.le⟩)
    have h2 : p₁.2 = p₂.2 :=
      le_antisymm (hmin hp₁.1 hp₁.2.1 hp₁.2.2 p₂.2 hp₂.2.2)
        (hmin hp₂.1 hp₂.2.1 hp₂.2.2 p₁.2 hp₁.2.2)
    have h1 : p₁.1 = p₂.1 := by
      have hcov₁ : p₁.1 ⋖ p₁.2 := hp₁.1
      have hcov₂ : p₂.1 ⋖ p₁.2 := h2 ▸ hp₂.1
      rcases lt_trichotomy p₁.1 p₂.1 with hlt | heq | hgt
      · exact False.elim (hcov₁.2 hlt hcov₂.1)
      · exact heq
      · exact False.elim (hcov₂.2 hgt hcov₁.1)
    exact Prod.ext h1 h2
  refine (hleft.union hright).subset ?_
  rintro p ⟨hcov, h1 | h2⟩
  · exact Or.inl ⟨hcov, h1⟩
  · exact Or.inr ⟨hcov, h2⟩

/-- Every compact Hausdorff separable non-metrizable linearly orderable space has uncountably
many adjacent jump pairs `a ⋖ b` with neither `a` nor `b` isolated. -/
private theorem uncountable_nonisolated_jumps_of_separable_not_metrizable {X : Type u}
    [TopologicalSpace X] [LinearOrder X] [OrderTopology X] [CompactSpace X]
    [SeparableSpace X] (hnm : ¬MetrizableSpace X) :
    ¬({p : X × X | p.1 ⋖ p.2 ∧ ¬IsOpen ({p.1} : Set X) ∧ ¬IsOpen ({p.2} : Set X)}).Countable := by
  classical
  -- Step 1: Isolated points of a separable space form a countable set.
  have hiso_cnt : ({x : X | IsOpen ({x} : Set X)}).Countable := by
    have hccc := countableChainCondition_of_separableSpace (X := X)
    let S : Set (Set X) := (fun x ↦ ({x} : Set X)) '' {x : X | IsOpen ({x} : Set X)}
    have hScnt : S.Countable := by
      refine hccc S ?_ ?_
      · rintro _ ⟨x, hx, rfl⟩
        exact ⟨hx, singleton_nonempty x⟩
      · rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hne
        exact disjoint_singleton.2 fun hxy ↦ hne (congrArg singleton hxy)
    have : Countable S := hScnt.to_subtype
    have hinj : Injective (fun x : {x : X | IsOpen ({x} : Set X)} ↦
        (⟨{x.val}, ⟨x.val, x.property, rfl⟩⟩ : S)) := fun a b h ↦
      Subtype.ext (singleton_injective (congrArg Subtype.val h))
    exact Set.countable_coe_iff.1 hinj.countable
  -- Step 2: All jump pairs `a ⋖ b` form an uncountable set (else `X` is second countable).
  have hjumps_unc : ¬({p : X × X | p.1 ⋖ p.2}).Countable := by
    intro hJcnt
    obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense X
    let J : Set (X × X) := {p : X × X | p.1 ⋖ p.2}
    let E : Set X := D ∪ (Prod.fst '' J) ∪ (Prod.snd '' J)
    have hEcnt : E.Countable := (hDcnt.union (hJcnt.image Prod.fst)).union (hJcnt.image Prod.snd)
    let B : Set (Set X) :=
      ((fun p : X × X ↦ Ioo p.1 p.2) '' (E ×ˢ E)) ∪
      ((fun a : X ↦ Ioi a) '' E) ∪
      ((fun b : X ↦ Iio b) '' E) ∪
      {Set.univ}
    have hBcnt : B.Countable :=
      (((hEcnt.prod hEcnt).image _).union (hEcnt.image _)).union (hEcnt.image _)
        |>.union (countable_singleton _)
    have hBbasis : IsTopologicalBasis B := by
      refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
      · intro s hs
        rcases hs with ((⟨_, _, rfl⟩ | ⟨_, _, rfl⟩) | ⟨_, _, rfl⟩) | rfl
        · exact isOpen_Ioo
        · exact isOpen_Ioi
        · exact isOpen_Iio
        · exact isOpen_univ
      · intro x U hxU hUo
        obtain ⟨A, Bfin, hA, hBfin, hABU⟩ := exists_open_ordConnected_subset hUo hxU
        have hleft : A.Nonempty → ∃ u ∈ E, u < x ∧ ∀ a ∈ A, a ≤ u := by
          intro hAne
          let a₀ := A.max' hAne
          have ha₀A : a₀ ∈ A := Finset.max'_mem A hAne
          have ha₀x : a₀ < x := hA a₀ ha₀A
          by_cases hgap : (Ioo a₀ x).Nonempty
          · obtain ⟨u, huIoo, huD⟩ := hDdense.inter_open_nonempty _ isOpen_Ioo hgap
            exact ⟨u, Or.inl (Or.inl huD), huIoo.2,
              fun a ha ↦ le_trans (Finset.le_max' A a ha) huIoo.1.le⟩
          · rw [not_nonempty_iff_eq_empty] at hgap
            have hcov : a₀ ⋖ x := ⟨ha₀x, fun c hac hcx ↦ by
              have : c ∈ Ioo a₀ x := ⟨hac, hcx⟩
              rw [hgap] at this
              exact this⟩
            exact ⟨a₀, Or.inl (Or.inr ⟨(a₀, x), hcov, rfl⟩), ha₀x,
              fun a ha ↦ Finset.le_max' A a ha⟩
        have hright : Bfin.Nonempty → ∃ v ∈ E, x < v ∧ ∀ b ∈ Bfin, v ≤ b := by
          intro hBne
          let b₀ := Bfin.min' hBne
          have hb₀B : b₀ ∈ Bfin := Finset.min'_mem Bfin hBne
          have hxb₀ : x < b₀ := hBfin b₀ hb₀B
          by_cases hgap : (Ioo x b₀).Nonempty
          · obtain ⟨v, hvIoo, hvD⟩ := hDdense.inter_open_nonempty _ isOpen_Ioo hgap
            exact ⟨v, Or.inl (Or.inl hvD), hvIoo.1,
              fun b hb ↦ le_trans hvIoo.2.le (Finset.min'_le Bfin b hb)⟩
          · rw [not_nonempty_iff_eq_empty] at hgap
            have hcov : x ⋖ b₀ := ⟨hxb₀, fun c hxc hcb ↦ by
              have : c ∈ Ioo x b₀ := ⟨hxc, hcb⟩
              rw [hgap] at this
              exact this⟩
            exact ⟨b₀, Or.inr ⟨(x, b₀), hcov, rfl⟩, hxb₀,
              fun b hb ↦ Finset.min'_le Bfin b hb⟩
        by_cases hAne : A.Nonempty <;> by_cases hBne : Bfin.Nonempty
        · obtain ⟨u, huE, hux, huA⟩ := hleft hAne
          obtain ⟨v, hvE, hxv, hvB⟩ := hright hBne
          refine ⟨Ioo u v, Or.inl (Or.inl (Or.inl ⟨(u, v), ⟨huE, hvE⟩, rfl⟩)), ⟨hux, hxv⟩, ?_⟩
          intro z hz
          exact hABU ⟨mem_iInter₂.2 fun a ha ↦ lt_of_le_of_lt (huA a ha) hz.1,
            mem_iInter₂.2 fun b hb ↦ lt_of_lt_of_le hz.2 (hvB b hb)⟩
        · obtain ⟨u, huE, hux, huA⟩ := hleft hAne
          rw [Finset.not_nonempty_iff_eq_empty] at hBne
          refine ⟨Ioi u, Or.inl (Or.inl (Or.inr ⟨u, huE, rfl⟩)), hux, ?_⟩
          intro z hz
          refine hABU ⟨mem_iInter₂.2 fun a ha ↦ lt_of_le_of_lt (huA a ha) hz, ?_⟩
          simp [hBne]
        · rw [Finset.not_nonempty_iff_eq_empty] at hAne
          obtain ⟨v, hvE, hxv, hvB⟩ := hright hBne
          refine ⟨Iio v, Or.inl (Or.inr ⟨v, hvE, rfl⟩), hxv, ?_⟩
          intro z hz
          refine hABU ⟨?_, mem_iInter₂.2 fun b hb ↦ lt_of_lt_of_le hz (hvB b hb)⟩
          simp [hAne]
        · rw [Finset.not_nonempty_iff_eq_empty] at hAne hBne
          refine ⟨Set.univ, Or.inr rfl, trivial, fun z _ ↦ hABU ?_⟩
          simp [hAne, hBne]
    have : SecondCountableTopology X := ⟨⟨B, hBcnt, hBbasis.eq_generateFrom⟩⟩
    exact hnm (TopologicalSpace.metrizableSpace_of_t3_secondCountable X)
  -- Step 3: Removing jumps with an isolated endpoint removes only countably many jumps.
  intro hgood_cnt
  have hbad1 : ({p : X × X | p.1 ⋖ p.2 ∧ IsOpen ({p.1} : Set X)}).Countable := by
    have : Countable {x : X | IsOpen ({x} : Set X)} := hiso_cnt.to_subtype
    have hinj : Injective (fun p : {p : X × X | p.1 ⋖ p.2 ∧ IsOpen ({p.1} : Set X)} ↦
        (⟨p.val.1, p.property.2⟩ : {x : X | IsOpen ({x} : Set X)})) := by
      intro p₁ p₂ h1'
      have h1 : p₁.val.1 = p₂.val.1 := congrArg Subtype.val h1'
      have hcov₁ : p₁.val.1 ⋖ p₁.val.2 := p₁.property.1
      have hcov₂ : p₁.val.1 ⋖ p₂.val.2 := h1 ▸ p₂.property.1
      have h2 : p₁.val.2 = p₂.val.2 := by
        rcases lt_trichotomy p₁.val.2 p₂.val.2 with hlt | heq | hgt
        · exact False.elim (hcov₂.2 hcov₁.1 hlt)
        · exact heq
        · exact False.elim (hcov₁.2 hcov₂.1 hgt)
      exact Subtype.ext (Prod.ext h1 h2)
    exact Set.countable_coe_iff.1 hinj.countable
  have hbad2 : ({p : X × X | p.1 ⋖ p.2 ∧ IsOpen ({p.2} : Set X)}).Countable := by
    have : Countable {x : X | IsOpen ({x} : Set X)} := hiso_cnt.to_subtype
    have hinj : Injective (fun p : {p : X × X | p.1 ⋖ p.2 ∧ IsOpen ({p.2} : Set X)} ↦
        (⟨p.val.2, p.property.2⟩ : {x : X | IsOpen ({x} : Set X)})) := by
      intro p₁ p₂ h2'
      have h2 : p₁.val.2 = p₂.val.2 := congrArg Subtype.val h2'
      have hcov₁ : p₁.val.1 ⋖ p₁.val.2 := p₁.property.1
      have hcov₂ : p₂.val.1 ⋖ p₁.val.2 := h2 ▸ p₂.property.1
      have h1 : p₁.val.1 = p₂.val.1 := by
        rcases lt_trichotomy p₁.val.1 p₂.val.1 with hlt | heq | hgt
        · exact False.elim (hcov₁.2 hlt hcov₂.1)
        · exact heq
        · exact False.elim (hcov₂.2 hgt hcov₁.1)
      exact Subtype.ext (Prod.ext h1 h2)
    exact Set.countable_coe_iff.1 hinj.countable
  apply hjumps_unc
  refine ((hgood_cnt.union hbad1).union hbad2).mono ?_
  intro p hp
  by_cases h1 : IsOpen ({p.1} : Set X)
  · exact Or.inl (Or.inr ⟨hp, h1⟩)
  · by_cases h2 : IsOpen ({p.2} : Set X)
    · exact Or.inr ⟨hp, h2⟩
    · exact Or.inl (Or.inl ⟨hp, h1, h2⟩)

/-- Every compact Hausdorff countable space has a decreasing countable open neighborhood base
inside any given open neighborhood of a point. -/
private theorem exists_countable_nhds_basis_of_compact_t2_countable {Y : Type v}
    [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] [Countable Y]
    {y₀ : Y} {W : Set Y} (hWo : IsOpen W) (hy₀W : y₀ ∈ W) :
    ∃ U : ℕ → Set Y, (∀ n, IsOpen (U n)) ∧ (∀ n, y₀ ∈ U n) ∧
      (∀ n, U n ⊆ W) ∧ (∀ n, U (n + 1) ⊆ U n) ∧ (∀ V ∈ 𝓝 y₀, ∃ n, U n ⊆ V) := by
  classical
  have : Nonempty Y := ⟨y₀⟩
  obtain ⟨e, he⟩ := exists_surjective_nat Y
  have hsep : ∀ n : ℕ, ∃ V : Set Y, IsOpen V ∧ y₀ ∈ V ∧ (e n ≠ y₀ → e n ∉ closure V) := by
    intro n
    by_cases hne : e n = y₀
    · exact ⟨W, hWo, hy₀W, fun h ↦ False.elim (h hne)⟩
    · obtain ⟨U₁, U₂, hU₁o, hU₂o, hy₀U₁, heU₂, hdisj⟩ := t2_separation (Ne.symm hne)
      refine ⟨U₁, hU₁o, hy₀U₁, fun _ hcl ↦ ?_⟩
      obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.1 hcl U₂ hU₂o heU₂
      exact (disjoint_left.1 hdisj) hz2 hz1
  choose V hVo hy₀V hVsep using hsep
  let U : ℕ → Set Y := fun n ↦ W ∩ ⋂ k ≤ n, V k
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ by
    have hEq : (⋂ k ≤ n, V k) = ⋂ k ∈ Finset.range (n + 1), V k := by ext z; simp
    exact hWo.inter (hEq ▸ isOpen_biInter_finset fun k _ ↦ hVo k)
  have hy₀U : ∀ n, y₀ ∈ U n := fun n ↦ ⟨hy₀W, mem_iInter₂.2 fun k _ ↦ hy₀V k⟩
  have hUanti : ∀ n, U (n + 1) ⊆ U n := fun n z hz ↦
    ⟨hz.1, mem_iInter₂.2 fun k hk ↦ (mem_iInter₂.1 hz.2) k (Nat.le_succ_of_le hk)⟩
  have hmono : ∀ a b, a ≤ b → U b ⊆ U a := fun a b hab ↦ by
    induction hab with
    | refl => exact Subset.rfl
    | step _ ih => exact (hUanti _).trans ih
  have hinter : (⋂ n : ℕ, closure (U n)) = {y₀} := by
    apply Subset.antisymm
    · intro z hz
      rw [mem_singleton_iff]
      by_contra hne
      obtain ⟨n, rfl⟩ := he z
      have hzn : e n ∈ closure (U n) := mem_iInter.1 hz n
      have hsub : U n ⊆ V n := fun x hx ↦ (mem_iInter₂.1 hx.2) n le_rfl
      exact hVsep n hne (closure_mono hsub hzn)
    · exact singleton_subset_iff.2 (mem_iInter.2 fun n ↦ subset_closure (hy₀U n))
  refine ⟨U, hUo, hy₀U, fun n ↦ inter_subset_left, hUanti, fun N hN ↦ ?_⟩
  obtain ⟨O, hON, hOo, hy₀O⟩ := mem_nhds_iff.1 hN
  have hcov : (⋂ n : ℕ, closure (U n)) ⊆ O := by rw [hinter]; exact singleton_subset_iff.2 hy₀O
  have hKsub : ∀ n : ℕ, IsClosed (closure (U n) \ O) := fun n ↦ isClosed_closure.sdiff hOo
  have hemp : (⋂ n : ℕ, closure (U n) \ O) = ∅ := by
    ext z
    simp only [mem_iInter, Set.mem_sdiff, mem_empty_iff_false, iff_false]
    intro hz
    exact (hz 0).2 (hcov (mem_iInter.2 fun n ↦ (hz n).1))
  by_contra hnone
  push Not at hnone
  have hfip : ∀ F : Finset ℕ, (⋂ n ∈ F, closure (U n) \ O).Nonempty := by
    intro F
    let m := F.sup id
    have hnot : ¬U m ⊆ N := hnone m
    rw [not_subset] at hnot
    obtain ⟨z, hzUm, hzN⟩ := hnot
    refine ⟨z, mem_iInter₂.2 fun n hnF ↦ ⟨subset_closure ?_, fun hzO ↦ hzN (hON hzO)⟩⟩
    exact hmono n m (Finset.le_sup (f := id) hnF) hzUm
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun n ↦ closure (U n) \ O)
    (fun n₁ n₂ ↦ ⟨max n₁ n₂,
      fun z hz ↦ ⟨closure_mono (hmono n₁ (max n₁ n₂) (le_max_left _ _)) hz.1, hz.2⟩,
      fun z hz ↦ ⟨closure_mono (hmono n₂ (max n₁ n₂) (le_max_right _ _)) hz.1, hz.2⟩⟩)
    (fun n ↦ by simpa using hfip {n}) (fun n ↦ (hKsub n).isCompact) hKsub
  rw [hemp] at hz
  exact hz

/-- Every compact Hausdorff countable infinite space contains a sequence of distinct isolated
points converging to a non-isolated limit point. -/
private theorem exists_isolated_seq_tendsto_of_compact_t2_countable_infinite {Y : Type v}
    [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] [Countable Y] (hinf : ¬Finite Y) :
    ∃ (y : ℕ → Y) (y₀ : Y),
      Injective y ∧ (∀ n, IsOpen ({y n} : Set Y)) ∧ (∀ n, y n ≠ y₀) ∧
      Tendsto y atTop (𝓝 y₀) := by
  classical
  let S : Set Y := {z : Y | ¬IsOpen ({z} : Set Y)}
  have hSclosed : IsClosed S := by
    rw [← isOpen_compl_iff]
    have hEq : Sᶜ = ⋃ z ∈ Sᶜ, ({z} : Set Y) := by ext y; simp
    rw [hEq]
    exact isOpen_biUnion fun z hz ↦ not_not.1 hz
  have hSne : S.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have : DiscreteTopology Y := discreteTopology_iff_forall_isOpen.2 fun s ↦ by
      have : s = ⋃ z ∈ s, ({z} : Set Y) := by ext y; simp
      rw [this]
      refine isOpen_biUnion fun z _ ↦ ?_
      by_contra hnot
      have hzS : z ∈ S := hnot
      rw [hemp] at hzS
      exact hzS
    exact hinf (Set.finite_univ_iff.1 isCompact_univ.finite_of_discrete)
  have : CompactSpace S := isCompact_iff_compactSpace.1 hSclosed.isCompact
  have : Nonempty S := hSne.to_subtype
  have : BaireSpace S := inferInstance
  have hSiso : ∃ y₀ : S, IsOpen ({y₀} : Set S) := by
    by_contra hno
    push Not at hno
    have hdense : ∀ s : S, Dense ({s}ᶜ : Set S) := fun s ↦ by
      rw [dense_iff_closure_eq, closure_compl]
      have hint : interior ({s} : Set S) = ∅ := by
        refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
        have hxs : x = s := interior_subset hx
        have hEq : ({s} : Set S) = interior ({s} : Set S) :=
          Subset.antisymm (singleton_subset_iff.2 (hxs ▸ hx)) interior_subset
        exact hno s (hEq ▸ isOpen_interior)
      rw [hint, compl_empty]
    have hnonempty : (⋂ s : S, ({s}ᶜ : Set S)).Nonempty :=
      (dense_iInter_of_isOpen (fun s ↦ isClosed_singleton.isOpen_compl) hdense).nonempty
    obtain ⟨s, hs⟩ := hnonempty
    exact (mem_iInter.1 hs s) rfl
  obtain ⟨⟨y₀, hy₀S⟩, hy₀iso⟩ := hSiso
  rw [isOpen_induced_iff] at hy₀iso
  obtain ⟨W, hWo, hWS⟩ := hy₀iso
  have hy₀W : y₀ ∈ W := by
    have : (⟨y₀, hy₀S⟩ : S) ∈ Subtype.val ⁻¹' W := by rw [hWS]; rfl
    exact this
  have hW_iso : ∀ z ∈ W, z ≠ y₀ → IsOpen ({z} : Set Y) := by
    intro z hzW hzne
    by_contra hnot
    have hzS : (⟨z, hnot⟩ : S) ∈ Subtype.val ⁻¹' W := hzW
    rw [hWS] at hzS
    exact hzne (congrArg Subtype.val hzS)
  obtain ⟨U, hUo, hy₀U, hUW, hUanti, hUbase⟩ :=
    exists_countable_nhds_basis_of_compact_t2_countable hWo hy₀W
  -- Recursively choose distinct points `y n ∈ U n \ {y₀}` (all isolated since `U n ⊆ W`).
  have hexist : ∀ (n : ℕ) (avoid : Finset Y), ∃ z ∈ U n, z ≠ y₀ ∧ z ∉ avoid := by
    intro n avoid
    by_contra hno
    push Not at hno
    have hsub : U n ⊆ insert y₀ (avoid : Set Y) := by
      intro z hz
      by_cases hzy : z = y₀
      · rw [hzy]; exact mem_insert y₀ _
      · exact mem_insert_of_mem y₀ (hno z hz hzy)
    have hopen_sing : IsOpen ({y₀} : Set Y) := by
      have hEq : ({y₀} : Set Y) = U n \ (avoid.erase y₀ : Set Y) := by
        ext z
        simp only [mem_singleton_iff, Set.mem_sdiff, Finset.mem_coe, Finset.mem_erase, not_and]
        constructor
        · rintro rfl; exact ⟨hy₀U n, fun h ↦ False.elim (h rfl)⟩
        · rintro ⟨hzU, hnot⟩
          rcases hsub hzU with rfl | hza
          · rfl
          · by_contra hne; exact hnot hne hza
      rw [hEq]
      exact (hUo n).sdiff (Finset.finite_toSet _).isClosed
    exact hy₀S hopen_sing
  let build : (n : ℕ) → {f : Fin n → Y // (∀ i, f i ∈ U i.val ∧ f i ≠ y₀) ∧ Injective f} :=
    Nat.rec ⟨Fin.elim0, fun i ↦ Fin.elim0 i, fun i ↦ Fin.elim0 i⟩ fun n prev ↦
      let avoid : Finset Y := Finset.univ.image prev.val
      let z := Classical.choose (hexist n avoid)
      let hz := Classical.choose_spec (hexist n avoid)
      ⟨Fin.snoc (α := fun _ ↦ Y) prev.val z, by
        constructor
        · intro i
          refine Fin.lastCases ?_ (fun j ↦ ?_) i
          · simp only [Fin.snoc_last, Fin.val_last]
            exact ⟨hz.1, hz.2.1⟩
          · simp only [Fin.snoc_castSucc, Fin.val_castSucc]
            exact prev.property.1 j
        · intro i₁ i₂ heq
          revert heq
          refine Fin.lastCases ?_ (fun j₁ ↦ ?_) i₁ <;> refine Fin.lastCases ?_ (fun j₂ ↦ ?_) i₂
          · intro _; rfl
          · intro h
            simp only [Fin.snoc_last, Fin.snoc_castSucc] at h
            exact False.elim (hz.2.2 (Finset.mem_image.2 ⟨j₂, Finset.mem_univ _, h.symm⟩))
          · intro h
            simp only [Fin.snoc_last, Fin.snoc_castSucc] at h
            exact False.elim (hz.2.2 (Finset.mem_image.2 ⟨j₁, Finset.mem_univ _, h⟩))
          · intro h
            simp only [Fin.snoc_castSucc] at h
            exact congrArg Fin.castSucc (prev.property.2 h)⟩
  let y : ℕ → Y := fun n ↦ (build (n + 1)).val (Fin.last n)
  have hbuild_step : ∀ (k : ℕ) (j : Fin k),
      (build (k + 1)).val (Fin.castSucc j) = (build k).val j := fun k j ↦
    Fin.snoc_castSucc (α := fun _ ↦ Y) _ (build k).val j
  have hbuild_agree : ∀ (m n : ℕ) (h : m ≤ n) (i : Fin m),
      (build n).val (Fin.castLE h i) = (build m).val i := by
    intro m n h
    induction h with
    | refl => intro i; rfl
    | @step k hk ih =>
      intro i
      exact (hbuild_step k (Fin.castLE hk i)).trans (ih i)
  refine ⟨y, y₀, ?_, ?_, ?_, ?_⟩
  · intro m n hmn
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 : (build (n + 1)).val ⟨m, by omega⟩ = y m :=
        hbuild_agree (m + 1) (n + 1) (by omega) (Fin.last m)
      have h2 : (build (n + 1)).val ⟨m, by omega⟩ = (build (n + 1)).val (Fin.last n) :=
        h1.trans hmn
      have heq := (build (n + 1)).property.2 h2
      have : m = n := congrArg Fin.val heq
      omega
    · have h1 : (build (m + 1)).val ⟨n, by omega⟩ = y n :=
        hbuild_agree (n + 1) (m + 1) (by omega) (Fin.last n)
      have h2 : (build (m + 1)).val ⟨n, by omega⟩ = (build (m + 1)).val (Fin.last m) :=
        h1.trans hmn.symm
      have heq := (build (m + 1)).property.2 h2
      have : n = m := congrArg Fin.val heq
      omega
  · intro n
    have hprop := (build (n + 1)).property.1 (Fin.last n)
    exact hW_iso (y n) (hUW n hprop.1) hprop.2
  · intro n
    exact ((build (n + 1)).property.1 (Fin.last n)).2
  · rw [tendsto_nhds]
    intro V hVo hy₀V
    obtain ⟨N, hUN⟩ := hUbase V (hVo.mem_nhds hy₀V)
    refine Filter.eventually_atTop.2 ⟨N, fun n hn ↦ hUN ?_⟩
    have hmono : ∀ a b, a ≤ b → U b ⊆ U a := fun a b hab ↦ by
      induction hab with
      | refl => exact Subset.rfl
      | step _ ih => exact (hUanti _).trans ih
    exact hmono N n hn ((build (n + 1)).property.1 (Fin.last n)).1

/-- Distinct non-isolated jump pairs in a linearly ordered topological space have pairwise
disjoint endpoint pairs. -/
private theorem nonisolated_jumps_disjoint_endpoints {X : Type u} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] {p₁ p₂ : X × X}
    (hp₁ : p₁.1 ⋖ p₁.2 ∧ ¬IsOpen ({p₁.1} : Set X) ∧ ¬IsOpen ({p₁.2} : Set X))
    (hp₂ : p₂.1 ⋖ p₂.2 ∧ ¬IsOpen ({p₂.1} : Set X) ∧ ¬IsOpen ({p₂.2} : Set X))
    (hne : p₁ ≠ p₂) :
    p₁.1 ≠ p₂.1 ∧ p₁.1 ≠ p₂.2 ∧ p₁.2 ≠ p₂.1 ∧ p₁.2 ≠ p₂.2 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h1
    have hcov₁ : p₁.1 ⋖ p₁.2 := hp₁.1
    have hcov₂ : p₁.1 ⋖ p₂.2 := h1 ▸ hp₂.1
    have h2 : p₁.2 = p₂.2 := by
      rcases lt_trichotomy p₁.2 p₂.2 with hlt | heq | hgt
      · exact False.elim (hcov₂.2 hcov₁.1 hlt)
      · exact heq
      · exact False.elim (hcov₁.2 hcov₂.1 hgt)
    exact hne (Prod.ext h1 h2)
  · intro h12
    have hopen : IsOpen ({p₁.1} : Set X) := by
      have hEq : ({p₁.1} : Set X) = Ioo p₂.1 p₁.2 := by
        ext z
        simp only [mem_singleton_iff, mem_Ioo]
        constructor
        · rintro rfl; exact ⟨h12 ▸ hp₂.1.1, hp₁.1.1⟩
        · rintro ⟨h1, h2⟩
          rcases lt_trichotomy z p₁.1 with hlt | heq | hgt
          · exact False.elim (hp₂.1.2 h1 (h12 ▸ hlt))
          · exact heq
          · exact False.elim (hp₁.1.2 hgt h2)
      rw [hEq]; exact isOpen_Ioo
    exact hp₁.2.1 hopen
  · intro h21
    have hopen : IsOpen ({p₁.2} : Set X) := by
      have hEq : ({p₁.2} : Set X) = Ioo p₁.1 p₂.2 := by
        ext z
        simp only [mem_singleton_iff, mem_Ioo]
        constructor
        · rintro rfl; exact ⟨hp₁.1.1, h21 ▸ hp₂.1.1⟩
        · rintro ⟨h1, h2⟩
          rcases lt_trichotomy z p₁.2 with hlt | heq | hgt
          · exact False.elim (hp₁.1.2 h1 hlt)
          · exact heq
          · exact False.elim (hp₂.1.2 (h21 ▸ hgt) h2)
      rw [hEq]; exact isOpen_Ioo
    exact hp₁.2.2 hopen
  · intro h2
    have hcov₁ : p₁.1 ⋖ p₁.2 := hp₁.1
    have hcov₂ : p₂.1 ⋖ p₁.2 := h2 ▸ hp₂.1
    have h1 : p₁.1 = p₂.1 := by
      rcases lt_trichotomy p₁.1 p₂.1 with hlt | heq | hgt
      · exact False.elim (hcov₁.2 hlt hcov₂.1)
      · exact heq
      · exact False.elim (hcov₂.2 hgt hcov₁.1)
    exact hne (Prod.ext h1 h2)

/-- If `X` is compact, Hausdorff, separable, and non-metrizable, and `Y` is compact, Hausdorff,
countable, and infinite, then `X × Y` is not linearly orderable. -/
theorem product_not_linearlyOrderable_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [SeparableSpace X] (hXnm : ¬MetrizableSpace X)
    [CompactSpace Y] [T2Space Y] [Countable Y] (hYinf : ¬Finite Y) :
    ¬∃ o : LinearOrder (X × Y), @OrderTopology (X × Y) _ o.toPreorder := by
  classical
  rintro ⟨oK, hoK⟩
  have hYne : Nonempty Y := by
    by_contra hemp
    have : IsEmpty Y := not_nonempty_iff.1 hemp
    exact hYinf inferInstance
  have hXlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    product_linearlyOrderable_left ⟨oK, hoK⟩
  rcases hXlo with ⟨oX, hoX⟩
  let _ : LinearOrder X := oX
  have _ : OrderTopology X := hoX
  let _ : LinearOrder (X × Y) := oK
  have _ : OrderTopology (X × Y) := hoK
  obtain ⟨y, y₀, hy_inj, hy_iso, hy_ne, hy_tend⟩ :=
    exists_isolated_seq_tendsto_of_compact_t2_countable_infinite (Y := Y) hYinf
  have hslice_part : ∀ n : ℕ, ∃ (r : ℕ) (I : Fin r → Set (X × Y)),
      (∀ j, IsClopen (I j)) ∧ (∀ j, (I j).OrdConnected) ∧
      (∀ j₁ j₂, j₁ ≠ j₂ → Disjoint (I j₁) (I j₂)) ∧
      (Set.univ ×ˢ ({y n} : Set Y)) = ⋃ j, I j := by
    intro n
    have hclop : IsClopen (Set.univ ×ˢ ({y n} : Set Y) : Set (X × Y)) :=
      ⟨isClosed_univ.prod isClosed_singleton, isOpen_univ.prod (hy_iso n)⟩
    exact exists_finite_ordConnected_clopen_partition hclop
  choose r I hIclop hIconv hIdisj hIeq using hslice_part
  let Bad : Set (X × X) :=
    ⋃ (n : ℕ) (j : Fin (r n)),
      {p : X × X | p.1 ⋖ p.2 ∧
        (((p.1, y n) ∈ I n j ∧ (p.2, y n) ∉ I n j) ∨
         ((p.1, y n) ∉ I n j ∧ (p.2, y n) ∈ I n j))}
  have hBad_cnt : Bad.Countable := by
    refine countable_iUnion fun n ↦ countable_iUnion fun j ↦ ?_
    let f : X → X × Y := fun x ↦ (x, y n)
    have hf : Continuous f := continuous_id.prodMk continuous_const
    have hCclop : IsClopen (f ⁻¹' I n j) :=
      ⟨(hIclop n j).1.preimage hf, (hIclop n j).2.preimage hf⟩
    exact (finite_jumps_separated_by_clopen hCclop).countable
  let Good : Set (X × X) :=
    {p : X × X | p.1 ⋖ p.2 ∧ ¬IsOpen ({p.1} : Set X) ∧ ¬IsOpen ({p.2} : Set X)} \ Bad
  have hGood_unc : ¬Good.Countable := by
    intro hGcnt
    apply uncountable_nonisolated_jumps_of_separable_not_metrizable (X := X) hXnm
    refine (hGcnt.union hBad_cnt).mono fun p hp ↦ ?_
    by_cases hB : p ∈ Bad
    · exact Or.inr hB
    · exact Or.inl ⟨hp, hB⟩
  let A : Set (X × Y) := Set.univ ×ˢ ({y₀} : Set Y)
  let lo : X × X → X × Y := fun p ↦ min (p.1, y₀) (p.2, y₀)
  let hi : X × X → X × Y := fun p ↦ max (p.1, y₀) (p.2, y₀)
  have hlo_lt_hi : ∀ p ∈ Good, lo p < hi p := by
    intro p hp
    have hne : (p.1, y₀) ≠ (p.2, y₀) := fun h ↦ hp.1.1.1.ne (congrArg Prod.fst h)
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · simpa only [lo, hi, min_eq_left hlt.le, max_eq_right hlt.le] using hlt
    · simpa only [lo, hi, min_eq_right hgt.le, max_eq_left hgt.le] using hgt
  have hsame_comp : ∀ p ∈ Good, ∀ n : ℕ,
      ∃ j : Fin (r n), (p.1, y n) ∈ I n j ∧ (p.2, y n) ∈ I n j := by
    intro p hp n
    have hmem : (p.1, y n) ∈ ⋃ j, I n j := by rw [← hIeq n]; exact ⟨trivial, rfl⟩
    obtain ⟨j, hj1⟩ := mem_iUnion.1 hmem
    refine ⟨j, hj1, ?_⟩
    by_contra hj2
    exact hp.2 (mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨j, hp.1.1, Or.inl ⟨hj1, hj2⟩⟩⟩)
  have hI_disj_A : ∀ (n : ℕ) (j : Fin (r n)), Disjoint (I n j) A := by
    intro n j
    rw [disjoint_left]
    intro z hzI hzA
    have hzn : z ∈ Set.univ ×ˢ ({y n} : Set Y) := by rw [hIeq n]; exact mem_iUnion.2 ⟨j, hzI⟩
    exact hy_ne n (hzn.2.symm.trans hzA.2)
  have hdisj_A : ∀ p ∈ Good, Disjoint (Ioo (lo p) (hi p)) A := by
    intro p hp
    rw [disjoint_left]
    intro z hzIoo hzA
    have ht1 : Tendsto (fun n ↦ (p.1, y n)) atTop (𝓝 (p.1, y₀)) :=
      tendsto_const_nhds.prodMk_nhds hy_tend
    have ht2 : Tendsto (fun n ↦ (p.2, y n)) atTop (𝓝 (p.2, y₀)) :=
      tendsto_const_nhds.prodMk_nhds hy_tend
    have hne : (p.1, y₀) ≠ (p.2, y₀) := fun h ↦ hp.1.1.1.ne (congrArg Prod.fst h)
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hlo' : lo p = (p.1, y₀) := min_eq_left hlt.le
      have hhi' : hi p = (p.2, y₀) := max_eq_right hlt.le
      rw [hlo', hhi'] at hzIoo
      have hev1 : ∀ᶠ n in atTop, (p.1, y n) < z :=
        (tendsto_nhds.1 ht1) (Iio z) isOpen_Iio hzIoo.1
      have hev2 : ∀ᶠ n in atTop, z < (p.2, y n) :=
        (tendsto_nhds.1 ht2) (Ioi z) isOpen_Ioi hzIoo.2
      obtain ⟨n, hn1, hn2⟩ := (hev1.and hev2).exists
      obtain ⟨j, hj1, hj2⟩ := hsame_comp p hp n
      exact (disjoint_left.1 (hI_disj_A n j)) ((hIconv n j).out hj1 hj2 ⟨hn1.le, hn2.le⟩) hzA
    · have hlo' : lo p = (p.2, y₀) := min_eq_right hgt.le
      have hhi' : hi p = (p.1, y₀) := max_eq_left hgt.le
      rw [hlo', hhi'] at hzIoo
      have hev1 : ∀ᶠ n in atTop, z < (p.1, y n) :=
        (tendsto_nhds.1 ht1) (Ioi z) isOpen_Ioi hzIoo.2
      have hev2 : ∀ᶠ n in atTop, (p.2, y n) < z :=
        (tendsto_nhds.1 ht2) (Iio z) isOpen_Iio hzIoo.1
      obtain ⟨n, hn1, hn2⟩ := (hev1.and hev2).exists
      obtain ⟨j, hj1, hj2⟩ := hsame_comp p hp n
      exact (disjoint_left.1 (hI_disj_A n j)) ((hIconv n j).out hj2 hj1 ⟨hn2.le, hn1.le⟩) hzA
  have hnonempty_Ioo : ∀ p ∈ Good, (Ioo (lo p) (hi p)).Nonempty := by
    intro p hp
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have hlt := hlo_lt_hi p hp
    have ht1 : Tendsto (fun n ↦ (p.1, y n)) atTop (𝓝 (p.1, y₀)) :=
      tendsto_const_nhds.prodMk_nhds hy_tend
    have ht2 : Tendsto (fun n ↦ (p.2, y n)) atTop (𝓝 (p.2, y₀)) :=
      tendsto_const_nhds.prodMk_nhds hy_tend
    have hlo_A : lo p ∈ A := by
      dsimp only [lo]; rcases le_total (p.1, y₀) (p.2, y₀) with h | h
      · rw [min_eq_left h]; exact ⟨trivial, rfl⟩
      · rw [min_eq_right h]; exact ⟨trivial, rfl⟩
    have hne : (p.1, y₀) ≠ (p.2, y₀) := fun h ↦ hp.1.1.1.ne (congrArg Prod.fst h)
    rcases lt_or_gt_of_ne hne with h12 | h21
    · have hlo' : lo p = (p.1, y₀) := min_eq_left h12.le
      have hhi' : hi p = (p.2, y₀) := max_eq_right h12.le
      have hev1 : ∀ᶠ n in atTop, (p.1, y n) < hi p :=
        (tendsto_nhds.1 ht1) (Iio (hi p)) isOpen_Iio (hlo' ▸ hlt)
      have hev2 : ∀ᶠ n in atTop, lo p < (p.2, y n) :=
        (tendsto_nhds.1 ht2) (Ioi (lo p)) isOpen_Ioi (hhi' ▸ hlt)
      obtain ⟨n, hn1, hn2⟩ := (hev1.and hev2).exists
      have hn1_le : (p.1, y n) ≤ lo p := by
        by_contra hgt
        push Not at hgt
        have : (p.1, y n) ∈ Ioo (lo p) (hi p) := ⟨hgt, hn1⟩
        rw [hemp] at this; exact this
      obtain ⟨j, hj1, hj2⟩ := hsame_comp p hp n
      exact (disjoint_left.1 (hI_disj_A n j)) ((hIconv n j).out hj1 hj2 ⟨hn1_le, hn2.le⟩) hlo_A
    · have hlo' : lo p = (p.2, y₀) := min_eq_right h21.le
      have hhi' : hi p = (p.1, y₀) := max_eq_left h21.le
      have hev1 : ∀ᶠ n in atTop, lo p < (p.1, y n) :=
        (tendsto_nhds.1 ht1) (Ioi (lo p)) isOpen_Ioi (hhi' ▸ hlt)
      have hev2 : ∀ᶠ n in atTop, (p.2, y n) < hi p :=
        (tendsto_nhds.1 ht2) (Iio (hi p)) isOpen_Iio (hlo' ▸ hlt)
      obtain ⟨n, hn1, hn2⟩ := (hev1.and hev2).exists
      have hn2_le : (p.2, y n) ≤ lo p := by
        by_contra hgt
        push Not at hgt
        have : (p.2, y n) ∈ Ioo (lo p) (hi p) := ⟨hgt, hn2⟩
        rw [hemp] at this; exact this
      obtain ⟨j, hj1, hj2⟩ := hsame_comp p hp n
      exact (disjoint_left.1 (hI_disj_A n j)) ((hIconv n j).out hj2 hj1 ⟨hn2_le, hn1.le⟩) hlo_A
  have hIoo_disj : ∀ p₁ ∈ Good, ∀ p₂ ∈ Good, p₁ ≠ p₂ →
      Disjoint (Ioo (lo p₁) (hi p₁)) (Ioo (lo p₂) (hi p₂)) := by
    intro p₁ hp₁ p₂ hp₂ hne
    rw [disjoint_left]
    intro z hz₁ hz₂
    have hdisj_ends := nonisolated_jumps_disjoint_endpoints hp₁.1 hp₂.1 hne
    have hlo_ne : lo p₁ ≠ lo p₂ := by
      dsimp only [lo]
      rcases le_total (p₁.1, y₀) (p₁.2, y₀) with h1 | h1 <;>
        rcases le_total (p₂.1, y₀) (p₂.2, y₀) with h2 | h2
      · rw [min_eq_left h1, min_eq_left h2]
        exact fun h ↦ hdisj_ends.1 (congrArg (Prod.fst : X × Y → X) h)
      · rw [min_eq_left h1, min_eq_right h2]
        exact fun h ↦ hdisj_ends.2.1 (congrArg (Prod.fst : X × Y → X) h)
      · rw [min_eq_right h1, min_eq_left h2]
        exact fun h ↦ hdisj_ends.2.2.1 (congrArg (Prod.fst : X × Y → X) h)
      · rw [min_eq_right h1, min_eq_right h2]
        exact fun h ↦ hdisj_ends.2.2.2 (congrArg (Prod.fst : X × Y → X) h)
    have hlo1_A : lo p₁ ∈ A := by
      dsimp only [lo]; rcases le_total (p₁.1, y₀) (p₁.2, y₀) with h | h
      · rw [min_eq_left h]; exact ⟨trivial, rfl⟩
      · rw [min_eq_right h]; exact ⟨trivial, rfl⟩
    have hlo2_A : lo p₂ ∈ A := by
      dsimp only [lo]; rcases le_total (p₂.1, y₀) (p₂.2, y₀) with h | h
      · rw [min_eq_left h]; exact ⟨trivial, rfl⟩
      · rw [min_eq_right h]; exact ⟨trivial, rfl⟩
    rcases lt_or_gt_of_ne hlo_ne with hlt | hgt
    · exact (disjoint_left.1 (hdisj_A p₁ hp₁)) ⟨hlt, lt_trans hz₂.1 hz₁.2⟩ hlo2_A
    · exact (disjoint_left.1 (hdisj_A p₂ hp₂)) ⟨hgt, lt_trans hz₁.1 hz₂.2⟩ hlo1_A
  have : SeparableSpace Y := inferInstance
  have : SeparableSpace (X × Y) := inferInstance
  have hccc := countableChainCondition_of_separableSpace (X := X × Y)
  let ℱ : Set (Set (X × Y)) := (fun p ↦ Ioo (lo p) (hi p)) '' Good
  have hℱcnt : ℱ.Countable := by
    refine hccc ℱ ?_ ?_
    · rintro _ ⟨p, hp, rfl⟩
      exact ⟨isOpen_Ioo, hnonempty_Ioo p hp⟩
    · rintro _ ⟨p₁, hp₁, rfl⟩ _ ⟨p₂, hp₂, rfl⟩ hne
      exact hIoo_disj p₁ hp₁ p₂ hp₂ fun heq ↦ hne (congrArg (fun p ↦ Ioo (lo p) (hi p)) heq)
  have hinj : Injective (fun p : Good ↦
      (⟨Ioo (lo p.val) (hi p.val), ⟨p.val, p.property, rfl⟩⟩ : ℱ)) := by
    intro p₁ p₂ heq
    by_contra hne
    have hne' : p₁.val ≠ p₂.val := fun h ↦ hne (Subtype.ext h)
    obtain ⟨z, hz⟩ := hnonempty_Ioo p₁.val p₁.property
    have heq' : Ioo (lo p₁.val) (hi p₁.val) = Ioo (lo p₂.val) (hi p₂.val) :=
      congrArg Subtype.val heq
    exact (disjoint_left.1 (hIoo_disj p₁.val p₁.property p₂.val p₂.property hne')) hz (heq' ▸ hz)
  have : Countable ℱ := hℱcnt.to_subtype
  exact hGood_unc (Set.countable_coe_iff.1 hinj.countable)

/-- Symmetric form of `product_not_linearlyOrderable_left`. -/
theorem product_not_linearlyOrderable_right {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [Countable X] (hXinf : ¬Finite X)
    [CompactSpace Y] [SeparableSpace Y] (hYnm : ¬MetrizableSpace Y) :
    ¬∃ o : LinearOrder (X × Y), @OrderTopology (X × Y) _ o.toPreorder := by
  intro hlo
  have hlo' : ∃ o : LinearOrder (Y × X), @OrderTopology (Y × X) _ o.toPreorder :=
    (Homeomorph.linearlyOrderable_iff (Homeomorph.prodComm X Y)).1 hlo
  exact product_not_linearlyOrderable_left hYnm hXinf hlo'

end ProductNotLinearlyOrderable

end CompactHausdorff

/-! ## Part 3: Pointed cones `(X × Y) / (X × {y₀})` and Fedorchuk cones -/

/-- The pointed cone `(X × Y) / (X × {y₀})` over `X` with fiber `Y` collapsed at `y₀`,
realized directly as `Option (X × {y : Y // y ≠ y₀})`. -/
def PointedCone (X : Type u) (Y : Type v) (y₀ : Y) : Type (max u v) :=
  Option (X × {y : Y // y ≠ y₀})

namespace PointedCone

variable {X : Type u} {Y : Type v} {y₀ : Y}

/-- The collapsed apex point representing `X × {y₀}`. -/
def apex : PointedCone X Y y₀ := none

/-- A non-apex point `(x, y)` with `y ≠ y₀`. -/
def of (p : X × {y : Y // y ≠ y₀}) : PointedCone X Y y₀ := some p

/-- Projection onto the fiber `Y`, sending the apex to `y₀`. -/
def projY : PointedCone X Y y₀ → Y
  | none => y₀
  | some p => p.2.val

/-- Quotient map `X × Y → PointedCone X Y y₀` collapsing `X × {y₀}` to `apex`. -/
noncomputable def quot (p : X × Y) : PointedCone X Y y₀ := by
  classical
  exact if h : p.2 = y₀ then apex else of (p.1, ⟨p.2, h⟩)

/-- Horizontal slice embedding `X → PointedCone X Y y₀` at a fixed height `y₁ ≠ y₀`. -/
def slice (y₁ : Y) (hy₁ : y₁ ≠ y₀) (x : X) : PointedCone X Y y₀ :=
  of (x, ⟨y₁, hy₁⟩)

theorem of_injective : Injective (of : X × {y : Y // y ≠ y₀} → PointedCone X Y y₀) :=
  Option.some_injective _

theorem of_ne_apex (p : X × {y : Y // y ≠ y₀}) : of p ≠ apex := Option.some_ne_none p

@[simp] theorem projY_apex : projY (apex : PointedCone X Y y₀) = y₀ := rfl
@[simp] theorem projY_of (p : X × {y : Y // y ≠ y₀}) : projY (of p) = p.2.val := rfl

theorem projY_eq_iff (z : PointedCone X Y y₀) : projY z = y₀ ↔ z = apex := by
  cases z with
  | none => exact ⟨fun _ ↦ rfl, fun _ ↦ rfl⟩
  | some p =>
    constructor
    · intro h; exact False.elim (p.2.property h)
    · intro h; exact False.elim (Option.some_ne_none p h)

theorem quot_surjective [Nonempty X] : Surjective (quot : X × Y → PointedCone X Y y₀) := by
  classical
  intro z
  cases z with
  | none =>
    refine ⟨(Classical.arbitrary X, y₀), ?_⟩
    change (if h : y₀ = y₀ then apex else of _) = apex
    simp
  | some p =>
    refine ⟨(p.1, p.2.val), ?_⟩
    unfold quot
    simp only [p.2.property, ↓reduceDIte]
    rfl

theorem nonempty : Nonempty (PointedCone X Y y₀) := ⟨apex⟩

theorem nontrivial [Nonempty X] (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    Nontrivial (PointedCone X Y y₀) :=
  ⟨⟨apex, slice y₁ hy₁ (Classical.arbitrary X), (of_ne_apex _).symm⟩⟩

section Topology

variable [TopologicalSpace X] [TopologicalSpace Y]

instance : TopologicalSpace (PointedCone X Y y₀) where
  IsOpen U := IsOpen (of ⁻¹' U) ∧
    (apex ∈ U → ∃ V : Set Y, IsOpen V ∧ y₀ ∈ V ∧
      ∀ p : X × {y : Y // y ≠ y₀}, p.2.val ∈ V → of p ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ ↦ trivial⟩⟩
  isOpen_inter := by
    rintro U₁ U₂ ⟨h1o, h1a⟩ ⟨h2o, h2a⟩
    refine ⟨h1o.inter h2o, fun ha ↦ ?_⟩
    obtain ⟨V₁, hV₁o, hyV₁, h1⟩ := h1a ha.1
    obtain ⟨V₂, hV₂o, hyV₂, h2⟩ := h2a ha.2
    exact ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hyV₁, hyV₂⟩,
      fun p hp ↦ ⟨h1 p hp.1, h2 p hp.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rintro ⟨U, hUS, haU⟩
      obtain ⟨V, hVo, hyV, hV⟩ := (hS U hUS).2 haU
      exact ⟨V, hVo, hyV, fun p hp ↦ mem_sUnion_of_mem (hV p hp) hUS⟩

theorem isOpen_iff (U : Set (PointedCone X Y y₀)) :
    IsOpen U ↔ IsOpen (of ⁻¹' U) ∧
      (apex ∈ U → ∃ V : Set Y, IsOpen V ∧ y₀ ∈ V ∧
        ∀ p : X × {y : Y // y ≠ y₀}, p.2.val ∈ V → of p ∈ U) := Iff.rfl

theorem continuous_of : Continuous (of : X × {y : Y // y ≠ y₀} → PointedCone X Y y₀) :=
  continuous_def.2 fun _ hU ↦ hU.1

theorem isOpen_image_of {W : Set (X × {y : Y // y ≠ y₀})} (hW : IsOpen W) :
    IsOpen (of '' W) := by
  refine (isOpen_iff _).2 ⟨?_, ?_⟩
  · simpa only [of_injective.preimage_image] using hW
  · rintro ⟨p, _, hp⟩
    exact False.elim (of_ne_apex p hp)

theorem isOpenEmbedding_of :
    IsOpenEmbedding (of : X × {y : Y // y ≠ y₀} → PointedCone X Y y₀) :=
  .of_continuous_injective_isOpenMap continuous_of of_injective (fun _ ↦ isOpen_image_of)

theorem continuous_projY : Continuous (projY : PointedCone X Y y₀ → Y) := by
  rw [continuous_def]
  intro V hVo
  refine (isOpen_iff _).2 ⟨?_, ?_⟩
  · exact hVo.preimage (continuous_subtypeVal.comp continuous_snd)
  · intro ha
    exact ⟨V, hVo, ha, fun _ hp ↦ hp⟩

theorem continuous_quot [T1Space Y] : Continuous (quot : X × Y → PointedCone X Y y₀) := by
  classical
  rw [continuous_def]
  intro U hUo
  rw [isOpen_iff_mem_nhds]
  rintro ⟨x, y⟩ hxy
  by_cases hy : y = y₀
  · subst hy
    have haU : apex ∈ U := by simpa [quot] using hxy
    obtain ⟨V, hVo, hy₀V, hVU⟩ := hUo.2 haU
    refine Filter.mem_of_superset ((isOpen_univ.prod hVo).mem_nhds ⟨trivial, hy₀V⟩) ?_
    rintro ⟨x', y'⟩ ⟨_, hy'V⟩
    change quot (x', y') ∈ U
    dsimp only [quot]
    split_ifs with h'
    · exact haU
    · exact hVU (x', ⟨y', h'⟩) hy'V
  · have hmem : (x, (⟨y, hy⟩ : {y : Y // y ≠ y₀})) ∈ of ⁻¹' U := by
      simpa [quot, hy] using hxy
    have hpre : IsOpen (of ⁻¹' U) := hUo.1
    obtain ⟨A, Bsub, hAo, hBo, hxA, hyB, hAB⟩ := isOpen_prod_iff.1 hpre x ⟨y, hy⟩ hmem
    rw [isOpen_induced_iff] at hBo
    obtain ⟨B, hBo', hBeq⟩ := hBo
    have hyB' : y ∈ B \ {y₀} := ⟨by simpa [← hBeq] using hyB, hy⟩
    have hBo'' : IsOpen (B \ {y₀}) := hBo'.sdiff isClosed_singleton
    refine Filter.mem_of_superset ((hAo.prod hBo'').mem_nhds ⟨hxA, hyB'⟩) ?_
    rintro ⟨x', y'⟩ ⟨hx'A, hy'B, hy'ne⟩
    change quot (x', y') ∈ U
    have hne : y' ≠ y₀ := hy'ne
    simp only [quot, hne, ↓reduceDIte]
    exact hAB ⟨hx'A, by simpa [← hBeq] using hy'B⟩

theorem compactSpace [CompactSpace X] [CompactSpace Y] [Nonempty X] [T1Space Y] :
    CompactSpace (PointedCone X Y y₀) := by
  rw [← isCompact_univ_iff, ← (quot_surjective (X := X) (Y := Y) (y₀ := y₀)).range_eq, ← image_univ]
  exact (isCompact_univ : IsCompact (Set.univ : Set (X × Y))).image continuous_quot

theorem t2Space [T2Space X] [T2Space Y] : T2Space (PointedCone X Y y₀) where
  t2 z₁ z₂ hne := by
    cases z₁ with
    | none =>
      cases z₂ with
      | none => exact False.elim (hne rfl)
      | some p =>
        obtain ⟨V₁, V₂, hV₁o, hV₂o, hy₀V₁, hpV₂, hdisj⟩ := t2_separation p.2.property.symm
        refine ⟨projY ⁻¹' V₁, projY ⁻¹' V₂, hV₁o.preimage continuous_projY,
          hV₂o.preimage continuous_projY, hy₀V₁, hpV₂, hdisj.preimage projY⟩
    | some p =>
      cases z₂ with
      | none =>
        obtain ⟨V₁, V₂, hV₁o, hV₂o, hpV₁, hy₀V₂, hdisj⟩ := t2_separation p.2.property
        refine ⟨projY ⁻¹' V₁, projY ⁻¹' V₂, hV₁o.preimage continuous_projY,
          hV₂o.preimage continuous_projY, hpV₁, hy₀V₂, hdisj.preimage projY⟩
      | some q =>
        have hpq : p ≠ q := fun h ↦ hne (congrArg of h)
        obtain ⟨U₁, U₂, hU₁o, hU₂o, hpU₁, hqU₂, hdisj⟩ := t2_separation hpq
        refine ⟨of '' U₁, of '' U₂, isOpen_image_of hU₁o, isOpen_image_of hU₂o,
          mem_image_of_mem of hpU₁, mem_image_of_mem of hqU₂,
          hdisj.image of_injective.injOn (subset_univ _) (subset_univ _)⟩

theorem preconnectedSpace [PreconnectedSpace Y] [T1Space Y] :
    PreconnectedSpace (PointedCone X Y y₀) := by
  refine ⟨?_⟩
  let ℱ : Set (Set (PointedCone X Y y₀)) :=
    { {apex} } ∪ range (fun x : X ↦ range (fun y : Y ↦ quot (x, y)))
  have hcov : (Set.univ : Set (PointedCone X Y y₀)) = ⋃₀ ℱ := by
    classical
    ext z
    simp only [mem_univ, mem_sUnion, ℱ, mem_union, mem_singleton_iff, mem_range, true_iff]
    cases z with
    | none => exact ⟨{apex}, Or.inl rfl, rfl⟩
    | some p =>
      refine ⟨range (fun y : Y ↦ quot (p.1, y)), Or.inr ⟨p.1, rfl⟩, p.2.val, ?_⟩
      unfold quot
      simp only [p.2.property, ↓reduceDIte]
      rfl
  rw [hcov]
  refine isPreconnected_sUnion (apex : PointedCone X Y y₀) ℱ ?_ ?_
  · rintro S (rfl | ⟨x, rfl⟩)
    · exact rfl
    · refine ⟨y₀, ?_⟩
      unfold quot
      simp only [↓reduceDIte]
  · rintro S (rfl | ⟨x, rfl⟩)
    · exact isPreconnected_singleton
    · have hcont : Continuous (fun y : Y ↦ quot (X := X) (y₀ := y₀) (x, y)) :=
        (continuous_quot (X := X) (Y := Y) (y₀ := y₀)).comp (continuous_const.prodMk continuous_id)
      have h1 : IsPreconnected ((fun y : Y ↦ quot (X := X) (y₀ := y₀) (x, y)) '' Set.univ) :=
        IsPreconnected.image (isPreconnected_univ (α := Y))
          (fun y : Y ↦ quot (X := X) (y₀ := y₀) (x, y)) hcont.continuousOn
      rwa [image_univ] at h1

theorem isEmbedding_slice (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    IsEmbedding (slice y₁ hy₁ : X → PointedCone X Y y₀) :=
  isOpenEmbedding_of.isEmbedding.comp
    ⟨.of_comp (continuous_id.prodMk continuous_const) continuous_fst .id,
      fun _ _ h ↦ (Prod.mk.inj h).1⟩

theorem isClosedEmbedding_slice [T1Space Y] (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    IsClosedEmbedding (slice y₁ hy₁ : X → PointedCone X Y y₀) := by
  refine ⟨isEmbedding_slice y₁ hy₁, ?_⟩
  have hEq : range (slice y₁ hy₁ : X → PointedCone X Y y₀) = projY ⁻¹' {y₁} := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩; rfl
    · intro hz
      cases z with
      | none => exact False.elim (hy₁ hz.symm)
      | some p =>
        rcases p with ⟨x, y⟩
        have hp : y = ⟨y₁, hy₁⟩ := Subtype.ext hz
        subst hp
        exact ⟨x, rfl⟩
  rw [hEq]
  exact isClosed_singleton.preimage continuous_projY

theorem separableSpace [SeparableSpace X] [SeparableSpace Y] [Nonempty X] [T1Space Y] :
    SeparableSpace (PointedCone X Y y₀) :=
  let _ : SeparableSpace (X × Y) := inferInstance
  (quot_surjective (X := X) (Y := Y) (y₀ := y₀)).denseRange.separableSpace continuous_quot

theorem not_separableSpace (hns : ¬SeparableSpace X) (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    ¬SeparableSpace (PointedCone X Y y₀) := by
  intro hsep
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense (PointedCone X Y y₀)
  let D₀ : Set (X × {y : Y // y ≠ y₀}) := of ⁻¹' D
  have hD₀cnt : D₀.Countable := hDcnt.preimage of_injective
  have hD₀dense : Dense D₀ := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    obtain ⟨z, hzU, hzD⟩ := hDdense.inter_open_nonempty (of '' U) (isOpen_image_of hUo)
      (hUne.image of)
    obtain ⟨p, hpU, rfl⟩ := hzU
    exact ⟨p, hpU, hzD⟩
  have hXsep : SeparableSpace X :=
    ⟨⟨Prod.fst '' D₀, hD₀cnt.image Prod.fst,
      (dense_iff_inter_open.2 fun U hUo hUne ↦ by
        obtain ⟨x, hxU⟩ := hUne
        have hVne : (U ×ˢ (Set.univ : Set {y : Y // y ≠ y₀})).Nonempty :=
          ⟨(x, ⟨y₁, hy₁⟩), hxU, trivial⟩
        obtain ⟨p, hpV, hpD⟩ := hD₀dense.inter_open_nonempty _ (hUo.prod isOpen_univ) hVne
        exact ⟨p.1, hpV.1, p, hpD, rfl⟩)⟩⟩
  exact hns hXsep

theorem ccc [Nonempty X] [T1Space Y] [SeparableSpace Y]
    (hXccc : ∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set (PointedCone X Y y₀)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have hprod : ∀ S : Set (Set (X × Y)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
    classical
    intro S hSo hSdisj
    obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense Y
    have hpick : ∀ s : S, ∃ (U : Set X) (V : Set Y),
        IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ V.Nonempty ∧ U ×ˢ V ⊆ s.val := by
      intro s
      obtain ⟨⟨x, y⟩, hxy⟩ := (hSo s.val s.property).2
      obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ :=
        isOpen_prod_iff.1 (hSo s.val s.property).1 x y hxy
      exact ⟨U, V, hUo, hVo, ⟨x, hxU⟩, ⟨y, hyV⟩, hUV⟩
    choose U V hUo hVo hUne hVne hUV using hpick
    have hd_ex : ∀ s : S, ∃ d ∈ D, d ∈ V s := fun s ↦ by
      obtain ⟨d, hdV, hdD⟩ := hDdense.inter_open_nonempty (V s) (hVo s) (hVne s)
      exact ⟨d, hdD, hdV⟩
    choose d hdD hdV using hd_ex
    have : Countable D := hDcnt.to_subtype
    have hfiber : ∀ y : D, ({s : S | d s = y.val}).Countable := by
      intro y
      let T : Set (Set X) := (fun s : S ↦ U s) '' {s : S | d s = y.val}
      have hTcnt : T.Countable := by
        refine hXccc T ?_ ?_
        · rintro _ ⟨s, _, rfl⟩
          exact ⟨hUo s, hUne s⟩
        · rintro _ ⟨s₁, hs₁, rfl⟩ _ ⟨s₂, hs₂, rfl⟩ hne
          change Disjoint (U s₁) (U s₂)
          rw [disjoint_left]
          intro x hx₁ hx₂
          have hy1 : y.val ∈ V s₁ := by
            have h := hdV s₁
            rwa [hs₁] at h
          have hy2 : y.val ∈ V s₂ := by
            have h := hdV s₂
            rwa [hs₂] at h
          have h1 : (x, y.val) ∈ s₁.val := hUV s₁ ⟨hx₁, hy1⟩
          have h2 : (x, y.val) ∈ s₂.val := hUV s₂ ⟨hx₂, hy2⟩
          exact disjoint_left.1 (hSdisj s₁.property s₂.property
            (fun heq ↦ hne (congrArg (fun s ↦ U s) (Subtype.ext heq)))) h1 h2
      have : Countable T := hTcnt.to_subtype
      have hinj : Injective (fun s : {s : S | d s = y.val} ↦
          (⟨U s.val, ⟨s.val, s.property, rfl⟩⟩ : T)) := by
        intro s₁ s₂ heq
        by_contra hne
        obtain ⟨x, hx⟩ := hUne s₁.val
        have heq' : U s₁.val = U s₂.val := congrArg Subtype.val heq
        have hy1 : y.val ∈ V s₁.val := by
          have h := hdV s₁.val
          have hEq : d s₁.val = y.val := s₁.property
          rwa [hEq] at h
        have hy2 : y.val ∈ V s₂.val := by
          have h := hdV s₂.val
          have hEq : d s₂.val = y.val := s₂.property
          rwa [hEq] at h
        have h1 : (x, y.val) ∈ s₁.val.val := hUV s₁.val ⟨hx, hy1⟩
        have h2 : (x, y.val) ∈ s₂.val.val :=
          hUV s₂.val ⟨by rw [← heq']; exact hx, hy2⟩
        exact disjoint_left.1 (hSdisj s₁.val.property s₂.val.property
          (fun h ↦ hne (Subtype.ext (Subtype.ext h)))) h1 h2
      exact Set.countable_coe_iff.1 hinj.countable
    have hScov : (Set.univ : Set S) = ⋃ y : D, {s : S | d s = y.val} := by
      ext s; simp only [mem_univ, mem_iUnion, mem_ofPred_eq, true_iff]; exact ⟨⟨d s, hdD s⟩, rfl⟩
    have : Countable S := Set.countable_univ_iff.1 (hScov ▸ countable_iUnion hfiber)
    exact Set.to_countable S
  exact ccc_of_continuous_surjective continuous_quot quot_surjective hprod

theorem weightAtMostContinuum [hX : WeightAtMostContinuum X] [hY : WeightAtMostContinuum Y] :
    WeightAtMostContinuum (PointedCone X Y y₀) := by
  classical
  obtain ⟨BX, hBX, hBXc⟩ := hX.out
  obtain ⟨BY, hBY, hBYc⟩ := hY.out
  let B₁ : Set (Set (PointedCone X Y y₀)) :=
    (fun p : Set X × Set Y ↦ of '' (p.1 ×ˢ (Subtype.val ⁻¹' p.2))) '' (BX ×ˢ BY)
  let B₂ : Set (Set (PointedCone X Y y₀)) :=
    (fun V : Set Y ↦ projY ⁻¹' V) '' BY
  refine ⟨⟨B₁ ∪ B₂, ?_, ?_⟩⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro U (⟨⟨U₁, U₂⟩, ⟨hU₁, hU₂⟩, rfl⟩ | ⟨V, hV, rfl⟩)
      · exact isOpen_image_of
          ((hBX.isOpen hU₁).prod ((hBY.isOpen hU₂).preimage continuous_subtypeVal))
      · exact (hBY.isOpen hV).preimage continuous_projY
    · intro z U hzU hUo
      cases z with
      | none =>
        obtain ⟨V, hVo, hy₀V, hVU⟩ := hUo.2 hzU
        obtain ⟨W, hWBY, hy₀W, hWV⟩ := hBY.isOpen_iff.1 hVo y₀ hy₀V
        refine ⟨projY ⁻¹' W, Or.inr ⟨W, hWBY, rfl⟩, hy₀W, ?_⟩
        intro z' hz'
        cases z' with
        | none => exact hzU
        | some p => exact hVU p (hWV hz')
      | some p =>
        have hp : p ∈ of ⁻¹' U := hzU
        obtain ⟨A, Bsub, hAo, hBo, hp1A, hp2B, hAB⟩ := isOpen_prod_iff.1 hUo.1 p.1 p.2 hp
        obtain ⟨U₁, hU₁BX, hp1U₁, hU₁A⟩ := hBX.isOpen_iff.1 hAo p.1 hp1A
        rw [isOpen_induced_iff] at hBo
        obtain ⟨B, hBo', hBeq⟩ := hBo
        have hp2B' : p.2.val ∈ B := by simpa [← hBeq] using hp2B
        obtain ⟨U₂, hU₂BY, hp2U₂, hU₂B⟩ := hBY.isOpen_iff.1 hBo' p.2.val hp2B'
        refine ⟨of '' (U₁ ×ˢ (Subtype.val ⁻¹' U₂)),
          Or.inl ⟨(U₁, U₂), ⟨hU₁BX, hU₂BY⟩, rfl⟩,
          ⟨p, ⟨hp1U₁, hp2U₂⟩, rfl⟩, ?_⟩
        rintro _ ⟨q, ⟨hq1, hq2⟩, rfl⟩
        exact hAB ⟨hU₁A hq1, by simpa [← hBeq] using hU₂B hq2⟩
  · have hB₁ : #B₁ ≤ 𝔠 := by
      have h1 : #B₁ ≤ #(↥BX × ↥BY) := by
        have hsurj : Surjective (fun p : ↥BX × ↥BY ↦
            (⟨of '' (p.1.val ×ˢ (Subtype.val ⁻¹' p.2.val)),
              ⟨(p.1.val, p.2.val), ⟨p.1.property, p.2.property⟩, rfl⟩⟩ : B₁)) := by
          rintro ⟨_, ⟨U₁, U₂⟩, ⟨h1, h2⟩, rfl⟩
          exact ⟨(⟨U₁, h1⟩, ⟨U₂, h2⟩), rfl⟩
        exact Cardinal.mk_le_of_surjective hsurj
      have hBX' : Cardinal.lift.{v, u} #BX ≤ (𝔠 : Cardinal.{max u v}) := by
        simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{v, u}.2 hBXc
      have hBY' : Cardinal.lift.{u, v} #BY ≤ (𝔠 : Cardinal.{max u v}) := by
        simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{u, v}.2 hBYc
      calc #B₁ ≤ #(↥BX × ↥BY) := h1
        _ = Cardinal.lift.{v, u} #BX * Cardinal.lift.{u, v} #BY := Cardinal.mk_prod _ _
        _ ≤ 𝔠 * 𝔠 := mul_le_mul' hBX' hBY'
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
    have hB₂ : #B₂ ≤ 𝔠 := by
      have hsurj : Surjective (fun V : ULift.{u} BY ↦
          (⟨projY ⁻¹' V.down.val, ⟨V.down.val, V.down.property, rfl⟩⟩ : B₂)) := by
        rintro ⟨_, V, hV, rfl⟩; exact ⟨ULift.up ⟨V, hV⟩, rfl⟩
      have h1 : #B₂ ≤ Cardinal.lift.{u, v} #BY := by
        simpa only [Cardinal.mk_uLift] using Cardinal.mk_le_of_surjective hsurj
      have hBY' : Cardinal.lift.{u, v} #BY ≤ (𝔠 : Cardinal.{max u v}) := by
        simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{u, v}.2 hBYc
      exact h1.trans hBY'
    calc #((B₁ ∪ B₂ : Set (Set (PointedCone X Y y₀)))) ≤ #B₁ + #B₂ := Cardinal.mk_union_le B₁ B₂
      _ ≤ 𝔠 + 𝔠 := add_le_add hB₁ hB₂
      _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le

theorem not_weightAtMostContinuum (hX : ¬WeightAtMostContinuum X) (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    ¬WeightAtMostContinuum (PointedCone X Y y₀) := by
  intro hC
  obtain ⟨B, hB, hBc⟩ := hC.out
  have hemb := isEmbedding_slice (X := X) (Y := Y) (y₀ := y₀) y₁ hy₁
  have hB' : IsTopologicalBasis ((fun U ↦ slice y₁ hy₁ ⁻¹' U) '' B) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hUB, rfl⟩
      exact (hB.isOpen hUB).preimage hemb.continuous
    · intro x W hxW hWo
      rw [hemb.isInducing.isOpen_iff] at hWo
      obtain ⟨V, hVo, rfl⟩ := hWo
      obtain ⟨U, hUB, hxU, hUV⟩ := hB.isOpen_iff.1 hVo (slice y₁ hy₁ x) hxW
      exact ⟨slice y₁ hy₁ ⁻¹' U, ⟨U, hUB, rfl⟩, hxU, preimage_mono hUV⟩
  have hcard : #((fun U ↦ slice y₁ hy₁ ⁻¹' U) '' B) ≤ 𝔠 := by
    have h1 : Cardinal.lift.{max u v, u} #((fun U ↦ slice y₁ hy₁ ⁻¹' U) '' B) ≤
        Cardinal.lift.{u, max u v} #B := by
      have hsurj : Surjective (fun U : B ↦
          (⟨slice y₁ hy₁ ⁻¹' U.val, ⟨U.val, U.property, rfl⟩⟩ :
            (fun U ↦ slice y₁ hy₁ ⁻¹' U) '' B)) := by
        rintro ⟨_, U, hU, rfl⟩
        exact ⟨⟨U, hU⟩, rfl⟩
      exact Cardinal.lift_mk_le'.2 ⟨⟨Function.surjInv hsurj, Function.injective_surjInv hsurj⟩⟩
    have h2 : Cardinal.lift.{u, max u v} #B ≤ (𝔠 : Cardinal.{max u v}) := by
      simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{u, max u v}.2 hBc
    have h3 := h1.trans h2
    rw [← Cardinal.lift_continuum.{max u v, u}] at h3
    exact Cardinal.lift_le.{max u v, u}.1 h3
  exact hX ⟨⟨_, hB', hcard⟩⟩

theorem containsBetaNat [hX : ContainsBetaNat X] (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    ContainsBetaNat (PointedCone X Y y₀) := by
  obtain ⟨f, hf⟩ := hX.out
  exact ⟨⟨slice y₁ hy₁ ∘ f, (isEmbedding_slice y₁ hy₁).comp hf⟩⟩

/-- In a `T₁` space with no nontrivial convergent sequence, every convergent sequence is
eventually constant. -/
private theorem eventually_eq_of_tendsto_of_not_hasNontrivialConvergentSequence
    {Z : Type*} [TopologicalSpace Z] [T1Space Z] (hZ : ¬HasNontrivialConvergentSequence Z)
    {g : ℕ → Z} {a : Z} (hg : Tendsto g atTop (𝓝 a)) : ∀ᶠ n in atTop, g n = a := by
  classical
  by_cases hinf : (range g).Infinite
  · have hnext : ∀ (k : ℕ) (S : Finset Z), ∃ m > k, g m ∉ S := by
      intro k S
      by_contra hno
      push Not at hno
      have hsub : range g ⊆ (S : Set Z) ∪ g '' (Finset.range (k + 1) : Set ℕ) := by
        rintro _ ⟨n, rfl⟩
        by_cases hnk : k < n
        · exact Or.inl (hno n hnk)
        · exact Or.inr ⟨n, Finset.mem_range.2 (by omega), rfl⟩
      exact hinf ((S.finite_toSet.union ((Finset.range (k + 1)).finite_toSet.image _)).subset hsub)
    let buildSub : (k : ℕ) → {f : Fin (k + 1) → ℕ // StrictMono f ∧ Injective (g ∘ f)} :=
      Nat.rec ⟨fun _ ↦ 0,
        fun i j h ↦ False.elim (lt_irrefl i ((Subsingleton.elim (α := Fin 1) i j) ▸ h)),
        fun i j _ ↦ Subsingleton.elim (α := Fin 1) i j⟩
        fun k prev ↦
        let avoid : Finset Z := Finset.univ.image (fun i ↦ g (prev.val i))
        let m := Classical.choose (hnext (prev.val (Fin.last k)) avoid)
        let hm := Classical.choose_spec (hnext (prev.val (Fin.last k)) avoid)
        ⟨Fin.snoc (α := fun _ ↦ ℕ) prev.val m, by
          constructor
          · intro i j hij
            revert hij
            refine Fin.lastCases ?_ (fun i' ↦ ?_) i <;> refine Fin.lastCases ?_ (fun j' ↦ ?_) j
            · intro h; exact False.elim (lt_irrefl _ h)
            · intro h; exact False.elim (not_lt.2 (Fin.le_last _) h)
            · intro _
              simp only [Fin.snoc_castSucc, Fin.snoc_last]
              have hle : prev.val i' ≤ prev.val (Fin.last k) :=
                prev.property.1.monotone (Fin.le_last i')
              exact lt_of_le_of_lt hle hm.1
            · intro h
              simp only [Fin.snoc_castSucc]
              exact prev.property.1 (Fin.castSucc_lt_castSucc_iff.1 h)
          · intro i j heq
            revert heq
            refine Fin.lastCases ?_ (fun i' ↦ ?_) i <;> refine Fin.lastCases ?_ (fun j' ↦ ?_) j
            · intro _; rfl
            · intro h
              simp only [Function.comp_apply, Fin.snoc_last, Fin.snoc_castSucc] at h
              exact False.elim (hm.2 (Finset.mem_image.2 ⟨j', Finset.mem_univ _, h.symm⟩))
            · intro h
              simp only [Function.comp_apply, Fin.snoc_last, Fin.snoc_castSucc] at h
              exact False.elim (hm.2 (Finset.mem_image.2 ⟨i', Finset.mem_univ _, h⟩))
            · intro h
              simp only [Function.comp_apply, Fin.snoc_castSucc] at h
              exact congrArg Fin.castSucc (prev.property.2 h)⟩
    let sub : ℕ → ℕ := fun k ↦ (buildSub k).val (Fin.last k)
    have hbuild_step : ∀ (k : ℕ) (j : Fin (k + 1)),
        (buildSub (k + 1)).val (Fin.castSucc j) = (buildSub k).val j := fun k j ↦
      Fin.snoc_castSucc (α := fun _ ↦ ℕ) _ (buildSub k).val j
    have hbuild_agree : ∀ (m n : ℕ) (h : m ≤ n) (i : Fin (m + 1)),
        (buildSub n).val (Fin.castLE (Nat.succ_le_succ h) i) = (buildSub m).val i := by
      intro m n h
      induction h with
      | refl => intro i; rfl
      | @step k hk ih =>
        intro i
        exact (hbuild_step k (Fin.castLE (Nat.succ_le_succ hk) i)).trans (ih i)
    have hsub_mono : StrictMono sub := strictMono_nat_of_lt_succ fun k ↦ by
      have h1 : (buildSub (k + 1)).val (Fin.castSucc (Fin.last k)) = sub k :=
        hbuild_agree k (k + 1) (Nat.le_succ k) (Fin.last k)
      rw [← h1]
      exact (buildSub (k + 1)).property.1 (Fin.castSucc_lt_last _)
    have hsub_inj : Injective (fun k ↦ g (sub k)) := by
      intro i j hij
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have h1 : (buildSub j).val ⟨i, by omega⟩ = sub i :=
          hbuild_agree i j hlt.le (Fin.last i)
        have h2 : g ((buildSub j).val ⟨i, by omega⟩) = g ((buildSub j).val (Fin.last j)) :=
          (congrArg g h1).trans hij
        have hval := congrArg Fin.val ((buildSub j).property.2 h2)
        simp only [Fin.val_last] at hval
        omega
      · have h1 : (buildSub i).val ⟨j, by omega⟩ = sub j :=
          hbuild_agree j i hgt.le (Fin.last j)
        have h2 : g ((buildSub i).val ⟨j, by omega⟩) = g ((buildSub i).val (Fin.last i)) :=
          (congrArg g h1).trans hij.symm
        have hval := congrArg Fin.val ((buildSub i).property.2 h2)
        simp only [Fin.val_last] at hval
        omega
    exact False.elim (hZ ⟨⟨fun k ↦ g (sub k), a, hsub_inj, hg.comp hsub_mono.tendsto_atTop⟩⟩)
  · rw [Set.not_infinite] at hinf
    let F : Set Z := range g \ {a}
    have hFfin : F.Finite := hinf.subset sdiff_subset
    have hFo : IsOpen Fᶜ := hFfin.isClosed.isOpen_compl
    have haF : a ∈ Fᶜ := fun h ↦ h.2 rfl
    filter_upwards [(tendsto_nhds.1 hg) Fᶜ hFo haF] with n hn
    by_contra hne
    exact hn ⟨⟨n, rfl⟩, hne⟩

/-- If neither `X` nor `Y` has a nontrivial convergent sequence (and both are `T₁`), then neither
does `PointedCone X Y y₀`. -/
theorem not_hasNontrivialConvergentSequence [T1Space X] [T1Space Y]
    (hX : ¬HasNontrivialConvergentSequence X) (hY : ¬HasNontrivialConvergentSequence Y) :
    ¬HasNontrivialConvergentSequence (PointedCone X Y y₀) := by
  rintro ⟨f, z, hfinj, hftend⟩
  cases z with
  | none =>
    have hy_tend : Tendsto (fun n ↦ projY (f n)) atTop (𝓝 y₀) :=
      (continuous_projY.tendsto apex).comp hftend
    have hev := eventually_eq_of_tendsto_of_not_hasNontrivialConvergentSequence hY hy_tend
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 hev
    have h1 : f N = apex := (projY_eq_iff (f N)).1 (hN N le_rfl)
    have h2 : f (N + 1) = apex := (projY_eq_iff (f (N + 1))).1 (hN (N + 1) (Nat.le_succ N))
    exact Nat.ne_of_lt (Nat.lt_succ_self N) (hfinj (h1.trans h2.symm))
  | some p =>
    have hWo : IsOpen (range (of : X × {y : Y // y ≠ y₀} → PointedCone X Y y₀)) := by
      simpa only [image_univ] using isOpen_image_of (X := X) (Y := Y) (y₀ := y₀) isOpen_univ
    obtain ⟨N₀, hN₀⟩ := Filter.eventually_atTop.1
      ((tendsto_nhds.1 hftend) _ hWo ⟨p, rfl⟩)
    let g : ℕ → X × {y : Y // y ≠ y₀} := fun n ↦
      Classical.choose (hN₀ (N₀ + n) (Nat.le_add_right N₀ n))
    have hgf : ∀ n, of (g n) = f (N₀ + n) := fun n ↦
      Classical.choose_spec (hN₀ (N₀ + n) (Nat.le_add_right N₀ n))
    have hg_tend : Tendsto g atTop (𝓝 p) := by
      rw [isOpenEmbedding_of.isEmbedding.tendsto_nhds_iff]
      have hEq : (of ∘ g) = (fun n ↦ f (N₀ + n)) := funext hgf
      rw [hEq]
      have hshift : Tendsto (fun n ↦ N₀ + n) atTop atTop := by
        simpa only [add_comm] using tendsto_add_atTop_nat N₀
      exact hftend.comp hshift
    have hx_ev := eventually_eq_of_tendsto_of_not_hasNontrivialConvergentSequence hX
      ((continuous_fst.tendsto p).comp hg_tend)
    have hy_ev := eventually_eq_of_tendsto_of_not_hasNontrivialConvergentSequence hY
      (((continuous_subtypeVal.comp continuous_snd).tendsto p).comp hg_tend)
    obtain ⟨M, hM⟩ := Filter.eventually_atTop.1 (hx_ev.and hy_ev)
    have h1 : g M = p := Prod.ext (hM M le_rfl).1 (Subtype.ext (hM M le_rfl).2)
    have h2 : g (M + 1) = p := Prod.ext (hM (M + 1) (Nat.le_succ M)).1
      (Subtype.ext (hM (M + 1) (Nat.le_succ M)).2)
    have hfEq : f (N₀ + M) = f (N₀ + (M + 1)) := by
      rw [← hgf M, ← hgf (M + 1), h1, h2]
    have := hfinj hfEq
    omega

/-- If `PointedCone X Y y₀` is an F-space (with `X` nonempty and `Y` `T₁`), then so is `Y`,
since `Y` is a retract of `PointedCone X Y y₀` via `y ↦ quot (x₀, y)` and `projY`. -/
theorem fSpace_right [Nonempty X] [T1Space Y] [hF : FSpace (PointedCone X Y y₀)] : FSpace Y := by
  classical
  obtain ⟨x₀⟩ := ‹Nonempty X›
  let i : Y → PointedCone X Y y₀ := fun y ↦ quot (x₀, y)
  have hi : Continuous i := continuous_quot.comp (continuous_const.prodMk continuous_id)
  have hri : ∀ y : Y, projY (i y) = y := fun y ↦ by
    dsimp only [i, quot]
    split_ifs with h
    · exact h.symm
    · rfl
  refine ⟨fun f g hdisj ↦ ?_⟩
  let f' : C(PointedCone X Y y₀, ℝ) := ⟨fun z ↦ f (projY z), f.continuous.comp continuous_projY⟩
  let g' : C(PointedCone X Y y₀, ℝ) := ⟨fun z ↦ g (projY z), g.continuous.comp continuous_projY⟩
  have hdisj' : Disjoint {z | f' z ≠ 0} {z | g' z ≠ 0} :=
    Set.disjoint_left.2 fun z hfz hgz ↦ (Set.disjoint_left.1 hdisj) (a := projY z) hfz hgz
  have hcl := hF.out f' g' hdisj'
  refine Set.disjoint_left.2 fun y hfy hgy ↦ (Set.disjoint_left.1 hcl) (a := i y) ?_ ?_
  · have h1 : i y ∈ closure (i '' {w | f w ≠ 0}) :=
      image_closure_subset_closure_image hi ⟨y, hfy, rfl⟩
    exact closure_mono (by rintro _ ⟨w, hw, rfl⟩; simpa [f', hri] using hw) h1
  · have h2 : i y ∈ closure (i '' {w | g w ≠ 0}) :=
      image_closure_subset_closure_image hi ⟨y, hgy, rfl⟩
    exact closure_mono (by rintro _ ⟨w, hw, rfl⟩; simpa [g', hri] using hw) h2

end Topology

end PointedCone

/-! ## Part 4: Three Fedorchuk cones under `◇` closing the `βℕ` layer (47/47) -/

section FedorchukCones

open OrdinalCombinatorics

/-- Fixed base point of `ConnectedFedorchuk.Space h`. -/
def fedBasePt (h : Diamond) : ConnectedFedorchuk.Space h :=
  Classical.arbitrary (ConnectedFedorchuk.Space h)

/-- Existence of a second distinct point of `ConnectedFedorchuk.Space h`. -/
private theorem exists_ne_fedBasePt (h : Diamond) :
    ∃ y₁ : ConnectedFedorchuk.Space h, y₁ ≠ fedBasePt h := by
  have := ConnectedFedorchuk.instNontrivial h
  exact exists_ne (fedBasePt h)

private theorem connectedFedorchuk_not_fSpace (h : Diamond) :
    ¬FSpace (ConnectedFedorchuk.Space h) := fun hF ↦ by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have hinf : ¬Finite (ConnectedFedorchuk.Space h) := fun hfin ↦ by
    have := ConnectedFedorchuk.instPreconnectedSpace h
    have := ConnectedFedorchuk.instNontrivial h
    have : DiscreteTopology (ConnectedFedorchuk.Space h) := Finite.instDiscreteTopology
    obtain ⟨x, y, hxy⟩ := exists_pair_ne (ConnectedFedorchuk.Space h)
    have hclop : IsClopen ({x} : Set (ConnectedFedorchuk.Space h)) :=
      ⟨isClosed_singleton, isOpen_discrete _⟩
    rcases isClopen_iff.1 hclop with hemp | hall
    · exact (Set.singleton_nonempty x).ne_empty hemp
    · exact hxy.symm (Set.mem_singleton_iff.1 (hall ▸ Set.mem_univ y))
  exact ConnectedFedorchuk.not_containsBetaNat (h := h)
    (CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat hinf)

/-! ### Fedorchuk cone over `βℕ` under `◇` -/

namespace FedorchukConeBetaNat

/-- Underlying type of the Fedorchuk cone over `βℕ`. -/
def Space (h : Diamond) : Type :=
  PointedCone (Ultrafilter ℕ) (ConnectedFedorchuk.Space h) (fedBasePt h)

/-- Topology on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (PointedCone _ _ _))

theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.compactSpace

instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

theorem t2Space {h : Diamond} : T2Space (Space h) :=
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.t2Space

instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

theorem nonempty {h : Diamond} : Nonempty (Space h) := PointedCone.nonempty

theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  PointedCone.nontrivial y₁ hy₁

theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) :=
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.preconnectedSpace

theorem separableSpace {h : Diamond} : SeparableSpace (Space h) :=
  have := StoneCechNaturals.separableSpace
  have := ConnectedFedorchuk.separableSpace (h := h)
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.separableSpace

theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) :=
  have := separableSpace (h := h)
  CompactHausdorff.separable_regular_weightAtMostContinuum

theorem ccc {h : Diamond} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := separableSpace (h := h)
  countableChainCondition_of_separableSpace

theorem containsBetaNat {h : Diamond} : ContainsBetaNat (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  have : ContainsBetaNat (Ultrafilter ℕ) := ⟨⟨id, IsEmbedding.id⟩⟩
  PointedCone.containsBetaNat y₁ hy₁

theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) :=
  have := ConnectedFedorchuk.instT2Space h
  have := StoneCechNaturals.extremallyDisconnected
  PointedCone.not_hasNontrivialConvergentSequence
    (CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence
      (X := Ultrafilter ℕ) (hF := CompactHausdorff.extremallyDisconnected_fSpace))
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

theorem not_fSpace {h : Diamond} : ¬FSpace (Space h) := fun hF ↦
  have := ConnectedFedorchuk.instT2Space h
  connectedFedorchuk_not_fSpace h (PointedCone.fSpace_right (hF := hF))

end FedorchukConeBetaNat

/-! ### Fedorchuk cone over `MeasureAlgebraStoneSpace.Space` under `◇` -/

namespace FedorchukConeMeasureAlgebra

/-- Underlying type of the Fedorchuk cone over the Stone space of the Lebesgue measure algebra. -/
def Space (h : Diamond) : Type :=
  PointedCone MeasureAlgebraStoneSpace.Space (ConnectedFedorchuk.Space h) (fedBasePt h)

/-- Topology on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (PointedCone _ _ _))

theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  have := MeasureAlgebraStoneSpace.compactSpace
  have := MeasureAlgebraStoneSpace.nonempty
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.compactSpace

instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

theorem t2Space {h : Diamond} : T2Space (Space h) :=
  have := MeasureAlgebraStoneSpace.t2Space
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.t2Space

instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

theorem nonempty {h : Diamond} : Nonempty (Space h) := PointedCone.nonempty

theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  have := MeasureAlgebraStoneSpace.nonempty
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  PointedCone.nontrivial y₁ hy₁

theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) :=
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.preconnectedSpace

theorem not_separableSpace {h : Diamond} : ¬SeparableSpace (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  PointedCone.not_separableSpace MeasureAlgebraStoneSpace.not_separableSpace y₁ hy₁

theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) :=
  have := MeasureAlgebraStoneSpace.weightAtMostContinuum
  have := ConnectedFedorchuk.weightAtMostContinuum (h := h)
  PointedCone.weightAtMostContinuum

theorem ccc {h : Diamond} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := MeasureAlgebraStoneSpace.nonempty
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.separableSpace (h := h)
  PointedCone.ccc MeasureAlgebraStoneSpace.countableChainCondition

theorem containsBetaNat {h : Diamond} : ContainsBetaNat (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  have := MeasureAlgebraStoneSpace.containsBetaNat
  PointedCone.containsBetaNat y₁ hy₁

theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) :=
  have := MeasureAlgebraStoneSpace.t2Space
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.not_hasNontrivialConvergentSequence
    MeasureAlgebraStoneSpace.not_hasNontrivialConvergentSequence
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

theorem not_fSpace {h : Diamond} : ¬FSpace (Space h) := fun hF ↦
  have := MeasureAlgebraStoneSpace.nonempty
  have := ConnectedFedorchuk.instT2Space h
  connectedFedorchuk_not_fSpace h (PointedCone.fSpace_right (hF := hF))

end FedorchukConeMeasureAlgebra

/-! ### Fedorchuk cone over `MeasureAlgebraTwoToC.Space` under `◇` -/

namespace FedorchukConeMeasureAlgebraTwoToC

/-- Underlying type of the Fedorchuk cone over the Stone space of the measure algebra on
`{0, 1}^{2^𝔠}`. -/
def Space (h : Diamond) : Type :=
  PointedCone MeasureAlgebraTwoToC.Space (ConnectedFedorchuk.Space h) (fedBasePt h)

/-- Topology on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (PointedCone _ _ _))

theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  have := MeasureAlgebraTwoToC.compactSpace
  have := MeasureAlgebraTwoToC.nonempty
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.compactSpace

instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

theorem t2Space {h : Diamond} : T2Space (Space h) :=
  have := MeasureAlgebraTwoToC.t2Space
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.t2Space

instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

theorem nonempty {h : Diamond} : Nonempty (Space h) := PointedCone.nonempty

theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  have := MeasureAlgebraTwoToC.nonempty
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  PointedCone.nontrivial y₁ hy₁

theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) :=
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.preconnectedSpace

theorem not_separableSpace {h : Diamond} : ¬SeparableSpace (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  PointedCone.not_separableSpace MeasureAlgebraTwoToC.not_separableSpace y₁ hy₁

theorem not_weightAtMostContinuum {h : Diamond} : ¬WeightAtMostContinuum (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  PointedCone.not_weightAtMostContinuum MeasureAlgebraTwoToC.not_weightAtMostContinuum y₁ hy₁

theorem ccc {h : Diamond} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := MeasureAlgebraTwoToC.nonempty
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.separableSpace (h := h)
  PointedCone.ccc MeasureAlgebraTwoToC.countableChainCondition

theorem containsBetaNat {h : Diamond} : ContainsBetaNat (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  have := MeasureAlgebraTwoToC.containsBetaNat
  PointedCone.containsBetaNat y₁ hy₁

theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) :=
  have := MeasureAlgebraTwoToC.t2Space
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.not_hasNontrivialConvergentSequence
    MeasureAlgebraTwoToC.not_hasNontrivialConvergentSequence
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

theorem not_fSpace {h : Diamond} : ¬FSpace (Space h) := fun hF ↦
  have := MeasureAlgebraTwoToC.nonempty
  have := ConnectedFedorchuk.instT2Space h
  connectedFedorchuk_not_fSpace h (PointedCone.fSpace_right (hF := hF))

end FedorchukConeMeasureAlgebraTwoToC

end FedorchukCones

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta
section _Consolidated_003

/-!
# Q-set Mrówka–Cantor-tree compactification under `MA(σ-centred) ∧ ¬CH`

This file formalizes, under `MA(σ-centred) ∧ ¬CH`:

1. **Silver's `Q`-set theorem on Cantor space `ℕ → Bool`**
   (`exists_gDelta_cantor_of_maSigmaCentred_not_ch`,
   `exists_fSigma_cantor_of_maSigmaCentred_not_ch`): every subset of any `Q ⊆ (ℕ → Bool)` of
   cardinality at most `ℵ₁` is a relative `G_δ` and a relative `F_σ` in `Q`.
2. **General complete-normality helpers**:
   * The countable-union separation lemma (`separated_of_countable_open_covers`).
   * Preservation of `CompletelyNormalSpace` by the one-point compactification of any weakly
     locally compact Hausdorff completely normal space
     (`completelyNormalSpace_onePoint_of_locallyCompact_t2`).
3. **The Mrówka–Cantor-tree space `MrowkaQSet Q`** (nodes `List Bool` plus tips `↥Q`, using the
   Cantor-tree almost disjoint family indexed by `Q ⊆ (ℕ → Bool)`): locally compact, Hausdorff,
   separable, scattered, zero-dimensional, first-countable, and completely normal under
   `MA(σ-centred) ∧ ¬CH` whenever `#Q ≤ ℵ₁` (and neither hereditarily separable nor paracompact
   when `Q` is uncountable).
4. **The compactification `TopologyByExample.MrowkaQSetCompact.Space hMA hNCH`**
   (`OnePoint (MrowkaQSet cantorQ)` for a fixed `cantorQ ⊆ (ℕ → Bool)` of cardinality `ℵ₁`),
   establishing its full property profile:
   * `CompactSpace`, `T2Space`, `Nonempty`, `Nontrivial`,
   * `CardinalityAtMostContinuum`, `WeightAtMostContinuum`,
   * `SeparableSpace`, `ScatteredSpace`, `ZeroDimensionalSpace`,
   * `CompletelyNormalSpace` (via Heath–Silver normality from the `Q`-set property),
   * `FrechetUrysohnSpace` (via `𝔭 = 𝔠 > ℵ₁` from `MA(σ-centred) ∧ ¬CH`),
   * `¬HereditarilySeparableSpace`, `¬FirstCountableTopology`, `¬PerfectlyNormalSpace`, and
     `¬HereditarilyParacompactSpace`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function OnePoint
open scoped TopologyByExample

namespace TopologyByExample.MrowkaQSetConstruction

/-! ## Section 1: Binary tree prefixes, cylinders, and Silver's `Q`-set theorem on `ℕ → Bool` -/

/-- The length-`n` prefix of an infinite binary sequence `q : ℕ → Bool` as a `List Bool`. -/
def branchPrefix (q : ℕ → Bool) (n : ℕ) : List Bool :=
  List.ofFn (fun i : Fin n ↦ q i)

@[simp]
lemma branchPrefix_length (q : ℕ → Bool) (n : ℕ) : (branchPrefix q n).length = n :=
  List.length_ofFn

lemma branchPrefix_eq_iff (q₁ q₂ : ℕ → Bool) (n₁ n₂ : ℕ) :
    branchPrefix q₁ n₁ = branchPrefix q₂ n₂ ↔ n₁ = n₂ ∧ ∀ i < n₁, q₁ i = q₂ i := by
  constructor
  · intro h
    have hlen : n₁ = n₂ := by
      have := congrArg List.length h
      simpa using this
    subst hlen
    refine ⟨rfl, fun i hi ↦ ?_⟩
    have hget := congrArg (fun l : List Bool ↦ l[i]?) h
    simpa [branchPrefix, List.getElem?_ofFn, hi] using hget
  · rintro ⟨rfl, h⟩
    apply List.ext_getElem
    · simp
    · intro i hi₁ _
      have hi : i < n₁ := by simpa using hi₁
      simp [branchPrefix, h i hi]

lemma branchPrefix_eq_of_le {q₁ q₂ : ℕ → Bool} {n₁ n₂ k : ℕ}
    (h : branchPrefix q₁ n₁ = branchPrefix q₂ n₂) (hk : k ≤ n₁) :
    branchPrefix q₁ k = branchPrefix q₂ k := by
  rw [branchPrefix_eq_iff] at h ⊢
  exact ⟨rfl, fun i hi ↦ h.2 i (lt_of_lt_of_le hi hk)⟩

/-- Basic clopen cylinder `[s]` in Cantor space `ℕ → Bool` determined by `s : List Bool`. -/
def cyl (s : List Bool) : Set (ℕ → Bool) :=
  {f : ℕ → Bool | branchPrefix f s.length = s}

lemma mem_cyl_branchPrefix_iff (f q : ℕ → Bool) (k : ℕ) :
    f ∈ cyl (branchPrefix q k) ↔ ∀ i < k, f i = q i := by
  simp only [cyl, mem_ofPred_eq, branchPrefix_length, branchPrefix_eq_iff, true_and]

lemma self_mem_cyl_branchPrefix (q : ℕ → Bool) (k : ℕ) : q ∈ cyl (branchPrefix q k) :=
  (mem_cyl_branchPrefix_iff q q k).2 fun _ _ ↦ rfl

lemma isOpen_cyl (s : List Bool) : IsOpen (cyl s) := by
  have hEq : cyl s = ⋂ i : Fin s.length, (fun f : ℕ → Bool ↦ f i.val) ⁻¹' {s[i.val]} := by
    ext f
    simp only [cyl, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
    constructor
    · intro h i
      have hget := congrArg (fun l : List Bool ↦ l[i.val]?) h
      simpa [branchPrefix, List.getElem?_ofFn, i.isLt] using hget
    · intro h
      apply List.ext_getElem
      · simp
      · intro i hi₁ _
        have hi : i < s.length := by simpa using hi₁
        simpa [branchPrefix] using h ⟨i, hi⟩
  rw [hEq]
  exact isOpen_iInter_of_finite fun i ↦ (isOpen_discrete _).preimage (continuous_apply i.val)

lemma exists_cyl_branchPrefix_subset {U : Set (ℕ → Bool)} (hUo : IsOpen U) {q : ℕ → Bool}
    (hqU : q ∈ U) : ∃ k : ℕ, cyl (branchPrefix q k) ⊆ U := by
  rw [isOpen_pi_iff] at hUo
  obtain ⟨I, u, hu, hIU⟩ := hUo q hqU
  let k : ℕ := I.sup id + 1
  refine ⟨k, fun f hf ↦ hIU ?_⟩
  intro i hiI
  have hik : i < k := Nat.lt_succ_of_le (Finset.le_sup (f := id) hiI)
  have hfi : f i = q i := (mem_cyl_branchPrefix_iff f q k).1 hf i hik
  rw [hfi]
  exact (hu i hiI).2

section SilverCantorQSet

private structure CantorQSetCond (Q S : Set (ℕ → Bool)) where
  openIdx : Finset (ℕ × List Bool)
  avoid : Finset (↥(Q \ S) × ℕ)
  hvalid : ∀ u ∈ openIdx, ∀ v ∈ avoid, u.1 = v.2 → v.1.val ∉ cyl u.2

private instance instPreorderCantorQSetCond (Q S : Set (ℕ → Bool)) :
    Preorder (CantorQSetCond Q S) where
  le p q := p.openIdx ⊆ q.openIdx ∧ p.avoid ⊆ q.avoid
  le_refl _ := ⟨subset_rfl, subset_rfl⟩
  le_trans _ _ _ h1 h2 := ⟨h1.1.trans h2.1, h1.2.trans h2.2⟩

private instance instNonemptyCantorQSetCond (Q S : Set (ℕ → Bool)) :
    Nonempty (CantorQSetCond Q S) :=
  ⟨⟨∅, ∅, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩⟩

private lemma cantorQSetCond_sigmaCentred (Q S : Set (ℕ → Bool)) :
    SetTheory.IsSigmaCentred (CantorQSetCond Q S) := by
  classical
  refine ⟨range (fun O : Finset (ℕ × List Bool) ↦ {p : CantorQSetCond Q S | p.openIdx = O}),
    countable_range _, ?_, ?_⟩
  · rintro _ ⟨O, rfl⟩ F hF
    have hO : ∀ p ∈ F, p.openIdx = O := fun p hp ↦ hF (Finset.mem_coe.2 hp)
    refine ⟨⟨O, F.biUnion (fun p ↦ p.avoid), fun u hu v hv huv ↦ ?_⟩,
      fun p hp ↦ ⟨(hO p hp).subset, Finset.subset_biUnion_of_mem _ hp⟩⟩
    obtain ⟨p, hpF, hvp⟩ := Finset.mem_biUnion.1 hv
    exact p.hvalid u (hO p hpF ▸ hu) v hvp huv
  · exact eq_univ_of_forall fun p ↦
      mem_sUnion.2 ⟨{q | q.openIdx = p.openIdx}, ⟨p.openIdx, rfl⟩, rfl⟩

/-- **Silver's `Q`-set theorem on Cantor space under `MA(σ-centred) ∧ ¬CH`**: every subset of
`Q ⊆ (ℕ → Bool)` of cardinality at most `ℵ₁` is a relative `G_δ` in `Q`. -/
theorem exists_gDelta_cantor_of_maSigmaCentred_not_ch
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    {Q S : Set (ℕ → Bool)} (hQ : #Q ≤ Cardinal.aleph 1) (hSQ : S ⊆ Q) :
    ∃ G : ℕ → Set (ℕ → Bool), (∀ n, IsOpen (G n)) ∧ S = Q ∩ ⋂ n, G n := by
  classical
  let Din (q : ↥S) (n : ℕ) : Set (CantorQSetCond Q S) :=
    {p | ∃ s : List Bool, (n, s) ∈ p.openIdx ∧ q.val ∈ cyl s}
  let Dout (q : ↥(Q \ S)) : Set (CantorQSetCond Q S) :=
    {p | ∃ n : ℕ, (q, n) ∈ p.avoid}
  let f : (↥S × ℕ) ⊕ ↥(Q \ S) → Set (CantorQSetCond Q S) := fun
    | Sum.inl (q, n) => Din q n
    | Sum.inr q => Dout q
  let 𝒟 : Set (Set (CantorQSetCond Q S)) := range f
  have h𝒟 : ∀ d ∈ 𝒟, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨⟨q, n⟩ | q, rfl⟩
    · refine ⟨fun _ _ hpq ⟨s, hs, hq⟩ ↦ ⟨s, hpq.1 hs, hq⟩, fun p ↦ ?_⟩
      let bad : Finset (ℕ → Bool) := (p.avoid.filter (fun v ↦ v.2 = n)).image (fun v ↦ v.1.val)
      have hqnot : q.val ∉ bad := by
        intro hmem
        obtain ⟨v, _, hveq⟩ := Finset.mem_image.1 hmem
        exact v.1.property.2 (hveq ▸ q.property)
      have hopen : IsOpen (bad : Set (ℕ → Bool))ᶜ := bad.finite_toSet.isClosed.isOpen_compl
      obtain ⟨k, hksub⟩ := exists_cyl_branchPrefix_subset hopen hqnot
      let s : List Bool := branchPrefix q.val k
      refine ⟨⟨insert (n, s) p.openIdx, p.avoid, fun u hu v hv huv ↦ ?_⟩,
        ⟨s, Finset.mem_insert_self _ _, self_mem_cyl_branchPrefix q.val k⟩,
        Finset.subset_insert _ _, subset_rfl⟩
      rcases Finset.mem_insert.1 hu with rfl | hup
      · intro hmem
        exact hksub hmem (Finset.mem_image.2 ⟨v, Finset.mem_filter.2 ⟨hv, huv.symm⟩, rfl⟩)
      · exact p.hvalid u hup v hv huv
    · refine ⟨fun _ _ hpq ⟨n, hn⟩ ↦ ⟨n, hpq.2 hn⟩, fun p ↦ ?_⟩
      let n : ℕ := (p.openIdx.image Prod.fst).sup id + 1
      have hne : ∀ u ∈ p.openIdx, u.1 ≠ n := fun u hu hEq ↦ by
        have hle : u.1 ≤ (p.openIdx.image Prod.fst).sup id :=
          Finset.le_sup (f := id) (Finset.mem_image_of_mem Prod.fst hu)
        omega
      refine ⟨⟨p.openIdx, insert (q, n) p.avoid, fun u hu v hv huv ↦ ?_⟩,
        ⟨n, Finset.mem_insert_self _ _⟩, subset_rfl, Finset.subset_insert _ _⟩
      rcases Finset.mem_insert.1 hv with rfl | hvp
      · exact (hne u hu huv).elim
      · exact p.hvalid u hu v hvp huv
  have hlt : Cardinal.aleph 1 < 𝔠 :=
    lt_of_le_of_ne Cardinal.aleph_one_le_continuum hnotCH.symm
  have h𝒟_lt : #𝒟 < 𝔠 := by
    have hS : #S ≤ Cardinal.aleph 1 := (Cardinal.mk_le_mk_of_subset hSQ).trans hQ
    have hQS : #(Q \ S : Set (ℕ → Bool)) ≤ Cardinal.aleph 1 :=
      (Cardinal.mk_le_mk_of_subset sdiff_subset).trans hQ
    have h1 : #((↥S × ℕ) ⊕ ↥(Q \ S)) ≤ Cardinal.aleph 1 := by
      have hEq : #((↥S × ℕ) ⊕ ↥(Q \ S)) = #S * ℵ₀ + #(Q \ S : Set (ℕ → Bool)) := by
        simp [Cardinal.mk_sum, Cardinal.mk_prod]
      rw [hEq]
      have ha1 : ℵ₀ ≤ Cardinal.aleph 1 := Cardinal.aleph0_lt_aleph_one.le
      calc #S * ℵ₀ + #(Q \ S : Set (ℕ → Bool))
          ≤ Cardinal.aleph 1 * Cardinal.aleph 1 + Cardinal.aleph 1 :=
            add_le_add (mul_le_mul' hS ha1) hQS
        _ = Cardinal.aleph 1 + Cardinal.aleph 1 := by rw [Cardinal.mul_eq_self ha1]
        _ = Cardinal.aleph 1 := Cardinal.add_eq_self ha1
    exact ((Cardinal.mk_range_le).trans h1).trans_lt hlt
  obtain ⟨G, hGfilt, hGmeet⟩ := hMA #𝒟 h𝒟_lt (CantorQSetCond Q S)
    (cantorQSetCond_sigmaCentred Q S) 𝒟 h𝒟 le_rfl
  let U : ℕ → Set (ℕ → Bool) :=
    fun n ↦ ⋃ s ∈ {s : List Bool | ∃ p ∈ G, (n, s) ∈ p.openIdx}, cyl s
  refine ⟨U, fun n ↦ isOpen_biUnion fun s _ ↦ isOpen_cyl s, ?_⟩
  ext x
  simp only [mem_inter_iff, mem_iInter]
  constructor
  · intro hxS
    refine ⟨hSQ hxS, fun n ↦ ?_⟩
    obtain ⟨p, hpG, s, hs, hxq⟩ := hGmeet (Din ⟨x, hxS⟩ n) ⟨Sum.inl (⟨x, hxS⟩, n), rfl⟩
    exact mem_iUnion₂.2 ⟨s, ⟨p, hpG, hs⟩, hxq⟩
  · rintro ⟨hxQ, hxU⟩
    by_contra hxnotS
    obtain ⟨p, hpG, n, hn⟩ := hGmeet (Dout ⟨x, hxQ, hxnotS⟩) ⟨Sum.inr ⟨x, hxQ, hxnotS⟩, rfl⟩
    obtain ⟨s, ⟨q, hqG, hs⟩, hxs⟩ := mem_iUnion₂.1 (hxU n)
    obtain ⟨r, -, hpr, hqr⟩ := hGfilt.2.1 p hpG q hqG
    exact r.hvalid (n, s) (hqr.1 hs) (⟨x, hxQ, hxnotS⟩, n) (hpr.2 hn) rfl hxs

/-- Under `MA(σ-centred) ∧ ¬CH`, every subset of `Q ⊆ (ℕ → Bool)` of cardinality at most `ℵ₁` is
a relative `F_σ` in `Q`. -/
theorem exists_fSigma_cantor_of_maSigmaCentred_not_ch
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    {Q S : Set (ℕ → Bool)} (hQ : #Q ≤ Cardinal.aleph 1) (hSQ : S ⊆ Q) :
    ∃ F : ℕ → Set (ℕ → Bool), (∀ n, IsClosed (F n)) ∧ S = ⋃ n, F n ∩ Q := by
  obtain ⟨G, hGo, hEq⟩ := exists_gDelta_cantor_of_maSigmaCentred_not_ch hMA hnotCH hQ
    (sdiff_subset : Q \ S ⊆ Q)
  refine ⟨fun n ↦ (G n)ᶜ, fun n ↦ (hGo n).isClosed_compl, ?_⟩
  ext x
  simp only [mem_iUnion, mem_inter_iff, mem_compl_iff]
  constructor
  · intro hxS
    have hxnot : x ∉ Q \ S := fun h ↦ h.2 hxS
    rw [hEq] at hxnot
    have hnotall : ¬∀ n, x ∈ G n := fun hall ↦ hxnot ⟨hSQ hxS, mem_iInter.2 hall⟩
    push Not at hnotall
    obtain ⟨n, hn⟩ := hnotall
    exact ⟨n, hn, hSQ hxS⟩
  · rintro ⟨n, hxn, hxQ⟩
    by_contra hxnotS
    have hmem : x ∈ Q ∩ ⋂ k, G k := hEq ▸ ⟨hxQ, hxnotS⟩
    exact hxn (mem_iInter.1 hmem.2 n)

/-- Existence of a subset `Q ⊆ (ℕ → Bool)` of cardinality `ℵ₁`. -/
theorem exists_cantor_subset_aleph_one :
    ∃ Q : Set (ℕ → Bool), #Q = Cardinal.aleph 1 := by
  have hmk : #(ℕ → Bool) = 𝔠 := by
    simp [Cardinal.mk_pi, Cardinal.prod_const]
  have hle : #(Cardinal.aleph 1).out ≤ #(ℕ → Bool) := by
    rw [Cardinal.mk_out, hmk]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  refine ⟨range e, ?_⟩
  rw [Cardinal.mk_range_eq e e.injective, Cardinal.mk_out]

/-- A fixed subset `cantorQ ⊆ (ℕ → Bool)` of cardinality `ℵ₁`. -/
def cantorQ : Set (ℕ → Bool) :=
  Classical.choose exists_cantor_subset_aleph_one

theorem cantorQ_card : #cantorQ = Cardinal.aleph 1 :=
  Classical.choose_spec exists_cantor_subset_aleph_one

theorem cantorQ_uncountable : ¬cantorQ.Countable := by
  intro hcnt
  have hle : #cantorQ ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.2 hcnt
  rw [cantorQ_card] at hle
  exact not_le_of_gt Cardinal.aleph0_lt_aleph_one hle

end SilverCantorQSet

/-! ## Section 2: General complete-normality and paracompactness helpers -/

section GeneralHelpers

/-- Countable-union separation lemma: if `A` and `B` are each covered by countably many open sets
whose closures avoid the other set, then `A` and `B` are separated by disjoint open sets. -/
theorem separated_of_countable_open_covers {Y : Type*} [TopologicalSpace Y]
    {A B : Set Y} {U V : ℕ → Set Y}
    (hUo : ∀ n, IsOpen (U n)) (hVo : ∀ n, IsOpen (V n))
    (hAcov : A ⊆ ⋃ n, U n) (hBcov : B ⊆ ⋃ n, V n)
    (hUB : ∀ n, Disjoint (closure (U n)) B) (hVA : ∀ n, Disjoint (closure (V n)) A) :
    ∃ G H : Set Y, IsOpen G ∧ IsOpen H ∧ A ⊆ G ∧ B ⊆ H ∧ Disjoint G H := by
  let G : Set Y := ⋃ n : ℕ, U n \ ⋃ k ≤ n, closure (V k)
  let H : Set Y := ⋃ n : ℕ, V n \ ⋃ k ≤ n, closure (U k)
  refine ⟨G, H, ?_, ?_, ?_, ?_, ?_⟩
  · refine isOpen_iUnion fun n ↦ (hUo n).sdiff ?_
    exact isClosed_biUnion_finset (s := Finset.range (n + 1)) (f := fun k ↦ closure (V k))
      (fun _ _ ↦ isClosed_closure) |> fun h ↦ by
        convert h using 1; ext x; simp
  · refine isOpen_iUnion fun n ↦ (hVo n).sdiff ?_
    exact isClosed_biUnion_finset (s := Finset.range (n + 1)) (f := fun k ↦ closure (U k))
      (fun _ _ ↦ isClosed_closure) |> fun h ↦ by
        convert h using 1; ext x; simp
  · intro a ha
    obtain ⟨n, han⟩ := mem_iUnion.1 (hAcov ha)
    refine mem_iUnion.2 ⟨n, han, fun hmem ↦ ?_⟩
    obtain ⟨k, _, hak⟩ := mem_iUnion₂.1 hmem
    exact disjoint_left.1 (hVA k) hak ha
  · intro b hb
    obtain ⟨n, hbn⟩ := mem_iUnion.1 (hBcov hb)
    refine mem_iUnion.2 ⟨n, hbn, fun hmem ↦ ?_⟩
    obtain ⟨k, _, hbk⟩ := mem_iUnion₂.1 hmem
    exact disjoint_left.1 (hUB k) hbk hb
  · rw [disjoint_left]
    intro z hzG hzH
    obtain ⟨n, hznU, hznNotV⟩ := mem_iUnion.1 hzG
    obtain ⟨m, hzmV, hzmNotU⟩ := mem_iUnion.1 hzH
    rcases le_total m n with hmn | hnm
    · exact hznNotV (mem_iUnion₂.2 ⟨m, hmn, subset_closure hzmV⟩)
    · exact hzmNotU (mem_iUnion₂.2 ⟨n, hnm, subset_closure hznU⟩)

/-- The one-point compactification of any weakly locally compact, Hausdorff, completely normal
space is completely normal. -/
theorem completelyNormalSpace_onePoint_of_locallyCompact_t2 {X : Type*} [TopologicalSpace X]
    [T2Space X] [WeaklyLocallyCompactSpace X] [CompletelyNormalSpace X] :
    CompletelyNormalSpace (OnePoint X) := by
  have : T2Space (OnePoint X) := t2Space_onePoint
  have : RegularSpace (OnePoint X) := inferInstance
  have hsep_fin : ∀ {A B : Set (OnePoint X)},
      Disjoint (closure A) B → Disjoint A (closure B) →
      (∞ : OnePoint X) ∉ A → (∞ : OnePoint X) ∉ B →
      ∃ U V : Set (OnePoint X), IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
    intro A B hAB hBA hinfA hinfB
    let A₀ : Set X := ((↑) : X → OnePoint X) ⁻¹' A
    let B₀ : Set X := ((↑) : X → OnePoint X) ⁻¹' B
    have hAB₀ : Disjoint (closure A₀) B₀ := by
      rw [OnePoint.isOpenEmbedding_coe.isInducing.closure_eq_preimage_closure_image]
      have himg : ((↑) : X → OnePoint X) '' A₀ = A := by
        ext z
        cases z with
        | infty => simp [hinfA]
        | coe x => simp [A₀]
      rw [himg]
      exact hAB.preimage _
    have hBA₀ : Disjoint A₀ (closure B₀) := by
      rw [OnePoint.isOpenEmbedding_coe.isInducing.closure_eq_preimage_closure_image]
      have himg : ((↑) : X → OnePoint X) '' B₀ = B := by
        ext z
        cases z with
        | infty => simp [hinfB]
        | coe x => simp [B₀]
      rw [himg]
      exact hBA.preimage _
    obtain ⟨U₀, V₀, hU₀, hV₀, hAU₀, hBV₀, hUV₀⟩ :=
      separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hAB₀ hBA₀)
    refine ⟨(↑) '' U₀, (↑) '' V₀,
      OnePoint.isOpenEmbedding_coe.isOpenMap _ hU₀,
      OnePoint.isOpenEmbedding_coe.isOpenMap _ hV₀, ?_, ?_,
      disjoint_image_of_injective OnePoint.coe_injective hUV₀⟩
    · intro z hzA
      cases z with
      | infty => exact (hinfA hzA).elim
      | coe x => exact ⟨x, hAU₀ hzA, rfl⟩
    · intro z hzB
      cases z with
      | infty => exact (hinfB hzB).elim
      | coe x => exact ⟨x, hBV₀ hzB, rfl⟩
  refine ⟨fun A B hAB hBA ↦ separatedNhds_iff_disjoint.1 ?_⟩
  by_cases hinfA : (∞ : OnePoint X) ∈ A
  · have hinfNotB : (∞ : OnePoint X) ∉ closure B := disjoint_left.1 hBA hinfA
    obtain ⟨K, hKnhds, hKc, hKB⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hinfNotB)
    obtain ⟨W, hWK, hWo, hinfW⟩ := mem_nhds_iff.1 hKnhds
    have hWcl : closure W ⊆ (closure B)ᶜ := (closure_minimal hWK hKc).trans hKB
    have hA'B : Disjoint (closure (A \ {∞})) B :=
      hAB.mono_left (closure_mono sdiff_subset)
    have hBA' : Disjoint (A \ {∞}) (closure B) :=
      hBA.mono_left sdiff_subset
    obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
      hsep_fin hA'B hBA' (fun h ↦ h.2 rfl) (fun h ↦ hinfNotB (subset_closure h))
    refine ⟨U ∪ W, V ∩ (closure W)ᶜ, hUo.union hWo, hVo.inter isClosed_closure.isOpen_compl,
      ?_, ?_, ?_⟩
    · intro z hzA
      by_cases hz : z = ∞
      · exact Or.inr (hz ▸ hinfW)
      · exact Or.inl (hAU ⟨hzA, hz⟩)
    · intro z hzB
      exact ⟨hBV hzB, fun hzW ↦ hWcl hzW (subset_closure hzB)⟩
    · rw [disjoint_left]
      rintro z (hzU | hzW) ⟨hzV, hzNotW⟩
      · exact disjoint_left.1 hUV hzU hzV
      · exact hzNotW (subset_closure hzW)
  · by_cases hinfB : (∞ : OnePoint X) ∈ B
    · have hinfNotA : (∞ : OnePoint X) ∉ closure A := disjoint_right.1 hAB hinfB
      obtain ⟨K, hKnhds, hKc, hKA⟩ :=
        exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hinfNotA)
      obtain ⟨W, hWK, hWo, hinfW⟩ := mem_nhds_iff.1 hKnhds
      have hWcl : closure W ⊆ (closure A)ᶜ := (closure_minimal hWK hKc).trans hKA
      have hAB' : Disjoint (closure A) (B \ {∞}) :=
        hAB.mono_right sdiff_subset
      have hB'A : Disjoint A (closure (B \ {∞})) :=
        hBA.mono_right (closure_mono sdiff_subset)
      obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
        hsep_fin hAB' hB'A hinfA (fun h ↦ h.2 rfl)
      refine ⟨U ∩ (closure W)ᶜ, V ∪ W, hUo.inter isClosed_closure.isOpen_compl, hVo.union hWo,
        ?_, ?_, ?_⟩
      · intro z hzA
        exact ⟨hAU hzA, fun hzW ↦ hWcl hzW (subset_closure hzA)⟩
      · intro z hzB
        by_cases hz : z = ∞
        · exact Or.inr (hz ▸ hinfW)
        · exact Or.inl (hBV ⟨hzB, hz⟩)
      · rw [disjoint_left]
        rintro z ⟨hzU, hzNotW⟩ (hzV | hzW)
        · exact disjoint_left.1 hUV hzU hzV
        · exact hzNotW (subset_closure hzW)
    · exact hsep_fin hAB hBA hinfA hinfB

/-- Every closed discrete subset of a separable paracompact space is countable (ZFC). -/
theorem countable_of_closed_discrete_of_separable_paracompact {Y : Type*} [TopologicalSpace Y]
    [SeparableSpace Y] [ParacompactSpace Y] {L : Set Y} (hLc : IsClosed L)
    (hLdisc : DiscreteTopology L) : L.Countable := by
  classical
  have hopen : ∀ p : L, ∃ U : Set Y, IsOpen U ∧ U ∩ L = {p.val} := fun p ↦ by
    have h1 : IsOpen ({p} : Set L) := isOpen_discrete {p}
    rw [isOpen_induced_iff] at h1
    obtain ⟨U, hUo, hUL⟩ := h1
    refine ⟨U, hUo, ?_⟩
    ext x
    simp only [mem_inter_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hxU, hxL⟩
      have : (⟨x, hxL⟩ : L) ∈ Subtype.val ⁻¹' U := hxU
      rw [hUL] at this
      exact congrArg Subtype.val this
    · rintro rfl
      have : p ∈ Subtype.val ⁻¹' U := by rw [hUL]; exact rfl
      exact ⟨this, p.property⟩
  choose U hUo hUeq using hopen
  let ι := Option L
  let cov : ι → Set Y := fun
    | Option.none => Lᶜ
    | Option.some p => U p
  have hcov_open : ∀ i, IsOpen (cov i) := fun
    | Option.none => hLc.isOpen_compl
    | Option.some p => hUo p
  have hcov_univ : (⋃ i, cov i) = Set.univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y ∈ L
    · refine mem_iUnion.2 ⟨Option.some ⟨y, hy⟩, ?_⟩
      have : y ∈ U ⟨y, hy⟩ ∩ L := by rw [hUeq ⟨y, hy⟩]; exact rfl
      exact this.1
    · exact mem_iUnion.2 ⟨Option.none, hy⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := precise_refinement cov hcov_open hcov_univ
  have hV_nonempty : ∀ p : L, (V (Option.some p)).Nonempty := fun p ↦ by
    have hp : p.val ∈ ⋃ i, V i := hVcov.symm ▸ mem_univ p.val
    obtain ⟨i, hi⟩ := mem_iUnion.1 hp
    cases i with
    | none => exact (hVref Option.none hi p.property).elim
    | some q =>
      have hq : p.val ∈ U q ∩ L := ⟨hVref (Option.some q) hi, p.property⟩
      rw [hUeq q] at hq
      have hpq : q = p := Subtype.ext hq.symm
      exact ⟨p.val, hpq ▸ hi⟩
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense Y
  have hpick : ∀ p : L, ∃ d : D, d.val ∈ V (Option.some p) := fun p ↦ by
    obtain ⟨y, hyV, hyD⟩ :=
      hDdense.inter_open_nonempty (V (Option.some p)) (hVo (Option.some p)) (hV_nonempty p)
    exact ⟨⟨y, hyD⟩, hyV⟩
  choose φ hφ using hpick
  have hfib_fin : ∀ d : D, {p : L | φ p = d}.Finite := fun d ↦ by
    obtain ⟨W, hWnhds, hWfin⟩ := hVlf d.val
    have hsub : {p : L | φ p = d} ⊆ {p : L | (V (Option.some p) ∩ W).Nonempty} := fun p hp ↦
      ⟨d.val, hp ▸ hφ p, mem_of_mem_nhds hWnhds⟩
    have hfin' : {p : L | (V (Option.some p) ∩ W).Nonempty}.Finite :=
      hWfin.preimage (Option.some_injective L).injOn
    exact hfin'.subset hsub
  have : Countable D := hDcnt.to_subtype
  have hLall : (Set.univ : Set L) = ⋃ d : D, {p : L | φ p = d} := by
    ext p; simp
  have hcnt : (Set.univ : Set L).Countable :=
    hLall ▸ countable_iUnion fun d ↦ (hfib_fin d).countable
  exact countable_coe_iff.1 (countable_univ_iff.1 hcnt)

end GeneralHelpers

/-! ## Section 3: The Mrówka–Cantor-tree space `MrowkaQSet Q` -/

/-- The locally compact Mrówka–Cantor-tree space `Ψ(A_Q)` with isolated tree nodes `node s`
(`s : List Bool`) and branch tips `tip q` (`q : ↥Q`) approached by `node (branchPrefix q.val n)`. -/
inductive MrowkaQSet (Q : Set (ℕ → Bool)) : Type
  /-- An isolated node of the binary tree `2^{<ω}`. -/
  | node (s : List Bool) : MrowkaQSet Q
  /-- A branch tip indexed by `q ∈ Q`. -/
  | tip (q : ↥Q) : MrowkaQSet Q

namespace MrowkaQSet

variable {Q : Set (ℕ → Bool)}

/-- Equivalence between `MrowkaQSet Q` and `List Bool ⊕ ↥Q`. -/
def equivSum : MrowkaQSet Q ≃ List Bool ⊕ ↥Q where
  toFun
    | node s => Sum.inl s
    | tip q => Sum.inr q
  invFun
    | Sum.inl s => node s
    | Sum.inr q => tip q
  left_inv
    | node _ => rfl
    | tip _ => rfl
  right_inv
    | Sum.inl _ => rfl
    | Sum.inr _ => rfl

/-- Basic clopen compact neighbourhood of `tip q` in `MrowkaQSet Q` at tail index `k`. -/
def basicNbhd (q : ↥Q) (k : ℕ) : Set (MrowkaQSet Q) :=
  {tip q} ∪ {x : MrowkaQSet Q | ∃ n ≥ k, x = node (branchPrefix q.val n)}

lemma mem_basicNbhd_tip_iff (q q' : ↥Q) (k : ℕ) :
    tip q' ∈ basicNbhd q k ↔ q' = q := by
  simp [basicNbhd]

lemma mem_basicNbhd_node_iff (q : ↥Q) (k : ℕ) (s : List Bool) :
    node s ∈ basicNbhd q k ↔ ∃ n ≥ k, s = branchPrefix q.val n := by
  simp [basicNbhd]

lemma self_mem_basicNbhd (q : ↥Q) (k : ℕ) : tip q ∈ basicNbhd q k :=
  Or.inl rfl

lemma basicNbhd_anti (q : ↥Q) {k₁ k₂ : ℕ} (h : k₁ ≤ k₂) :
    basicNbhd q k₂ ⊆ basicNbhd q k₁ := by
  rintro x (rfl | ⟨n, hn, rfl⟩)
  · exact Or.inl rfl
  · exact Or.inr ⟨n, h.trans hn, rfl⟩

lemma disjoint_basicNbhd_of_ne {q₁ q₂ : ↥Q} (hne : q₁ ≠ q₂) :
    ∃ N : ℕ, Disjoint (basicNbhd q₁ N) (basicNbhd q₂ N) := by
  have hval : q₁.val ≠ q₂.val := fun h ↦ hne (Subtype.ext h)
  have hex : ∃ i : ℕ, q₁.val i ≠ q₂.val i := by
    by_contra hall
    push Not at hall
    exact hval (funext hall)
  obtain ⟨i, hi⟩ := hex
  refine ⟨i + 1, disjoint_left.2 fun x hx₁ hx₂ ↦ ?_⟩
  cases x with
  | tip q' =>
    rw [mem_basicNbhd_tip_iff] at hx₁ hx₂
    exact hne (hx₁.symm.trans hx₂)
  | node s =>
    rw [mem_basicNbhd_node_iff] at hx₁ hx₂
    obtain ⟨n₁, hn₁, rfl⟩ := hx₁
    obtain ⟨n₂, _, hEq⟩ := hx₂
    have heq' := (branchPrefix_eq_iff _ _ _ _).1 hEq
    exact hi (heq'.2 i (Nat.lt_of_succ_le hn₁))

instance instTopologicalSpace : TopologicalSpace (MrowkaQSet Q) where
  IsOpen U := ∀ q : ↥Q, tip q ∈ U → ∃ k : ℕ, basicNbhd q k ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV := fun q ⟨hqU, hqV⟩ ↦ by
    obtain ⟨k₁, hk₁⟩ := hU q hqU
    obtain ⟨k₂, hk₂⟩ := hV q hqV
    exact ⟨max k₁ k₂, subset_inter ((basicNbhd_anti q (le_max_left _ _)).trans hk₁)
      ((basicNbhd_anti q (le_max_right _ _)).trans hk₂)⟩
  isOpen_sUnion 𝒮 h𝒮 := fun q hq ↦ by
    obtain ⟨U, hU𝒮, hqU⟩ := mem_sUnion.1 hq
    obtain ⟨k, hk⟩ := h𝒮 U hU𝒮 q hqU
    exact ⟨k, hk.trans (subset_sUnion_of_mem hU𝒮)⟩

lemma isOpen_iff_forall_tip {U : Set (MrowkaQSet Q)} :
    IsOpen U ↔ ∀ q : ↥Q, tip q ∈ U → ∃ k : ℕ, basicNbhd q k ⊆ U := Iff.rfl

lemma isOpen_singleton_node (s : List Bool) : IsOpen ({node s} : Set (MrowkaQSet Q)) := by
  intro q hq
  simp at hq

lemma isOpen_basicNbhd (q : ↥Q) (k : ℕ) : IsOpen (basicNbhd q k) := by
  intro q' hq'
  rw [mem_basicNbhd_tip_iff] at hq'
  subst hq'
  exact ⟨k, Subset.rfl⟩

lemma isClosed_basicNbhd (q : ↥Q) (k : ℕ) : IsClosed (basicNbhd q k) := by
  rw [← isOpen_compl_iff]
  intro q' hq'
  have hne : q' ≠ q := fun h ↦ hq' (h ▸ self_mem_basicNbhd q k)
  obtain ⟨N, hdisj⟩ := disjoint_basicNbhd_of_ne hne
  refine ⟨max N k, fun x hx hxmem ↦ ?_⟩
  have hx1 : x ∈ basicNbhd q' N := basicNbhd_anti q' (le_max_left N k) hx
  cases x with
  | tip q'' =>
    rw [mem_basicNbhd_tip_iff] at hxmem
    exact disjoint_left.1 hdisj hx1 (hxmem ▸ self_mem_basicNbhd q N)
  | node s =>
    rw [mem_basicNbhd_node_iff] at hx hxmem
    obtain ⟨n₁, hn₁, rfl⟩ := hx
    obtain ⟨n₂, _, hEq⟩ := hxmem
    have hlen : n₁ = n₂ := (branchPrefix_eq_iff _ _ _ _).1 hEq |>.1
    have h1 : node (branchPrefix q'.val n₁) ∈ basicNbhd q' N :=
      (mem_basicNbhd_node_iff q' N _).2 ⟨n₁, (le_max_left N k).trans hn₁, rfl⟩
    have h2 : node (branchPrefix q'.val n₁) ∈ basicNbhd q N :=
      (mem_basicNbhd_node_iff q N _).2 ⟨n₂, hlen ▸ (le_max_left N k).trans hn₁, hEq⟩
    exact disjoint_left.1 hdisj h1 h2

lemma isClopen_basicNbhd (q : ↥Q) (k : ℕ) : IsClopen (basicNbhd q k) :=
  ⟨isClosed_basicNbhd q k, isOpen_basicNbhd q k⟩

lemma isClopen_singleton_node (s : List Bool) : IsClopen ({node s} : Set (MrowkaQSet Q)) := by
  refine ⟨?_, isOpen_singleton_node s⟩
  rw [← isOpen_compl_iff]
  intro q _
  refine ⟨s.length + 1, fun x hx hxs ↦ ?_⟩
  rcases hxs with rfl
  rw [mem_basicNbhd_node_iff] at hx
  obtain ⟨n, hn, hEq⟩ := hx
  have hlen : s.length = n := by
    have := congrArg List.length hEq
    simpa using this
  omega

lemma isCompact_basicNbhd (q : ↥Q) (k : ℕ) : IsCompact (basicNbhd q k) := by
  refine isCompact_iff_finite_subcover.2 fun {ι} U hUo hcov ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (self_mem_basicNbhd q k))
  obtain ⟨m, hm⟩ := (isOpen_iff_forall_tip.1 (hUo i₀)) q hi₀
  have hrem_cov : ∀ n : Fin m, ∃ j : ι,
      (k ≤ n.val → node (branchPrefix q.val n.val) ∈ U j) := fun n ↦ by
    by_cases hkn : k ≤ n.val
    · obtain ⟨j, hj⟩ := mem_iUnion.1 (hcov (Or.inr ⟨n.val, hkn, rfl⟩))
      exact ⟨j, fun _ ↦ hj⟩
    · exact ⟨i₀, fun h ↦ (hkn h).elim⟩
  choose j hj using hrem_cov
  classical
  refine ⟨insert i₀ (Finset.univ.image j), fun x hx ↦ ?_⟩
  rcases hx with rfl | ⟨n, hkn, rfl⟩
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  · by_cases hnm : m ≤ n
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hm (Or.inr ⟨n, hnm, rfl⟩)⟩
    · have hlt : n < m := not_le.1 hnm
      exact mem_iUnion₂.2 ⟨j ⟨n, hlt⟩,
        Finset.mem_insert_of_mem (Finset.mem_image_of_mem j (Finset.mem_univ _)),
        hj ⟨n, hlt⟩ hkn⟩

instance instT2Space : T2Space (MrowkaQSet Q) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | node s =>
    exact ⟨{node s}, ({node s})ᶜ, isOpen_singleton_node s,
      (isClopen_singleton_node s).isClosed.isOpen_compl, rfl, hxy.symm, disjoint_compl_right⟩
  | tip q =>
    cases y with
    | node s =>
      exact ⟨({node s})ᶜ, {node s}, (isClopen_singleton_node s).isClosed.isOpen_compl,
        isOpen_singleton_node s, hxy, rfl, disjoint_compl_left⟩
    | tip q' =>
      have hne : q ≠ q' := fun h ↦ hxy (congrArg tip h)
      obtain ⟨N, hdisj⟩ := disjoint_basicNbhd_of_ne hne
      exact ⟨basicNbhd q N, basicNbhd q' N, isOpen_basicNbhd q N, isOpen_basicNbhd q' N,
        self_mem_basicNbhd q N, self_mem_basicNbhd q' N, hdisj⟩

instance instWeaklyLocallyCompactSpace : WeaklyLocallyCompactSpace (MrowkaQSet Q) where
  exists_compact_mem_nhds x := by
    cases x with
    | node s => exact ⟨{node s}, isCompact_singleton, (isOpen_singleton_node s).mem_nhds rfl⟩
    | tip q =>
      exact ⟨basicNbhd q 0, isCompact_basicNbhd q 0,
        (isOpen_basicNbhd q 0).mem_nhds (self_mem_basicNbhd q 0)⟩

instance instZeroDimensionalSpace : ZeroDimensionalSpace (MrowkaQSet Q) := by
  refine zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.2 ?_
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hxU hUo ↦ ?_
  cases x with
  | node s =>
    exact ⟨{node s}, isClopen_singleton_node s, rfl, singleton_subset_iff.2 hxU⟩
  | tip q =>
    obtain ⟨k, hk⟩ := hUo q hxU
    exact ⟨basicNbhd q k, isClopen_basicNbhd q k, self_mem_basicNbhd q k, hk⟩

instance instFirstCountableTopology : FirstCountableTopology (MrowkaQSet Q) where
  nhds_generated_countable x := by
    cases x with
    | node s =>
      have h1 : 𝓝 (node s : MrowkaQSet Q) = pure (node s) :=
        le_antisymm (le_pure_iff.2 ((isOpen_singleton_node s).mem_nhds rfl)) (pure_le_nhds _)
      rw [h1]
      infer_instance
    | tip q =>
      have hbasis : (𝓝 (tip q : MrowkaQSet Q)).HasBasis (fun _ : ℕ ↦ True) (basicNbhd q) := by
        refine ⟨fun s ↦ ?_⟩
        constructor
        · intro hs
          obtain ⟨U, hUs, hUo, hqU⟩ := mem_nhds_iff.1 hs
          obtain ⟨k, hk⟩ := hUo q hqU
          exact ⟨k, trivial, hk.trans hUs⟩
        · rintro ⟨k, -, hks⟩
          exact mem_of_superset ((isOpen_basicNbhd q k).mem_nhds (self_mem_basicNbhd q k)) hks
      exact hbasis.isCountablyGenerated

instance instSeparableSpace : SeparableSpace (MrowkaQSet Q) := by
  refine ⟨⟨range (node : List Bool → MrowkaQSet Q), countable_range _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨x, hxU⟩ := hUne
  cases x with
  | node s => exact ⟨node s, hxU, ⟨s, rfl⟩⟩
  | tip q =>
    obtain ⟨k, hk⟩ := hUo q hxU
    exact ⟨node (branchPrefix q.val k), hk (Or.inr ⟨k, le_rfl, rfl⟩), ⟨_, rfl⟩⟩

instance instScatteredSpace : ScatteredSpace (MrowkaQSet Q) := by
  refine scatteredSpace_iff_exists_isolated.2 fun S hSne ↦ ?_
  by_cases hnode : ∃ s : List Bool, (node s : MrowkaQSet Q) ∈ S
  · obtain ⟨s, hsS⟩ := hnode
    refine ⟨node s, hsS, {node s}, (isOpen_singleton_node s).mem_nhds rfl, ?_⟩
    rintro x ⟨hx1, _⟩
    exact hx1
  · obtain ⟨x, hxS⟩ := hSne
    cases x with
    | node s => exact (hnode ⟨s, hxS⟩).elim
    | tip q =>
      refine ⟨tip q, hxS, basicNbhd q 0,
        (isOpen_basicNbhd q 0).mem_nhds (self_mem_basicNbhd q 0), ?_⟩
      rintro y ⟨hyNbhd, hyS⟩
      cases y with
      | node s => exact (hnode ⟨s, hyS⟩).elim
      | tip q' =>
        rw [mem_basicNbhd_tip_iff] at hyNbhd
        exact congrArg tip hyNbhd

/-- Under `MA(σ-centred) ∧ ¬CH`, `MrowkaQSet Q` is completely normal whenever `#Q ≤ ℵ₁`
(Heath–Silver normality lifted to all separated pairs via the countable-union separation lemma). -/
theorem completelyNormalSpace
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    (hQ : #Q ≤ Cardinal.aleph 1) :
    CompletelyNormalSpace (MrowkaQSet Q) := by
  classical
  have hcover : ∀ {A B : Set (MrowkaQSet Q)},
      Disjoint (closure A) B → Disjoint A (closure B) →
      ∃ U : ℕ → Set (MrowkaQSet Q),
        (∀ n, IsOpen (U n)) ∧ A ⊆ ⋃ n, U n ∧ ∀ n, Disjoint (closure (U n)) B := by
    intro A B hAB hBA
    let SA : Set (ℕ → Bool) := {r : ℕ → Bool | ∃ hr : r ∈ Q, (tip ⟨r, hr⟩ : MrowkaQSet Q) ∈ A}
    have hSAQ : SA ⊆ Q := fun _ ⟨hr, _⟩ ↦ hr
    obtain ⟨F, hFc, hSAeq⟩ := exists_fSigma_cantor_of_maSigmaCentred_not_ch hMA hnotCH hQ hSAQ
    have hchoose : ∀ q : ↥Q, ∃ k : ℕ, tip q ∈ A → Disjoint (basicNbhd q k) B := fun q ↦ by
      by_cases hqA : (tip q : MrowkaQSet Q) ∈ A
      · have hqNotB : (tip q : MrowkaQSet Q) ∉ closure B := disjoint_left.1 hBA hqA
        obtain ⟨k, hk⟩ := (isOpen_iff_forall_tip.1 isClosed_closure.isOpen_compl) q hqNotB
        refine ⟨k, fun _ ↦ disjoint_left.2 fun x hx hxB ↦ hk hx (subset_closure hxB)⟩
      · exact ⟨0, fun h ↦ (hqA h).elim⟩
    choose kQ hkQ using hchoose
    let U : ℕ → Set (MrowkaQSet Q) := fun
      | 0 => A ∩ range node
      | n + 1 => ⋃ q ∈ {q : ↥Q | tip q ∈ A ∧ q.val ∈ F n}, basicNbhd q (kQ q)
    refine ⟨U, ?_, ?_, ?_⟩
    · intro n
      cases n with
      | zero =>
        intro q ⟨_, ⟨s, hs⟩⟩
        exact absurd hs (by simp)
      | succ n =>
        exact isOpen_biUnion fun q _ ↦ isOpen_basicNbhd q (kQ q)
    · intro x hxA
      cases x with
      | node s =>
        exact mem_iUnion.2 ⟨0, hxA, ⟨s, rfl⟩⟩
      | tip q =>
        have hqSA : q.val ∈ SA := ⟨q.property, hxA⟩
        rw [hSAeq] at hqSA
        obtain ⟨n, hqn, _⟩ := mem_iUnion.1 hqSA
        exact mem_iUnion.2 ⟨n + 1, mem_iUnion₂.2 ⟨q, ⟨hxA, hqn⟩, self_mem_basicNbhd q (kQ q)⟩⟩
    · intro n
      cases n with
      | zero =>
        exact hAB.mono_left (closure_mono inter_subset_left)
      | succ n =>
        rw [disjoint_left]
        intro x hxcl hxB
        cases x with
        | node s =>
          have hmem : node s ∈ U (n + 1) := by
            obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.1 hxcl {node s} (isOpen_singleton_node s) rfl
            exact hy1 ▸ hy2
          obtain ⟨q, ⟨hqA, _⟩, hqmem⟩ := mem_iUnion₂.1 hmem
          exact disjoint_left.1 (hkQ q hqA) hqmem hxB
        | tip q' =>
          have hq'NotF : q'.val ∉ F n := by
            intro hq'F
            have hq'SA : q'.val ∈ SA := by
              rw [hSAeq]
              exact mem_iUnion.2 ⟨n, hq'F, q'.property⟩
            obtain ⟨hr, hq'A⟩ := hq'SA
            have hq'eq : (⟨q'.val, hr⟩ : ↥Q) = q' := Subtype.ext rfl
            rw [hq'eq] at hq'A
            exact disjoint_left.1 hBA hq'A (subset_closure hxB)
          obtain ⟨m, hm⟩ := exists_cyl_branchPrefix_subset (hFc n).isOpen_compl hq'NotF
          obtain ⟨y, hy1, hy2⟩ :=
            mem_closure_iff.1 hxcl (basicNbhd q' m) (isOpen_basicNbhd q' m)
              (self_mem_basicNbhd q' m)
          obtain ⟨q, ⟨hqA, hqF⟩, hqmem⟩ := mem_iUnion₂.1 hy2
          cases y with
          | tip q'' =>
            rw [mem_basicNbhd_tip_iff] at hy1 hqmem
            have hqq' : q = q' := hqmem.symm.trans hy1
            exact hq'NotF (hqq' ▸ hqF)
          | node s =>
            rw [mem_basicNbhd_node_iff] at hy1 hqmem
            obtain ⟨j, hj, rfl⟩ := hy1
            obtain ⟨l, _, hEq⟩ := hqmem
            have hpref : branchPrefix q'.val m = branchPrefix q.val m :=
              branchPrefix_eq_of_le hEq hj
            have hqcyl : q.val ∈ cyl (branchPrefix q'.val m) := by
              rw [mem_cyl_branchPrefix_iff]
              exact (branchPrefix_eq_iff _ _ _ _).1 hpref.symm |>.2
            exact hm hqcyl hqF
  refine ⟨fun A B hAB hBA ↦ separatedNhds_iff_disjoint.1 ?_⟩
  obtain ⟨U, hUo, hAcov, hUB⟩ := hcover hAB hBA
  obtain ⟨V, hVo, hBcov, hVA⟩ := hcover hBA.symm hAB.symm
  exact separated_of_countable_open_covers hUo hVo hAcov hBcov hUB hVA

/-- Every compact subset of `MrowkaQSet Q` is contained in a finite union of basic neighbourhoods
`basicNbhd q 0` plus finitely many isolated points `node s`. -/
lemma isCompact_subset_finset_union {K : Set (MrowkaQSet Q)} (hK : IsCompact K) :
    ∃ (F : Finset ↥Q) (R : Finset (List Bool)),
      K ⊆ (⋃ q ∈ F, basicNbhd q 0) ∪ (node '' (R : Set (List Bool))) := by
  classical
  let cov : MrowkaQSet Q → Set (MrowkaQSet Q) := fun
    | node s => {node s}
    | tip q => basicNbhd q 0
  have hcov_open : ∀ x, IsOpen (cov x) := fun
    | node s => isOpen_singleton_node s
    | tip q => isOpen_basicNbhd q 0
  have hcov : K ⊆ ⋃ x : MrowkaQSet Q, cov x := fun x _ ↦
    mem_iUnion.2 ⟨x, by cases x <;> simp [cov, self_mem_basicNbhd]⟩
  obtain ⟨T, hT⟩ := hK.elim_finite_subcover cov hcov_open hcov
  let F : Finset ↥Q := T.biUnion fun
    | node _ => ∅
    | tip q => {q}
  let R : Finset (List Bool) := T.biUnion fun
    | node s => {s}
    | tip _ => ∅
  refine ⟨F, R, fun x hxK ↦ ?_⟩
  obtain ⟨y, hyT, hxy⟩ := mem_iUnion₂.1 (hT hxK)
  cases y with
  | node s =>
    simp only [cov, mem_singleton_iff] at hxy
    subst hxy
    refine Or.inr ⟨s, ?_, rfl⟩
    exact Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨node s, hyT, Finset.mem_singleton_self s⟩)
  | tip q =>
    refine Or.inl (mem_iUnion₂.2 ⟨q, ?_, hxy⟩)
    exact Finset.mem_biUnion.2 ⟨tip q, hyT, Finset.mem_singleton_self q⟩

/-- `range tip` is a closed discrete subspace of `MrowkaQSet Q`. -/
lemma isClosed_range_tip : IsClosed (range (tip : ↥Q → MrowkaQSet Q)) := by
  rw [← isOpen_compl_iff]
  intro q hq
  exact (hq ⟨q, rfl⟩).elim

lemma discreteTopology_range_tip : DiscreteTopology (range (tip : ↥Q → MrowkaQSet Q)) := by
  refine discreteTopology_iff_forall_isOpen.2 fun S ↦ ?_
  have hEq : S = Subtype.val ⁻¹' (⋃ p ∈ S, basicNbhd (Classical.choose p.property) 0) := by
    ext p
    simp only [mem_preimage, mem_iUnion]
    constructor
    · intro hpS
      refine ⟨p, hpS, ?_⟩
      have hspec : tip (Classical.choose p.property) = p.val := Classical.choose_spec p.property
      exact Eq.subst (motive := fun x ↦ x ∈ basicNbhd (Classical.choose p.property) 0) hspec
        (self_mem_basicNbhd (Classical.choose p.property) 0)
    · rintro ⟨p', hp'S, hp'⟩
      obtain ⟨q, hq⟩ := p.property
      have hspec : tip (Classical.choose p'.property) = p'.val :=
        Classical.choose_spec p'.property
      rw [← hq, mem_basicNbhd_tip_iff] at hp'
      have hval : p.val = p'.val := by rw [← hq, hp', hspec]
      exact Subtype.ext hval ▸ hp'S
  rw [hEq]
  exact (isOpen_biUnion fun p _ ↦ isOpen_basicNbhd _ 0).preimage continuous_subtypeVal

theorem not_hereditarilySeparableSpace (hQ : ¬Q.Countable) :
    ¬HereditarilySeparableSpace (MrowkaQSet Q) := by
  intro hHS
  have : SeparableSpace (range (tip : ↥Q → MrowkaQSet Q)) := hHS.out _
  have : DiscreteTopology (range (tip : ↥Q → MrowkaQSet Q)) := discreteTopology_range_tip
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense (range (tip : ↥Q → MrowkaQSet Q))
  have hDall : D = Set.univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨y, hy1, hy2⟩ :=
      hDdense.inter_open_nonempty {p} (isOpen_discrete {p}) ⟨p, rfl⟩
    exact hy1 ▸ hy2
  have hcnt : Countable (range (tip : ↥Q → MrowkaQSet Q)) :=
    countable_univ_iff.1 (hDall ▸ hDcnt)
  have hQcnt : Countable ↥Q :=
    Function.Injective.countable (f := fun q : ↥Q ↦
      (⟨tip q, ⟨q, rfl⟩⟩ : range (tip : ↥Q → MrowkaQSet Q)))
      (fun _ _ h ↦ tip.inj (congrArg Subtype.val h))
  exact hQ (countable_coe_iff.1 hQcnt)

theorem not_paracompactSpace (hQ : ¬Q.Countable) : ¬ParacompactSpace (MrowkaQSet Q) := by
  intro _
  have hcnt : (range (tip : ↥Q → MrowkaQSet Q)).Countable :=
    countable_of_closed_discrete_of_separable_paracompact isClosed_range_tip
      discreteTopology_range_tip
  have : Countable (range (tip : ↥Q → MrowkaQSet Q)) := hcnt.to_subtype
  have hQcnt : Countable ↥Q :=
    Function.Injective.countable (f := fun q : ↥Q ↦
      (⟨tip q, ⟨q, rfl⟩⟩ : range (tip : ↥Q → MrowkaQSet Q)))
      (fun _ _ h ↦ tip.inj (congrArg Subtype.val h))
  exact hQ (countable_coe_iff.1 hQcnt)

/-- Under `MA(σ-centred) ∧ ¬CH`, `OnePoint (MrowkaQSet Q)` is Fréchet–Urysohn whenever `#Q ≤ ℵ₁`
(using `𝔭 = 𝔠 > ℵ₁` at the point at infinity). -/
theorem frechetUrysohnSpace_onePoint
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    (hQ : #Q ≤ Cardinal.aleph 1) :
    FrechetUrysohnSpace (OnePoint (MrowkaQSet Q)) := by
  classical
  refine ⟨fun A x hx ↦ ?_⟩
  cases x with
  | coe y =>
    have h1 : y ∈ closure (((↑) : MrowkaQSet Q → OnePoint (MrowkaQSet Q)) ⁻¹' A) := by
      rw [OnePoint.isOpenEmbedding_coe.isInducing.closure_eq_preimage_closure_image, mem_preimage]
      refine mem_closure_iff.2 fun U hUo hyU ↦ ?_
      have hUopen : IsOpen (((↑) : MrowkaQSet Q → OnePoint (MrowkaQSet Q)) ''
          (((↑) : MrowkaQSet Q → OnePoint (MrowkaQSet Q)) ⁻¹' U)) :=
        OnePoint.isOpenEmbedding_coe.isOpenMap _ (hUo.preimage OnePoint.continuous_coe)
      obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.1 hx _ hUopen ⟨y, hyU, rfl⟩
      rcases hz1 with ⟨w, hwU, rfl⟩
      exact ⟨(w : OnePoint (MrowkaQSet Q)), hwU, ⟨w, hz2, rfl⟩⟩
    obtain ⟨u, hu, huy⟩ := mem_closure_iff_seq_limit.1 h1
    exact ⟨fun n ↦ (u n : OnePoint (MrowkaQSet Q)), hu,
      (OnePoint.continuous_coe.tendsto y).comp huy⟩
  | infty =>
    by_cases hinfA : (∞ : OnePoint (MrowkaQSet Q)) ∈ A
    · exact ⟨fun _ ↦ ∞, fun _ ↦ hinfA, tendsto_const_nhds⟩
    let B : Set (MrowkaQSet Q) := ((↑) : MrowkaQSet Q → OnePoint (MrowkaQSet Q)) ⁻¹' A
    have hB_not_compact : ∀ K : Set (MrowkaQSet Q), IsClosed K → IsCompact K → ∃ a ∈ B, a ∉ K := by
      intro K hKc hKk
      have hnhd : ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint (MrowkaQSet Q))) ∈ 𝓝 ∞ :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKc, hKk⟩
      obtain ⟨z, hz1, hz2⟩ := mem_closure_iff_nhds.1 hx _ hnhd
      rcases hz1 with ⟨a, haK, rfl⟩ | rfl
      · exact ⟨a, hz2, haK⟩
      · exact (hinfA hz2).elim
    let SQ : Set ↥Q := {q : ↥Q | tip q ∈ B}
    by_cases hSQinf : SQ.Infinite
    · have : Infinite SQ := hSQinf.to_subtype
      let f : ℕ → ↥Q := fun n ↦ (Infinite.natEmbedding SQ n).val
      have hfinj : Injective f := Subtype.val_injective.comp (Infinite.natEmbedding SQ).injective
      have hfrange : ∀ n, f n ∈ SQ := fun n ↦ (Infinite.natEmbedding SQ n).property
      refine ⟨fun n ↦ ((tip (f n) : MrowkaQSet Q) : OnePoint (MrowkaQSet Q)),
        fun n ↦ hfrange n, OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_⟩
      obtain ⟨F, R, hKsub⟩ := isCompact_subset_finset_union hK.2
      have hbad : {n : ℕ | tip (f n) ∈ K}.Finite := by
        refine (F.finite_toSet.preimage hfinj.injOn).subset fun n hn ↦ ?_
        rcases hKsub hn with hF | ⟨s, _, hs⟩
        · obtain ⟨q, hqF, hqmem⟩ := mem_iUnion₂.1 hF
          rw [mem_basicNbhd_tip_iff] at hqmem
          exact Finset.mem_coe.2 (hqmem ▸ hqF)
        · exact absurd hs (by simp)
      refine Filter.eventually_atTop.2 ?_
      obtain ⟨N, hN⟩ := hbad.bddAbove
      refine ⟨N + 1, fun n hn ↦ Or.inl ⟨tip (f n), fun hmem ↦ ?_, rfl⟩⟩
      have hle : n ≤ N := hN hmem
      omega
    · have hSQfin : SQ.Finite := not_infinite.1 hSQinf
      let E : Set (List Bool) := {s : List Bool | node s ∈ B}
      let branch : ↥Q → Set (List Bool) := fun q ↦ range (branchPrefix q.val)
      have hE_diff_inf : ∀ F : Finset ↥Q, (E \ ⋃ q ∈ F, branch q).Infinite := by
        intro F
        by_contra hfin
        have hfin' : (E \ ⋃ q ∈ F, branch q).Finite := not_infinite.1 hfin
        let K : Set (MrowkaQSet Q) :=
          (⋃ q ∈ F ∪ hSQfin.toFinset, basicNbhd q 0) ∪ (node '' (E \ ⋃ q ∈ F, branch q))
        have hKc : IsClosed K := by
          refine (isClosed_biUnion_finset fun q _ ↦ isClosed_basicNbhd q 0).union ?_
          exact (hfin'.image node).isClosed
        have hKk : IsCompact K := by
          refine (Finset.isCompact_biUnion _ fun q _ ↦ isCompact_basicNbhd q 0).union ?_
          exact (hfin'.image node).isCompact
        obtain ⟨a, haB, haNotK⟩ := hB_not_compact K hKc hKk
        cases a with
        | tip q =>
          have hqSQ : q ∈ hSQfin.toFinset := hSQfin.mem_toFinset.2 haB
          exact haNotK (Or.inl (mem_iUnion₂.2 ⟨q, Finset.mem_union_right _ hqSQ,
            self_mem_basicNbhd q 0⟩))
        | node s =>
          by_cases hsBr : s ∈ ⋃ q ∈ F, branch q
          · obtain ⟨q, hqF, n, rfl⟩ := mem_iUnion₂.1 hsBr
            exact haNotK (Or.inl (mem_iUnion₂.2 ⟨q, Finset.mem_union_left _ hqF,
              Or.inr ⟨n, Nat.zero_le n, rfl⟩⟩))
          · exact haNotK (Or.inr ⟨s, ⟨haB, hsBr⟩, rfl⟩)
      have : Infinite (List Bool) := Infinite.of_injective (fun n : ℕ ↦ List.replicate n false)
        (fun n m h ↦ by simpa using congrArg List.length h)
      have hListCard : #(List Bool) = #ℕ := by
        rw [Cardinal.mk_nat]
        exact le_antisymm (Cardinal.mk_le_aleph0 (α := List Bool))
          (Cardinal.aleph0_le_mk (List Bool))
      let e : List Bool ≃ ℕ := Classical.choice (Cardinal.eq.1 hListCard)
      let ℱ : Set (Set ℕ) := insert (e '' E) (range (fun q : ↥Q ↦ e '' (E \ branch q)))
      have hSFIP : CardinalCharacteristics.HasSFIP ℱ := by
        intro G hG
        let F : Finset ↥Q := G.biUnion fun X ↦
          if h : ∃ q : ↥Q, e '' (E \ branch q) = X then {Classical.choose h} else ∅
        have hsub : e '' (E \ ⋃ q ∈ F, branch q) ⊆ ⋂ X ∈ G, X := by
          rintro _ ⟨s, ⟨hsE, hsNot⟩, rfl⟩
          refine mem_iInter₂.2 fun X hXG ↦ ?_
          rcases hG hXG with rfl | ⟨q, rfl⟩
          · exact ⟨s, hsE, rfl⟩
          · have hex : ∃ q' : ↥Q, e '' (E \ branch q') = e '' (E \ branch q) := ⟨q, rfl⟩
            let q' : ↥Q := Classical.choose hex
            have hq'eq : e '' (E \ branch q') = e '' (E \ branch q) := Classical.choose_spec hex
            have hq'F : q' ∈ F := Finset.mem_biUnion.2 ⟨e '' (E \ branch q), hXG, by
              rw [dite_eq_left_of_eq_true (eq_true hex)]; exact Finset.mem_singleton_self q'⟩
            have hsNot' : s ∉ branch q' := fun h ↦ hsNot (mem_iUnion₂.2 ⟨q', hq'F, h⟩)
            dsimp only
            rw [← hq'eq]
            exact ⟨s, ⟨hsE, hsNot'⟩, rfl⟩
        exact ((hE_diff_inf F).image e.injective.injOn).mono hsub
      have hcard_lt : #ℱ < CardinalCharacteristics.pseudoIntersectionNumber := by
        rw [SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred hMA]
        have hlt : Cardinal.aleph 1 < 𝔠 :=
          lt_of_le_of_ne Cardinal.aleph_one_le_continuum hnotCH.symm
        have hℱ_le : #ℱ ≤ Cardinal.aleph 1 := by
          have h1 : #ℱ ≤ 1 + #(range (fun q : ↥Q ↦ e '' (E \ branch q))) := by
            have h := Cardinal.mk_union_le ({e '' E} : Set (Set ℕ))
              (range (fun q : ↥Q ↦ e '' (E \ branch q)))
            simpa [ℱ, union_singleton, Cardinal.mk_singleton] using h
          have h2 : #(range (fun q : ↥Q ↦ e '' (E \ branch q))) ≤ Cardinal.aleph 1 :=
            Cardinal.mk_range_le.trans hQ
          have h3 : (1 : Cardinal.{0}) ≤ Cardinal.aleph 1 :=
            Cardinal.one_le_aleph0.trans Cardinal.aleph0_lt_aleph_one.le
          exact h1.trans (Cardinal.add_le_of_le Cardinal.aleph0_lt_aleph_one.le h3 h2)
        exact hℱ_le.trans_lt hlt
      have hPI : CardinalCharacteristics.HasPseudoIntersection ℱ := by
        by_contra hno
        exact not_lt_of_ge (CardinalCharacteristics.pseudoIntersectionNumber_le_of_witness
          hSFIP hno) hcard_lt
      obtain ⟨P, hPinf, hPsub⟩ := hPI
      have hPEfin : (P \ (e '' E)).Finite := hPsub (e '' E) (mem_insert _ _)
      let P' : Set ℕ := P ∩ (e '' E)
      have hP'inf : P'.Infinite := by
        intro hfin
        have hPeq : P = P' ∪ (P \ (e '' E)) := (inter_union_sdiff P (e '' E)).symm
        exact hPinf (hPeq ▸ hfin.union hPEfin)
      have : Infinite P' := hP'inf.to_subtype
      let g : ℕ → ℕ := fun n ↦ (Infinite.natEmbedding P' n).val
      have hginj : Injective g := Subtype.val_injective.comp (Infinite.natEmbedding P').injective
      have hgrange : ∀ n, g n ∈ P' := fun n ↦ (Infinite.natEmbedding P' n).property
      refine ⟨fun n ↦ ((node (e.symm (g n)) : MrowkaQSet Q) : OnePoint (MrowkaQSet Q)),
        fun n ↦ ?_, OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_⟩
      · have hgE : g n ∈ e '' E := (hgrange n).2
        obtain ⟨s, hsE, hsg⟩ := hgE
        have hsA : ((node s : MrowkaQSet Q) : OnePoint (MrowkaQSet Q)) ∈ A := hsE
        simpa [← hsg] using hsA
      · obtain ⟨F, R, hKsub⟩ := isCompact_subset_finset_union hK.2
        have hbad : {n : ℕ | node (e.symm (g n)) ∈ K}.Finite := by
          have hRfin : {n : ℕ | e.symm (g n) ∈ R}.Finite := by
            have hinj' : Injective (fun n ↦ e.symm (g n)) := e.symm.injective.comp hginj
            exact R.finite_toSet.preimage hinj'.injOn
          have hFfin : ∀ q ∈ F, {n : ℕ | e.symm (g n) ∈ branch q}.Finite := fun q _ ↦ by
            have hPfin : (P \ (e '' (E \ branch q))).Finite :=
              hPsub _ (mem_insert_of_mem _ ⟨q, rfl⟩)
            refine (hPfin.preimage hginj.injOn).subset fun n hn ↦ ?_
            refine ⟨(hgrange n).1, ?_⟩
            rintro ⟨s, ⟨_, hsNot⟩, hsg⟩
            have hseq : s = e.symm (g n) := by simp [← hsg]
            exact hsNot (hseq ▸ hn)
          refine (hRfin.union (F.finite_toSet.biUnion hFfin)).subset fun n hn ↦ ?_
          rcases hKsub hn with hF | ⟨s, hsR, hsEq⟩
          · obtain ⟨q, hqF, hqmem⟩ := mem_iUnion₂.1 hF
            rw [mem_basicNbhd_node_iff] at hqmem
            obtain ⟨k, _, hkEq⟩ := hqmem
            exact Or.inr (mem_iUnion₂.2 ⟨q, Finset.mem_coe.2 hqF, ⟨k, hkEq.symm⟩⟩)
          · exact Or.inl (by change e.symm (g n) ∈ R; rw [← node.inj hsEq]; exact hsR)
        refine Filter.eventually_atTop.2 ?_
        obtain ⟨N, hN⟩ := hbad.bddAbove
        refine ⟨N + 1, fun n hn ↦ Or.inl ⟨node (e.symm (g n)), fun hmem ↦ ?_, rfl⟩⟩
        have hle : n ≤ N := hN hmem
        omega

end MrowkaQSet

end TopologyByExample.MrowkaQSetConstruction

/-! ## Section 4: `TopologyByExample.MrowkaQSetCompact.Space` (Bucket 03 Row 5) -/

namespace TopologyByExample.MrowkaQSetCompact

open TopologyByExample.MrowkaQSetConstruction

/-- The one-point compactification `α(Ψ(A_Q))` of the Mrówka–Cantor-tree space on a `Q`-set
`cantorQ ⊆ (ℕ → Bool)` of cardinality `ℵ₁`, under `MA(σ-centred) ∧ ¬CH`. -/
def Space (_hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (_hNCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) : Type :=
  OnePoint (MrowkaQSet cantorQ)

variable {hMA : SetTheory.MartinsAxiomSigmaCentredFull}
  {hNCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1}

instance instTopologicalSpace : TopologicalSpace (Space hMA hNCH) :=
  inferInstanceAs (TopologicalSpace (OnePoint (MrowkaQSet cantorQ)))

instance instCompactSpace : CompactSpace (Space hMA hNCH) :=
  inferInstanceAs (CompactSpace (OnePoint (MrowkaQSet cantorQ)))

instance instT2Space : T2Space (Space hMA hNCH) :=
  t2Space_onePoint (X := MrowkaQSet cantorQ)

instance instSeparableSpace : SeparableSpace (Space hMA hNCH) :=
  inferInstanceAs (SeparableSpace (OnePoint (MrowkaQSet cantorQ)))

instance instScatteredSpace : ScatteredSpace (Space hMA hNCH) :=
  scatteredSpace_onePoint_iff.2 (MrowkaQSet.instScatteredSpace (Q := cantorQ))

instance instZeroDimensionalSpace : ZeroDimensionalSpace (Space hMA hNCH) :=
  zeroDimensionalSpace_onePoint (X := MrowkaQSet cantorQ)

instance instCompletelyNormalSpace : CompletelyNormalSpace (Space hMA hNCH) := by
  have : CompletelyNormalSpace (MrowkaQSet cantorQ) :=
    MrowkaQSet.completelyNormalSpace hMA hNCH cantorQ_card.le
  exact completelyNormalSpace_onePoint_of_locallyCompact_t2 (X := MrowkaQSet cantorQ)

instance instFrechetUrysohnSpace : FrechetUrysohnSpace (Space hMA hNCH) :=
  MrowkaQSet.frechetUrysohnSpace_onePoint hMA hNCH cantorQ_card.le

theorem nonempty : Nonempty (Space hMA hNCH) :=
  ⟨(∞ : OnePoint (MrowkaQSet cantorQ))⟩

theorem nontrivial : Nontrivial (Space hMA hNCH) :=
  ⟨(∞ : OnePoint (MrowkaQSet cantorQ)),
    ((MrowkaQSet.node [] : MrowkaQSet cantorQ) : OnePoint (MrowkaQSet cantorQ)),
    (OnePoint.coe_ne_infty _).symm⟩

theorem cardinalityAtMostContinuum : CardinalityAtMostContinuum (Space hMA hNCH) := by
  change #(OnePoint (MrowkaQSet cantorQ)) ≤ 𝔠
  rw [CompactHausdorff.onePoint_cardinalityAtMostContinuum_iff]
  rw [Cardinal.mk_congr (MrowkaQSet.equivSum (Q := cantorQ)), Cardinal.mk_sum]
  have h1 : #(List Bool) ≤ 𝔠 :=
    (Cardinal.mk_le_aleph0 (α := List Bool)).trans Cardinal.aleph0_lt_continuum.le
  have h2 : #cantorQ ≤ 𝔠 := cantorQ_card.le.trans Cardinal.aleph_one_le_continuum
  simpa using Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le h1 h2

instance instWeightAtMostContinuum : WeightAtMostContinuum (Space hMA hNCH) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum (hMA := hMA) (hNCH := hNCH))

theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace (Space hMA hNCH) := by
  intro hHS
  exact MrowkaQSet.not_hereditarilySeparableSpace cantorQ_uncountable
    (CompactHausdorff.onePoint_hereditarilySeparable_iff.1 hHS)

theorem not_firstCountableTopology : ¬FirstCountableTopology (Space hMA hNCH) := by
  intro _
  have : Countable (OnePoint (MrowkaQSet cantorQ)) :=
    CompactHausdorff.compact_t2_scattered_firstCountable_countable (X := Space hMA hNCH)
  have hQcnt : Countable ↥cantorQ :=
    Function.Injective.countable
      (f := fun q : ↥cantorQ ↦
        (OnePoint.some (MrowkaQSet.tip q) : OnePoint (MrowkaQSet cantorQ)))
      (OnePoint.coe_injective.comp fun _ _ h ↦ MrowkaQSet.tip.inj h)
  exact cantorQ_uncountable (countable_coe_iff.1 hQcnt)

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace (Space hMA hNCH) := fun _ ↦
  not_firstCountableTopology (hMA := hMA) (hNCH := hNCH)
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace (Space hMA hNCH) := by
  intro hHP
  have : ParacompactSpace (range ((↑) : MrowkaQSet cantorQ → OnePoint (MrowkaQSet cantorQ))) :=
    hHP.out _
  have hhomeo : MrowkaQSet cantorQ ≃ₜ
      range ((↑) : MrowkaQSet cantorQ → OnePoint (MrowkaQSet cantorQ)) :=
    OnePoint.isOpenEmbedding_coe.isEmbedding.toHomeomorph
  exact MrowkaQSet.not_paracompactSpace cantorQ_uncountable
    ((Homeomorph.paracompactSpace_iff hhomeo).2 inferInstance)

end TopologyByExample.MrowkaQSetCompact

end

end _Consolidated_003
