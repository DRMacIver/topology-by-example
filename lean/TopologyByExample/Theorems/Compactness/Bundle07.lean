/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Topology.ContinuousMap.Bounded.Basic
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.MetricSpace.Kuratowski
public import Mathlib.Topology.Order.LeftRightNhds
import Mathlib.Topology.PartitionOfUnity
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.ShrinkingLemma
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.General.Bundle19
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle01
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle12
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
public import TopologyByExample.Spaces.General.Bundle23
import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle05
public import TopologyByExample.Theorems.Compactness.Bundle06
import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle18
import all TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.Polish.Bundle13
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle04

/-!
# `TopologyByExample.Theorems.Compactness.Bundle07`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.LiphamCompactAndT2Harvest
section _Consolidated_001

/-!
# Lipham-space profile harvest: compact and `T₂ ∧ ¬Regular` ZFC families

Completes the remaining 19-property Lipham coordinates in ZFC for:

1. `CompactUltrafilterDoubledCantor` (`compact ∧ ¬locally-connected`):
   separable, not first-countable, not Baire, has a countable dispersion set, not homogeneous,
   and not countable dense homogeneous.
2. `UltrafilterCorkscrewTree B` (instantiated at `UltrafilterCorkscrewTreeNonUrysohn`,
   `t2 ∧ ¬regular`):
   has a countable dispersion set, not first-countable, not separable, not Lindelöf, not Baire,
   and (for `B = NonUrysohn`) not homogeneous.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace OnePoint
open TopologyByExample.UltrafilterCorkscrew
open TopologyByExample.UltrafilterCorkscrew.HalfCorkscrew

namespace TopologyByExample

/-! ### Part 1: `CompactUltrafilterDoubledCantor` -/

namespace CompactUltrafilterDoubledCantor

private theorem isOpen_range_nat : IsOpen (range nat) := by
  rw [isOpen_iff]
  refine ⟨fun _ ↦ ?_, (fun ⟨_, h⟩ ↦ by cases h), ?_, (fun _ ⟨_, h⟩ ↦ by cases h)⟩
  · have : {n : ℕ | nat n ∈ range nat} = univ := by ext n; simp
    rw [this]; exact Filter.univ_mem
  · have : base ⁻¹' range nat = ∅ := by ext c; simp
    rw [this]; exact isOpen_empty

private theorem isOpen_range_base : IsOpen (range base) := by
  rw [isOpen_iff]
  refine ⟨(fun ⟨_, _, h⟩ ↦ by cases h), (fun ⟨_, h⟩ ↦ by cases h), ?_,
    (fun _ ⟨_, h⟩ ↦ by cases h)⟩
  have : base ⁻¹' range base = univ := by ext c; simp
  rw [this]; exact isOpen_univ

private theorem isOpenEmbedding_base : IsOpenEmbedding base := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_base
    (fun _ _ h ↦ base.inj h) ?_
  intro W hWo
  rw [isOpen_iff]
  refine ⟨(fun ⟨_, _, _, h⟩ ↦ by cases h), (fun ⟨_, _, h⟩ ↦ by cases h), ?_,
    (fun _ ⟨_, _, h⟩ ↦ by cases h)⟩
  rwa [preimage_image_eq _ (fun _ _ h ↦ base.inj h)]

/-- `CompactUltrafilterDoubledCantor` is separable. -/
theorem separableSpace : SeparableSpace CompactUltrafilterDoubledCantor := by
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense (ℕ → Bool)
  refine ⟨⟨range nat ∪ base '' D, (countable_range nat).union (hDcnt.image base), ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  cases x with
  | nat n => exact ⟨nat n, hxU, Or.inl ⟨n, rfl⟩⟩
  | infty =>
    have hcof : ({n : ℕ | nat n ∈ U}ᶜ : Set ℕ).Finite := hUo.2.1 hxU
    obtain ⟨n, hn⟩ := hcof.infinite_compl.nonempty
    exact ⟨nat n, by simpa using hn, Or.inl ⟨n, rfl⟩⟩
  | base c =>
    obtain ⟨d, hdD, hdb⟩ := hDdense.exists_mem_open hUo.2.2.1 ⟨c, hxU⟩
    exact ⟨base d, hdb, Or.inr ⟨d, hdD, rfl⟩⟩
  | dup c =>
    obtain ⟨_, _, _, _, _, hu⟩ := hUo.2.2.2 c hxU
    obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hu
    exact ⟨nat n, hn, Or.inl ⟨n, rfl⟩⟩

/-- `CompactUltrafilterDoubledCantor` is not first-countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology CompactUltrafilterDoubledCantor := by
  intro hfc
  obtain ⟨U, hUbasis⟩ := exists_antitone_basis (𝓝 (nat 0))
  have hmem (k : ℕ) : {n : ℕ | nat n ∈ U k} ∈ (hyperfilter ℕ : Filter ℕ) := by
    obtain ⟨V, hVU, hVo, h0V⟩ := mem_nhds_iff.mp (hUbasis.mem k)
    exact Filter.mem_of_superset (hVo.1 ⟨0, h0V⟩) fun n hn ↦ hVU hn
  have hinf (k : ℕ) : {n : ℕ | nat n ∈ U k}.Infinite := by
    intro hfin
    have hcompl : ({n : ℕ | nat n ∈ U k}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
      hyperfilter_le_cofinite (mem_cofinite.mpr (by simpa using hfin))
    obtain ⟨n, hn1, hn2⟩ := Filter.nonempty_of_mem (Filter.inter_mem (hmem k) hcompl)
    exact hn2 hn1
  have hchoose : ∃ a : ℕ → ℕ, (∀ k, nat (a k) ∈ U k) ∧ (∀ k, a k ≠ 0) ∧ StrictMono a := by
    have h0 : ({n : ℕ | nat n ∈ U 0} \ {0}).Nonempty :=
      ((hinf 0).sdiff (finite_singleton 0)).nonempty
    let seq : (k : ℕ) → {n : ℕ // nat n ∈ U k ∧ n ≠ 0} := fun k ↦
      Nat.recOn (motive := fun m ↦ {n : ℕ // nat n ∈ U m ∧ n ≠ 0}) k
        ⟨h0.choose, h0.choose_spec.1, h0.choose_spec.2⟩
        (fun m prev ↦
          let h := ((hinf (m + 1)).sdiff (finite_Iic prev.val)).nonempty
          ⟨h.choose, h.choose_spec.1, by
            have : ¬ h.choose ≤ prev.val := h.choose_spec.2
            omega⟩)
    have hgt : ∀ k, (seq k).val < (seq (k + 1)).val := fun k ↦ by
      have hnot := (((hinf (k + 1)).sdiff (finite_Iic (seq k).val)).nonempty).choose_spec.2
      simp only [mem_Iic, not_le] at hnot
      exact hnot
    exact ⟨fun k ↦ (seq k).val, fun k ↦ (seq k).property.1, fun k ↦ (seq k).property.2,
      strictMono_nat_of_lt_succ hgt⟩
  obtain ⟨a, haU, ha0, haMono⟩ := hchoose
  let A₀ : Set ℕ := range (fun k ↦ a (2 * k))
  let A₁ : Set ℕ := range (fun k ↦ a (2 * k + 1))
  have hdisj : Disjoint A₀ A₁ := by
    rw [disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    have := haMono.injective hj
    omega
  have hT : ∃ T : Set ℕ, T ∈ (hyperfilter ℕ : Filter ℕ) ∧
      (∀ k, a (2 * k) ∉ T ∨ a (2 * k + 1) ∉ T) := by
    rcases Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) A₀ with hA₀ | hA₀c
    · refine ⟨A₁ᶜ, Filter.mem_of_superset hA₀ (disjoint_left.mp hdisj),
        fun k ↦ Or.inr fun hk ↦ hk ⟨k, rfl⟩⟩
    · exact ⟨A₀ᶜ, hA₀c, fun k ↦ Or.inl fun hk ↦ hk ⟨k, rfl⟩⟩
  obtain ⟨T, hTmem, hTmiss⟩ := hT
  let W : Set CompactUltrafilterDoubledCantor := nat '' (T ∪ {0})
  have hWo : IsOpen W := by
    rw [isOpen_iff]
    refine ⟨fun _ ↦ ?_, (fun ⟨_, _, h⟩ ↦ by cases h), ?_, (fun _ ⟨_, _, h⟩ ↦ by cases h)⟩
    · have : {n : ℕ | nat n ∈ W} = T ∪ {0} := by ext n; simp [W]
      rw [this]
      exact Filter.mem_of_superset hTmem subset_union_left
    · have : base ⁻¹' W = ∅ := by ext c; simp [W]
      rw [this]; exact isOpen_empty
  have hWnhds : W ∈ 𝓝 (nat 0) := hWo.mem_nhds ⟨0, Or.inr rfl, rfl⟩
  obtain ⟨k, hksub⟩ := hUbasis.mem_iff.mp hWnhds
  rcases hTmiss k with hmiss | hmiss
  · have hmemW : nat (a (2 * k)) ∈ W :=
      hksub (hUbasis.antitone (by omega : k ≤ 2 * k) (haU (2 * k)))
    rcases hmemW with ⟨n, hnT | hn0, hneq⟩
    · exact hmiss (nat.inj hneq ▸ hnT)
    · exact ha0 (2 * k) (nat.inj hneq ▸ hn0)
  · have hmemW : nat (a (2 * k + 1)) ∈ W :=
      hksub (hUbasis.antitone (by omega : k ≤ 2 * k + 1) (haU (2 * k + 1)))
    rcases hmemW with ⟨n, hnT | hn0, hneq⟩
    · exact hmiss (nat.inj hneq ▸ hnT)
    · exact ha0 (2 * k + 1) (nat.inj hneq ▸ hn0)

/-- `CompactUltrafilterDoubledCantor` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace CompactUltrafilterDoubledCantor := by
  intro hb
  have hopen (m : ℕ) : IsOpen ({nat m}ᶜ : Set CompactUltrafilterDoubledCantor) :=
    isClosed_singleton.isOpen_compl
  have hdense (m : ℕ) : Dense ({nat m}ᶜ : Set CompactUltrafilterDoubledCantor) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    by_cases hx : x = nat m
    · subst hx
      have hUmem := hUo.1 ⟨m, hxU⟩
      have hne : ({m}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
        hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
      obtain ⟨k, hkU, hkm⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUmem hne)
      exact ⟨nat k, hkU, fun h ↦ hkm (nat.inj h)⟩
    · exact ⟨x, hxU, hx⟩
  have hbd := hb.baire_property (fun m : ℕ ↦ ({nat m}ᶜ : Set CompactUltrafilterDoubledCantor))
    hopen hdense
  obtain ⟨x, hxinter, hxnat⟩ := hbd.exists_mem_open isOpen_range_nat ⟨nat 0, 0, rfl⟩
  obtain ⟨m, rfl⟩ := hxnat
  exact (mem_iInter.mp hxinter m) rfl

/-- `CompactUltrafilterDoubledCantor` has a countable dispersion set (`{infty} ∪ range nat`). -/
theorem hasCountableDispersionSet : HasCountableDispersionSet CompactUltrafilterDoubledCantor := by
  let D : Set CompactUltrafilterDoubledCantor := {infty} ∪ range nat
  refine ⟨D, (countable_singleton infty).union (countable_range nat), ?_⟩
  intro S hSD hSconn
  let proj : (Dᶜ : Set CompactUltrafilterDoubledCantor) → (ℕ → Bool) := fun x ↦
    match hx : x.val with
    | .base c => c
    | .dup c => c
    | .infty => absurd (Or.inl hx) x.property
    | .nat n => absurd (Or.inr ⟨n, hx.symm⟩) x.property
  have hproj : Continuous proj := by
    rw [continuous_def]
    intro W hWo
    let U : Set CompactUltrafilterDoubledCantor := base '' W ∪ dup '' W ∪ range nat
    have hUo : IsOpen U := by
      rw [isOpen_iff]
      refine ⟨fun _ ↦ ?_, fun hinf ↦ ?_, ?_, fun c hc ↦ ?_⟩
      · have : {n : ℕ | nat n ∈ U} = univ := by ext n; simp [U]
        rw [this]; exact Filter.univ_mem
      · rcases hinf with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨_, h⟩ <;> cases h
      · have : base ⁻¹' U = W := by
          ext c
          simp only [mem_preimage, U, mem_union, mem_image, mem_range]
          constructor
          · rintro ((⟨c', hc', h⟩ | ⟨_, _, h⟩) | ⟨_, h⟩)
            · exact base.inj h ▸ hc'
            · cases h
            · cases h
          · intro hc; exact Or.inl (Or.inl ⟨c, hc, rfl⟩)
        rwa [this]
      · have hcW : c ∈ W := by
          rcases hc with (⟨_, _, h⟩ | ⟨c', hc', h⟩) | ⟨_, h⟩
          · cases h
          · exact dup.inj h ▸ hc'
          · cases h
        refine ⟨W, hWo, hcW, fun c' hc' ↦ Or.inl (Or.inr ⟨c', hc', rfl⟩),
          fun c' hc' _ ↦ Or.inl (Or.inl ⟨c', hc', rfl⟩), ?_⟩
        have : {n : ℕ | nat n ∈ U} = univ := by ext n; simp [U]
        rw [this]; exact Filter.univ_mem
    have hpre : proj ⁻¹' W = Subtype.val ⁻¹' U := by
      ext ⟨x, hx⟩
      cases x with
      | infty => exact (hx (Or.inl rfl)).elim
      | nat n => exact (hx (Or.inr ⟨n, rfl⟩)).elim
      | base c =>
        simp only [mem_preimage, proj, U, mem_union, mem_image, mem_range]
        constructor
        · intro hc; exact Or.inl (Or.inl ⟨c, hc, rfl⟩)
        · rintro ((⟨c', hc', h⟩ | ⟨_, _, h⟩) | ⟨_, h⟩)
          · exact base.inj h ▸ hc'
          · cases h
          · cases h
      | dup c =>
        simp only [mem_preimage, proj, U, mem_union, mem_image, mem_range]
        constructor
        · intro hc; exact Or.inl (Or.inr ⟨c, hc, rfl⟩)
        · rintro ((⟨_, _, h⟩ | ⟨c', hc', h⟩) | ⟨_, h⟩)
          · cases h
          · exact dup.inj h ▸ hc'
          · cases h
    rw [hpre]
    exact hUo.preimage continuous_subtypeVal
  have hSsub :
      IsPreconnected (Subtype.val ⁻¹' S : Set (Dᶜ : Set CompactUltrafilterDoubledCantor)) := by
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image,
      Subtype.image_preimage_coe, inter_eq_right.mpr hSD]
    exact hSconn
  intro x hx y hy
  have hpeq : ∀ z (hz : z ∈ S), proj ⟨z, hSD hz⟩ = proj ⟨x, hSD hx⟩ := fun z hz ↦
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
      (hSsub.image proj hproj.continuousOn) ⟨⟨z, hSD hz⟩, hz, rfl⟩ ⟨⟨x, hSD hx⟩, hx, rfl⟩
  let c₀ : ℕ → Bool := proj ⟨x, hSD hx⟩
  let U : Set CompactUltrafilterDoubledCantor := range base
  let V : Set CompactUltrafilterDoubledCantor := {base c₀}ᶜ
  have hUo : IsOpen U := isOpen_range_base
  have hVo : IsOpen V := isClosed_singleton.isOpen_compl
  have hScov : S ⊆ U ∪ V := fun z _ ↦ by
    by_cases hz : z = base c₀
    · exact Or.inl ⟨c₀, hz.symm⟩
    · exact Or.inr hz
  have hdisj : ¬(S ∩ (U ∩ V)).Nonempty := by
    rintro ⟨z, hzS, ⟨c, hc⟩, hne⟩
    have hpc : proj ⟨z, hSD hzS⟩ = c := by subst hc; rfl
    have hceq : c = c₀ := hpc.symm.trans (hpeq z hzS)
    exact hne (hc.symm.trans (congrArg base hceq))
  have hcases : (∀ z ∈ S, z = base c₀) ∨ (∀ z ∈ S, z = dup c₀) := by
    by_cases hU : (S ∩ U).Nonempty
    · left
      intro z hzS
      by_contra hne
      exact hdisj (hSconn U V hUo hVo hScov hU ⟨z, hzS, hne⟩)
    · right
      intro z hzS
      have hznotU : z ∉ U := fun hzU ↦ hU ⟨z, hzS, hzU⟩
      have hpc : proj ⟨z, hSD hzS⟩ = c₀ := hpeq z hzS
      cases hzv : z with
      | infty => exact (hSD hzS (Or.inl hzv)).elim
      | nat n => exact (hSD hzS (Or.inr ⟨n, hzv.symm⟩)).elim
      | base c => exact (hznotU ⟨c, hzv.symm⟩).elim
      | dup c =>
        have hceq : c = c₀ := by
          rw [← hpc]
          have : proj ⟨dup c, hzv ▸ hSD hzS⟩ = c := rfl
          simpa [hzv] using this.symm
        exact congrArg dup hceq
  rcases hcases with hbase | hdup
  · exact (hbase x hx).trans (hbase y hy).symm
  · exact (hdup x hx).trans (hdup y hy).symm

private theorem not_t2_of_nat_pair {U : Set CompactUltrafilterDoubledCantor} (hUo : IsOpen U)
    {n m : ℕ} (hnU : nat n ∈ U) (hmU : nat m ∈ U) (hnm : n ≠ m) : ¬T2Space U := by
  intro hT2
  obtain ⟨V₁, V₂, hV₁o, hV₂o, hnV₁, hmV₂, hdisj⟩ :=
    @t2_separation _ _ hT2 ⟨nat n, hnU⟩ ⟨nat m, hmU⟩
      (fun h ↦ hnm (nat.inj (congrArg Subtype.val h)))
  obtain ⟨W₁, hW₁o, rfl⟩ := isOpen_induced_iff.mp hV₁o
  obtain ⟨W₂, hW₂o, rfl⟩ := isOpen_induced_iff.mp hV₂o
  have h1 : {k : ℕ | nat k ∈ U ∩ W₁} ∈ (hyperfilter ℕ : Filter ℕ) :=
    (hUo.inter hW₁o).1 ⟨n, hnU, hnV₁⟩
  have h2 : {k : ℕ | nat k ∈ U ∩ W₂} ∈ (hyperfilter ℕ : Filter ℕ) :=
    (hUo.inter hW₂o).1 ⟨m, hmU, hmV₂⟩
  obtain ⟨k, ⟨hkU, hkW₁⟩, ⟨_, hkW₂⟩⟩ := Filter.nonempty_of_mem (Filter.inter_mem h1 h2)
  exact disjoint_left.mp hdisj (show (⟨nat k, hkU⟩ : U) ∈ Subtype.val ⁻¹' W₁ from hkW₁) hkW₂

private theorem hasT2Nbhd_iff (x : CompactUltrafilterDoubledCantor) :
    (∃ U : Set CompactUltrafilterDoubledCantor, IsOpen U ∧ x ∈ U ∧ T2Space U) ↔
      x ∈ range base := by
  constructor
  · rintro ⟨U, hUo, hxU, hT2⟩
    cases x with
    | base c => exact ⟨c, rfl⟩
    | nat n =>
      have hUmem := hUo.1 ⟨n, hxU⟩
      have hne : ({n}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
        hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
      obtain ⟨m, hmU, hmn⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUmem hne)
      exact (not_t2_of_nat_pair hUo hxU hmU (Ne.symm hmn) hT2).elim
    | infty =>
      have hinf : ({n : ℕ | nat n ∉ U}ᶜ : Set ℕ).Infinite := (hUo.2.1 hxU).infinite_compl
      obtain ⟨n, hnU⟩ := hinf.nonempty
      obtain ⟨m, hmU, hmn⟩ := (hinf.sdiff (finite_singleton n)).nonempty
      exact (not_t2_of_nat_pair hUo (by simpa using hnU) (by simpa using hmU)
        (Ne.symm hmn) hT2).elim
    | dup c =>
      obtain ⟨_, _, _, _, _, hu⟩ := hUo.2.2.2 c hxU
      obtain ⟨n, hnU⟩ := Filter.nonempty_of_mem hu
      have hne : ({n}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
        hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
      obtain ⟨m, hmU, hmn⟩ := Filter.nonempty_of_mem (Filter.inter_mem hu hne)
      exact (not_t2_of_nat_pair hUo hnU hmU (Ne.symm hmn) hT2).elim
  · rintro ⟨c, rfl⟩
    refine ⟨range base, isOpen_range_base, ⟨c, rfl⟩, ?_⟩
    exact T2Space.of_injective_continuous
      isOpenEmbedding_base.isEmbedding.toHomeomorph.symm.injective
      isOpenEmbedding_base.isEmbedding.toHomeomorph.symm.continuous

/-- `CompactUltrafilterDoubledCantor` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace CompactUltrafilterDoubledCantor := by
  intro hhom
  obtain ⟨e, he⟩ := hhom.out (base (fun _ ↦ false)) (nat 0)
  obtain ⟨U, hUo, hmem, hT2⟩ := (hasT2Nbhd_iff (base (fun _ ↦ false))).mpr ⟨fun _ ↦ false, rfl⟩
  have h2 : ∃ V, IsOpen V ∧ nat 0 ∈ V ∧ T2Space V := by
    refine ⟨e '' U, e.isOpenMap U hUo, he ▸ ⟨_, hmem, rfl⟩, ?_⟩
    let : T2Space U := hT2
    let f : (e '' U : Set _) → U := fun y ↦ ⟨e.symm y.val, by
      obtain ⟨x, hxU, hxe⟩ := y.property
      simpa [← hxe] using hxU⟩
    exact T2Space.of_injective_continuous (f := f)
      (fun a b hab ↦ Subtype.ext (e.symm.injective (congrArg Subtype.val hab)))
      ((e.symm.continuous.comp continuous_subtypeVal).subtype_mk _)
  obtain ⟨_, h⟩ := (hasT2Nbhd_iff (nat 0)).mp h2
  cases h

private theorem closure_range_base :
    closure (range base) = range base ∪ range dup := by
  ext x
  rw [mem_closure_iff]
  cases x with
  | base c =>
    simp only [mem_union, mem_range, exists_apply_eq_apply, true_or, iff_true]
    exact fun o _ ho ↦ ⟨base c, ho, c, rfl⟩
  | dup c =>
    simp only [mem_union, mem_range, exists_apply_eq_apply, or_true, iff_true]
    intro o ho hco
    obtain ⟨W, hWo, hcW, _, hbase, _⟩ := ho.2.2.2 c hco
    obtain ⟨I, V, hVo, hsub⟩ := isOpen_pi_iff.mp hWo c hcW
    let N : ℕ := I.sup id + 1
    have hN : N ∉ I := fun h ↦ by
      have hle : N ≤ I.sup id := Finset.le_sup (f := id) h
      simp only [N] at hle
      omega
    let c' : ℕ → Bool := Function.update c N (!c N)
    have hc'W : c' ∈ W := hsub fun i hi ↦ by
      have hiN : i ≠ N := fun h ↦ hN (h ▸ hi)
      simpa [c', hiN] using (hVo i hi).2
    have hne : c' ≠ c := fun h ↦ by have := congrFun h N; simp [c'] at this
    exact ⟨base c', hbase c' hc'W hne, c', rfl⟩
  | infty =>
    simp only [mem_union, mem_range, reduceCtorEq, exists_false, or_self, iff_false, not_forall]
    refine ⟨{infty} ∪ range nat, ?_, Or.inl rfl, ?_⟩
    · rw [isOpen_iff]
      refine ⟨fun _ ↦ ?_, fun _ ↦ ?_, ?_, fun _ h ↦ ?_⟩
      · have : {n : ℕ | nat n ∈ ({infty} ∪ range nat : Set _)} = univ := by ext n; simp
        rw [this]; exact Filter.univ_mem
      · have : {n : ℕ | nat n ∉ ({infty} ∪ range nat : Set _)} = ∅ := by ext n; simp
        rw [this]; exact finite_empty
      · have : base ⁻¹' ({infty} ∪ range nat : Set _) = ∅ := by ext c; simp
        rw [this]; exact isOpen_empty
      · rcases h with h | ⟨_, h⟩ <;> cases h
    · rintro ⟨_, (h1 | ⟨_, h1⟩), ⟨_, h2⟩⟩ <;> rw [← h2] at h1 <;> cases h1
  | nat n =>
    simp only [mem_union, mem_range, reduceCtorEq, exists_false, or_self, iff_false, not_forall]
    refine ⟨range nat, isOpen_range_nat, ⟨n, rfl⟩, ?_⟩
    rintro ⟨_, ⟨_, h1⟩, ⟨_, h2⟩⟩
    rw [← h2] at h1; cases h1

/-- `CompactUltrafilterDoubledCantor` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace CompactUltrafilterDoubledCantor := by
  intro hcdh
  obtain ⟨Q, hQcnt, hQdense⟩ := TopologicalSpace.exists_countable_dense (ℕ → Bool)
  let D₁ : Set CompactUltrafilterDoubledCantor := range nat ∪ base '' Q
  let D₂ : Set CompactUltrafilterDoubledCantor := D₁ ∪ {dup (fun _ ↦ false)}
  have hD₁cnt : D₁.Countable := (countable_range nat).union (hQcnt.image base)
  have hD₂cnt : D₂.Countable := hD₁cnt.union (countable_singleton _)
  have hD₁dense : Dense D₁ := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    cases x with
    | nat n => exact ⟨nat n, hxU, Or.inl ⟨n, rfl⟩⟩
    | infty =>
      have hcof : ({n : ℕ | nat n ∈ U}ᶜ : Set ℕ).Finite := hUo.2.1 hxU
      obtain ⟨n, hn⟩ := hcof.infinite_compl.nonempty
      exact ⟨nat n, by simpa using hn, Or.inl ⟨n, rfl⟩⟩
    | base c =>
      obtain ⟨q, hqQ, hqb⟩ := hQdense.exists_mem_open hUo.2.2.1 ⟨c, hxU⟩
      exact ⟨base q, hqb, Or.inr ⟨q, hqQ, rfl⟩⟩
    | dup c =>
      obtain ⟨_, _, _, _, _, hu⟩ := hUo.2.2.2 c hxU
      obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hu
      exact ⟨nat n, hn, Or.inl ⟨n, rfl⟩⟩
  have hD₂dense : Dense D₂ := hD₁dense.mono subset_union_left
  obtain ⟨e, he⟩ := hcdh.out D₁ D₂ hD₁cnt hD₁dense hD₂cnt hD₂dense
  have he_base : e '' range base = range base := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      obtain ⟨U, hUo, hxU, hT2⟩ := (hasT2Nbhd_iff x).mpr hx
      refine (hasT2Nbhd_iff (e x)).mp ⟨e '' U, e.isOpenMap U hUo, ⟨x, hxU, rfl⟩, ?_⟩
      let : T2Space U := hT2
      let f : (e '' U : Set _) → U := fun z ↦ ⟨e.symm z.val, by
        obtain ⟨a, haU, hae⟩ := z.property; simpa [← hae] using haU⟩
      exact T2Space.of_injective_continuous (f := f)
        (fun a b hab ↦ Subtype.ext (e.symm.injective (congrArg Subtype.val hab)))
        ((e.symm.continuous.comp continuous_subtypeVal).subtype_mk _)
    · intro hy
      refine ⟨e.symm y, ?_, e.apply_symm_apply y⟩
      obtain ⟨U, hUo, hyU, hT2⟩ := (hasT2Nbhd_iff y).mpr hy
      refine (hasT2Nbhd_iff (e.symm y)).mp ⟨e.symm '' U, e.symm.isOpenMap U hUo, ⟨y, hyU, rfl⟩, ?_⟩
      let : T2Space U := hT2
      let f : (e.symm '' U : Set _) → U := fun z ↦ ⟨e z.val, by
        obtain ⟨a, haU, hae⟩ := z.property; simpa [← hae] using haU⟩
      exact T2Space.of_injective_continuous (f := f)
        (fun a b hab ↦ Subtype.ext (e.injective (congrArg Subtype.val hab)))
        ((e.continuous.comp continuous_subtypeVal).subtype_mk _)
  have he_dup : e '' range dup = range dup := by
    have hcl : e '' closure (range base) = closure (range base) := by
      rw [Homeomorph.image_closure, he_base]
    have hdiff : e '' (closure (range base) \ range base) =
        closure (range base) \ range base := by
      rw [image_sdiff e.injective, hcl, he_base]
    have hset : closure (range base) \ range base = range dup := by
      rw [closure_range_base]
      ext x
      simp only [Set.mem_sdiff, mem_range]
      constructor
      · rintro ⟨⟨c, rfl⟩ | ⟨c, rfl⟩, hnot⟩
        · exact (hnot ⟨c, rfl⟩).elim
        · exact ⟨c, rfl⟩
      · rintro ⟨c, rfl⟩
        exact ⟨Or.inr ⟨c, rfl⟩, fun ⟨_, h⟩ ↦ by cases h⟩
    rwa [hset] at hdiff
  have hmem : dup (fun _ ↦ false) ∈ e '' D₁ := he.symm ▸ Or.inr rfl
  obtain ⟨x, hxD₁, hxe⟩ := hmem
  have hxdup : x ∈ range dup := by
    have : e x ∈ e '' range dup := by rw [he_dup, hxe]; exact ⟨fun _ ↦ false, rfl⟩
    exact (e.injective.mem_set_image).mp this
  obtain ⟨c, rfl⟩ := hxdup
  rcases hxD₁ with ⟨_, h⟩ | ⟨_, _, h⟩ <;> cases h

end CompactUltrafilterDoubledCantor

/-! ### Part 2: `UltrafilterCorkscrewTree` and `UltrafilterCorkscrewTreeNonUrysohn` -/

namespace UltrafilterCorkscrewTree

section Generic

variable {B : Type} [TopologicalSpace B]

/-- An injection from `OmegaOne` into `HalfCorkscrew.Ord`, sending `α` to
`chart 0 (mkNat (↑α) 0)`. -/
private def omegaOrd (α : OmegaOne) : HalfCorkscrew.Ord :=
  ⟨chart 0 (UltrafilterPlank.mkNat (↑α) 0),
    (by intro h; cases h),
    fun m hm ↦ by
      have h := chart_injective 0 hm
      have h1 := congrArg (fun p : UltrafilterPlank ↦ p.val.1) h
      simp only [UltrafilterPlank.mkNat] at h1
      exact OnePoint.coe_ne_infty α h1⟩

private theorem omegaOrd_injective : Function.Injective omegaOrd := by
  intro α β h
  have h1 := chart_injective 0 (congrArg Subtype.val h)
  have h2 := congrArg (fun p : UltrafilterPlank ↦ p.val.1) h1
  simp only [UltrafilterPlank.mkNat, OnePoint.coe_eq_coe] at h2
  exact h2

/-- `HalfCorkscrew.Ord` is uncountable. -/
theorem not_countable_ord : ¬Countable HalfCorkscrew.Ord := by
  intro hcnt
  have : Countable OmegaOne := Function.Injective.countable omegaOrd_injective
  obtain ⟨f, hf⟩ := exists_surjective_nat OmegaOne
  obtain ⟨a, -, ha⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ f
  obtain ⟨n, hn⟩ := hf a
  exact lt_irrefl a (hn ▸ ha n)

/-- `UltrafilterCorkscrewTree B` has a countable dispersion set (`range apex`) whenever `B` is
totally disconnected. -/
theorem hasCountableDispersionSet [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (UltrafilterCorkscrewTree B) := by
  refine ⟨range apex, countable_range apex, ?_⟩
  have heq : (range (apex (B := B)))ᶜ = (apex '' (univ : Set ℕ))ᶜ := by simp
  rw [heq]
  exact isTotallyDisconnected_compl_apex (B := B) (B₀ := univ) Filter.univ_mem

/-- `UltrafilterCorkscrewTree B` is not first-countable. -/
theorem not_firstCountableTopology :
    ¬FirstCountableTopology (UltrafilterCorkscrewTree B) := by
  intro hfc
  obtain ⟨U, hUbasis⟩ := exists_antitone_basis (𝓝 (.apex 0 : UltrafilterCorkscrewTree B))
  have hslice (m : ℕ) : ∃ b : OmegaOne,
      slice 0 (Option.some b) ⊆ copy (.apex 0 : UltrafilterCorkscrewTree B) ⁻¹' U m := by
    obtain ⟨V, hVU, hVo, h0V⟩ := mem_nhds_iff.mp (hUbasis.mem m)
    have hpre : IsOpen (copy (.apex 0 : UltrafilterCorkscrewTree B) ⁻¹' V) :=
      hVo.preimage (continuous_copy _)
    have htop : topPt 0 ∈ copy (.apex 0 : UltrafilterCorkscrewTree B) ⁻¹' V := by
      simpa [mem_preimage, copy_topPt] using h0V
    obtain ⟨b, hb⟩ := exists_slice_subset_of_isOpen hpre htop
    exact ⟨b, hb.trans (preimage_mono hVU)⟩
  choose b hb using hslice
  obtain ⟨c, -, hc⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ b
  let p : HalfCorkscrew.Ord := omegaOrd c
  let x : UltrafilterCorkscrewTree B := .child (.apex 0) p
  have hx_ne : x ≠ .apex 0 := by intro h; dsimp only [x] at h; cases h
  have hclosed : IsClosed ({x} : Set (UltrafilterCorkscrewTree B)) := by
    rw [isClosed_iff]
    refine ⟨?_, fun w ↦ isClosed_copy_preimage_singleton w x⟩
    have : base ⁻¹' ({x} : Set (UltrafilterCorkscrewTree B)) = ∅ := by
      ext b'; simp [x]
    rw [this]; exact isClosed_empty
  have hWnhds : ({x}ᶜ : Set (UltrafilterCorkscrewTree B)) ∈ 𝓝 (.apex 0) :=
    hclosed.isOpen_compl.mem_nhds hx_ne.symm
  obtain ⟨m, hmsub⟩ := hUbasis.mem_iff.mp hWnhds
  have hp_mem : p.val ∈ slice 0 (Option.some (b m)) := by
    refine ⟨UltrafilterPlank.mkNat (↑c) 0, ⟨rfl, ?_⟩, rfl⟩
    simp only [UltrafilterPlank.mkNat, onePointHomeomorphWithTop_coe]
    exact WithTop.coe_lt_coe.mpr (hc m)
  have hx_mem : x ∈ U m := by
    have := hb m hp_mem
    simpa [mem_preimage, copy_ord, x] using this
  exact hmsub hx_mem rfl

/-- `UltrafilterCorkscrewTree B` is not separable. -/
theorem not_separableSpace : ¬SeparableSpace (UltrafilterCorkscrewTree B) := by
  intro ⟨⟨D, hDcnt, hDdense⟩⟩
  let p₀ : HalfCorkscrew.Ord := omegaOrd ⊥
  have hne (p : HalfCorkscrew.Ord) :
      (openDesc (.child (.apex 0) p : UltrafilterCorkscrewTree B)).Nonempty :=
    ⟨.child (.child (.apex 0) p) p₀,
      (child_mem_openDesc_iff_of_depth rfl p₀).mpr rfl⟩
  have hhit (p : HalfCorkscrew.Ord) :
      ∃ d ∈ D, d ∈ openDesc (.child (.apex 0) p : UltrafilterCorkscrewTree B) :=
    hDdense.exists_mem_open (isOpen_openDesc _) (hne p)
  choose f hfD hfmem using hhit
  have hdisj {p q : HalfCorkscrew.Ord} (hpq : p ≠ q) :
      Disjoint (openDesc (.child (.apex 0) p : UltrafilterCorkscrewTree B))
        (openDesc (.child (.apex 0) q : UltrafilterCorkscrewTree B)) := by
    rw [disjoint_left]
    intro z hzp hzq
    have hanc : ∀ {z : UltrafilterCorkscrewTree B} {w : UltrafilterCorkscrewTree B},
        w.depth = 1 → z ∈ openDesc w →
          (∀ {w' : UltrafilterCorkscrewTree B}, w'.depth = 1 → z ∈ openDesc w' → w = w') := by
      intro z
      induction z with
      | apex n => intro w _ h; have := depth_ge_of_mem_openDesc h; simp [depth] at this
      | base b => intro w _ h; have := depth_ge_of_mem_openDesc h; simp [depth] at this
      | child u r ih =>
        intro w hw hu w' hw' hu'
        by_cases hdu : u.depth = 1
        · have h1 := (child_mem_openDesc_iff_of_depth (hdu.trans hw.symm) r).mp hu
          have h2 := (child_mem_openDesc_iff_of_depth (hdu.trans hw'.symm) r).mp hu'
          exact h1.symm.trans h2
        · have hu_in : u ∈ openDesc w := by
            rw [openDesc, child_mem_descHull_iff] at hu
            rcases hu with ⟨_, hEq⟩ | ⟨hmem, _⟩
            · cases hEq; exact (hdu hw).elim
            · exact hmem
          have hu_in' : u ∈ openDesc w' := by
            rw [openDesc, child_mem_descHull_iff] at hu'
            rcases hu' with ⟨_, hEq⟩ | ⟨hmem, _⟩
            · cases hEq; exact (hdu hw').elim
            · exact hmem
          exact ih hw hu_in hw' hu_in'
    have heq := hanc (w := .child (.apex 0) p) rfl hzp (w' := .child (.apex 0) q) rfl hzq
    cases heq
    exact hpq rfl
  have hfinj : Function.Injective f := by
    intro p q hpq
    by_contra hne'
    exact disjoint_left.mp (hdisj hne') (hfmem p) (hpq ▸ hfmem q)
  have : Countable D := hDcnt.to_subtype
  have hcnt : Countable HalfCorkscrew.Ord :=
    Function.Injective.countable (f := fun p ↦ (⟨f p, hfD p⟩ : D))
      fun p q h ↦ hfinj (congrArg Subtype.val h)
  exact not_countable_ord hcnt

/-- `UltrafilterCorkscrewTree B` is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace (UltrafilterCorkscrewTree B) := by
  intro hlind
  let p₀ : HalfCorkscrew.Ord := omegaOrd ⊥
  let c (p : HalfCorkscrew.Ord) : UltrafilterCorkscrewTree B := .child (.child (.apex 0) p) p₀
  let A : Set (UltrafilterCorkscrewTree B) := range c
  have hAclosed : IsClosed A := by
    rw [isClosed_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' A = ∅ := by
        ext b; simp only [mem_preimage, mem_empty_iff_false, iff_false]
        rintro ⟨p, hp⟩; cases hp
      rw [this]; exact isClosed_empty
    · cases w with
      | apex n =>
        have : copy (.apex n) ⁻¹' A = ∅ := by
          ext z; rw [mem_copy_preimage]
          simp only [mem_empty_iff_false, iff_false]
          rintro (⟨_, p, hp⟩ | ⟨_, _, p, hp⟩ | ⟨_, _, p, hp⟩) <;> cases hp
        rw [this]; exact isClosed_empty
      | base b =>
        have : copy (.base b) ⁻¹' A = ∅ := by
          ext z; rw [mem_copy_preimage]
          simp only [mem_empty_iff_false, iff_false]
          rintro (⟨_, p, hp⟩ | ⟨_, _, p, hp⟩ | ⟨_, _, p, hp⟩) <;> cases hp
        rw [this]; exact isClosed_empty
      | child u q =>
        cases u with
        | apex n =>
          by_cases hn : n = 0
          · subst hn
            have : copy (.child (.apex 0) q) ⁻¹' A = {p₀.val} := by
              ext z; rw [mem_copy_preimage, mem_singleton_iff]
              constructor
              · rintro (⟨_, p, hp⟩ | ⟨_, _, p, hp⟩ | ⟨r, rfl, p, hp⟩)
                · cases hp
                · cases hp
                · cases hp; rfl
              · rintro rfl
                exact Or.inr (Or.inr ⟨p₀, rfl, q, rfl⟩)
            rw [this]; exact isClosed_singleton
          · have : copy (.child (.apex n) q) ⁻¹' A = ∅ := by
              ext z; rw [mem_copy_preimage]
              simp only [mem_empty_iff_false, iff_false]
              rintro (⟨_, p, hp⟩ | ⟨_, _, p, hp⟩ | ⟨_, _, p, hp⟩)
              · cases hp
              · cases hp
              · cases hp; exact hn rfl
            rw [this]; exact isClosed_empty
        | base b =>
          have : copy (.child (.base b) q) ⁻¹' A = ∅ := by
            ext z; rw [mem_copy_preimage]
            simp only [mem_empty_iff_false, iff_false]
            rintro (⟨_, p, hp⟩ | ⟨_, _, p, hp⟩ | ⟨_, _, p, hp⟩) <;> cases hp
          rw [this]; exact isClosed_empty
        | child parent r =>
          have hfin : (copy (.child (.child parent r) q) ⁻¹' A).Finite := by
            refine (finite_singleton HalfCorkscrew.neg).subset fun z hz ↦ ?_
            rw [mem_copy_preimage] at hz
            rcases hz with ⟨rfl, _⟩ | ⟨_, _, p, hp⟩ | ⟨_, _, p, hp⟩
            · exact rfl
            · cases hp
            · cases hp
          exact hfin.isClosed
  have hAlind : IsLindelof A := hAclosed.isLindelof
  let U : HalfCorkscrew.Ord → Set (UltrafilterCorkscrewTree B) :=
    fun p ↦ openDesc (.child (.apex 0) p)
  have hcov : A ⊆ ⋃ p, U p := by
    rintro _ ⟨p, rfl⟩
    exact mem_iUnion.mpr ⟨p, (child_mem_openDesc_iff_of_depth rfl p₀).mpr rfl⟩
  obtain ⟨t, htcnt, htcov⟩ := hAlind.elim_countable_subcover U (fun p ↦ isOpen_openDesc _) hcov
  have hsurj : ∀ p : HalfCorkscrew.Ord, p ∈ t := by
    intro p
    obtain ⟨q, hqt, hmem⟩ := mem_iUnion₂.mp (htcov ⟨p, rfl⟩)
    have hEq := (child_mem_openDesc_iff_of_depth
      (w := .child (.apex 0) p) (w₀ := .child (.apex 0) q) rfl p₀).mp hmem
    cases hEq
    exact hqt
  have : Countable t := htcnt.to_subtype
  have hcnt : Countable HalfCorkscrew.Ord :=
    Function.Injective.countable (f := fun p ↦ (⟨p, hsurj p⟩ : t))
      fun _ _ h ↦ congrArg Subtype.val h
  exact not_countable_ord hcnt

/-- `UltrafilterCorkscrewTree B` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace (UltrafilterCorkscrewTree B) := by
  intro hb
  let U (n : ℕ) : Set (UltrafilterCorkscrewTree B) := {x | n ≤ x.depth}
  have hUopen (n : ℕ) : IsOpen (U n) := by
    cases n with
    | zero =>
      have : U 0 = univ := by ext x; simp [U]
      rw [this]; exact isOpen_univ
    | succ m =>
      rw [isOpen_iff]
      refine ⟨?_, fun w ↦ ?_⟩
      · have : base ⁻¹' U (m + 1) = ∅ := by ext b; simp [U, depth]
        rw [this]; exact isOpen_empty
      · by_cases hw : m + 1 ≤ w.depth
        · have heq : copy w ⁻¹' U (m + 1) = (topPts univ)ᶜ := by
            ext z; rw [mem_copy_preimage]
            constructor
            · rintro (⟨rfl, _⟩ | ⟨k, _, hk⟩ | ⟨p, rfl, _⟩)
              · rintro ⟨k, -, h⟩; exact topPt_ne_neg k h
              · simp [U, depth] at hk
              · rintro ⟨k, -, h⟩; exact p.property.2 k h.symm
            · intro hz
              rcases halfCorkscrew_cases z with rfl | ⟨k, rfl⟩ | ⟨p, rfl⟩
              · exact Or.inl ⟨rfl, hw⟩
              · exact (hz ⟨k, trivial, rfl⟩).elim
              · exact Or.inr (Or.inr ⟨p, rfl, by simp [U, depth]; omega⟩)
          rw [heq]; exact (isClosed_topPts univ).isOpen_compl
        · by_cases hw' : w.depth = m
          · have heq : copy w ⁻¹' U (m + 1) = ({HalfCorkscrew.neg} ∪ topPts univ)ᶜ := by
              ext z; rw [mem_copy_preimage]
              constructor
              · rintro (⟨_, h⟩ | ⟨k, _, h⟩ | ⟨p, rfl, _⟩)
                · exact (hw h).elim
                · simp [U, depth] at h
                · rintro (h | ⟨k, -, hk⟩)
                  · exact p.property.1 h
                  · exact p.property.2 k hk.symm
              · intro hz
                rcases halfCorkscrew_cases z with rfl | ⟨k, rfl⟩ | ⟨p, rfl⟩
                · exact (hz (Or.inl rfl)).elim
                · exact (hz (Or.inr ⟨k, trivial, rfl⟩)).elim
                · exact Or.inr (Or.inr ⟨p, rfl, by simp [U, depth, hw']⟩)
            rw [heq]; exact (isClosed_singleton.union (isClosed_topPts univ)).isOpen_compl
          · have heq : copy w ⁻¹' U (m + 1) = ∅ := by
              ext z; rw [mem_copy_preimage]
              simp only [mem_empty_iff_false, iff_false]
              rintro (⟨_, h⟩ | ⟨k, _, h⟩ | ⟨p, _, h⟩)
              · exact hw h
              · simp [U, depth] at h
              · simp [U, depth] at h; omega
            rw [heq]; exact isOpen_empty
  have hUdense (n : ℕ) : Dense (U n) := by
    rw [dense_iff_inter_open]
    intro V hVo ⟨w, hwV⟩
    have hstep : ∀ k, ∃ x ∈ V, k ≤ x.depth := by
      intro k
      induction k with
      | zero => exact ⟨w, hwV, Nat.zero_le _⟩
      | succ k ih =>
        obtain ⟨x, hxV, hxk⟩ := ih
        have hpre : IsOpen (copy x ⁻¹' V) := hVo.preimage (continuous_copy x)
        have hneg : HalfCorkscrew.neg ∈ copy x ⁻¹' V := by simpa [mem_preimage, copy_neg] using hxV
        obtain ⟨N, -, hNsub⟩ := exists_tail_subset_of_isOpen hpre hneg
        let z : HalfCorkscrew := chart (N + 2) (UltrafilterPlank.mkNat (↑(⊥ : OmegaOne)) 0)
        have hz_tail : z ∈ tail N :=
          Or.inr ⟨N + 2, by omega, UltrafilterPlank.mkNat (↑(⊥ : OmegaOne)) 0, rfl⟩
        have hz_ne_neg : z ≠ .neg := by intro h; dsimp only [z] at h; cases h
        have hz_ne_top : ∀ m, z ≠ topPt m := fun m h ↦ by
          have hpH : UltrafilterPlank.mkNat (↑(⊥ : OmegaOne)) 0 ∉ UltrafilterPlank.H := fun hH ↦
            UltrafilterNat.ofNat_ne_infty 0 hH
          have hpK : UltrafilterPlank.mkNat (↑(⊥ : OmegaOne)) 0 ∉ UltrafilterPlank.K := fun hK ↦
            OnePoint.coe_ne_infty ⊥ hK
          obtain ⟨hs, _⟩ := HalfCorkscrew.point.inj h
          simp [HalfCorkscrew.slot, hpH, hpK] at hs
        let p : HalfCorkscrew.Ord := ⟨z, hz_ne_neg, hz_ne_top⟩
        have hxmem : .child x p ∈ V := by
          rw [← copy_ord x p]
          exact hNsub hz_tail
        exact ⟨.child x p, hxmem, by simp [depth]; omega⟩
    obtain ⟨x, hxV, hxn⟩ := hstep n
    exact ⟨x, hxV, hxn⟩
  have hbd := hb.baire_property U hUopen hUdense
  obtain ⟨x, hx⟩ := hbd.nonempty
  have : x.depth + 1 ≤ x.depth := mem_iInter.mp hx (x.depth + 1)
  omega

/-- Collapse the base space `B` to `PUnit` inside `UltrafilterCorkscrewTree`. -/
private def collapse : UltrafilterCorkscrewTree B → UltrafilterCorkscrewTree PUnit
  | .apex n => .apex n
  | .base _ => .base ()
  | .child w p => .child (collapse w) p

omit [TopologicalSpace B] in
private theorem collapse_copy (w : UltrafilterCorkscrewTree B) (x : HalfCorkscrew) :
    collapse (copy w x) = copy (collapse w) x := by
  rcases halfCorkscrew_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · simp
  · simp [collapse]
  · simp [collapse]

private theorem continuous_collapse : Continuous (collapse (B := B)) := by
  classical
  rw [continuous_def]
  intro U hUo
  rw [isOpen_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · have : (base (B := B)) ⁻¹' (collapse ⁻¹' U) =
        if (.base () : UltrafilterCorkscrewTree PUnit) ∈ U then univ else ∅ := by
      ext b; by_cases h : (.base () : UltrafilterCorkscrewTree PUnit) ∈ U <;> simp [collapse, h]
    rw [this]; split_ifs <;> [exact isOpen_univ; exact isOpen_empty]
  · have : copy w ⁻¹' (collapse ⁻¹' U) = copy (collapse w) ⁻¹' U := by
      ext x; simp [collapse_copy]
    rw [this]; exact hUo.2 (collapse w)

/-- If `B` is not Urysohn (`¬T25Space B`), then `UltrafilterCorkscrewTree B` is not homogeneous. -/
theorem not_homogeneousSpace_of_not_t25Space (hB : ¬T25Space B) :
    ¬HomogeneousSpace (UltrafilterCorkscrewTree B) := by
  intro hhom
  have hnot : ¬T25Space (UltrafilterCorkscrewTree B) := not_t25Space_of_not hB
  have hex : ∃ x y : UltrafilterCorkscrewTree B, x ≠ y ∧
      ∀ U ∈ 𝓝 x, ∀ V ∈ 𝓝 y, ¬Disjoint (closure U) (closure V) := by
    by_contra hall
    push Not at hall
    apply hnot
    exact ⟨fun x y hxy ↦ by
      obtain ⟨U, hU, V, hV, hdisj⟩ := hall x y hxy
      exact ((𝓝 x).basis_sets.lift'_closure.disjoint_iff
        (𝓝 y).basis_sets.lift'_closure).2 ⟨U, hU, V, hV, hdisj⟩⟩
  obtain ⟨x, y, hxy, hnosep⟩ := hex
  obtain ⟨e, he⟩ := hhom.out x (.apex 0)
  have hene : e y ≠ .apex 0 := by rw [← he]; exact e.injective.ne hxy.symm
  have hcol_ne : collapse (e y) ≠ collapse (.apex 0 : UltrafilterCorkscrewTree B) := by
    cases h : e y with
    | apex n =>
      intro hc
      have : n = 0 := apex_injective hc
      exact hene (by rw [h, this])
    | base _ => intro hc; cases hc
    | child _ _ => intro hc; cases hc
  let : T25Space (UltrafilterCorkscrewTree PUnit) := UltrafilterCorkscrewTree.t25Space
  obtain ⟨U, hU, V, hV, hdisj⟩ := exists_nhds_disjoint_closure hcol_ne
  let f : UltrafilterCorkscrewTree B → UltrafilterCorkscrewTree PUnit := collapse ∘ e
  have hf : Continuous f := continuous_collapse.comp e.continuous
  have hV' : f ⁻¹' V ∈ 𝓝 x := by
    have : f x = collapse (.apex 0 : UltrafilterCorkscrewTree B) := by simp [f, he]
    exact hf.continuousAt.preimage_mem_nhds (this ▸ hV)
  have hU' : f ⁻¹' U ∈ 𝓝 y := hf.continuousAt.preimage_mem_nhds hU
  apply hnosep (f ⁻¹' V) hV' (f ⁻¹' U) hU'
  exact (hdisj.symm.preimage f).mono (hf.closure_preimage_subset V) (hf.closure_preimage_subset U)

end Generic

end UltrafilterCorkscrewTree

namespace UltrafilterCorkscrewTreeNonUrysohn

/-- `UltrafilterCorkscrewTreeNonUrysohn` has a countable dispersion set. -/
theorem hasCountableDispersionSet :
    HasCountableDispersionSet UltrafilterCorkscrewTreeNonUrysohn :=
  UltrafilterCorkscrewTree.hasCountableDispersionSet

/-- `UltrafilterCorkscrewTreeNonUrysohn` is not first-countable. -/
theorem not_firstCountableTopology :
    ¬FirstCountableTopology UltrafilterCorkscrewTreeNonUrysohn :=
  UltrafilterCorkscrewTree.not_firstCountableTopology

/-- `UltrafilterCorkscrewTreeNonUrysohn` is not separable. -/
theorem not_separableSpace : ¬SeparableSpace UltrafilterCorkscrewTreeNonUrysohn :=
  UltrafilterCorkscrewTree.not_separableSpace

/-- `UltrafilterCorkscrewTreeNonUrysohn` is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace UltrafilterCorkscrewTreeNonUrysohn :=
  UltrafilterCorkscrewTree.not_lindelofSpace

/-- `UltrafilterCorkscrewTreeNonUrysohn` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace UltrafilterCorkscrewTreeNonUrysohn :=
  UltrafilterCorkscrewTree.not_baireSpace

/-- `UltrafilterCorkscrewTreeNonUrysohn` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace UltrafilterCorkscrewTreeNonUrysohn :=
  UltrafilterCorkscrewTree.not_homogeneousSpace_of_not_t25Space NonUrysohn.not_t25Space

end UltrafilterCorkscrewTreeNonUrysohn

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ParacompactRealcompactness
section _Consolidated_002

/-!
# Realcompactness of paracompact Hausdorff spaces below the first measurable cardinal

The metrizable case suffices for the corresponding implication of Katětov's theorem
on paracompact spaces. A locally finite partition of unity defines a continuous map
to a metric space of bounded functions. The metric image of a small space is still
small, so any real-convergent ultrafilter has a limit in that image.

Kriegl and Michor, *The Convenient Setting of Global Analysis*, §17.2 (12), (16)–(18),
attribute the paracompact criterion to M. Katětov, *Measures in Fully Normal Spaces*,
Fundamenta Mathematicae 38 (1951), 73–84, p. 82.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal Filter Set Topology
open scoped BoundedContinuousFunction

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A continuous map into a realcompact space has a limit along any nontrivial
real-convergent filter. -/
theorem RealConvergent.exists_tendsto_of_realcompactSpace {F : Filter X} [F.NeBot]
    (hF : RealConvergent F) {Y : Type*} [TopologicalSpace Y] [RealcompactSpace Y]
    {f : X → Y} (hf : Continuous f) : ∃ y, Tendsto f F (𝓝 y) := by
  choose z hz using fun g : C(Y, ℝ) ↦ hF ⟨g ∘ f, g.continuous.comp hf⟩
  have ht : Tendsto (realEvaluation ∘ f) F (𝓝 z) := tendsto_pi_nhds.mpr hz
  have he := RealcompactSpace.isClosedEmbedding_realEvaluation (X := Y)
  obtain ⟨y, rfl⟩ := he.isClosed_range.mem_of_tendsto ht
    (Eventually.of_forall fun x ↦ mem_range_self (f x))
  exact ⟨y, he.isInducing.tendsto_nhds_iff.mpr ht⟩

/-- On a discrete realcompact space, every countably complete ultrafilter is principal. -/
theorem belowMeasurable_of_discrete_of_realcompact [DiscreteTopology X] [RealcompactSpace X] :
    BelowMeasurable X := by
  constructor
  intro F hF
  have hr : BelowMeasurable ℝ :=
    BelowMeasurable.two_continuum (mk_real.le.trans (cantor _).le)
  have h : RealConvergent (F : Filter X) := by
    intro f
    obtain ⟨r, hr⟩ := BelowMeasurable.fiber F hF hr f
    exact ⟨r, tendsto_nhds_of_eventually_eq hr⟩
  obtain ⟨x, hx⟩ := h.exists_tendsto_of_realcompactSpace continuous_id
  exact ⟨x, hx (isOpen_discrete _ |>.mem_nhds (mem_singleton x))⟩

/-- Local finiteness makes the vector of partition values continuous in the supremum
metric, so all its coordinates attain their limits at a common point. -/
private theorem RealConvergent.partition_limits {F : Filter X} [F.NeBot]
    (hF : RealConvergent F) (hX : BelowMeasurable X) {ι : Type u}
    (φ : PartitionOfUnity ι X univ) : ∃ x, ∀ i, Tendsto (φ i) F (𝓝 (φ i x)) := by
  classical
  let : TopologicalSpace ι := ⊥
  have : DiscreteTopology ι := discreteTopology_bot ι
  let g : X → ι →ᵇ ℝ := fun x ↦
    BoundedContinuousFunction.mkOfDiscrete (fun i ↦ φ i x) 1 fun i j ↦ by
      rw [Real.dist_eq, abs_le]
      constructor <;> linarith [φ.nonneg i x, φ.le_one i x, φ.nonneg j x, φ.le_one j x]
  have hg : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro x
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨s, hs⟩ := φ.exists_finset_nhds x
    have hnear : ∀ᶠ y in 𝓝 x, ∀ i ∈ s, dist (φ i y) (φ i x) < ε / 2 :=
      (eventually_all_finset s).mpr fun i _ ↦
        Metric.tendsto_nhds.mp ((φ i).continuous.tendsto x) _ (half_pos hε)
    filter_upwards [hs, hnear] with y hy h
    refine lt_of_le_of_lt ?_ (half_lt_self hε)
    refine (BoundedContinuousFunction.dist_le (half_pos hε).le).mpr fun i ↦ ?_
    change dist (φ i y) (φ i x) ≤ ε / 2
    by_cases hi : i ∈ s
    · exact (h i hi).le
    have hx₀ : φ i x = 0 := not_ne_iff.mp fun hm ↦ hi (hs.self_of_nhds.2 hm)
    have hy₀ : φ i y = 0 := not_ne_iff.mp fun hm ↦ hi (hy.2 hm)
    rw [hx₀, hy₀, dist_self]
    exact (half_pos hε).le
  have hsmall : BelowMeasurable (range g) := BelowMeasurable.of_le mk_range_le hX
  have : RealcompactSpace (range g) := realcompactSpace_of_metrizable_of_belowMeasurable hsmall
  obtain ⟨⟨_, x, rfl⟩, hx⟩ := hF.exists_tendsto_of_realcompactSpace
    (f := rangeFactorization g) (hg.subtype_mk _)
  refine ⟨x, fun i ↦ ?_⟩
  exact ((BoundedContinuousFunction.lipschitz_eval_const i).continuous.comp
    continuous_subtypeVal).continuousAt.tendsto.comp hx

/-- A paracompact Hausdorff space below every measurable cardinal is realcompact. -/
theorem realcompactSpace_of_paracompact_of_belowMeasurable [T2Space X] [ParacompactSpace X]
    (hX : BelowMeasurable X) : RealcompactSpace X := by
  classical
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  by_contra! hn
  have h (x : X) : ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ U ∉ F := by
    have hn' := hn x
    rw [le_nhds_iff] at hn'
    push Not at hn'
    exact hn'
  choose U hx ho hU using h
  obtain ⟨φ, hφ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  obtain ⟨x, hlim⟩ := hF.partition_limits hX φ
  obtain ⟨i, hi⟩ := φ.exists_pos (mem_univ x)
  apply hU i
  refine mem_of_superset (hlim i (Ioi_mem_nhds hi)) fun y hy ↦ ?_
  exact hφ i (subset_closure (show φ i y ≠ 0 from ne_of_gt hy))

/-- A discrete space is realcompact precisely when its cardinality lies below
every measurable cardinal. -/
theorem realcompactSpace_iff_belowMeasurable_of_discrete [DiscreteTopology X] :
    RealcompactSpace X ↔ BelowMeasurable X :=
  ⟨fun _ ↦ belowMeasurable_of_discrete_of_realcompact,
    fun h ↦ by
      have : ParacompactSpace X := FullyT4Space.paracompactSpace
      exact realcompactSpace_of_paracompact_of_belowMeasurable h⟩

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.PointGames
section _Consolidated_003

/-!
# Point selection games

Strategies are functions on finite histories. The players' own past moves can
be reconstructed from these histories and the strategy itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

universe u

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The history available immediately before round `n`. -/
def past {A : Type*} (s : ℕ → A) (n : ℕ) : Fin n → A := fun i ↦ s i

/-- Gruenhage's neighbourhood player wins at every point. -/
class WSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The neighbourhood player can force convergence to the designated point. -/
  out : ∀ x : X, ∃ U : (n : ℕ) → (Fin n → X) → Set X,
    (∀ n h, U n h ∈ 𝓝 x) ∧
    ∀ s : ℕ → X, (∀ n, s n ∈ U n (past s n)) → Tendsto s atTop (𝓝 x)

/-- A subspace of a topological group which is a W-space. -/
class EmbedsInWGroup (X : Type u) [TopologicalSpace X] : Prop where
  /-- A witnessing ambient topological group and embedding. -/
  out : ∃ (G : Type u) (_ : TopologicalSpace G) (_ : AdmitsTopologicalGroupStructure G)
    (_ : WSpace G) (e : X → G), IsEmbedding e

namespace WSpace

/-- A decreasing countable neighbourhood base gives a strategy independent of play. -/
theorem of_first [FirstCountableTopology X] : WSpace X := by
  constructor
  intro x
  obtain ⟨U, h⟩ := (𝓝 x).exists_antitone_basis
  refine ⟨fun n _ ↦ U n, fun n _ ↦ h.mem n, fun s hs V hv ↦ ?_⟩
  obtain ⟨n, hn⟩ := h.mem_iff.mp hv
  exact mem_atTop_sets.mpr ⟨n, fun m hm ↦ hn (h.antitone hm (hs m))⟩

/-- Restrict each move to a subspace. -/
theorem of_inducing [h : WSpace Y] {f : X → Y} (hf : IsInducing f) : WSpace X := by
  constructor
  intro x
  obtain ⟨U, hu, hw⟩ := h.out (f x)
  exact ⟨fun n t ↦ f ⁻¹' U n (f ∘ t), fun n t ↦
    hf.continuous.continuousAt.preimage_mem_nhds (hu _ _),
    fun s hs ↦ hf.tendsto_nhds_iff.mpr (hw (f ∘ s) hs)⟩

/-- Homeomorphism invariance. -/
theorem invariant (e : X ≃ₜ Y) : WSpace X ↔ WSpace Y :=
  ⟨fun _ ↦ of_inducing e.symm.isInducing, fun _ ↦ of_inducing e.isInducing⟩

/-- Play two neighbourhood games simultaneously. -/
theorem prod (h : WSpace X) (k : WSpace Y) : WSpace (X × Y) := by
  constructor
  rintro ⟨x, y⟩
  obtain ⟨U, hu, hw⟩ := h.out x
  obtain ⟨V, hv, hz⟩ := k.out y
  exact ⟨fun n t ↦ U n (Prod.fst ∘ t) ×ˢ V n (Prod.snd ∘ t),
    fun n t ↦ prod_mem_nhds (hu _ _) (hv _ _), fun s hs ↦
      (hw (Prod.fst ∘ s) fun n ↦ (hs n).1).prodMk_nhds
        (hz (Prod.snd ∘ s) fun n ↦ (hs n).2)⟩

private theorem play {A : Type*} (U : (n : ℕ) → (Fin n → A) → Set A)
    (h : ∀ n t, (U n t).Nonempty) : ∃ s : ℕ → A, ∀ n, s n ∈ U n (past s n) := by
  choose f hf using h
  let F (n : ℕ) (a : ∀ i < n, A) := f n fun i ↦ a i i.isLt
  let s := Nat.lt_wfRel.wf.fix F
  have he (n) : s n = f n (past s n) := WellFounded.fix_eq _ _ _
  exact ⟨s, fun n ↦ by rw [he]; exact hf _ _⟩

/-- Reply from the given set at each round. -/
theorem frechet [h : WSpace X] : FrechetUrysohnSpace X := by
  constructor
  intro D x hx
  obtain ⟨U, hu, hw⟩ := h.out x
  obtain ⟨s, hs⟩ := play (fun n t ↦ U n t ∩ D) fun n t ↦
    mem_closure_iff_nhds.mp hx _ (hu n t)
  exact ⟨s, fun n ↦ (hs n).2, hw _ fun n ↦ (hs n).1⟩

/-- On a countable set, finite histories suffice to detect all neighbourhoods. -/
theorem countably_generated [h : WSpace X] (x : X) (D : Set X) (hc : D.Countable) :
    (𝓝[D] x).IsCountablyGenerated := by
  obtain ⟨U, hu, hw⟩ := h.out x
  have := hc.to_subtype
  let B (i : Σ n, Fin n → D) := U i.1 (Subtype.val ∘ i.2) ∩ D
  suffices (𝓝[D] x).HasBasis (fun _ ↦ True) B from this.isCountablyGenerated
  rw [hasBasis_iff]
  intro V
  refine ⟨fun hv ↦ ?_, fun ⟨i, _, hi⟩ ↦ mem_of_superset
    (inter_mem_nhdsWithin D (hu i.1 (Subtype.val ∘ i.2))) (fun _ hx ↦ hi ⟨hx.2, hx.1⟩)⟩
  by_contra! hn
  have he (n) (t : Fin n → D) : {x : D | x.val ∈ U n (Subtype.val ∘ t) ∧ x.val ∉ V}.Nonempty := by
    obtain ⟨y, ⟨hy, hd⟩, hy'⟩ := not_subset.mp (hn ⟨n, t⟩ trivial)
    exact ⟨⟨y, hd⟩, hy, hy'⟩
  obtain ⟨s, hs⟩ := play _ he
  have ht := hw (Subtype.val ∘ s) fun n ↦ (hs n).1
  obtain ⟨W, hw', hsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hv
  obtain ⟨n, hn⟩ := (ht.eventually (eventually_mem_set.mpr hw')).exists
  exact (hs n).2 (hsub ⟨hn, (s n).property⟩)

/-- Countable neighbourhoods make the countable trace a full local base. -/
theorem of_locally_countable [WSpace X] [LocallyCountableSpace X] : FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨D, hd, hc⟩ := LocallyCountableSpace.out x
  rw [← nhdsWithin_eq_nhds.mpr hd]
  exact countably_generated x D hc

/-- Diagonalize on the countable union of the given sequences. -/
theorem alpha [WSpace X] : Alpha.Space .one X :=
  Alpha.of_countably_generated countably_generated

/-- Avoid previously played points other than the target. -/
theorem cofinite_nhds [T1Space X]
    (h : ∀ x : X, IsOpen ({x} : Set X) ∨ ∀ U ∈ 𝓝 x, Uᶜ.Finite) : WSpace X := by
  constructor
  intro x
  rcases h x with hx | hx
  · exact ⟨fun _ _ ↦ {x}, fun _ _ ↦ hx.mem_nhds rfl, fun s hs ↦
      (tendsto_const_nhds (x := x)).congr fun n ↦ (mem_singleton_iff.mp (hs n)).symm⟩
  refine ⟨fun _ t ↦ (range t \ {x})ᶜ,
    fun n t ↦ ((finite_range t).sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds
      (fun h ↦ h.2 rfl), fun s hs U hu ↦ ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  apply mem_cofinite.mpr
  refine (hx U hu).of_injOn (f := s) (fun _ hi ↦ hi) ?_
  have hne (i j : ℕ) (hj : s j ∉ U) (hij : i < j) (he : s i = s j) : False :=
    hs j ⟨⟨⟨i, hij⟩, he⟩, fun h ↦ hj ((mem_singleton_iff.mp h).symm ▸ mem_of_mem_nhds hu)⟩
  exact fun i hi j hj he ↦ le_antisymm (le_of_not_gt fun h ↦ hne _ _ hi h he.symm)
    (le_of_not_gt fun h ↦ hne _ _ hj h he)

/-- All nonempty open sets are cofinite. -/
theorem cofinite [HasCofiniteTopology X] : WSpace X := by
  have := HasCofiniteTopology.t1 (X := X)
  apply cofinite_nhds
  refine fun x ↦ Or.inr fun U hu ↦ ?_
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  exact ((HasCofiniteTopology.out V).mp ho ⟨x, hx⟩).subset (compl_subset_compl.mpr hv)

open ModifiedFort in
/-- Both exceptional points have cofinite neighbourhoods. -/
theorem modifiedFort : WSpace (ModifiedFort ℝ) := by
  apply cofinite_nhds
  rintro (x | b)
  · exact Or.inl (isOpen_singleton_some x)
  · exact Or.inr fun _ hu ↦ mem_cofinite.mp (cofinite_le_nhds_infty b hu)

end WSpace

namespace EmbedsInWGroup

variable {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]

/-- A topological W-group embeds in itself. -/
theorem self [AdmitsTopologicalGroupStructure X] [WSpace X] : EmbedsInWGroup X :=
  ⟨X, inferInstance, inferInstance, inferInstance, id, IsEmbedding.id⟩

/-- The free group on the smaller space, with the topology induced by the
homomorphism to the ambient group, gives a witness in the required universe. -/
theorem of_embedding [h : EmbedsInWGroup Y] {f : X → Y} (hf : IsEmbedding f) :
    EmbedsInWGroup X := by
  obtain ⟨G, t, g, w, e, he⟩ := h.out
  obtain ⟨_, _⟩ := g.out
  let F := FreeGroup.lift (e ∘ f)
  let _ := TopologicalSpace.induced F t
  have hi : IsInducing F := IsInducing.induced _
  have hc : IsEmbedding (F ∘ FreeGroup.of) := by
    rw [show F ∘ FreeGroup.of = e ∘ f from funext fun _ ↦ FreeGroup.lift_apply_of]
    exact he.comp hf
  exact ⟨FreeGroup X, inferInstance, ⟨inferInstance, isTopologicalGroup_induced F⟩,
    WSpace.of_inducing hi, FreeGroup.of,
    IsEmbedding.of_comp (hi.continuous_iff.mpr hc.continuous) hi.continuous hc⟩

/-- Homeomorphism invariance. -/
theorem invariant (e : X ≃ₜ Y) : EmbedsInWGroup X ↔ EmbedsInWGroup Y :=
  ⟨fun _ ↦ of_embedding e.symm.isEmbedding, fun _ ↦ of_embedding e.isEmbedding⟩

/-- Restriction of the ambient winning strategy. -/
theorem wSpace [h : EmbedsInWGroup X] : WSpace X := by
  obtain ⟨_, _, _, _, _, he⟩ := h.out
  exact WSpace.of_inducing he.isInducing

/-- Topological groups and their subspaces are completely regular. -/
theorem completelyRegular [h : EmbedsInWGroup X] : CompletelyRegularSpace X := by
  obtain ⟨G, _, g, _, _, he⟩ := h.out
  obtain ⟨_, _⟩ := g.out
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  exact he.isInducing.completelyRegularSpace

/-- Embed into the product of the two ambient groups. -/
theorem prod (ha : EmbedsInWGroup A) (hb : EmbedsInWGroup B) : EmbedsInWGroup (A × B) := by
  obtain ⟨G, _, g, w, f, hf⟩ := ha.out
  obtain ⟨H, _, h, v, k, hk⟩ := hb.out
  obtain ⟨_, _⟩ := g.out
  obtain ⟨_, _⟩ := h.out
  exact ⟨G × H, inferInstance, ⟨inferInstance, inferInstance⟩, WSpace.prod w v,
    Prod.map f k, hf.prodMap hk⟩

end EmbedsInWGroup

/-- Bell's game with a compatible uniformity. -/
class ProximalSpace (X : Type*) [t : TopologicalSpace X] : Prop where
  /-- Choose entourages from the finite history of points. In the winning
  condition we only need to consider plays with a common point in all balls. -/
  out : ∃ (u : UniformSpace X), u.toTopologicalSpace = t ∧
    ∃ D : (n : ℕ) → (Fin n → X) → Set (X × X),
      (∀ n h, D n h ∈ @uniformity X u) ∧
      ∀ s : ℕ → X, (∀ n, (s n, s (n + 1)) ∈ D n (past s n)) →
        (∀ z, (∀ n, (s n, z) ∈ D n (past s n)) → ∃ x, Tendsto s atTop (𝓝 x))

namespace ProximalSpace

/-- A compatible uniformity suffices for complete regularity. -/
theorem completelyRegular [h : ProximalSpace X] : CompletelyRegularSpace X := by
  obtain ⟨u, he, _⟩ := h.out
  rw [← he]
  infer_instance

/-- Choose radii tending to zero. -/
theorem of_pseudometrizable [PseudoMetrizableSpace X] : ProximalSpace X := by
  let _ := pseudoMetrizableSpacePseudoMetric X
  obtain ⟨r, -, hr, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  refine ⟨inferInstance, rfl, fun n _ ↦ {p | dist p.1 p.2 < r n},
    fun n _ ↦ Metric.uniformity_basis_dist.mem_of_mem (hr n), fun s _ z hz ↦
      ⟨z, Metric.tendsto_nhds.mpr fun ε hε ↦ ?_⟩⟩
  exact (ht.eventually (gt_mem_nhds hε)).mono fun n hn ↦ lt_trans (hz n) hn

/-- Pull back the entourages. Closedness ensures that limits remain in the subspace. -/
theorem of_closedEmbedding [h : ProximalSpace Y] {f : X → Y} (hf : IsClosedEmbedding f) :
    ProximalSpace X := by
  obtain ⟨u, he, D, hd, hw⟩ := h.out
  refine ⟨u.comap f, ?_, fun n t ↦ Prod.map f f ⁻¹' D n (f ∘ t),
    fun n t ↦ preimage_mem_comap (hd _ _), fun s hs z hz ↦ ?_⟩
  · exact (congrArg (TopologicalSpace.induced f) he).trans hf.isInducing.eq_induced.symm
  · obtain ⟨y, hy⟩ := hw (f ∘ s) hs (f z) hz
    obtain ⟨x, rfl⟩ := hf.isClosed_range.mem_of_tendsto hy
      (Eventually.of_forall fun n ↦ mem_range_self (s n))
    exact ⟨x, hf.tendsto_nhds_iff.mpr hy⟩

/-- Homeomorphism invariance. -/
theorem invariant (e : X ≃ₜ Y) : ProximalSpace X ↔ ProximalSpace Y :=
  ⟨fun _ ↦ of_closedEmbedding e.symm.isClosedEmbedding,
    fun _ ↦ of_closedEmbedding e.isClosedEmbedding⟩

end ProximalSpace

/-- In the strong Choquet game the responding player forces nonempty intersection.
Using arbitrary neighbourhoods instead of open ones is equivalent, by passing to
interiors when simulating the other game. -/
class StronglyChoquetSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- A response depends on the marked neighbourhoods chosen so far. -/
  out : ∃ V : (n : ℕ) → (Fin n → X × Set X) → X × Set X → Set X,
    (∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2) ∧
    ∀ p : ℕ → X × Set X, (∀ n, (p n).2 ∈ 𝓝 (p n).1) →
      (∀ n, (p (n + 1)).2 ⊆ V n (past p n) (p n)) → ∃ x, ∀ n, x ∈ (p n).2

namespace StronglyChoquetSpace

/-- Transport the marked sets, play, and pull the answers back. -/
theorem map (e : X ≃ₜ Y) [h : StronglyChoquetSpace Y] : StronglyChoquetSpace X := by
  obtain ⟨V, hv, hw⟩ := h.out
  let f (p : X × Set X) := (e p.1, e '' p.2)
  have hm (p) (hp : p.2 ∈ 𝓝 p.1) : (f p).2 ∈ 𝓝 (f p).1 := e.isOpenMap.image_mem_nhds hp
  refine ⟨fun n t p ↦ e ⁻¹' V n (f ∘ t) (f p), fun n t p hp ↦
    ⟨e.continuous.continuousAt.preimage_mem_nhds (hv _ _ _ (hm p hp)).1, fun _ hx ↦
      (e.injective.mem_set_image).mp ((hv _ _ _ (hm p hp)).2 hx)⟩, fun p hp hr ↦ ?_⟩
  obtain ⟨y, hy⟩ := hw (f ∘ p) (fun n ↦ hm _ (hp n))
    (fun n ↦ image_subset_iff.mpr (hr n))
  exact ⟨e.symm y, fun n ↦ (e.injective.mem_set_image).mp (by rw [e.apply_symm_apply]; exact hy n)⟩

/-- Homeomorphism invariance. -/
theorem invariant (e : X ≃ₜ Y) : StronglyChoquetSpace X ↔ StronglyChoquetSpace Y :=
  ⟨fun _ ↦ map e.symm, fun _ ↦ map e⟩

/-- Refine every move to a rectangle and run the two strategies in parallel. -/
theorem prod (h : StronglyChoquetSpace X) (k : StronglyChoquetSpace Y) :
    StronglyChoquetSpace (X × Y) := by
  classical
  obtain ⟨U, hu, hw⟩ := h.out
  obtain ⟨V, hv, hz⟩ := k.out
  have he (p : (X × Y) × Set (X × Y)) : ∃ A B, p.2 ∈ 𝓝 p.1 →
      A ∈ 𝓝 p.1.1 ∧ B ∈ 𝓝 p.1.2 ∧ A ×ˢ B ⊆ p.2 := by
    by_cases hp : p.2 ∈ 𝓝 p.1
    · rw [nhds_prod_eq] at hp
      obtain ⟨A, ha, B, hb, hs⟩ := mem_prod_iff.mp hp
      exact ⟨A, B, fun _ ↦ ⟨ha, hb, hs⟩⟩
    · exact ⟨∅, ∅, fun h ↦ (hp h).elim⟩
  choose A B hab using he
  let f (p : (X × Y) × Set (X × Y)) := (p.1.1, A p)
  let g (p : (X × Y) × Set (X × Y)) := (p.1.2, B p)
  refine ⟨fun n t p ↦ U n (f ∘ t) (f p) ×ˢ V n (g ∘ t) (g p), fun n t p hp ↦ ?_,
    fun p hp hr ↦ ?_⟩
  · obtain ⟨ha, hb, hs⟩ := hab p hp
    obtain ⟨h₁, h₂⟩ := hu n (f ∘ t) (f p) ha
    obtain ⟨h₃, h₄⟩ := hv n (g ∘ t) (g p) hb
    exact ⟨prod_mem_nhds h₁ h₃, (prod_mono h₂ h₄).trans hs⟩
  · have ha (n) := (hab _ (hp n)).1
    have hb (n) := (hab _ (hp n)).2.1
    have hs (n) := (hab _ (hp (n + 1))).2.2.trans (hr n)
    obtain ⟨x, hx⟩ := hw (f ∘ p) ha fun n a h ↦
      (hs n (show (a, _) ∈ _ from ⟨h, mem_of_mem_nhds (hb _)⟩)).1
    obtain ⟨y, hy⟩ := hz (g ∘ p) hb fun n b h ↦
      (hs n (show (_, b) ∈ _ from ⟨mem_of_mem_nhds (ha _), h⟩)).2
    exact ⟨(x, y), fun n ↦ (hab _ (hp n)).2.2 ⟨hx n, hy n⟩⟩

/-- It suffices to specify a condition on the reply at each round, and show
that every play respecting it has a point in the intersection. -/
theorem tactic (R : ℕ → X → Set X → Set X → Prop)
    (step : ∀ n x U, U ∈ 𝓝 x → ∃ V ∈ 𝓝 x, V ⊆ U ∧ R n x U V)
    (win : ∀ (x : ℕ → X) (U : ℕ → Set X), (∀ n, U n ∈ 𝓝 (x n)) → Antitone U →
      (∀ n, ∃ V ∈ 𝓝 (x n), V ⊆ U n ∧ R n (x n) (U n) V ∧ U (n + 1) ⊆ V) →
      ∃ y, ∀ n, y ∈ U n) : StronglyChoquetSpace X := by
  classical
  have he (n x U) : ∃ V, U ∈ 𝓝 x → V ∈ 𝓝 x ∧ V ⊆ U ∧ R n x U V := by
    by_cases h : U ∈ 𝓝 x
    · obtain ⟨V, hv⟩ := step n x U h
      exact ⟨V, fun _ ↦ hv⟩
    · exact ⟨∅, fun h' ↦ (h h').elim⟩
  choose V hv using he
  refine ⟨fun n _ p ↦ V n p.1 p.2, fun n _ p h ↦ ⟨(hv _ _ _ h).1, (hv _ _ _ h).2.1⟩,
    fun p hp hr ↦ win (fun n ↦ (p n).1) (fun n ↦ (p n).2) hp
      (antitone_nat_of_succ_le fun n ↦ (hr n).trans (hv n _ _ (hp n)).2.1) ?_⟩
  exact fun n ↦ ⟨_, (hv n _ _ (hp n)).1, (hv n _ _ (hp n)).2.1,
    (hv n _ _ (hp n)).2.2, hr n⟩

/-- Any countable family of nonempty open sets already has nonempty intersection. -/
theorem intersection (h : ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, (U n).Nonempty) →
    ∃ x, ∀ n, x ∈ U n) : StronglyChoquetSpace X := by
  refine tactic (fun _ _ _ _ ↦ True) (fun _ _ _ hu ↦ ⟨_, hu, Subset.rfl, trivial⟩)
    fun x U hu _ _ ↦ ?_
  obtain ⟨y, hy⟩ := h (fun n ↦ interior (U n)) (fun _ ↦ isOpen_interior)
    (fun n ↦ ⟨_, mem_interior_iff_mem_nhds.mpr (hu n)⟩)
  exact ⟨y, fun n ↦ interior_subset (hy n)⟩

/-- A generic point lies in every nonempty open set. -/
theorem generic [h : HasGenericPoint X] : StronglyChoquetSpace X := by
  obtain ⟨x, hx⟩ := h.out
  refine intersection fun U hu hn ↦ ⟨x, fun n ↦ ?_⟩
  obtain ⟨y, hy⟩ := hn n
  exact (hx y).mem_open (hu n) hy


/-- Closed replies trap an ultrafilter following the marked points. -/
theorem cech [h : CechCompleteSpace X] : StronglyChoquetSpace X := by
  have := h.t35
  obtain ⟨B, hb, hc⟩ := h.covers
  refine tactic (fun n x _ V ↦ IsClosed V ∧ V ⊆ B n x) (fun n x U hu ↦ ?_)
    fun x U hu ha hr ↦ ?_
  · obtain ⟨V, hv, hcl, hs⟩ := exists_mem_nhds_isClosed_subset (inter_mem hu (hb n x))
    exact ⟨V, hv, hs.trans inter_subset_left, hcl, hs.trans inter_subset_right⟩
  · choose V hv hs hcl hsub using hr
    let F := Ultrafilter.of (Filter.map x atTop)
    have hm (n) : V n ∈ F := Ultrafilter.of_le _ (mem_atTop_sets.mpr
      ⟨n + 1, fun m hm ↦ hsub n (ha hm (mem_of_mem_nhds (hu m)))⟩)
    obtain ⟨y, hy⟩ := hc F fun n ↦ ⟨x n, mem_of_superset (hm n) (hcl n).2⟩
    exact ⟨y, fun n ↦ hs n ((hcl n).1.mem_of_tendsto
      (show Tendsto id (F : Filter X) (𝓝 y) from hy) (hm n))⟩

/-- Compact closed neighbourhoods permit nested compact replies. -/
theorem locally_compact [LocallyCompactSpace X] [RegularSpace X] :
    StronglyChoquetSpace X := by
  refine tactic (fun _ _ _ V ↦ IsCompact V ∧ IsClosed V) (fun _ x U hu ↦ ?_)
    fun x U hu _ hr ↦ ?_
  · obtain ⟨V, hv, hc, hx, hs⟩ := exists_compact_closed_between
      isCompact_singleton isOpen_interior (singleton_subset_iff.mpr
        (mem_interior_iff_mem_nhds.mpr hu))
    exact ⟨V, mem_interior_iff_mem_nhds.mp (hx rfl), hs.trans interior_subset, hv, hc⟩
  · choose V hv hs hc hr using hr
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed V
      (fun n ↦ (hs _).trans (hr n)) (fun n ↦ ⟨_, mem_of_mem_nhds (hv n)⟩)
      (hc 0).1 (fun n ↦ (hc n).2)
    exact ⟨y, fun n ↦ hs n (mem_iInter.mp hy n)⟩

/-- Finite neighbourhoods permit finite replies. -/
theorem locally_finite [LocallyFiniteSpace X] : StronglyChoquetSpace X := by
  refine tactic (fun _ _ _ V ↦ V.Finite) (fun _ x U hu ↦ ?_)
    fun x U hu ha hr ↦ ?_
  · obtain ⟨V, hv, hf⟩ := LocallyFiniteSpace.out x
    exact ⟨_, inter_mem hu hv, inter_subset_left, hf.subset inter_subset_right⟩
  · obtain ⟨_, -, -, hf, hs⟩ := hr 0
    have hfin := hf.subset hs
    have hn (n : ℕ) : (U (n + 1)).Nonempty := ⟨_, mem_of_mem_nhds (hu _)⟩
    let _ : TopologicalSpace X := ⊥
    have : DiscreteTopology X := ⟨rfl⟩
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ U (n + 1)) (fun n ↦ ha (Nat.le_succ _)) hn hfin.isCompact
      (fun _ ↦ isClosed_discrete _)
    exact ⟨y, fun n ↦ ha (Nat.le_succ n) (mem_iInter.mp hy n)⟩

/-- Choose marked sets meeting successive dense open sets. -/
theorem baire [h : StronglyChoquetSpace X] : BaireSpace X := by
  obtain ⟨V, hv, hw⟩ := h.out
  classical
  constructor
  intro D ho hd
  rw [dense_iff_inter_open]
  intro U hu hn
  let B (n : ℕ) (t : Fin n → X × Set X) : Set X :=
    match n with
    | 0 => U
    | n + 1 => if (t (Fin.last n)).2 ∈ 𝓝 (t (Fin.last n)).1 then
        V n (t ∘ Fin.castSucc) (t (Fin.last n)) else U
  have hb (n : ℕ) (t : Fin n → X × Set X) : (interior (B n t)).Nonempty := by
    cases n with
    | zero => simpa [B, hu.interior_eq] using hn
    | succ n =>
      simp only [B]
      split
      · rename_i hp
        exact ⟨_, mem_interior_iff_mem_nhds.mpr (hv _ _ _ hp).1⟩
      · rwa [hu.interior_eq]
  obtain ⟨p, hp⟩ := WSpace.play (fun n t ↦ {p : X × Set X |
      p.2 ∈ 𝓝 p.1 ∧ p.2 ⊆ D n ∧ p.2 ⊆ B n t}) (fun n t ↦ by
    obtain ⟨x, hx, hy⟩ := (hd n).inter_open_nonempty _ isOpen_interior (hb n t)
    exact ⟨(x, _), inter_mem ((ho n).mem_nhds hy) (mem_interior_iff_mem_nhds.mp hx),
      inter_subset_left, inter_subset_right⟩)
  obtain ⟨y, hy⟩ := hw p (fun n ↦ (hp n).1) fun n ↦ by
    have hh : (past p (n + 1) (Fin.last n)).2 ∈ 𝓝 (past p (n + 1) (Fin.last n)).1 :=
      (hp n).1
    have h' := (hp (n + 1)).2.2
    simp only [B, ite_eq_left hh] at h'
    exact h'
  exact ⟨y, (hp 0).2.2 (hy 0), mem_iInter.mpr fun n ↦ (hp n).2.1 (hy n)⟩


/-- In an uncountable space, the union of countably many countable
complements misses some point. -/
theorem small_complements [Uncountable X] (h : ∀ U : Set X, IsOpen U → U.Nonempty →
    Uᶜ.Countable) : StronglyChoquetSpace X := by
  refine intersection fun U hu hn ↦ ?_
  by_contra! h'
  apply not_countable_univ (α := X)
  refine (countable_iUnion fun n ↦ h _ (hu n) (hn n)).mono fun x _ ↦ ?_
  obtain ⟨n, hxn⟩ := h' x
  exact mem_iUnion.mpr ⟨n, hxn⟩

/-- Uncountable spaces with the cofinite topology. -/
theorem cofinite [Uncountable X] [HasCofiniteTopology X] : StronglyChoquetSpace X :=
  small_complements fun U hu hn ↦ ((HasCofiniteTopology.out U).mp hu hn).countable

/-- Uncountable spaces with the cocountable topology. -/
theorem cocountable {A : Type*} [Uncountable A] : StronglyChoquetSpace (CocountableTopology A) := by
  have := CocountableTopology.uncountable (X := A)
  exact small_complements fun _ hu ↦ CocountableTopology.isOpen_iff.mp hu

/-- A nonseparable space whose open sets form a chain. -/
theorem chain [h : HereditarilyConnectedSpace X] (hn : ¬SeparableSpace X) :
    StronglyChoquetSpace X := by
  refine intersection fun U hu he ↦ ?_
  choose x hx using he
  have hd : ¬Dense (range x) := fun h ↦ hn ⟨_, countable_range x, h⟩
  rw [dense_iff_inter_open] at hd
  push Not at hd
  obtain ⟨V, hv, ⟨y, hy⟩, hV⟩ := hd
  refine ⟨y, fun n ↦ ?_⟩
  have hns : ¬ U n ⊆ V := fun hs ↦
    (show (V ∩ range x).Nonempty from ⟨_, hs (hx n), mem_range_self n⟩).ne_empty hV
  exact ((hereditarilyConnectedSpace_iff_isChain_isOpen.mp h (hu n) hv
    (fun e ↦ hns e.subset)).resolve_left hns) hy

/-- Weak local compactness and R₁ give regularity and a local base of compact sets. -/
theorem weak [WeaklyLocallyCompactSpace X] [R1Space X] : StronglyChoquetSpace X :=
  locally_compact

/-- On the ordinary part of the space, choose neighbourhoods having compact
image in a Hausdorff space. Outside it, force any change of point into that part. -/
theorem compact_part [T2Space Y] (D : Set X) (f : X → Y) (hi : InjOn f D)
    (he : ∀ x ∉ D, insert x D ∈ 𝓝 x)
    (hk : ∀ x ∈ D, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, V ⊆ U ∧ V ⊆ D ∧ IsCompact (f '' V)) :
    StronglyChoquetSpace X := by
  refine tactic (fun _ x _ V ↦ V ⊆ insert x D ∧ (x ∈ D → IsCompact (f '' V)))
    (fun n x U hu ↦ ?_) fun x U hu ha hr ↦ ?_
  · by_cases hx : x ∈ D
    · obtain ⟨V, hv, hs, hd, hc⟩ := hk x hx U hu
      exact ⟨V, hv, hs, hd.trans (subset_insert _ _), fun _ ↦ hc⟩
    exact ⟨_, inter_mem hu (he _ hx), inter_subset_left, inter_subset_right, fun h ↦
      (hx h).elim⟩
  · choose V hv hs hc hr using hr
    have hd (n) : V n ⊆ insert (x n) D := (hc n).1
    have hx (n) : x (n + 1) ∈ insert (x n) D := hd n (hr n (mem_of_mem_nhds (hu _)))
    by_cases h : ∃ m, x m ∈ D
    · obtain ⟨m, hm⟩ := h
      have hm' (n) : x (m + n) ∈ D := by
        induction n with
        | zero => exact hm
        | succ n ih => exact (insert_eq_of_mem ih ▸ hx (m + n) : x (m + n + 1) ∈ D)
      have hv' (n) : V (m + n) ⊆ D := (hd _).trans (insert_subset (hm' n) Subset.rfl)
      have hc' (n) := (hc _).2 (hm' n)
      obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
        (fun n ↦ f '' V (m + n)) (fun n ↦ image_mono ((hs _).trans (hr (m + n))))
        (fun n ↦ ⟨_, mem_image_of_mem f (mem_of_mem_nhds (hv _))⟩) (hc' 0)
        (fun n ↦ (hc' n).isClosed)
      obtain ⟨z, hz, heq⟩ := mem_iInter.mp hy 0
      refine ⟨z, fun n ↦ ha (Nat.le_add_left n m) (hs _ ?_)⟩
      obtain ⟨w, hw, hw'⟩ := mem_iInter.mp hy n
      exact (hi (hv' n hw) (hv' 0 hz) (hw'.trans heq.symm)) ▸ hw
    · push Not at h
      have hconst (n) : x n = x 0 := by
        induction n with
        | zero => rfl
        | succ n ih => exact ((hx n).resolve_right (h _)).trans ih
      exact ⟨x 0, fun n ↦ hconst n ▸ mem_of_mem_nhds (hu n)⟩

/-- A neighbourhood base with compact images suffices everywhere. -/
theorem compact_image [T2Space Y] (f : X → Y) (hi : Injective f)
    (hk : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, V ⊆ U ∧ IsCompact (f '' V)) :
    StronglyChoquetSpace X := by
  refine compact_part univ f hi.injOn (fun _ h ↦ (h trivial).elim) fun x _ U hu ↦ ?_
  obtain ⟨V, hv, hs, hc⟩ := hk x U hu
  exact ⟨V, hv, hs, subset_univ _, hc⟩

/-- Isolated points get singleton replies, the unique exception can only repeat. -/
theorem almost_discrete [h : AlmostDiscreteSpace X] : StronglyChoquetSpace X := by
  obtain ⟨p, -, hp⟩ := (almostDiscreteSpace_iff X).mp h
  refine tactic (fun _ x _ V ↦ x ≠ p → V = {x}) (fun n x U hu ↦ ?_)
    fun x U hu ha hr ↦ ?_
  · by_cases hx : x = p
    · exact ⟨_, hu, Subset.rfl, fun hn ↦ (hn hx).elim⟩
    · exact ⟨{x}, (hp x hx).mem_nhds rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hu),
        fun _ ↦ rfl⟩
  · by_cases h : ∃ n, x n ≠ p
    · obtain ⟨n, hn⟩ := h
      obtain ⟨V, -, -, hv, hs⟩ := hr n
      rw [hv hn] at hs
      refine ⟨x n, fun m ↦ ?_⟩
      have hx := mem_of_mem_nhds (hu (max m (n + 1)))
      exact (mem_singleton_iff.mp (hs (ha (le_max_right _ _) hx))) ▸ ha (le_max_left _ _) hx
    · push Not at h
      exact ⟨p, fun n ↦ h n ▸ mem_of_mem_nhds (hu n)⟩


/-- Play a member of a base whose descending sequences have nonempty intersection. -/
theorem cylinders {ι : Type*} (C : X → ι → Set X)
    (hn : ∀ x U, U ∈ 𝓝 x → ∃ i, C x i ∈ 𝓝 x ∧ C x i ⊆ U)
    (hw : ∀ (x : ℕ → X) (i : ℕ → ι), Antitone (fun n ↦ C (x n) (i n)) →
      (⋂ n, C (x n) (i n)).Nonempty) : StronglyChoquetSpace X := by
  refine tactic (fun _ x _ V ↦ ∃ i, V = C x i) (fun _ x U hu ↦ ?_) fun x U _ _ hr ↦ ?_
  · obtain ⟨i, hi, hs⟩ := hn x U hu
    exact ⟨_, hi, hs, i, rfl⟩
  · choose V _ hs hi hr using hr
    choose i he using hi
    have ha : Antitone V := antitone_nat_of_succ_le fun n ↦ (hs _).trans (hr n)
    obtain ⟨y, hy⟩ := hw x i (by simpa only [← he] using ha)
    exact ⟨y, fun n ↦ hs n (by rw [he]; exact mem_iInter.mp hy n)⟩

open DiscreteNaturalsPower in
/-- In powers of the naturals, fix finitely many coordinates at each step. -/
theorem naturals {ι : Type*} : StronglyChoquetSpace (ι → ℕ) := by
  refine cylinders cylinder (fun x U hu ↦ ?_) nonempty_iInter_cylinder
  obtain ⟨F, hf⟩ := exists_cylinder isOpen_interior (mem_interior_iff_mem_nhds.mpr hu)
  exact ⟨F, (isOpen_cylinder _ _).mem_nhds (mem_cylinder _ _), hf.trans interior_subset⟩

open LexicographicIntegerOmegaOne in
/-- In the lexicographic power the corresponding cylinders prescribe initial segments. -/
theorem lex : StronglyChoquetSpace LexicographicIntegerOmegaOne := by
  refine cylinders cylinder (fun x U hu ↦ ?_) nonempty_iInter_cylinder
  obtain ⟨a, _, ha⟩ := (nhds_basis x).mem_iff.mp hu
  exact ⟨a, (isOpen_cylinder _ _).mem_nhds (mem_cylinder _ _), ha⟩

open BoxRealPower in
/-- Compactness of each closed box in the product topology suffices. -/
theorem box : StronglyChoquetSpace BoxRealPower.Space := by
  refine compact_image equivSequences equivSequences.injective fun x U hu ↦ ?_
  obtain ⟨b, hb, hs⟩ := exists_block_mem isOpen_interior (mem_interior_iff_mem_nhds.mpr hu)
  refine ⟨b.closedSet, mem_of_superset (b.isOpen.mem_nhds hb) b.open_subset_closed,
    hs.trans interior_subset, ?_⟩
  rw [show ⇑equivSequences '' b.closedSet = b.productSet from equivSequences.image_preimage _]
  exact b.compact

open SorgenfreyLine in
/-- A short closed interval is a lower-limit neighbourhood of its left endpoint. -/
theorem sorgenfrey : StronglyChoquetSpace SorgenfreyLine := by
  refine compact_image toReal toReal.injective fun x U hu ↦ ?_
  obtain ⟨y, hy, hs⟩ := (nhds_basis_Ico x).mem_iff.mp hu
  obtain ⟨z, hz, hz'⟩ := exists_between hy
  refine ⟨Icc x z, mem_of_superset ((nhds_basis_Ico x).mem_of_mem hz) Ico_subset_Icc_self,
    (Icc_subset_Ico_right hz').trans hs, ?_⟩
  have he : toReal '' Icc x z = Icc (toReal x) (toReal z) := by
    ext t
    obtain ⟨w, rfl⟩ := toReal.surjective t
    rw [toReal.injective.mem_set_image]
    rfl
  rw [he]
  exact isCompact_Icc

/-- A refinement obtained by isolating points of a locally compact Hausdorff space. -/
theorem isolated_refinement [T2Space Y] [LocallyCompactSpace Y] (e : X ≃ Y)
    (h : ∀ x, IsOpen ({x} : Set X) ∨ 𝓝 x = comap e (𝓝 (e x))) :
    StronglyChoquetSpace X := by
  refine compact_image e e.injective fun x U hu ↦ ?_
  rcases h x with hx | hx
  · exact ⟨{x}, hx.mem_nhds rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hu),
      by rw [image_singleton]; exact isCompact_singleton⟩
  rw [hx] at hu ⊢
  obtain ⟨V, hv, hs⟩ := mem_comap.mp hu
  obtain ⟨K, hk, hkv, hc⟩ := LocallyCompactSpace.local_compact_nhds _ _ hv
  exact ⟨_, preimage_mem_comap hk, (preimage_mono hkv).trans hs, by rwa [e.image_preimage]⟩

open MichaelLine in
/-- Isolate the irrationals. -/
theorem michael : StronglyChoquetSpace MichaelLine := by
  apply isolated_refinement toReal
  intro x
  by_cases hx : Irrational (toReal x)
  · exact .inl (isOpen_singleton hx)
  exact .inr (nhds_of_not_irrational hx)

open DiscreteExtension in
/-- Isolate an arbitrary subset of the real line. -/
theorem discrete_extension {D : Set ℝ} : StronglyChoquetSpace (DiscreteExtension D) := by
  apply isolated_refinement toReal
  intro x
  by_cases hx : toReal x ∈ D
  · exact .inl (isOpen_singleton hx)
  exact .inr (nhds_of_notMem hx)

/-- The topology of the line may change arbitrarily at zero. -/
theorem at_zero (e : X ≃ ℝ) (hc : Continuous e)
    (h : ∀ x ≠ 0, ContinuousAt e.symm x) : StronglyChoquetSpace X := by
  let D := {x | e x ≠ 0}
  refine compact_part D e e.injective.injOn (fun x hx ↦ ?_) fun x hx U hu ↦ ?_
  · refine mem_of_superset univ_mem fun y _ ↦ ?_
    by_cases hy : e y = 0
    · exact Or.inl (e.injective (hy.trans (not_not.mp hx).symm))
    exact Or.inr hy
  · have hv : e.symm ⁻¹' U ∈ 𝓝 (e x) := h _ hx (by simpa using hu)
    obtain ⟨K, hk, hs, hK⟩ := LocallyCompactSpace.local_compact_nhds _ _
      (inter_mem hv (isClosed_singleton.isOpen_compl.mem_nhds (show e x ∉ ({0} : Set ℝ) from hx)))
    refine ⟨_, hc.continuousAt.preimage_mem_nhds hk, fun y hy ↦ ?_, fun y hy ↦ (hs hy).2,
      by rwa [e.image_preimage]⟩
    simpa using (show e.symm (e y) ∈ U from (hs hy).1)

/-- The K-topology changes neighbourhoods only at zero. -/
theorem kTopology : StronglyChoquetSpace KTopology :=
  at_zero KTopology.toReal KTopology.continuous_toReal fun _ h ↦
    KTopology.continuousAt_toReal_symm h

open DeletedSequenceOfIntervals in
/-- The deleted intervals likewise accumulate only at zero. -/
theorem deletedSequence : StronglyChoquetSpace DeletedSequenceOfIntervals :=
  at_zero toReal continuous_toReal fun _ h ↦ continuousAt_toReal_symm h


/-- Closed-set collapses of locally compact spaces. Away from the collapsed
point, compact neighbourhoods disjoint from the collapsed set still work. -/
theorem collapse [LocallyCompactSpace X] {A : Set X} (hc : IsClosed A)
    [T2Space (Collapse A)] : StronglyChoquetSpace (Collapse A) := by
  let D := Collapse.mk A '' Aᶜ
  refine compact_part D id injective_id.injOn (fun x hx ↦ ?_) ?_
  · obtain ⟨a, rfl⟩ := Collapse.surjective_mk x
    have ha : a ∈ A := by_contra fun h ↦ hx ⟨a, h, rfl⟩
    refine mem_of_superset univ_mem fun y _ ↦ ?_
    obtain ⟨b, rfl⟩ := Collapse.surjective_mk y
    by_cases hb : b ∈ A
    · exact .inl (Collapse.mk_eq_mk_of_mem hb ha)
    exact .inr ⟨b, hb, rfl⟩
  · rintro _ ⟨a, ha, rfl⟩ U hu
    obtain ⟨K, hk, hs, hK⟩ := LocallyCompactSpace.local_compact_nhds _ _
      (inter_mem (hc.isOpen_compl.mem_nhds ha)
        (Collapse.continuous_mk.continuousAt.preimage_mem_nhds hu))
    refine ⟨_, ?_, image_subset_iff.mpr (hs.trans inter_subset_right),
      image_mono (hs.trans inter_subset_left),
      by rw [image_id]; exact hK.image Collapse.continuous_mk⟩
    exact mem_of_superset ((Collapse.isOpen_image_mk isOpen_interior
      (fun _ h h' ↦ ((hs (interior_subset h)).1 h').elim)).mem_nhds
        (mem_image_of_mem _ (mem_interior_iff_mem_nhds.mpr hk))) (image_mono interior_subset)

/-- Collapse the integers in the line. -/
theorem bouquet : StronglyChoquetSpace CountableBouquet := collapse isClosed_integerPoints

open RadialInterval in
/-- Collapse the origins of the disjoint union of lines. -/
theorem radial : StronglyChoquetSpace RadialInterval := by
  have := wedge_props.1
  have := wedge_props.2.1
  exact map homeomorphWedge (h := collapse isClosed_zeroSet)

open DoubleOriginPlane in
/-- Off the two origins the ordinary punctured plane supplies compact neighbourhoods. -/
theorem doubleOrigin : StronglyChoquetSpace DoubleOriginPlane := by
  have := DoubleOriginPlane.t2Space
  have := isOpen_punctured.locallyCompactSpace
  have he (x : DoubleOriginPlane) : x ∉ range away → x = origin' ∨ x = pt 0 := by
    intro h
    rcases eq_origin'_or_eq_pt x with rfl | ⟨z, rfl⟩
    · exact .inl rfl
    by_cases hz : z = 0
    · exact .inr (congrArg pt hz)
    exact (h ⟨⟨z, hz⟩, rfl⟩).elim
  refine compact_part (range away) proj ?_ ?_ ?_
  · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ h
    exact congrArg away (Subtype.ext h)
  · intro x hx
    have hfin : (insert x (range away))ᶜ.Finite :=
      (toFinite ({origin', pt 0} : Set DoubleOriginPlane)).subset fun y hy ↦
        he y fun h ↦ hy (.inr h)
    exact (isClosed_compl_iff.mp hfin.isClosed).mem_nhds (.inl rfl)
  · rintro _ ⟨z, rfl⟩ U hu
    obtain ⟨K, hk, hs, hc⟩ := LocallyCompactSpace.local_compact_nhds _ _
      (isOpenEmbedding_away.continuous.continuousAt.preimage_mem_nhds hu)
    exact ⟨_, isOpenEmbedding_away.isOpenMap.image_mem_nhds hk, image_subset_iff.mpr hs,
      image_subset_range _ _, (hc.image isOpenEmbedding_away.continuous).image continuous_proj⟩


/-- If every neighbourhood contains one that is open in an underlying locally
compact Hausdorff topology except possibly at the centre, a change of centre
allows a compact reply inside the preceding move in that underlying topology. -/
theorem punctured_open [T2Space Y] [LocallyCompactSpace Y] (f : X → Y)
    (hi : Injective f) (hc : Continuous f)
    (hr : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, V ⊆ U ∧
      ∀ y ∈ V, y ≠ x → f '' U ∈ 𝓝 (f y)) : StronglyChoquetSpace X := by
  classical
  have step (A : Set Y) (p : X × Set X) :
      ∃ V, p.2 ∈ 𝓝 p.1 → V ∈ 𝓝 p.1 ∧ V ⊆ p.2 ∧
      (∀ y ∈ V, y ≠ p.1 → f '' p.2 ∈ 𝓝 (f y)) ∧
      IsCompact (closure (f '' V)) ∧ (A ∈ 𝓝 (f p.1) → closure (f '' V) ⊆ A) := by
    by_cases hp : p.2 ∈ 𝓝 p.1
    · obtain ⟨V, hv, hs, he⟩ := hr p.1 p.2 hp
      let B := if A ∈ 𝓝 (f p.1) then A else univ
      have hb : B ∈ 𝓝 (f p.1) := by unfold B; split <;> first | assumption | exact univ_mem
      obtain ⟨K, hk, hsub, hK⟩ := LocallyCompactSpace.local_compact_nhds _ _ hb
      have hcl : closure (f '' (V ∩ f ⁻¹' K)) ⊆ K :=
        closure_minimal (image_subset_iff.mpr inter_subset_right) hK.isClosed
      refine ⟨_, fun _ ↦ ⟨inter_mem hv (hc.continuousAt.preimage_mem_nhds hk),
        inter_subset_left.trans hs, fun y hy ↦ he y hy.1,
        hK.of_isClosed_subset isClosed_closure hcl, fun ha ↦ ?_⟩⟩
      simpa only [B, ite_eq_left ha] using hcl.trans hsub
    exact ⟨∅, fun h ↦ (hp h).elim⟩
  choose V hv using step
  let prev (n : ℕ) (t : Fin n → X × Set X) : Set Y :=
    match n with
    | 0 => univ
    | n + 1 => f '' (t (Fin.last n)).2
  refine ⟨fun n t ↦ V (prev n t), fun n t p hp ↦
    ⟨(hv _ _ hp).1, (hv _ _ hp).2.1⟩, fun p hp hs ↦ ?_⟩
  let W (n) := V (prev n (past p n)) (p n)
  have hw (n) := hv (prev n (past p n)) (p n) (hp n)
  have ha : Antitone (fun n ↦ (p n).2) :=
    antitone_nat_of_succ_le fun n ↦ (hs n).trans (hw n).2.1
  by_cases h : ∀ n, ∃ m ≥ n, (p (m + 1)).1 ≠ (p m).1
  · have hd (n) : closure (f '' W (n + 1)) ⊆ closure (f '' W n) :=
      closure_mono (image_mono ((hw _).2.1.trans (hs n)))
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      _ hd (fun n ↦ ⟨_, subset_closure (mem_image_of_mem f (mem_of_mem_nhds (hw n).1))⟩)
      (hw 0).2.2.2.1 (fun _ ↦ isClosed_closure)
    have he (n) : y ∈ f '' (p n).2 := by
      obtain ⟨m, hm, hne⟩ := h n
      have hy' := (hw m).2.2.1 _ (hs m (mem_of_mem_nhds (hp _))) hne
      exact image_mono (ha hm) ((hw (m + 1)).2.2.2.2 hy' (mem_iInter.mp hy (m + 1)))
    obtain ⟨x, -, rfl⟩ := he 0
    exact ⟨x, fun n ↦ hi.mem_set_image.mp (he n)⟩
  · push Not at h
    obtain ⟨n, hn⟩ := h
    have he (m : ℕ) : (p (n + m)).1 = (p n).1 := by
      induction m with
      | zero => rfl
      | succ m ih => exact (hn _ (Nat.le_add_right n m)).trans ih
    refine ⟨(p n).1, fun m ↦ ha (Nat.le_add_left m n) ?_⟩
    rw [← he m]
    exact mem_of_mem_nhds (hp _)

open DeletedDiscPlane in
private theorem deleted {S : Set ℝ} (h₀ : 0 ∉ S)
    (ha : ∀ a b, a ∉ S → b ∉ S → a + b ∉ S)
    (ho : ∀ p r, IsOpen (nbhd S p r \ {p})) : StronglyChoquetSpace (DeletedDiscPlane S) := by
  refine punctured_open toPlane toPlane_injective continuous_toPlane fun x U hu ↦ ?_
  obtain ⟨r, hr, hs⟩ := (hasBasis_nhds h₀ ha x).mem_iff.mp hu
  refine ⟨_, (hasBasis_nhds h₀ ha x).mem_of_mem hr, hs, fun y hy hne ↦ ?_⟩
  obtain ⟨z, hz, rfl⟩ := hy
  exact mem_of_superset ((ho (toPlane x) r).mem_nhds
    (show z ∈ _ from ⟨hz, fun h ↦ hne (congrArg ofPlane h)⟩))
    fun q h ↦ ⟨ofPlane q, hs ⟨q, h.1, rfl⟩, rfl⟩

open DeletedDiscPlane in
/-- After removing the centre the deleted diameter leaves two open half discs. -/
theorem deletedDiameter : StronglyChoquetSpace DeletedDiameter := by
  apply deleted DeletedDiameter.zero_notMem DeletedDiameter.add_notMem
  intro p r
  have he : nbhd {a : ℝ | a ≠ 0} p r \ {p} = disc p r ∩ {q | q.2 ≠ p.2} := by
    ext q
    refine ⟨fun h ↦ ⟨h.1.1, fun hq ↦ h.1.2 ⟨hq, fun hx ↦
      h.2 (Prod.ext (sub_eq_zero.mp hx) hq)⟩⟩, fun h ↦
      ⟨⟨h.1, notMem_deleted_of_ne h.2⟩, fun he ↦ h.2 (congrArg Prod.snd he)⟩⟩
  rw [he]
  exact (isOpen_disc _ _).inter (isOpen_ne_fun continuous_snd continuous_const)

/-- After removing the centre the deleted radius leaves an open slit disc. -/
theorem deletedRadius : StronglyChoquetSpace DeletedRadius :=
  deleted DeletedRadius.zero_notMem DeletedRadius.add_notMem DeletedRadius.isOpen_nbhd_diff


/-- An open Čech-complete subspace with discrete remainder suffices. -/
theorem complete_part [h : CechCompleteSpace Y] {e : Y → X} (he : IsOpenEmbedding e)
    (hd : ∀ x, insert x (range e) ∈ 𝓝 x) : StronglyChoquetSpace X := by
  have := h.t35
  obtain ⟨B, hb, hc⟩ := h.covers
  refine tactic (fun n x _ V ↦ V ⊆ insert x (range e) ∧ (x ∈ range e →
    ∃ y K, V = e '' K ∧ IsClosed K ∧ ∀ i ≤ n, K ⊆ B i y)) (fun n x U hu ↦ ?_)
    fun x U hu ha hr ↦ ?_
  · by_cases hx : x ∈ range e
    · obtain ⟨y, rfl⟩ := hx
      have hb' : (⋂ i ∈ Iic n, B i y) ∈ 𝓝 y :=
        (biInter_mem (finite_Iic _)).mpr fun _ _ ↦ hb _ _
      obtain ⟨K, hk, hcl, hs⟩ := exists_mem_nhds_isClosed_subset
        (inter_mem (he.continuous.continuousAt.preimage_mem_nhds hu) hb')
      exact ⟨_, he.isOpenMap.image_mem_nhds hk, image_subset_iff.mpr (hs.trans inter_subset_left),
        (image_subset_range _ _).trans (subset_insert _ _), fun _ ↦
        ⟨y, K, rfl, hcl, fun i hi _ hz ↦ mem_iInter₂.mp (hs hz).2 i hi⟩⟩
    exact ⟨_, inter_mem hu (hd _), inter_subset_left, inter_subset_right, fun h ↦ (hx h).elim⟩
  · choose V hv hs hw hr using hr
    have hx (n) : x (n + 1) ∈ insert (x n) (range e) :=
      (hw n).1 (hr n (mem_of_mem_nhds (hu _)))
    by_cases h : ∃ m, x m ∈ range e
    · obtain ⟨m, hm⟩ := h
      have hm' (n) : x (m + n) ∈ range e := by
        induction n with
        | zero => exact hm
        | succ n ih => exact (insert_eq_of_mem ih ▸ hx (m + n) : x (m + n + 1) ∈ range e)
      choose z hz using fun n ↦ hm' n
      choose y K hK hcl hB using fun n ↦ (hw _).2 (hm' n)
      let F := Ultrafilter.of (Filter.map z atTop)
      have hm (n) : K n ∈ F := by
        apply Ultrafilter.of_le (Filter.map z atTop)
        refine mem_atTop_sets.mpr ⟨n + 1, fun i hi ↦ he.injective.mem_set_image.mp ?_⟩
        rw [← hK, hz]
        exact hr _ (ha (show m + n + 1 ≤ m + i by omega) (mem_of_mem_nhds (hu _)))
      obtain ⟨w, hw⟩ := hc F fun n ↦ ⟨y n, mem_of_superset (hm n)
        (hB n n (Nat.le_add_left n m))⟩
      refine ⟨e w, fun n ↦ ha (Nat.le_add_left n m) (hs _ ?_)⟩
      rw [hK]
      exact mem_image_of_mem _ ((hcl n).mem_of_tendsto
        (show Tendsto id (F : Filter Y) (𝓝 w) from hw) (hm n))
    · push Not at h
      have hconst (n) : x n = x 0 := by
        induction n with
        | zero => rfl
        | succ n ih => exact ((hx n).resolve_right (h _)).trans ih
      exact ⟨x 0, fun n ↦ hconst n ▸ mem_of_mem_nhds (hu n)⟩

open PointedExtension in
/-- Restrict to the completely metrizable irrational subspace as soon as possible. -/
theorem pointed : StronglyChoquetSpace PointedIrrationalExtension := by
  let D := {x : ℝ | Irrational x}
  let e : D → PointedIrrationalExtension := fun x ↦ toReal.symm x
  have ho : IsOpenEmbedding e := by
    refine .of_continuous_injective_isOpenMap ?_ (fun _ _ h ↦
      Subtype.ext (toReal.symm.injective h)) ?_
    · refine continuous_iff_continuousAt.mpr fun x ↦ continuousAt_def.mpr fun s hs ↦ ?_
      obtain ⟨_, U, hu, hs⟩ := mem_nhds_iff'.mp hs
      change U ∈ 𝓝 (toReal (toReal.symm x.val)) at hu
      rw [Equiv.apply_symm_apply] at hu
      exact mem_of_superset (continuous_subtypeVal.continuousAt.preimage_mem_nhds hu)
        fun y hy ↦ hs (by simpa only [e, mem_preimage, Equiv.apply_symm_apply] using
          (show y.val ∈ D ∩ U from ⟨y.property, hy⟩))
    · intro U hu
      obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
      have he : e '' (Subtype.val ⁻¹' V) = toReal ⁻¹' (D ∩ V) := by
        ext x
        constructor
        · rintro ⟨y, hy, rfl⟩
          simpa only [e, mem_preimage, Equiv.apply_symm_apply] using
            (show y.val ∈ D ∩ V from ⟨y.property, hy⟩)
        exact fun hx ↦ ⟨⟨toReal x, hx.1⟩, hx.2, toReal.symm_apply_apply x⟩
      rw [he, preimage_inter]
      exact isOpen_preimage.inter (hv.preimage continuous_toReal)
  have : CechCompleteSpace D := CechCompleteSpace.of_completelyMetrizable
  exact complete_part ho fun x ↦ mem_nhds_iff'.mpr ⟨.inl rfl, univ, univ_mem,
    fun y hy ↦ .inr ⟨⟨toReal y, hy.1⟩, toReal.symm_apply_apply y⟩⟩

end StronglyChoquetSpace


namespace ProximalSpace

/-- A countable set of responses leaves countably many histories. Their
entourages give a countable list of open covers. Whenever each cover permits
a response near a fixed point satisfying a prescribed condition at each round,
one can make those choices converge. -/
theorem selection [h : ProximalSpace X] (A : Set X) (ha : A.Countable) :
    ∃ B : ℕ → X → Set X, (∀ i x, x ∈ B i x) ∧ (∀ i x, IsOpen (B i x)) ∧
      (∀ i x y, y ∈ B i x → x ∈ B i y) ∧
      ∀ (x : X) (P : ℕ → Set X),
      (∀ n i, ∃ y, x ∈ B i y ∧ (P n ∩ (B i y ∩ A)).Nonempty) →
      ∃ s : ℕ → X, (∀ n, s n ∈ P n ∩ A) ∧ ∃ z, Tendsto s atTop (𝓝 z) := by
  classical
  obtain ⟨u, he, D, hd, hw⟩ := h.out
  subst_vars
  have := ha.to_subtype
  let I := Σ n, Fin n → A
  have : Nonempty I := ⟨⟨0, Fin.elim0⟩⟩
  let R (i : I) := D i.1 (Subtype.val ∘ i.2)
  obtain ⟨g, hg⟩ := exists_surjective_nat (I × I)
  choose E hE hs ht using fun i : I ↦ comp_symm_mem_uniformity_sets
    (show R i ∈ uniformity X from hd _ _)
  choose F hF ho hsym hf using fun n ↦ comp_open_symm_mem_uniformity_sets
    (inter_mem (hE (g n).1) (hE (g n).2))
  let B (n : ℕ) (x : X) := {y | (x, y) ∈ F n}
  have hb (n y x d) (hx : x ∈ B n y) (hd : d ∈ B n y) :
      (x, d) ∈ E (g n).1 ∩ E (g n).2 := by
    have := hsym n
    exact hf n ⟨y, SetRel.symm _ hx, hd⟩
  refine ⟨B, fun i _ ↦ refl_mem_uniformity (hF i),
    fun i _ ↦ (ho i).preimage (continuous_const.prodMk continuous_id),
    fun i _ _ h ↦ by have := hsym i; exact SetRel.symm _ h, fun x P hp ↦ ?_⟩
  let prev (n : ℕ) (t : Fin n → A) : I :=
    match n with
    | 0 => ⟨0, Fin.elim0⟩
    | n + 1 => ⟨n, t ∘ Fin.castSucc⟩
  have step (n : ℕ) (t : Fin n → A) :
      {d : A | d.val ∈ P n ∧ (x, d.val) ∈ E ⟨n, t⟩ ∩ E (prev n t)}.Nonempty := by
    obtain ⟨i, hi⟩ := hg (⟨n, t⟩, prev n t)
    obtain ⟨y, hy, d, hd, hd', ha⟩ := hp n i
    have hu := hb _ _ _ _ hy hd'
    rw [hi] at hu
    exact ⟨⟨d, ha⟩, hd, hu⟩
  obtain ⟨s, hσ⟩ := WSpace.play _ step
  have hh (n) : ((s n).val, x) ∈ E ⟨n, past s n⟩ :=
    have := hs ⟨n, past s n⟩
    SetRel.symm _ (hσ n).2.1
  refine ⟨Subtype.val ∘ s, fun n ↦ ⟨(hσ n).1, (s n).property⟩,
    hw _ (fun n ↦ ht ⟨n, past s n⟩ ⟨x, hh n, (hσ (n + 1)).2.2⟩) x ?_⟩
  exact fun n ↦ ht ⟨n, past s n⟩ ⟨x, hh n, refl_mem_uniformity (hE _)⟩

/-- A separable proximal space has a countable base. -/
theorem second_countable [ProximalSpace X] [SeparableSpace X] : SecondCountableTopology X := by
  have := completelyRegular (X := X)
  obtain ⟨A, ha, hd⟩ := exists_countable_dense X
  obtain ⟨B, hb, ho, hsym, hw⟩ := selection A ha
  let C := {U : Set X | ∃ n, ∃ d ∈ A, U = B n d}
  have hc : C.Countable := by
    have := ha.to_subtype
    refine (countable_range fun p : ℕ × A ↦ B p.1 p.2.val).mono ?_
    rintro _ ⟨n, d, hd, rfl⟩
    exact ⟨(n, ⟨d, hd⟩), rfl⟩
  have hbase : IsTopologicalBasis C := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hu ↦ ?_
    · rintro _ ⟨n, d, -, rfl⟩
      exact ho _ _
    obtain ⟨K, hk, hcl, hs⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
    obtain ⟨L, hl, hcl', hs'⟩ := exists_mem_nhds_isClosed_subset (interior_mem_nhds.mpr hk)
    by_contra hn
    let P (n : ℕ) := if n % 2 = 0 then L else Kᶜ
    have hp (n i) : ∃ y, x ∈ B i y ∧ (P n ∩ (B i y ∩ A)).Nonempty := by
      by_cases h : n % 2 = 0
      · obtain ⟨d, hd', hdA⟩ := hd.inter_open_nonempty _
          (isOpen_interior.inter (ho i x)) ⟨x, mem_interior_iff_mem_nhds.mpr hl, hb _ _⟩
        exact ⟨x, hb _ _, d, by simpa only [P, ite_eq_left h] using interior_subset hd'.1,
          hd'.2, hdA⟩
      · obtain ⟨d, hdx, hdA⟩ := hd.inter_open_nonempty _ (ho i x) ⟨x, hb i x⟩
        let T := B i d
        have ht : ¬ T ⊆ U := fun he ↦ hn ⟨T, ⟨i, d, hdA, rfl⟩,
          hsym i x d hdx, he⟩
        obtain ⟨z, hz, hz'⟩ := not_subset.mp ht
        obtain ⟨w, hw, hwA⟩ := hd.inter_open_nonempty _
          (hcl.isOpen_compl.inter (ho i d)) ⟨z, fun h ↦ hz' (hs h), hz⟩
        exact ⟨d, hsym i x d hdx, w, by simpa only [P, ite_eq_right h] using hw.1, hw.2, hwA⟩
    obtain ⟨s, hs, z, hz⟩ := hw x P hp
    have hz' : z ∈ L := hcl'.mem_of_tendsto
      (hz.comp (show StrictMono (fun n : ℕ ↦ 2 * n) from fun a b h ↦ by dsimp; omega).tendsto_atTop)
      (Eventually.of_forall fun n ↦ by simpa [P] using (hs (2 * n)).1)
    have hz'' : z ∈ (interior K)ᶜ := isOpen_interior.isClosed_compl.mem_of_tendsto
      (hz.comp (show StrictMono (fun n : ℕ ↦ 2 * n + 1) from
        fun a b h ↦ by dsimp; omega).tendsto_atTop)
      (Eventually.of_forall fun n ↦ compl_subset_compl.mpr interior_subset
        (by simpa [P] using (hs (2 * n + 1)).1))
    exact hz'' (hs' hz')
  exact hbase.secondCountableTopology hc


/-- Closed countable sets in a submetrizable proximal space are Gδ. -/
theorem countable_gdelta [ProximalSpace X] {Z : Type*} [MetricSpace Z] {f : X → Z}
    (h : Continuous f) (hi : Injective f) {A : Set X} (ha : A.Countable) (hc : IsClosed A) :
    IsGδ A := by
  obtain ⟨B, hb, ho, -, hw⟩ := selection A ha
  obtain ⟨r, -, hr, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  let U (n i : ℕ) := ⋃ d ∈ A, B i d ∩ f ⁻¹' Metric.ball (f d) (r n)
  have he : A = ⋂ n, ⋂ i, U n i := by
    refine Subset.antisymm (fun x hx ↦ mem_iInter₂.mpr fun n i ↦ mem_iUnion₂.mpr
      ⟨x, hx, hb i x, Metric.mem_ball_self (hr n)⟩) fun x hx ↦ ?_
    let P (n) := f ⁻¹' Metric.ball (f x) (r n)
    have hp (n i) : ∃ y, x ∈ B i y ∧ (P n ∩ (B i y ∩ A)).Nonempty := by
      obtain ⟨d, hd, hx, hx'⟩ := mem_iUnion₂.mp (mem_iInter₂.mp hx n i)
      exact ⟨d, hx, d, Metric.mem_ball'.mp hx' |> Metric.mem_ball.mpr, hb i d, hd⟩
    obtain ⟨s, hs, z, hz⟩ := hw x P hp
    have hz' : Tendsto (f ∘ s) atTop (𝓝 (f x)) := Metric.tendsto_nhds.mpr fun ε hε ↦
      (ht.eventually (gt_mem_nhds hε)).mono fun n hn ↦ lt_trans (Metric.mem_ball.mp (hs n).1) hn
    exact hi (tendsto_nhds_unique ((h.tendsto z).comp hz) hz') ▸
      hc.mem_of_tendsto hz (Eventually.of_forall fun n ↦ (hs n).2)
  rw [he]
  exact IsGδ.iInter fun n ↦ IsGδ.iInter fun i ↦
    (isOpen_biUnion fun d _ ↦ (ho i d).inter (Metric.isOpen_ball.preimage h)).isGδ

open MichaelLine in
/-- The rational set in the Michael line is closed and countable but not Gδ. -/
theorem not_michael : ¬ProximalSpace MichaelLine := by
  intro h
  apply not_isGδ_rationals
  refine countable_gdelta continuous_toReal toReal.injective ?_ isClosed_rationals
  exact ((countable_range (Rat.cast : ℚ → ℝ)).preimage toReal.injective).mono
    fun x hx ↦ not_not.mp hx

open DoubleArrow in
/-- A linear order with nontrivial closed fibres ordered over the unit interval
contains a closed copy of the double arrow. -/
theorem not_lex [LinearOrder X] [OrderTopology X]
    (c : X → unitInterval) (l r : unitInterval → X)
    (h₁ : ∀ t, c (l t) = t) (h₂ : ∀ t, c (r t) = t)
    (h₃ : ∀ t, l t < r t) (hl : ∀ w t, w < l t ↔ c w < t)
    (hr : ∀ t w, r t < w ↔ t < c w) : ¬ProximalSpace X := by
  let f (p : DoubleArrow) := if (ofLex p.val).2 then r (proj p) else l (proj p)
  have hf (t h) : f (lower t h) = l t := rfl
  have hg (t h) : f (upper t h) = r t := rfl
  have hmono : StrictMono f := by
    intro p q hpq
    induction p using DoubleArrow.induction <;> induction q using DoubleArrow.induction
    · rw [hf, hf, hl, h₁]; exact lower_lt_lower.mp hpq
    · rw [hf, hg]
      rcases (lower_lt_upper.mp hpq).lt_or_eq with h | h
      · exact lt_trans ((hl _ _).mpr ((h₁ _).trans_lt h)) (h₃ _)
      · rw [h]; apply h₃
    · rw [hg, hf, hr, h₁]; exact upper_lt_lower.mp hpq
    · rw [hg, hg, hr, h₂]; exact upper_lt_upper.mp hpq
  have hc : Continuous f := by
    refine continuous_iff_continuousAt.mpr fun p ↦ tendsto_order.mpr ⟨?_, ?_⟩
    · intro w hw
      induction p using DoubleArrow.induction with
      | lower t ht =>
        rw [hf, hl] at hw
        filter_upwards [continuous_proj.continuousAt (lt_mem_nhds hw)] with q hq
        have hq' : l (proj q) ≤ f q := by
          induction q using DoubleArrow.induction <;> simp [hf, hg, (h₃ _).le]
        exact ((hl _ _).mpr hq).trans_le hq'
      | upper t ht =>
        by_cases h : 0 < t
        · filter_upwards [lt_mem_nhds (lower_lt_upper.mpr (le_refl t) :
            lower t h < upper t ht)] with q hq
          exact hw.trans_le (hmono.monotone (le_of_not_gt fun h' ↦
            lower_covBy_upper.2 hq h'))
        · refine Eventually.of_forall fun q ↦ hw.trans_le (hmono.monotone ?_)
          induction q using DoubleArrow.induction with
          | lower s hs => exact upper_le_lower.mpr ((le_of_not_gt h).trans_lt hs)
          | upper s hs => exact upper_le_upper.mpr ((le_of_not_gt h).trans unitInterval.nonneg')
    · intro w hw
      induction p using DoubleArrow.induction with
      | upper t ht =>
        rw [hg, gt_iff_lt, hr] at hw
        filter_upwards [continuous_proj.continuousAt (gt_mem_nhds hw)] with q hq
        have hq' : f q ≤ r (proj q) := by
          induction q using DoubleArrow.induction <;> simp [hf, hg, (h₃ _).le]
        exact hq'.trans_lt ((hr _ _).mpr hq)
      | lower t ht =>
        by_cases h : t < 1
        · filter_upwards [gt_mem_nhds (lower_lt_upper.mpr (le_refl t) :
            lower t ht < upper t h)] with q hq
          exact (hmono.monotone (le_of_not_gt fun h' ↦
            lower_covBy_upper.2 h' hq)).trans_lt hw
        · refine Eventually.of_forall fun q ↦ (hmono.monotone ?_).trans_lt hw
          induction q using DoubleArrow.induction with
          | lower s hs => exact lower_le_lower.mpr (unitInterval.le_one'.trans (le_of_not_gt h))
          | upper s hs => exact upper_le_lower.mpr (hs.trans_le (le_of_not_gt h))
  intro h
  have := of_closedEmbedding (hc.isClosedEmbedding hmono.injective)
  exact DoubleArrow.not_secondCountableTopology second_countable


/-- The lower and upper edges carry the double arrow. -/
theorem not_lex_square : ¬ProximalSpace LexicographicSquare := by
  refine not_lex (fun p ↦ (ofLex p).1) (fun t ↦ toLex (t, 0)) (fun t ↦ toLex (t, 1))
    (fun _ ↦ rfl) (fun _ ↦ rfl) (fun _ ↦ Prod.Lex.toLex_lt_toLex.mpr (.inr ⟨rfl, zero_lt_one⟩))
    (fun w t ↦ ?_) (fun t w ↦ ?_)
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective w
    exact Prod.Lex.toLex_lt_toLex.trans ⟨fun h ↦ h.resolve_right fun h ↦
      unitInterval.nonneg'.not_gt h.2, Or.inl⟩
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective w
    exact Prod.Lex.toLex_lt_toLex.trans ⟨fun h ↦ h.resolve_right fun h ↦
      unitInterval.le_one'.not_gt h.2, Or.inl⟩

open LexicographicHilbertCube in
/-- Constant zero and constant one tails supply the two edges. -/
theorem not_lex_cube : ¬ProximalSpace LexicographicHilbertCube := by
  refine not_lex (fun p : LexicographicHilbertCube ↦ p 0) (fun t ↦ prefixPoint ⊥ 0 t 0)
    (fun t ↦ prefixPoint ⊥ 0 t 1) (fun _ ↦ rfl) (fun _ ↦ rfl)
    (fun _ ↦ prefixPoint_tail_lt _ _ _ zero_lt_one) (fun w t ↦ ?_) (fun t w ↦ ?_)
  · refine ⟨?_, fun h ↦ ⟨0, by simp, h⟩⟩
    rintro ⟨_ | n, -, h⟩
    · exact h
    simp only [prefixPoint, Pi.toLex_apply, Nat.not_lt_zero, ite_false,
      Nat.succ_ne_zero] at h
    exact (unitInterval.nonneg'.not_gt h).elim
  · refine ⟨?_, fun h ↦ ⟨0, by simp, h⟩⟩
    rintro ⟨_ | n, -, h⟩
    · exact h
    simp only [prefixPoint, Pi.toLex_apply, Nat.not_lt_zero, ite_false,
      Nat.succ_ne_zero] at h
    exact (unitInterval.le_one'.not_gt h).elim


/-- Insert the target between successive replies. The resulting play always
has the target in the intersection, and any limit is inseparable from it. -/
theorem wSpace [h : ProximalSpace X] : WSpace X := by
  obtain ⟨u, he, D, hd, hw⟩ := h.out
  subst_vars
  constructor
  intro x
  let P (n : ℕ) (t : Fin n → X) (k : ℕ) :=
    if hk : k % 2 ≠ 0 ∧ k / 2 < n then t ⟨k / 2, hk.2⟩ else x
  refine ⟨fun n t ↦ {y | (x, y) ∈ D (2 * n) (past (P n t) (2 * n))} ∩
    {y | (y, x) ∈ D (2 * n + 1) (past (P n t) (2 * n + 1))},
    fun _ _ ↦ inter_mem (mem_nhds_left _ (hd _ _)) (mem_nhds_right _ (hd _ _)),
    fun s hs ↦ ?_⟩
  let v (k : ℕ) := if k % 2 = 0 then x else s (k / 2)
  have hP (n k : ℕ) (hk : k ≤ 2 * n + 1) : past (P n (past s n)) k = past v k := by
    funext i
    unfold past P v
    split
    · rename_i h
      rw [ite_eq_right h.1]
    · rename_i h
      rw [ite_eq_left (by omega : i.val % 2 = 0)]
  have hv (n) : v (2 * n) = x := by simp [v]
  have hv' (n) : v (2 * n + 1) = s n := by
    simp only [v, ite_eq_right (by omega : (2 * n + 1) % 2 ≠ 0),
      show (2 * n + 1) / 2 = n by omega]
  have hh (n) :
      (x, s n) ∈ D (2 * n) (past v (2 * n)) ∧ (s n, x) ∈ D (2 * n + 1) (past v (2 * n + 1)) := by
    rw [← hP n _ (by omega), ← hP n _ le_rfl]
    exact hs n
  have hstep (k) : (v k, v (k + 1)) ∈ D k (past v k) := by
    obtain ⟨n, rfl | rfl⟩ : ∃ n, k = 2 * n ∨ k = 2 * n + 1 := ⟨k / 2, by omega⟩
    · rw [hv, hv']; exact (hh n).1
    · rw [hv', show 2 * n + 1 + 1 = 2 * (n + 1) by omega, hv]; exact (hh n).2
  obtain ⟨y, hy⟩ := hw v hstep x fun k ↦ by
    obtain ⟨n, rfl | rfl⟩ : ∃ n, k = 2 * n ∨ k = 2 * n + 1 := ⟨k / 2, by omega⟩
    · rw [hv]; exact refl_mem_uniformity (hd _ _)
    · rw [hv']; exact (hh n).2
  have hxy : x ⤳ y := by
    refine specializes_iff_pure.mpr fun U hu ↦ ?_
    obtain ⟨n, hn⟩ := mem_atTop_sets.mp (hy hu)
    exact mem_pure.mpr (hv n ▸ (show v (2 * n) ∈ U from hn _ (by omega)))
  exact (hy.comp (show StrictMono (fun n : ℕ ↦ 2 * n + 1) from
    fun i j h ↦ by dsimp; omega).tendsto_atTop).congr hv' |>.mono_right hxy.symm

/-- Product entourages allow simultaneous play. -/
theorem prod (h : ProximalSpace X) (k : ProximalSpace Y) : ProximalSpace (X × Y) := by
  obtain ⟨u, he, D, hd, hw⟩ := h.out
  obtain ⟨v, hf, E, he', hz⟩ := k.out
  subst_vars
  refine ⟨inferInstance, rfl, fun n t ↦ {p |
    (p.1.1, p.2.1) ∈ D n (Prod.fst ∘ t) ∧ (p.1.2, p.2.2) ∈ E n (Prod.snd ∘ t)},
    fun n t ↦ inter_mem
      (mem_map.mp ((show UniformContinuous (@Prod.fst X Y) from uniformContinuous_fst)
        (hd n (Prod.fst ∘ t))))
      (mem_map.mp ((show UniformContinuous (@Prod.snd X Y) from uniformContinuous_snd)
        (he' n (Prod.snd ∘ t)))),
    fun s hs z hsz ↦ ?_⟩
  obtain ⟨a, ha⟩ := hw (Prod.fst ∘ s) (fun n ↦ (hs n).1) z.1 (fun n ↦ (hsz n).1)
  obtain ⟨b, hb⟩ := hz (Prod.snd ∘ s) (fun n ↦ (hs n).2) z.2 (fun n ↦ (hsz n).2)
  exact ⟨(a, b), ha.prodMk_nhds hb⟩

end ProximalSpace


namespace PointGames

/-- The Σ-product of real lines, viewed as an additive subgroup. -/
def sigmaGroup (Γ : Type*) : AddSubgroup (Γ → ℝ) where
  carrier := {x | {i | x i ≠ 0}.Countable}
  add_mem' := by
    intro x y hx hy
    exact (Set.Countable.union hx hy).mono fun i hi ↦ by
      by_cases hx : x i = 0
      · exact Or.inr (fun hy ↦ hi (show x i + y i = 0 by rw [hx, hy, add_zero]))
      exact Or.inl hx
  zero_mem' := by simp
  neg_mem' := by
    intro x hx
    change {i | x i ≠ 0}.Countable at hx
    change {i | -(x i) ≠ 0}.Countable
    simpa using hx

private theorem finite_approx {Γ : Type*} {A : Set Γ} (h : A.Countable) :
    ∃ T : ℕ → Set Γ, (∀ n, (T n).Finite) ∧ ∀ i ∈ A, ∀ᶠ n in atTop, i ∈ T n := by
  have := h.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat A
  exact ⟨fun n ↦ Subtype.val '' (e ⁻¹' Iic n),
    fun n ↦ ((finite_Iic n).preimage he.injOn).image _,
    fun i hi ↦ (eventually_ge_atTop (e ⟨i, hi⟩)).mono fun _ hn ↦ ⟨⟨i, hi⟩, hn, rfl⟩⟩

/-- Test larger finite parts of the supports of all previous points with
decreasing tolerance. The common point of the balls gives every monitored limit. -/
theorem sigma_proximal {Γ : Type*} : ProximalSpace (sigmaGroup Γ) := by
  classical
  let G := sigmaGroup Γ
  choose T ht hs using fun x : G ↦ finite_approx (show {i | x.val i ≠ 0}.Countable from x.property)
  obtain ⟨r, -, hr, hl⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  let W (n : ℕ) (t : Fin n → G) := ⋃ k, T (t k) n
  let D (n : ℕ) (t : Fin n → G) :=
    ⋂ i ∈ W n t, {p : G × G | dist (p.1.val i) (p.2.val i) < r n}
  have hd (n t) : D n t ∈ uniformity G := by
    refine (biInter_mem (finite_iUnion fun _ ↦ ht _ _)).mpr fun i _ ↦ ?_
    have hi : UniformContinuous (fun x : G ↦ x.val i) :=
      (Pi.uniformContinuous_proj (fun _ : Γ ↦ ℝ) i).comp uniformContinuous_subtypeVal
    exact hi (Metric.uniformity_basis_dist.mem_of_mem (hr n))
  refine ⟨inferInstance, rfl, D, hd, fun s _ z hz ↦ ?_⟩
  let A := ⋃ k, {i | (s k).val i ≠ 0}
  have ha : A.Countable := countable_iUnion fun k ↦ (s k).property
  let y : G := ⟨fun i ↦ if i ∈ A then z.val i else 0,
    ha.mono (fun i h ↦ by by_contra h'; exact h (ite_eq_right h'))⟩
  refine ⟨y, IsInducing.subtypeVal.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun i ↦ ?_)⟩
  by_cases hi : i ∈ A
  · obtain ⟨k, hk⟩ := mem_iUnion.mp hi
    rw [show y.val i = z.val i from ite_eq_left hi]
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    filter_upwards [eventually_gt_atTop k, hs (s k) i hk, hl.eventually (gt_mem_nhds hε)]
      with n hn ht hr
    exact lt_trans (mem_iInter₂.mp (hz n) i (mem_iUnion.mpr ⟨⟨k, hn⟩, ht⟩)) hr
  · rw [show y.val i = 0 from ite_eq_right hi]
    exact tendsto_const_nhds.congr fun n ↦ Eq.symm (by_contra fun h ↦ hi (mem_iUnion.mpr ⟨n, h⟩))

/-- As a consequence, every Σ-product of real lines is a topological W-group. -/
theorem sigma_wgroup {Γ : Type*} : EmbedsInWGroup (sigmaGroup Γ) := by
  have := sigma_proximal (Γ := Γ)
  have := ProximalSpace.wSpace (X := sigmaGroup Γ)
  have := PolishSpaces.admitsTopologicalGroupStructure_of_addGroup (X := sigmaGroup Γ)
  exact EmbedsInWGroup.self

/-- Factor an embedding through the Σ-product. -/
theorem lift_sigma {Γ : Type*} {f : X → Γ → ℝ} (hf : IsEmbedding f)
    (hs : ∀ x, {i | f x i ≠ 0}.Countable) :
    ∃ g : X → sigmaGroup Γ, IsEmbedding g :=
  ⟨fun x ↦ ⟨f x, hs x⟩, IsEmbedding.of_comp (hf.continuous.subtype_mk _)
    continuous_subtypeVal hf⟩

/-- A sequentially compact subspace of a Hausdorff Fréchet space is closed. -/
theorem closed_of_seq [SeqCompactSpace X] [FrechetUrysohnSpace Y] [T2Space Y]
    {f : X → Y} (h : IsEmbedding f) : IsClosedEmbedding f := by
  refine ⟨h, isClosed_of_closure_subset fun y hy ↦ ?_⟩
  obtain ⟨s, hs, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hy
  choose z hz using hs
  obtain ⟨x, φ, hφ, hx⟩ := SeqCompactSpace.tendsto_subseq z
  exact ⟨x, tendsto_nhds_unique ((h.continuous.tendsto _).comp hx)
    ((ht.comp hφ.tendsto_atTop).congr fun n ↦ (hz _).symm)⟩

/-- Every sequentially compact space embeddable into a Σ-product is proximal. -/
theorem seq_sigma {X Γ : Type u} [TopologicalSpace X] [SeqCompactSpace X]
    {f : X → Γ → ℝ} (hf : IsEmbedding f)
    (hs : ∀ x, {i | f x i ≠ 0}.Countable) :
    ProximalSpace X ∧ EmbedsInWGroup X := by
  obtain ⟨g, hg⟩ := lift_sigma hf hs
  have := sigma_wgroup (Γ := Γ)
  have := sigma_proximal (Γ := Γ)
  have := ProximalSpace.wSpace (X := sigmaGroup Γ)
  have := WSpace.frechet (X := sigmaGroup Γ)
  exact ⟨ProximalSpace.of_closedEmbedding (closed_of_seq hg), EmbedsInWGroup.of_embedding hg⟩

/-- A Corson compact space embeds into a topological W-group. -/
theorem corson_group [h : CorsonCompactSpace X] : EmbedsInWGroup X := by
  obtain ⟨_, _, Γ, e, he, hs⟩ := h.out
  obtain ⟨g, hg⟩ := lift_sigma he hs
  have := sigma_wgroup (Γ := Γ)
  exact EmbedsInWGroup.of_embedding hg

/-- A compact subspace of the Hausdorff Σ-product is closed. -/
theorem corson_proximal [h : CorsonCompactSpace X] : ProximalSpace X := by
  obtain ⟨_, _, Γ, e, he, hs⟩ := h.out
  obtain ⟨g, hg⟩ := lift_sigma he hs
  have := sigma_proximal (Γ := Γ)
  exact ProximalSpace.of_closedEmbedding (hg.continuous.isClosedEmbedding hg.injective)


open scoped ENNReal
open lp

/-- Centered distance functions induce the topology even for a pseudometric. -/
private theorem distance_representation {A : Type*} [PseudoMetricSpace A] :
    ∃ f : A → ℓ^∞(A, ℝ), IsInducing f := by
  rcases isEmpty_or_nonempty A with h | h
  · exact ⟨fun _ ↦ 0, isInducing_iff_nhds.mpr fun x ↦ isEmptyElim x⟩
  obtain ⟨a⟩ := h
  let f (x : A) : ℓ^∞(A, ℝ) := ⟨fun b ↦ dist x b - dist a b, memℓp_infty
    ⟨dist x a, by rintro _ ⟨b, rfl⟩; exact abs_dist_sub_le x a b⟩⟩
  have he (x y b : A) : ‖(f x - f y) b‖ = |dist x b - dist y b| := by
    change |dist x b - dist a b - (dist y b - dist a b)| = _
    rw [sub_sub_sub_cancel_right]
  have hi : Isometry f := by
    apply Isometry.of_dist_eq
    intro x y
    rw [dist_eq_norm]
    refine le_antisymm (lp.norm_le_of_forall_le dist_nonneg fun b ↦
      (he _ _ _).trans_le (abs_dist_sub_le _ _ _)) ?_
    have h := lp.norm_apply_le_norm ENNReal.top_ne_zero (f x - f y) y
    rwa [he, dist_self, sub_zero, abs_of_nonneg dist_nonneg] at h
  exact ⟨f, hi.isUniformInducing.isInducing⟩

/-- Separate points of pseudodistance zero by an indiscrete group coordinate. -/
theorem pseudometrizable_group [PseudoMetrizableSpace X] : EmbedsInWGroup X := by
  classical
  let _ := pseudoMetrizableSpacePseudoMetric X
  obtain ⟨f, hf⟩ := distance_representation (A := X)
  let Z := X → ℤ
  let _ : TopologicalSpace Z := ⊤
  have : IndiscreteTopology Z := ⟨rfl⟩
  have : IsTopologicalAddGroup Z :=
    { continuous_add := continuous_top, continuous_neg := continuous_top }
  let g (x : X) : Z := fun y ↦ if x = y then 1 else 0
  have hg : Injective g := by
    intro x y he
    by_contra h
    simpa [g, h] using congrFun he y
  have hc : Continuous (fun x ↦ (f x, g x)) := hf.continuous.prodMk continuous_top
  exact ⟨ℓ^∞(X, ℝ) × Z, inferInstance, PolishSpaces.admitsTopologicalGroupStructure_of_addGroup,
    WSpace.of_first, fun x ↦ (f x, g x), IsInducing.of_comp hc continuous_fst hf,
    fun _ _ h ↦ hg (congrArg Prod.snd h)⟩

/-- A discrete one-point compactification embeds as the coordinate vectors and zero. -/
theorem fort [DiscreteTopology X] : CorsonCompactSpace (OnePoint X) := by
  classical
  let f (x : OnePoint X) (i : X) := ({↑i} : Set (OnePoint X)).indicator (fun _ ↦ (1 : ℝ)) x
  have hc : Continuous f := continuous_pi fun i ↦
    (show IsClopen ({↑i} : Set (OnePoint X)) from
      ⟨isClosed_singleton, FortSpaces.isOpen_singleton_coe i⟩).continuous_indicator continuous_const
  have hi : Injective f := by
    intro x y h
    cases x using OnePoint.rec with
    | infty =>
      cases y using OnePoint.rec with
      | infty => rfl
      | coe j => simpa [f] using congrFun h j
    | coe i =>
      have he := congrFun h i
      by_contra hn
      simp only [f, indicator_of_mem (mem_singleton _),
        indicator_of_notMem (show y ∉ ({↑i} : Set (OnePoint X)) from Ne.symm hn)] at he
      exact one_ne_zero he
  refine ⟨inferInstance, inferInstance, X, f, (hc.isClosedEmbedding hi).isEmbedding, ?_⟩
  intro x
  cases x using OnePoint.rec with
  | infty => simp [f]
  | coe i =>
    exact (countable_singleton i).mono fun j hj ↦ by
      by_contra hn
      exact hj (by simp [f, show i ≠ j from Ne.symm hn])

/-- The plank sits inside the product of the two Fort spaces. -/
theorem thomas : EmbedsInWGroup ThomasPlank := by
  have ha : EmbedsInWGroup (OnePoint (WithDiscreteTopology ℝ)) :=
    corson_group (h := fort)
  have hb : EmbedsInWGroup (OnePoint ℕ) := corson_group (h := fort)
  have := EmbedsInWGroup.prod ha hb
  exact EmbedsInWGroup.of_embedding IsEmbedding.subtypeVal


open LongRay in
/-- Clip each point of the long ray to each of the successive unit intervals,
then express its position there by a real coordinate zero at the left endpoint. -/
theorem ray_coordinates :
    ∃ f : LongRay → OmegaOne → ℝ, IsEmbedding f ∧ (∀ x, {i | f x i ≠ 0}.Countable) ∧
      ∀ x, f x ⊥ = 0 ↔ x = ⊥ := by
  have hs (a : OmegaOne) := strictMono_ofOmegaOne (Order.lt_succ a)
  let P (a : OmegaOne) := projIcc _ _ (hs a).le
  let e (a) := Classical.choice (nonempty_homeomorph_Icc (hs a))
  let g (a : OmegaOne) (z : Icc (ofOmegaOne a) (ofOmegaOne (Order.succ a))) :=
    (e a z).val - (e a (P a (ofOmegaOne a))).val
  have hg (a) : IsEmbedding (g a) := (Homeomorph.subRight _).isEmbedding.comp
    (IsEmbedding.subtypeVal.comp (e a).isEmbedding)
  let f (x : LongRay) (a : OmegaOne) := g a (P a x)
  have hc : Continuous f := continuous_pi fun a ↦ (hg a).continuous.comp continuous_projIcc
  have hp (x y : LongRay) (h : x < y) : P (ofLex x).1 x < P (ofLex x).1 y := by
    let a := (ofLex x).1
    have h₁ : ofOmegaOne a ≤ x := Prod.Lex.toLex_le_toLex.mpr (.inr
      ⟨rfl, icoZero_le (ofLex x).2⟩)
    have h₂ := lt_toLex_succ x
    change P a x < P a y
    rw [show P a x = ⟨x, h₁, h₂.le⟩ from projIcc_of_mem _ _]
    exact Subtype.mk_lt_mk.mpr (lt_max_of_lt_right (lt_min h₂ h))
  have hi : Injective f := by
    have hne (x y) (h : x < y) (he : f x = f y) : False :=
      (hp x y h).ne ((hg _).injective (congrFun he _))
    exact fun x y h ↦ le_antisymm (le_of_not_gt fun h' ↦ hne y x h' h.symm)
      (le_of_not_gt fun h' ↦ hne x y h' h)
  have hind : IsInducing f := by
    apply isInducing_iff_nhds.mpr
    intro x
    refine le_antisymm (tendsto_iff_comap.mp (hc.tendsto x)) ?_
    let F := comap f (𝓝 (f x))
    have ht (a) : Tendsto (P a) F (𝓝 (P a x)) :=
      (hg a).tendsto_nhds_iff.mpr (tendsto_pi_nhds.mp
        (show Tendsto f F (𝓝 (f x)) from tendsto_comap) a)
    change Tendsto id F (𝓝 x)
    refine tendsto_order.mpr ⟨fun w hw ↦ ?_, fun w hw ↦ ?_⟩
    · filter_upwards [(ht _).eventually (lt_mem_nhds (hp w x hw))] with y hy
      exact (monotone_projIcc _).reflect_lt hy
    · filter_upwards [(ht _).eventually (gt_mem_nhds (hp x w hw))] with y hy
      exact (monotone_projIcc _).reflect_lt hy
  have hzero (x a) (h : x ≤ ofOmegaOne a) : f x a = 0 := by
    simp only [f, g, P, projIcc_of_le_left _ h, projIcc_left, sub_self]
  refine ⟨f, ⟨hind, hi⟩, fun x ↦ (OmegaOne.countable_Iic (ofLex x).1).mono fun a ha ↦ ?_,
    fun x ↦ ⟨fun hx ↦ ?_, fun he ↦ he.symm ▸ hzero _ _ bot_le⟩⟩
  · exact le_of_not_gt fun h ↦ ha (hzero x a (Prod.Lex.toLex_le_toLex.mpr (.inl h)))
  · by_contra h
    have he : P ⊥ ⊥ < P ⊥ x := hp ⊥ x (bot_lt_iff_ne_bot.mpr h)
    exact he.ne ((hg ⊥).injective ((hzero ⊥ ⊥ bot_le).trans hx.symm))

/-- Both game properties of the long ray. -/
theorem longRay : ProximalSpace LongRay ∧ EmbedsInWGroup LongRay := by
  obtain ⟨_, he, hs, -⟩ := ray_coordinates
  exact seq_sigma he hs

/-- The zero-height copy of omega one is closed in the ray. -/
theorem omegaOne : ProximalSpace OmegaOne ∧ EmbedsInWGroup OmegaOne := by
  have := longRay.1
  have := longRay.2
  have he := ContinuumCubeProducts.isClosedEmbedding_ofOmegaOne
  exact ⟨ProximalSpace.of_closedEmbedding he, EmbedsInWGroup.of_embedding he.isEmbedding⟩


/-- The open long ray is the closed graph of the reciprocal of a coordinate
vanishing just at the missing endpoint, in the product of the ray with the line. -/
theorem openLongRay : ProximalSpace OpenLongRay ∧ EmbedsInWGroup OpenLongRay := by
  have := longRay.2
  refine ⟨?_, EmbedsInWGroup.of_embedding IsEmbedding.subtypeVal⟩
  obtain ⟨f, hf, _, h₀⟩ := ray_coordinates
  let F (x : OpenLongRay) := (x.val, (f x.val ⊥)⁻¹)
  have hc : Continuous (fun x ↦ f x ⊥) := (continuous_apply _).comp hf.continuous
  have hn (x : OpenLongRay) : f x.val ⊥ ≠ 0 :=
    fun h ↦ x.property.ne' ((h₀ x.val).mp h)
  have hF : Continuous F :=
    continuous_subtypeVal.prodMk ((hc.comp continuous_subtypeVal).inv₀ hn)
  have hi : IsEmbedding F := IsEmbedding.of_comp hF continuous_fst IsEmbedding.subtypeVal
  have he : range F = {p : LongRay × ℝ | f p.1 ⊥ * p.2 = 1} := by
    ext ⟨x, a⟩
    refine ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨y, he⟩
      rw [← he]
      exact mul_inv_cancel₀ (hn y)
    · change f x ⊥ * a = 1 at h
      have hx : f x ⊥ ≠ 0 := left_ne_zero_of_mul_eq_one h
      exact ⟨⟨x, bot_lt_iff_ne_bot.mpr fun he ↦ hx ((h₀ x).mpr he)⟩, Prod.ext rfl
        (inv_eq_of_mul_eq_one_right h)⟩
  have := ProximalSpace.prod longRay.1 (ProximalSpace.of_pseudometrizable (X := ℝ))
  exact ProximalSpace.of_closedEmbedding (f := F) ⟨hi, he.symm ▸
    isClosed_eq ((hc.comp continuous_fst).mul continuous_snd) continuous_const⟩

open Sum.Lex OrderDual in
/-- The positive and negative parts embed the long line as the two axes in the
product of two long rays. -/
theorem line_axes : ∃ f : LongLine → LongRay × LongRay, IsClosedEmbedding f := by
  let P (x : LongLine) := (ofLex x).elim (fun _ ↦ (⊥ : LongRay)) id
  let N (x : LongLine) := (ofLex x).elim (fun a ↦ (ofDual a).val) (fun _ ↦ (⊥ : LongRay))
  let r (a : LongRay) : LongLine := toLex (Sum.inr a)
  let l (a : OpenLongRay) : LongLine := toLex (Sum.inl (toDual a))
  have hP (a : LongRay) (x : LongLine) : a < P x ↔ r a < x := by
    obtain ⟨z | z, rfl⟩ := toLex.surjective x
    · exact iff_of_false (not_lt_of_ge bot_le) not_inr_lt_inl
    exact inr_lt_inr_iff.symm
  have hP' (a : LongRay) (x : LongLine) : x < r a ↔ P x < a ∨ ⊥ < N x := by
    obtain ⟨z | z, rfl⟩ := toLex.surjective x
    · exact iff_of_true (inl_lt_inr _ _) (.inr (ofDual z).property)
    exact inr_lt_inr_iff.trans (or_iff_left (lt_irrefl _)).symm
  have hN (a : OpenLongRay) (x : LongLine) : a.val < N x ↔ x < l a := by
    obtain ⟨z | z, rfl⟩ := toLex.surjective x
    · unfold l; rw [inl_lt_inl_iff]; rfl
    exact iff_of_false (not_lt_of_ge bot_le) not_inr_lt_inl
  have hN' (a : OpenLongRay) (x : LongLine) : N x < a.val ↔ l a < x := by
    obtain ⟨z | z, rfl⟩ := toLex.surjective x
    · unfold l; rw [inl_lt_inl_iff]; rfl
    exact iff_of_true a.property (inl_lt_inr _ _)
  have hp : Continuous P := by
    rw [LongRay.instOrderTopology.topology_eq_generate_intervals, continuous_generateFrom_iff]
    rintro _ ⟨a, rfl | rfl⟩
    · convert isOpen_Ioi (a := r a) using 1
      exact Set.ext (hP a)
    · by_cases ha : a = ⊥
      · simp [ha]
      convert isOpen_Iio (a := r a) using 1
      ext x
      rw [mem_preimage, mem_Iio, mem_Iio, hP']
      refine (or_iff_left_of_imp ?_).symm
      obtain ⟨z | z, rfl⟩ := toLex.surjective x
      · exact fun _ ↦ bot_lt_iff_ne_bot.mpr ha
      exact fun h ↦ (lt_irrefl _ h).elim
  have hn : Continuous N := by
    rw [LongRay.instOrderTopology.topology_eq_generate_intervals, continuous_generateFrom_iff]
    rintro _ ⟨a, rfl | rfl⟩
    · by_cases ha : a = ⊥
      · subst a
        convert isOpen_Iio (a := r ⊥) using 1
        ext x
        rw [mem_preimage, mem_Ioi, mem_Iio, hP']
        simp
      let b : OpenLongRay := ⟨a, bot_lt_iff_ne_bot.mpr ha⟩
      convert isOpen_Iio (a := l b) using 1
      exact Set.ext (hN b)
    · by_cases ha : a = ⊥
      · simp [ha]
      let b : OpenLongRay := ⟨a, bot_lt_iff_ne_bot.mpr ha⟩
      convert isOpen_Ioi (a := l b) using 1
      exact Set.ext (hN' b)
  let f (x) := (P x, N x)
  have hi : IsInducing f := by
    refine isInducing_iff_nhds.mpr fun x ↦
      le_antisymm (tendsto_iff_comap.mp ((hp.prodMk hn).tendsto x)) ?_
    let F := comap f (𝓝 (f x))
    have ht : Tendsto f F (𝓝 (f x)) := tendsto_comap
    have htP : Tendsto P F (𝓝 (P x)) := (continuous_fst.tendsto _).comp ht
    have htN : Tendsto N F (𝓝 (N x)) := (continuous_snd.tendsto _).comp ht
    change Tendsto id F (𝓝 x)
    refine tendsto_order.mpr ⟨fun w hw ↦ ?_, fun w hw ↦ ?_⟩
    · obtain ⟨a | a, rfl⟩ := toLex.surjective w
      · exact (htN.eventually (gt_mem_nhds ((hN' (ofDual a) x).mpr hw))).mono
          fun y hy ↦ (hN' _ y).mp hy
      exact (htP.eventually (lt_mem_nhds ((hP a x).mpr hw))).mono fun y hy ↦ (hP _ y).mp hy
    · obtain ⟨a | a, rfl⟩ := toLex.surjective w
      · exact (htN.eventually (lt_mem_nhds ((hN (ofDual a) x).mpr hw))).mono
          fun y hy ↦ (hN _ y).mp hy
      rcases (hP' a x).mp hw with h | h
      · exact (htP.eventually (gt_mem_nhds h)).mono fun y hy ↦ (hP' _ y).mpr (.inl hy)
      exact (htN.eventually (lt_mem_nhds h)).mono fun y hy ↦ (hP' _ y).mpr (.inr hy)
  have he : range f = {p | p.1 = ⊥} ∪ {p | p.2 = ⊥} := by
    ext ⟨a, b⟩
    constructor
    · rintro ⟨x, hx⟩
      rw [← hx]
      obtain ⟨z | z, rfl⟩ := toLex.surjective x
      · exact .inl rfl
      exact .inr rfl
    · rintro (h | h)
      · change a = ⊥ at h
        subst a
        by_cases hb : b = ⊥
        · exact ⟨r ⊥, Prod.ext rfl hb.symm⟩
        exact ⟨l ⟨b, bot_lt_iff_ne_bot.mpr hb⟩, rfl⟩
      exact ⟨r a, Prod.ext rfl (Eq.symm h)⟩
  refine ⟨f, hi.isEmbedding, ?_⟩
  rw [he]
  exact (isClosed_eq continuous_fst continuous_const).union
    (isClosed_eq continuous_snd continuous_const)

/-- Both properties descend along the closed embedding of the axes. -/
theorem longLine : ProximalSpace LongLine ∧ EmbedsInWGroup LongLine := by
  obtain ⟨f, hf⟩ := line_axes
  have := ProximalSpace.prod longRay.1 longRay.1
  have := EmbedsInWGroup.prod longRay.2 longRay.2
  exact ⟨ProximalSpace.of_closedEmbedding hf, EmbedsInWGroup.of_embedding hf.isEmbedding⟩

end PointGames

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.HemicompactKOmega
section _Consolidated_004

/-!
# Hemicompact spaces and compact neighbourhoods; sequential strongly KC spaces

A hemicompact space in which a point has a "countable outer base" at a compact set containing it
(for instance in a Čech-complete space, or when the neighbourhood player wins Gruenhage's
game at the point) has a compact neighbourhood of that point. Hausdorff sequential spaces, and
proximal `T₀` spaces, are strongly KC.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample.SatA

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In a hemicompact space, a compact set with a decreasing sequence of open neighbourhoods which is
outer-cofinal gives each of its points a compact neighbourhood. -/
theorem exists_compact_nhds_of_outer_base [h : CompactTests.Hemicompact X] {x : X} {C : Set X}
    (hC : IsCompact C) (hxC : x ∈ C) {W : ℕ → Set X} (hWo : ∀ n, IsOpen (W n))
    (hWa : Antitone W) (hWC : ∀ n, C ⊆ W n)
    (hbase : ∀ U : Set X, IsOpen U → C ⊆ U → ∃ n, W n ⊆ U) :
    ∃ K : Set X, IsCompact K ∧ K ∈ 𝓝 x := by
  obtain ⟨K, hk, hc⟩ := h.out
  by_contra! hn
  have hex (n : ℕ) : ∃ y ∈ W n, y ∉ K n := by
    by_contra! h'
    exact hn (K n) (hk n) (mem_of_superset ((hWo n).mem_nhds (hWC n hxC)) h')
  choose y hy hy' using hex
  have hS : IsCompact (C ∪ range y) := by
    classical
    refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
    obtain ⟨t, ht⟩ := hC.elim_finite_subcover U hU (subset_union_left.trans hcov)
    obtain ⟨m, hm⟩ := hbase (⋃ i ∈ t, U i) (isOpen_biUnion fun i _ ↦ hU i) ht
    have hF : IsCompact (y '' Iio m) := ((finite_Iio m).image y).isCompact
    obtain ⟨t', ht'⟩ := hF.elim_finite_subcover U hU
      ((image_subset_range _ _).trans (subset_union_right.trans hcov))
    refine ⟨t ∪ t', ?_⟩
    rw [Finset.set_biUnion_union]
    rintro z (hz | ⟨n, rfl⟩)
    · exact Or.inl (ht hz)
    · rcases lt_or_ge n m with hnm | hnm
      · exact Or.inr (ht' (mem_image_of_mem y hnm))
      · exact Or.inl (hm (hWa hnm (hy n)))
  obtain ⟨n, hn⟩ := hc _ hS
  exact hy' n (hn (.inr (mem_range_self n)))

/-- In a compact Hausdorff space, a `Gδ` subspace has an outer base at some compact set about each
of its points. -/
theorem exists_outer_base_of_isGδ {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {e : X → Y} (he : IsEmbedding e) (hg : IsGδ (range e)) (x : X) :
    ∃ (C : Set X) (W : ℕ → Set X), IsCompact C ∧ x ∈ C ∧ (∀ n, IsOpen (W n)) ∧ Antitone W ∧
      (∀ n, C ⊆ W n) ∧ ∀ U : Set X, IsOpen U → C ⊆ U → ∃ n, W n ⊆ U := by
  obtain ⟨G, hGo, hGeq⟩ := isGδ_iff_eq_iInter_nat.mp hg
  have hGx (n : ℕ) : e x ∈ G n := by
    have : e x ∈ range e := mem_range_self x
    rw [hGeq] at this
    exact mem_iInter.mp this n
  have step (S : Set Y) (hS : IsOpen S) (hx : e x ∈ S) :
      ∃ V : Set Y, IsOpen V ∧ e x ∈ V ∧ closure V ⊆ S := by
    obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset (hS.mem_nhds hx)
    exact ⟨interior t, isOpen_interior, mem_interior_iff_mem_nhds.mpr ht,
      (closure_minimal interior_subset htc).trans hts⟩
  let P : Set Y → Prop := fun V ↦ IsOpen V ∧ e x ∈ V
  have step' (n : ℕ) (V : {V : Set Y // P V}) :
      ∃ V' : {V : Set Y // P V}, closure V'.val ⊆ V.val ∩ G (n + 1) := by
    obtain ⟨V', h1, h2, h3⟩ :=
      step (V.val ∩ G (n + 1)) (V.property.1.inter (hGo _)) ⟨V.property.2, hGx _⟩
    exact ⟨⟨V', h1, h2⟩, h3⟩
  choose f hf using step'
  obtain ⟨V0, h0, h0x, h0c⟩ := step (G 0) (hGo 0) (hGx 0)
  let V : ℕ → {V : Set Y // P V} := fun n ↦ Nat.rec ⟨V0, h0, h0x⟩ (fun k v ↦ f k v) n
  have hVsucc (n : ℕ) : V (n + 1) = f n (V n) := rfl
  have hVG (n : ℕ) : closure (V n).val ⊆ G n := by
    cases n with
    | zero => exact h0c
    | succ k => rw [hVsucc]; exact (hf k (V k)).trans inter_subset_right
  have hVs (n : ℕ) : closure (V (n + 1)).val ⊆ (V n).val := by
    rw [hVsucc]; exact (hf n (V n)).trans inter_subset_left
  have hVa : Antitone fun n ↦ (V n).val := by
    refine antitone_nat_of_succ_le fun n ↦ ?_
    exact subset_closure.trans (hVs n)
  have hca : Antitone fun n ↦ closure (V n).val := fun a b hab ↦ closure_mono (hVa hab)
  let C : Set Y := ⋂ n, closure (V n).val
  have hCc : IsCompact C := (isClosed_iInter fun _ ↦ isClosed_closure).isCompact
  have hCr : C ⊆ range e := by
    rw [hGeq]; exact fun z hz ↦ mem_iInter.mpr fun n ↦ hVG n (mem_iInter.mp hz n)
  have hCV (n : ℕ) : C ⊆ (V n).val := fun z hz ↦ hVs n (mem_iInter.mp hz (n + 1))
  refine ⟨e ⁻¹' C, fun n ↦ e ⁻¹' (V n).val, ?_, ?_, fun n ↦ (V n).property.1.preimage he.continuous,
    fun a b hab ↦ preimage_mono (hVa hab), fun n z hz ↦ hCV n hz, ?_⟩
  · rw [he.isCompact_iff, image_preimage_eq_of_subset hCr]; exact hCc
  · exact mem_iInter.mpr fun n ↦ subset_closure (V n).property.2
  · intro U hU hCU
    obtain ⟨O, hO, rfl⟩ := he.isInducing.isOpen_iff.mp hU
    have hCO : C ⊆ O := by
      intro z hz
      obtain ⟨w, rfl⟩ := hCr hz
      exact hCU (show w ∈ e ⁻¹' C from hz)
    obtain ⟨n, hn⟩ := isCompact_univ.elim_directed_cover (fun n ↦ (closure (V n).val)ᶜ ∪ O)
      (fun n ↦ isClosed_closure.isOpen_compl.union hO)
      (fun z _ ↦ by
        by_cases hz : z ∈ C
        · exact mem_iUnion.mpr ⟨0, Or.inr (hCO hz)⟩
        · obtain ⟨n, hn⟩ : ∃ n, z ∉ closure (V n).val := by simpa [C, mem_iInter] using hz
          exact mem_iUnion.mpr ⟨n, Or.inl hn⟩)
      (Monotone.directed_le fun a b hab ↦
        union_subset_union_left _ (compl_subset_compl.mpr (hca hab)))
    refine ⟨n, fun z hz ↦ ?_⟩
    rcases hn (mem_univ (e z)) with h | h
    · exact (h (subset_closure hz)).elim
    · exact h

/-- Čech-complete hemicompact spaces are weakly locally compact. -/
theorem cech_hemicompact_weaklyLocallyCompact [h : CechCompleteSpace X]
    [CompactTests.Hemicompact X] : WeaklyLocallyCompactSpace X := by
  have := h.t35
  constructor
  intro x
  have he : IsDenseEmbedding (stoneCechUnit : X → StoneCech X) := isDenseEmbedding_stoneCechUnit
  obtain ⟨C, W, hC, hxC, hWo, hWa, hWC, hb⟩ :=
    exists_outer_base_of_isGδ he.isEmbedding (CechCompleteSpace.isGδ_range he) x
  exact exists_compact_nhds_of_outer_base hC hxC hWo hWa hWC hb

/-- A finite history determines a legal reply as long as each reply set is nonempty. -/
private theorem play {A : Type*} (U : (n : ℕ) → (Fin n → A) → Set A)
    (h : ∀ n t, (U n t).Nonempty) : ∃ s : ℕ → A, ∀ n, s n ∈ U n (past s n) := by
  choose f hf using h
  let F (n : ℕ) (a : ∀ i < n, A) := f n fun i ↦ a i i.isLt
  let s := Nat.lt_wfRel.wf.fix F
  have he (n) : s n = f n (past s n) := WellFounded.fix_eq _ _ _
  exact ⟨s, fun n ↦ by rw [he]; exact hf _ _⟩

/-- A hemicompact `W`-space is weakly locally compact. -/
theorem wSpace_hemicompact_weaklyLocallyCompact [h : WSpace X] [hh : CompactTests.Hemicompact X] :
    WeaklyLocallyCompactSpace X := by
  obtain ⟨K, hk, hc⟩ := hh.out
  constructor
  intro x
  obtain ⟨U, hu, hw⟩ := h.out x
  by_contra! hn
  obtain ⟨y, hy⟩ := play (fun n t ↦ U n t \ K n) fun n t ↦ by
    by_contra! h'
    exact hn (K n) (hk n) (mem_of_superset (hu n t) (sdiff_eq_empty.mp h'))
  have ht : Tendsto y atTop (𝓝 x) := hw y fun n ↦ (hy n).1
  obtain ⟨n, hn'⟩ := hc _ ht.isCompact_insert_range
  exact (hy n).2 (hn' (.inr (mem_range_self n)))

/-- In a Hausdorff sequential space, countably compact sets are closed. -/
theorem t2_sequential_stronglyKC [T2Space X] [SequentialSpace X] : StronglyKCSpace X := by
  constructor
  intro A hA
  apply IsSeqClosed.isClosed
  intro u z hu hz
  have : (map u atTop).NeBot := map_neBot
  obtain ⟨a, ha, hcl⟩ := hA (f := map u atTop) (by
    rw [le_principal_iff]; exact mem_map.mpr (Eventually.of_forall hu))
  have : a = z := by
    have : (𝓝 a ⊓ 𝓝 z).NeBot := hcl.neBot.mono (inf_le_inf_left _ hz)
    exact eq_of_nhds_neBot this
  exact this ▸ ha

/-- Proximal `T₀` spaces are strongly KC. -/
theorem proximal_t0_stronglyKC [ProximalSpace X] [T0Space X] : StronglyKCSpace X := by
  have : CompletelyRegularSpace X := ProximalSpace.completelyRegular
  have : WSpace X := ProximalSpace.wSpace
  have : FrechetUrysohnSpace X := WSpace.frechet
  exact t2_sequential_stronglyKC

end TopologyByExample.SatA

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.Refinements
section _Consolidated_005

/-!
# Open cover refinements

Work with sets of open sets, so repetitions never affect the order at a point.
A sequence of refinements allows the stage to depend on the point. For properties
needing a single good cover only the first stage matters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An open cover subordinate to a given family. -/
structure OpenRefinement (U V : Set (Set X)) : Prop where
  /-- Members are open. -/
  isOpen : ∀ v ∈ V, IsOpen v
  /-- The family covers. -/
  cover : ⋃₀ V = univ
  /-- Each member lies in an original member. -/
  refines : ∀ v ∈ V, ∃ u ∈ U, v ⊆ u

/-- Every open cover has a sequence of open refinements satisfying a condition. -/
class CoverRefinable (X : Type*) [TopologicalSpace X]
    (P : (ℕ → Set (Set X)) → Prop) : Prop where
  /-- Existence of the sequence. -/
  refineCover : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
    ∃ V : ℕ → Set (Set X), (∀ n, OpenRefinement U (V n)) ∧ P V

/-- Every open cover has a point-countable open refinement. -/
abbrev MetaLindelofSpace (X : Type*) [TopologicalSpace X] :=
  CoverRefinable X fun V ↦ ∀ x, {v ∈ V 0 | x ∈ v}.Countable

/-- Every open cover has a locally countable open refinement. -/
abbrev ParaLindelofSpace (X : Type*) [TopologicalSpace X] :=
  CoverRefinable X fun V ↦ ∀ x, ∃ t ∈ 𝓝 x, {v ∈ V 0 | (v ∩ t).Nonempty}.Countable

/-- Every open cover has a star-finite open refinement. -/
abbrev StronglyParacompactSpace (X : Type*) [TopologicalSpace X] :=
  CoverRefinable X fun V ↦ ∀ t ∈ V 0, {v ∈ V 0 | (v ∩ t).Nonempty}.Finite

/-- Every open cover has a disjoint open refinement. -/
abbrev UltraparacompactSpace (X : Type*) [TopologicalSpace X] :=
  CoverRefinable X fun V ↦ ∀ x, {v ∈ V 0 | x ∈ v}.Subsingleton

/-- Every open cover has a sequence of open refinements attaining order one at each point. -/
abbrev SubparacompactSpace (X : Type*) [TopologicalSpace X] :=
  CoverRefinable X fun V ↦ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Subsingleton

/-- Every open cover has a sequence of open refinements attaining finite order at each point. -/
abbrev SubmetacompactSpace (X : Type*) [TopologicalSpace X] :=
  CoverRefinable X fun V ↦ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Finite

/-- Every open cover admits an open shrinking indexed by the original sets. -/
class ShrinkingSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The closure of each new set lies in the corresponding old one. -/
  shrink : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
    ∃ W : Set X → Set X, (∀ u ∈ U, IsOpen (W u) ∧ closure (W u) ⊆ u) ∧
      ∀ x, ∃ u ∈ U, x ∈ W u

namespace Refinements

variable {U V : Set (Set X)} {P : (ℕ → Set (Set X)) → Prop}
  {Q : (ℕ → Set (Set Y)) → Prop}

omit [TopologicalSpace X] in
/-- Choose a member containing a specified point. -/
theorem member (h : ⋃₀ U = univ) (x : X) : ∃ u ∈ U, x ∈ u :=
  mem_sUnion.mp (h.symm ▸ mem_univ x)

private theorem pull (e : Y ≃ₜ X) (h : CoverRefinable X P)
    (hp : ∀ V, P V → Q (fun n ↦ Set.preimage e '' V n)) : CoverRefinable Y Q := by
  constructor
  intro A ho hc
  obtain ⟨V, hv, hpv⟩ := h.refineCover (Set.preimage e.symm '' A)
    (by rintro _ ⟨a, ha, rfl⟩; exact (ho a ha).preimage e.symm.continuous)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  refine ⟨_, fun n ↦ ⟨?_, ?_, ?_⟩, hp V hpv⟩
  · rintro _ ⟨v, hv', rfl⟩
    exact ((hv n).isOpen v hv').preimage e.continuous
  · rw [sUnion_image, ← preimage_sUnion, (hv n).cover, preimage_univ]
  · rintro _ ⟨v, hv', rfl⟩
    obtain ⟨_, ⟨a, ha, rfl⟩, hsub⟩ := (hv n).refines v hv'
    exact ⟨a, ha, fun y hy ↦ by simpa using show e.symm (e y) ∈ a from hsub hy⟩

private theorem atPoint (e : Y ≃ₜ X) (V : Set (Set X)) (y : Y) :
    {w ∈ Set.preimage e '' V | y ∈ w} ⊆ Set.preimage e '' {v ∈ V | e y ∈ v} := by
  rintro _ ⟨⟨v, hv, rfl⟩, hy⟩
  exact ⟨v, ⟨hv, hy⟩, rfl⟩

private theorem meeting (e : Y ≃ₜ X) (V : Set (Set X)) (t : Set X) :
    {w ∈ Set.preimage e '' V | (w ∩ e ⁻¹' t).Nonempty} ⊆
      Set.preimage e '' {v ∈ V | (v ∩ t).Nonempty} := by
  rintro _ ⟨⟨v, hv, rfl⟩, y, hy, ht⟩
  exact ⟨v, ⟨hv, e y, hy, ht⟩, rfl⟩

private theorem metaL (e : Y ≃ₜ X) (h : MetaLindelofSpace X) : MetaLindelofSpace Y :=
  pull e h fun _ hv y ↦ ((hv (e y)).image _).mono (atPoint e _ y)

private theorem para (e : Y ≃ₜ X) (h : ParaLindelofSpace X) : ParaLindelofSpace Y :=
  pull e h fun V hv y ↦ by
    obtain ⟨t, ht, hc⟩ := hv (e y)
    exact ⟨_, e.continuous.continuousAt ht, (hc.image _).mono (meeting e _ t)⟩

private theorem strong (e : Y ≃ₜ X) (h : StronglyParacompactSpace X) :
    StronglyParacompactSpace Y :=
  pull e h fun V hv ↦ by
    rintro _ ⟨t, ht, rfl⟩
    exact ((hv t ht).image _).subset (meeting e _ t)

private theorem ultra (e : Y ≃ₜ X) (h : UltraparacompactSpace X) : UltraparacompactSpace Y :=
  pull e h fun _ hv y ↦ ((hv (e y)).image _).anti (atPoint e _ y)

private theorem subpara (e : Y ≃ₜ X) (h : SubparacompactSpace X) : SubparacompactSpace Y :=
  pull e h fun V hv y ↦ by
    obtain ⟨n, hn⟩ := hv (e y)
    exact ⟨n, (hn.image _).anti (atPoint e _ y)⟩

private theorem submeta (e : Y ≃ₜ X) (h : SubmetacompactSpace X) : SubmetacompactSpace Y :=
  pull e h fun V hv y ↦ by
    obtain ⟨n, hn⟩ := hv (e y)
    exact ⟨n, (hn.image _).subset (atPoint e _ y)⟩

private theorem shrinking (e : Y ≃ₜ X) (h : ShrinkingSpace X) : ShrinkingSpace Y := by
  constructor
  intro A ho hc
  obtain ⟨W, hw, hc'⟩ := h.shrink (Set.preimage e.symm '' A)
    (by rintro _ ⟨a, ha, rfl⟩; exact (ho a ha).preimage e.symm.continuous)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  refine ⟨fun a ↦ e ⁻¹' W (e.symm ⁻¹' a), fun a ha ↦ ?_, fun y ↦ ?_⟩
  · obtain ⟨hwo, hsub⟩ := hw _ (mem_image_of_mem _ ha)
    refine ⟨hwo.preimage e.continuous, ?_⟩
    rw [← e.preimage_closure]
    intro y hy
    simpa using show e.symm (e y) ∈ a from hsub hy
  · obtain ⟨_, ⟨a, ha, rfl⟩, hy⟩ := hc' (e y)
    exact ⟨a, ha, hy⟩

end Refinements

/-- Meta-Lindelöf spaces are preserved by homeomorphisms. -/
theorem Homeomorph.metaL_iff (e : X ≃ₜ Y) :
    MetaLindelofSpace X ↔ MetaLindelofSpace Y :=
  ⟨Refinements.metaL e.symm, Refinements.metaL e⟩

/-- Para-Lindelöf spaces are preserved by homeomorphisms. -/
theorem Homeomorph.para_iff (e : X ≃ₜ Y) :
    ParaLindelofSpace X ↔ ParaLindelofSpace Y :=
  ⟨Refinements.para e.symm, Refinements.para e⟩

/-- Subparacompact spaces are preserved by homeomorphisms. -/
theorem Homeomorph.subpara_iff (e : X ≃ₜ Y) :
    SubparacompactSpace X ↔ SubparacompactSpace Y :=
  ⟨Refinements.subpara e.symm, Refinements.subpara e⟩

/-- Strongly paracompact spaces are preserved by homeomorphisms. -/
theorem Homeomorph.strong_iff (e : X ≃ₜ Y) :
    StronglyParacompactSpace X ↔ StronglyParacompactSpace Y :=
  ⟨Refinements.strong e.symm, Refinements.strong e⟩

/-- Ultraparacompact spaces are preserved by homeomorphisms. -/
theorem Homeomorph.ultra_iff (e : X ≃ₜ Y) :
    UltraparacompactSpace X ↔ UltraparacompactSpace Y :=
  ⟨Refinements.ultra e.symm, Refinements.ultra e⟩

/-- Submetacompact spaces are preserved by homeomorphisms. -/
theorem Homeomorph.submeta_iff (e : X ≃ₜ Y) :
    SubmetacompactSpace X ↔ SubmetacompactSpace Y :=
  ⟨Refinements.submeta e.symm, Refinements.submeta e⟩

/-- Shrinking spaces are preserved by homeomorphisms. -/
theorem Homeomorph.shrinking_iff (e : X ≃ₜ Y) :
    ShrinkingSpace X ↔ ShrinkingSpace Y :=
  ⟨Refinements.shrinking e.symm, Refinements.shrinking e⟩

open Refinements

/-- A locally countable family is point-countable. -/
theorem meta_of_para [h : ParaLindelofSpace X] : MetaLindelofSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨t, ht, hct⟩ := hp x
  apply hct.mono
  exact fun v h ↦ ⟨h.1, x, h.2, mem_of_mem_nhds ht⟩

/-- A locally finite refinement is locally countable. -/
theorem para_of_paracompact [h : ParacompactSpace X] : ParaLindelofSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hvo, hvc, hf, hr⟩ := paracompactSpace_iff_sets.mp h U ho hc
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨hvo, hvc, hr⟩, fun x ↦ ?_⟩
  obtain ⟨t, ht, hft⟩ := locallyFinite_subtype_iff.mp hf x
  exact ⟨t, ht, hft.countable⟩

/-- A countable subcover is locally countable. -/
theorem para_of_lindelof [LindelofSpace X] : ParaLindelofSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hs, hv, hc'⟩ := (isLindelof_univ (X := X)).elim_countable_subcover_image
    (c := id) ho (by simpa [sUnion_eq_biUnion] using hc.ge)
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨fun v h ↦ ho v (hs h), ?_,
    fun v h ↦ ⟨v, hs h, Subset.rfl⟩⟩, fun x ↦ ⟨univ, univ_mem, hv.mono fun _ h ↦ h.1⟩⟩
  exact univ_subset_iff.mp (by simpa [sUnion_eq_biUnion] using hc')

/-- Metacompactness gives a refinement of finite order at every point. -/
theorem finite_refinement [MetacompactSpace X] {U : Set (Set X)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ V, OpenRefinement U V ∧ ∀ x, {v ∈ V | x ∈ v}.Finite := by
  obtain ⟨V, hvo, hvc, hf, hr⟩ := MetacompactSpace.pointFinite_refinement U ho hc
  refine ⟨V, ⟨hvo, hvc, hr⟩, fun x ↦ ((hf x).image Subtype.val).subset ?_⟩
  exact fun v hv ↦ ⟨⟨v, hv.1⟩, hv.2, rfl⟩

/-- Point-finite refinements are point-countable. -/
theorem meta_of_metacompact [MetacompactSpace X] : MetaLindelofSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hf⟩ := finite_refinement ho hc
  exact ⟨fun _ ↦ V, fun _ ↦ hv, fun x ↦ (hf x).countable⟩

/-- Repeat a point-finite refinement at every stage. -/
theorem submeta_of_metacompact [MetacompactSpace X] : SubmetacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hf⟩ := finite_refinement ho hc
  exact ⟨fun _ ↦ V, fun _ ↦ hv, fun x ↦ ⟨0, hf x⟩⟩

/-- Order one implies finite order. -/
theorem submeta_of_subpara [h : SubparacompactSpace X] : SubmetacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hp x
  exact ⟨n, hn.finite⟩

/-- Repeat a disjoint refinement at every stage. -/
theorem subpara_of_ultra [h : UltraparacompactSpace X] : SubparacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  exact ⟨V, hv, fun x ↦ ⟨0, hp x⟩⟩

/-- Disjoint refinements are star-finite. -/
theorem strong_of_ultra [h : UltraparacompactSpace X] : StronglyParacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  refine ⟨V, hv, fun t ht ↦ (finite_singleton t).subset ?_⟩
  rintro v ⟨hv', x, hx, hxt⟩
  exact hp x ⟨hv', hx⟩ ⟨ht, hxt⟩

/-- A star-finite open cover is locally finite. -/
theorem paracompact_of_strong [h : StronglyParacompactSpace X] : ParacompactSpace X := by
  apply paracompactSpace_iff_sets.mpr
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  refine ⟨V 0, (hv 0).isOpen, (hv 0).cover, locallyFinite_subtype_iff.mpr ?_, (hv 0).refines⟩
  intro x
  obtain ⟨t, ht, hx⟩ := member (hv 0).cover x
  exact ⟨t, ((hv 0).isOpen t ht).mem_nhds hx, hp t ht⟩

/-- Refining first by relatively compact opens makes local finiteness suffice. -/
theorem strong_of_paracompact [h : ParacompactSpace X] [WeaklyLocallyCompactSpace X] :
    StronglyParacompactSpace X := by
  constructor
  intro U ho hc
  let A := {v : Set X | IsOpen v ∧ (∃ u ∈ U, v ⊆ u) ∧ ∃ K, IsCompact K ∧ v ⊆ K}
  have ha : ⋃₀ A = univ := by
    refine univ_subset_iff.mp fun x _ ↦ ?_
    obtain ⟨u, hu, hx⟩ := member hc x
    obtain ⟨K, hk, hxk⟩ := exists_compact_mem_nhds x
    exact mem_sUnion.mpr ⟨u ∩ interior K, ⟨(ho u hu).inter isOpen_interior,
      ⟨u, hu, inter_subset_left⟩, K, hk, inter_subset_right.trans interior_subset⟩,
      hx, mem_interior_iff_mem_nhds.mpr hxk⟩
  obtain ⟨V, hvo, hvc, hf, hr⟩ :=
    paracompactSpace_iff_sets.mp h A (fun _ h ↦ h.1) ha
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨hvo, hvc, ?_⟩, fun t ht ↦ ?_⟩
  · intro v hv
    obtain ⟨a, ⟨_, ⟨u, hu, hau⟩, _⟩, hva⟩ := hr v hv
    exact ⟨u, hu, hva.trans hau⟩
  · obtain ⟨a, ⟨_, _, K, hk, hak⟩, hta⟩ := hr t ht
    apply ((hf.finite_nonempty_inter_compact hk).image Subtype.val).subset
    rintro v ⟨hv, x, hx, hxt⟩
    exact ⟨⟨v, hv⟩, ⟨x, hx, hak (hta hxt)⟩, rfl⟩

/-- Shrink a locally finite refinement and group the resulting sets. -/
theorem shrinking_of_normal_paracompact [h : ParacompactSpace X] [NormalSpace X] :
    ShrinkingSpace X := by
  classical
  constructor
  intro U ho hc
  obtain ⟨V, hvo, hvc, hf, hr⟩ := paracompactSpace_iff_sets.mp h U ho hc
  obtain ⟨W, hw, hwo, hwc⟩ := exists_iUnion_eq_closure_subset
    (u := fun v : V ↦ (v : Set X)) (fun v ↦ hvo v v.property) hf.point_finite
    (by simpa [sUnion_eq_iUnion] using hvc)
  refine ⟨fun u ↦ ⋃ v : V, if (v : Set X) ⊆ u then W v else ∅, fun u _ ↦ ?_, fun x ↦ ?_⟩
  · refine ⟨isOpen_iUnion fun v ↦ ?_, ?_⟩
    · split
      · exact hwo _
      · exact isOpen_empty
    · have hf' : LocallyFinite (fun v : V ↦ if (v : Set X) ⊆ u then W v else ∅) := by
        apply hf.subset
        intro v
        split
        · exact subset_closure.trans (hwc v)
        · exact empty_subset _
      rw [hf'.closure_iUnion]
      refine iUnion_subset fun v ↦ ?_
      split
      · exact (hwc v).trans ‹_›
      · simp
  · obtain ⟨v, hx⟩ := mem_iUnion.mp (show x ∈ ⋃ v, W v by rw [hw]; trivial)
    obtain ⟨u, hu, hsub⟩ := hr v v.property
    exact ⟨u, hu, mem_iUnion.mpr ⟨v, by simpa [hsub] using hx⟩⟩

/-- Shrinking a two-element cover separates disjoint closed sets. -/
theorem normal_of_shrinking [h : ShrinkingSpace X] : NormalSpace X := by
  constructor
  intro s t hs ht hd
  have hc : ⋃₀ ({sᶜ, tᶜ} : Set (Set X)) = univ := by
    simp [← compl_inter, disjoint_iff_inter_eq_empty.mp hd]
  obtain ⟨W, hw, hcov⟩ := h.shrink _ (by
    rintro u (rfl | hu)
    · exact hs.isOpen_compl
    · exact (mem_singleton_iff.mp hu).symm ▸ ht.isOpen_compl) hc
  obtain ⟨ho, hc'⟩ := hw sᶜ (by simp)
  refine ⟨(closure (W sᶜ))ᶜ, W sᶜ, isClosed_closure.isOpen_compl, ho,
    fun x hx hcl ↦ hc' hcl hx, fun x hx ↦ ?_, disjoint_compl_left.mono_right subset_closure⟩
  obtain ⟨u, hu, hx'⟩ := hcov x
  rcases hu with rfl | hu
  · exact hx'
  · rw [mem_singleton_iff] at hu
    subst u
    exact False.elim ((hw tᶜ (by simp)).2 (subset_closure hx') hx)

/-- If two distinct closed points have a common point in any countable collection
of their neighbourhoods, order one cannot be attained everywhere. -/
theorem not_subpara_of_common_point [T1Space X] {p q : X} (hpq : p ≠ q)
    (h : ∀ A B : ℕ → Set X, (∀ n, A n ∈ 𝓝 p) → (∀ n, B n ∈ 𝓝 q) →
      ∃ x, ∀ n, x ∈ A n ∩ B n) : ¬ SubparacompactSpace X := by
  intro hs
  let U : Set (Set X) := {({p} : Set X)ᶜ, {q}ᶜ}
  have hc : ⋃₀ U = univ := by
    simp [U, ← compl_inter, disjoint_iff_inter_eq_empty.mp (disjoint_singleton.mpr hpq)]
  obtain ⟨V, hv, hp⟩ := hs.refineCover U (by
    rintro u (rfl | hu)
    · exact isClosed_singleton.isOpen_compl
    · rw [mem_singleton_iff.mp hu]
      exact isClosed_singleton.isOpen_compl) hc
  choose A ha hpa using fun n ↦ member (hv n).cover p
  choose B hb hqb using fun n ↦ member (hv n).cover q
  obtain ⟨x, hx⟩ := h A B (fun n ↦ ((hv n).isOpen _ (ha n)).mem_nhds (hpa n))
    (fun n ↦ ((hv n).isOpen _ (hb n)).mem_nhds (hqb n))
  obtain ⟨n, hn⟩ := hp x
  have he : A n = B n := hn ⟨ha n, (hx n).1⟩ ⟨hb n, (hx n).2⟩
  obtain ⟨u, hu, hsub⟩ := (hv n).refines _ (ha n)
  rcases hu with rfl | hu
  · exact hsub (hpa n) rfl
  · rw [mem_singleton_iff.mp hu, he] at hsub
    exact hsub (hqb n) rfl

/-- Countably many cofinite neighbourhoods cannot exhaust the isolated part. -/
theorem ModifiedFort.not_subparacompact :
    ¬ SubparacompactSpace (ModifiedFort ℝ) := by
  apply not_subpara_of_common_point (p := infty false) (q := infty true)
    (fun he ↦ Bool.false_ne_true (infty_inj.mp he))
  intro A B ha hb
  have hc : (⋃ n, ((some ⁻¹' A n)ᶜ ∪ (some ⁻¹' B n)ᶜ)).Countable :=
    countable_iUnion fun n ↦ ((mem_nhds_infty_iff.mp (ha n)).2.union
      (mem_nhds_infty_iff.mp (hb n)).2).countable
  obtain ⟨x, _, hx⟩ := not_subset.mp (fun h ↦ not_countable_univ (hc.mono h))
  refine ⟨some x, fun n ↦ ⟨?_, ?_⟩⟩
  · exact by_contra fun h ↦ hx (mem_iUnion.mpr ⟨n, Or.inl h⟩)
  · exact by_contra fun h ↦ hx (mem_iUnion.mpr ⟨n, Or.inr h⟩)

namespace OmegaOnePlusOneDoubledEndpoint

open WithOrigins _root_.OnePoint Order

private theorem tail (i : Bool) {U : Set OmegaOnePlusOneDoubledEndpoint}
    (hU : U ∈ 𝓝 (origin i)) : ∃ b, ∀ x ≥ b, embed x ∈ U := by
  rw [origin, nhds_mk] at hU
  have h : ((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' (chart i ⁻¹' U) ∈
      coclosedCompact OmegaOne := by
    rw [← OnePoint.comap_coe_nhds_infty]
    exact preimage_mem_comap hU
  obtain ⟨b, hb⟩ := mem_atTop_sets.1 (atTop_le_cocompact (cocompact_le_coclosedCompact h))
  refine ⟨b, fun x hx ↦ ?_⟩
  rw [embed, mk_eq_mk_of_ne (OnePoint.coe_ne_infty x) false i]
  exact hb x hx

/-- The two endpoints have common tails beyond any countable set of bounds. -/
theorem not_subparacompact : ¬ SubparacompactSpace OmegaOnePlusOneDoubledEndpoint := by
  apply not_subpara_of_common_point (p := origin false) (q := origin true)
    (origin_injective.ne Bool.false_ne_true)
  intro A B ha hb
  choose a hA using fun n ↦ tail false (ha n)
  choose b hB using fun n ↦ tail true (hb n)
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable ((countable_range a).union (countable_range b))
  exact ⟨embed c, fun n ↦ ⟨hA n c (hc (Or.inl (mem_range_self n))),
    hB n c (hc (Or.inr (mem_range_self n)))⟩⟩

end OmegaOnePlusOneDoubledEndpoint

/-- Give each natural number a stage of its own and isolate free points from one another. -/
theorem StrongUltrafilter.subparacompact : SubparacompactSpace StrongUltrafilter := by
  classical
  constructor
  intro U ho hc
  choose u hu hxu using member hc
  have hclosed (n : ℕ) : IsClosed {nat n} := by
    apply isOpen_compl_iff.mp
    intro F _
    apply F.property
    simpa [preimage_compl] using (finite_singleton (nat n)).preimage nat_injective.injOn
  let D (n : ℕ) (x : StrongUltrafilter) : Set StrongUltrafilter :=
    match x with
    | .inl k => {nat k}
    | .inr F => insert (free F) (range nat) \ {nat n}
  have hD (n : ℕ) (x : StrongUltrafilter) : IsOpen (D n x) ∧ x ∈ D n x := by
    cases x with
    | inl k => exact ⟨isOpen_singleton_nat k, rfl⟩
    | inr F => exact ⟨(isOpen_insert_free_range_nat F).sdiff (hclosed n),
        mem_insert _ _, (nat_ne_free n F).symm⟩
  let W (n : ℕ) (x : StrongUltrafilter) := u x ∩ D n x
  refine ⟨fun n ↦ range (W n), fun n ↦ ⟨?_, ?_, ?_⟩, fun x ↦ ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (ho _ (hu x)).inter (hD n x).1
  · exact univ_subset_iff.mp fun x _ ↦ mem_sUnion.mpr
      ⟨_, mem_range_self x, hxu x, (hD n x).2⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨u x, hu x, inter_subset_left⟩
  · obtain ⟨n, hn⟩ : ∃ n, ∀ y, x ∈ D n y → x = y := by
      cases x with
      | inl k =>
        refine ⟨k, fun y hy ↦ ?_⟩
        cases y with
        | inl j => exact hy
        | inr F => exact (hy.2 rfl).elim
      | inr F =>
        refine ⟨0, fun y hy ↦ ?_⟩
        cases y with
        | inl j => exact hy
        | inr G =>
          rcases hy.1 with he | ⟨k, he⟩
          · exact he
          · exact (nat_ne_free k F he).elim
    have hs : ({W n x} : Set (Set StrongUltrafilter)).Subsingleton := subsingleton_singleton
    refine ⟨n, hs.anti ?_⟩
    rintro _ ⟨⟨y, rfl⟩, hy⟩
    exact congrArg (W n) (hn y hy.2).symm

/-- A Lindelöf set containing all nonisolated points suffices for disjoint refinement
in a zero-dimensional space. -/
theorem ultra_of_lindelof_part [ZeroDimensionalSpace X] {s : Set X}
    (hs : IsLindelof s) (hi : ∀ x ∉ s, IsOpen {x}) : UltraparacompactSpace X := by
  classical
  constructor
  intro U ho hc
  let A := {v : Set X | IsClopen v ∧ ∃ u ∈ U, v ⊆ u}
  have ha (x : X) : ∃ v ∈ A, x ∈ v := by
    obtain ⟨u, hu, hx⟩ := member hc x
    obtain ⟨v, hv, hxv, hsub⟩ :=
      (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp ‹_›).exists_subset_of_mem_open
        hx (ho u hu)
    exact ⟨v, ⟨hv, u, hu, hsub⟩, hxv⟩
  obtain ⟨V, hsub, hv, hcov⟩ := hs.elim_countable_subcover_image
    (c := id) (b := A) (fun _ h ↦ h.1.isOpen) (fun x _ ↦ by simpa using ha x)
  by_cases he : Nonempty X
  · obtain ⟨a, hA, _⟩ := ha he.some
    obtain ⟨f, hf⟩ := (hv.insert a).exists_eq_range (insert_nonempty _ _)
    have hfa (n : ℕ) : f n ∈ A := insert_subset hA hsub (hf.symm ▸ mem_range_self n)
    have hdf (n : ℕ) : IsOpen (disjointed f n) := by
      rw [disjointed_apply, Finset.sup_eq_iSup]
      exact (hfa n).1.isOpen.sdiff (isClosed_biUnion_finset fun i _ ↦ (hfa i).1.isClosed)
    have hd : s ⊆ ⋃ n, disjointed f n := by
      rw [iUnion_disjointed]
      intro x hx
      obtain ⟨v, hv', hxv⟩ := mem_iUnion₂.mp (hcov hx)
      obtain ⟨n, rfl⟩ := (show v ∈ range f by rw [← hf]; exact mem_insert_of_mem _ hv')
      exact mem_iUnion.mpr ⟨n, hxv⟩
    let R := (⋃ n, disjointed f n)ᶜ
    let B := range (disjointed f) ∪ (fun x ↦ ({x} : Set X)) '' R
    refine ⟨fun _ ↦ B, fun _ ↦ ⟨?_, ?_, ?_⟩, fun x ↦ ?_⟩
    · rintro _ (⟨n, rfl⟩ | ⟨x, hx, rfl⟩)
      · exact hdf n
      · exact hi x fun h ↦ hx (hd h)
    · refine univ_subset_iff.mp fun x _ ↦ mem_sUnion.mpr ?_
      by_cases hx : x ∈ R
      · exact ⟨{x}, Or.inr ⟨x, hx, rfl⟩, rfl⟩
      · obtain ⟨n, hn⟩ := mem_iUnion.mp (not_not.mp hx)
        exact ⟨_, Or.inl (mem_range_self n), hn⟩
    · rintro _ (⟨n, rfl⟩ | ⟨x, _, rfl⟩)
      · obtain ⟨u, hu, hfu⟩ := (hfa n).2
        exact ⟨u, hu, (disjointed_le f n).trans hfu⟩
      · obtain ⟨u, hu, hx⟩ := member hc x
        exact ⟨u, hu, singleton_subset_iff.mpr hx⟩
    · rintro _ ⟨(⟨n, rfl⟩ | ⟨y, hy, rfl⟩), hx⟩ _ ⟨(⟨m, rfl⟩ | ⟨z, hz, rfl⟩), hx'⟩
      · by_cases h : n = m
        · rw [h]
        · exact (Set.disjoint_left.mp (disjoint_disjointed f h) hx hx').elim
      · exact (hz (mem_iUnion.mpr ⟨n, mem_singleton_iff.mp hx' ▸ hx⟩)).elim
      · exact (hy (mem_iUnion.mpr ⟨m, mem_singleton_iff.mp hx ▸ hx'⟩)).elim
      · rw [← mem_singleton_iff.mp hx, ← mem_singleton_iff.mp hx']
  · have := not_nonempty_iff.mp he
    exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp,
      univ_subset_iff.mp fun x ↦ isEmptyElim x, by simp⟩, isEmptyElim⟩

/-- Zero-dimensional Lindelöf spaces have disjoint open refinements. -/
theorem ultra_of_zero_lindelof [ZeroDimensionalSpace X] [LindelofSpace X] :
    UltraparacompactSpace X :=
  ultra_of_lindelof_part isLindelof_univ fun _ h ↦ (h trivial).elim

/-- The countable rational subspace contains all nonisolated points. -/
theorem MichaelLine.ultraparacompact : UltraparacompactSpace MichaelLine := by
  apply ultra_of_lindelof_part (s := {x | ¬ Irrational (toReal x)})
  · apply Set.Countable.isLindelof
    apply ((countable_range ((↑) : ℚ → ℝ)).preimage toReal.injective).mono
    intro x hx
    simpa [Irrational] using hx
  · exact fun _ hx ↦ isOpen_singleton (not_not.mp hx)

namespace Refinements

private theorem fibers [DiscreteTopology Y] {U : Set (Set (X × Y))}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ)
    {P : Set (Set X) → Prop}
    (h : ∀ A : Set (Set X), (∀ a ∈ A, IsOpen a) → ⋃₀ A = univ →
      ∃ V, OpenRefinement A V ∧ P V) :
    ∃ V : Y → Set (Set X), OpenRefinement U (⋃ y, (fun v ↦ v ×ˢ {y}) '' V y) ∧
      ∀ y, P (V y) := by
  let f (y : Y) (x : X) := (x, y)
  have hh (y : Y) : ∃ V, OpenRefinement (Set.preimage (f y) '' U) V ∧ P V :=
    h _ (by
      rintro _ ⟨u, hu, rfl⟩
      exact (ho _ hu).preimage (continuous_id.prodMk continuous_const))
      (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  choose V hv hp using hh
  refine ⟨V, ⟨?_, ?_, ?_⟩, hp⟩
  · intro w hw
    obtain ⟨y, v, hv', rfl⟩ := mem_iUnion.mp hw
    exact ((hv y).isOpen _ hv').prod (isOpen_discrete _)
  · refine univ_subset_iff.mp ?_
    rintro ⟨x, y⟩ _
    obtain ⟨v, hv', hx⟩ := member (hv y).cover x
    exact mem_sUnion.mpr ⟨_, mem_iUnion.mpr ⟨y, _, hv', rfl⟩, hx, rfl⟩
  · intro w hw
    obtain ⟨y, v, hv', rfl⟩ := mem_iUnion.mp hw
    obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := (hv y).refines _ hv'
    refine ⟨u, hu, ?_⟩
    rintro ⟨x, z⟩ ⟨hx, hz⟩
    change z = y at hz
    subst z
    exact hsub hx

end Refinements

/-- Disjoint open refinements can be chosen separately on the open fibres. -/
theorem ultra_prod [h : UltraparacompactSpace X] [DiscreteTopology Y] :
    UltraparacompactSpace (X × Y) := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := Refinements.fibers ho hc
    (P := fun V ↦ ∀ x, {v ∈ V | x ∈ v}.Subsingleton) (by
      intro A hao hac
      obtain ⟨V, hv, hp⟩ := h.refineCover A hao hac
      exact ⟨V 0, hv 0, hp⟩)
  refine ⟨fun _ ↦ _, fun _ ↦ hv, ?_⟩
  rintro ⟨x, y⟩
  apply ((hp y x).image (fun v ↦ v ×ˢ {y})).anti
  rintro w ⟨hw, hx⟩
  obtain ⟨z, v, hv', rfl⟩ := mem_iUnion.mp hw
  have he : y = z := hx.2
  subst z
  exact ⟨v, ⟨hv', hx.1⟩, rfl⟩

/-- Products with a discrete first factor also preserve ultraparacompactness. -/
theorem ultra_prod_left [DiscreteTopology X] [UltraparacompactSpace Y] :
    UltraparacompactSpace (X × Y) :=
  (Homeomorph.ultra_iff (_root_.Homeomorph.prodComm Y X)).mp ultra_prod

/-- Local countability can be checked inside the open fibres. -/
theorem para_prod [h : ParaLindelofSpace X] [DiscreteTopology Y] :
    ParaLindelofSpace (X × Y) := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := Refinements.fibers ho hc
    (P := fun V ↦ ∀ x, ∃ t ∈ 𝓝 x, {v ∈ V | (v ∩ t).Nonempty}.Countable) (by
      intro A hao hac
      obtain ⟨V, hv, hp⟩ := h.refineCover A hao hac
      exact ⟨V 0, hv 0, hp⟩)
  refine ⟨fun _ ↦ _, fun _ ↦ hv, ?_⟩
  rintro ⟨x, y⟩
  obtain ⟨t, ht, hct⟩ := hp y x
  refine ⟨t ×ˢ {y}, prod_mem_nhds ht ((isOpen_discrete _).mem_nhds rfl), ?_⟩
  apply (hct.image (fun v ↦ v ×ˢ {y})).mono
  rintro w ⟨hw, ⟨a,b⟩, ha, hb⟩
  obtain ⟨z, v, hv', rfl⟩ := mem_iUnion.mp hw
  have he : z = y := (show b = z from ha.2).symm.trans hb.2
  subst z
  exact ⟨v, ⟨hv', a, ha.1, hb.1⟩, rfl⟩

/-- An open set containing the closed point of Sierpiński space is the whole space. -/
theorem sierpinski_ultra : UltraparacompactSpace Prop := by
  constructor
  intro U ho hc
  obtain ⟨u, hu, hx⟩ := member hc False
  have he : u = univ := by
    refine univ_subset_iff.mp fun p _ ↦ ?_
    have h : p ⤳ False := by
      rw [specializes_iff_nhds, nhds_false]
      exact le_top
    exact h.mem_open (ho _ hu) hx
  subst u
  refine ⟨fun _ ↦ {univ}, fun _ ↦ ⟨?_, by simp, ?_⟩, fun _ ↦ subsingleton_singleton.anti
    (fun _ h ↦ h.1)⟩
  · simp
  · exact fun _ _ ↦ ⟨_, hu, subset_univ _⟩

/-- The open partitions of Rudin's realcompactification give ultraparacompactness. -/
theorem RudinRealcompactification.ultraparacompact : UltraparacompactSpace Space := by
  constructor
  intro U ho hc
  obtain ⟨p, hp⟩ := exists_open_partition_refinement (fun u : U ↦ (u : Set Space)) (by
    intro x
    obtain ⟨u, hu, hx⟩ := member hc x
    exact ⟨⟨u, hu⟩, hx⟩) (fun u ↦ ho u u.property)
  refine ⟨fun _ ↦ range p.cell, fun _ ↦ ⟨forall_mem_range.mpr p.isOpen,
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, p.mem x⟩, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨u, hu⟩ := hp x
    exact ⟨u, u.property, hu⟩
  · rintro x _ ⟨⟨y, rfl⟩, hy⟩ _ ⟨⟨z, rfl⟩, hz⟩
    exact (p.eq_or_disjoint y z).resolve_right fun h ↦ Set.disjoint_left.mp h hy hz

namespace Refinements

/-- In a countably compact set, the stars of finitely many points of a subset cover
that subset. An escaping sequence would have no cluster point. -/
private theorem finite_stars {s : Set X} (hs : IsCountablyCompact s) {d : Set X}
    (hd : d ⊆ s) {V : Set (Set X)} (ho : ∀ v ∈ V, IsOpen v) (hc : ⋃₀ V = univ) :
    ∃ F : Finset X, (∀ x ∈ F, x ∈ d) ∧ ∀ y ∈ d, ∃ x ∈ F, ∃ v ∈ V, x ∈ v ∧ y ∈ v := by
  classical
  by_contra! h
  let T := {F : Finset X // ∀ x ∈ F, x ∈ d}
  choose x hx he using fun F : T ↦ h F.val F.property
  let F : ℕ → T := Nat.rec ⟨∅, by simp⟩ (fun _ t ↦
    ⟨insert (x t) t.val, by
      intro y hy
      rcases Finset.mem_insert.mp hy with rfl | hy
      · exact hx _
      · exact t.property y hy⟩)
  have hstep (n : ℕ) : (F (n+1)).val = insert (x (F n)) (F n).val := rfl
  have hmono : Monotone fun n ↦ (F n).val := monotone_nat_of_le_succ fun n ↦ by
    simp only [hstep]
    exact Finset.subset_insert _ _
  have honce (m n : ℕ) (hmn : m < n) (v) (hv : v ∈ V) (hm : x (F m) ∈ v) :
      x (F n) ∉ v := by
    apply he (F n) _ _ v hv hm
    apply hmono (Nat.succ_le_of_lt hmn)
    change x (F m) ∈ (F (m+1)).val
    rw [hstep]
    exact Finset.mem_insert_self _ _
  obtain ⟨a, _, ha⟩ := hs.seq_clusterPt (fun n ↦ x (F n))
    (Eventually.of_forall fun _ ↦ hd (hx _))
  obtain ⟨v, hv, hav⟩ := member hc a
  have hf := ha.frequently ((ho v hv).mem_nhds hav)
  rw [Nat.frequently_atTop_iff_infinite] at hf
  apply hf
  apply Set.Subsingleton.finite
  intro m hm n hn
  exact le_antisymm (le_of_not_gt fun h ↦ honce n m h v hv hn hm)
    (le_of_not_gt fun h ↦ honce m n h v hv hm hn)

/-- Countable order at a suitable stage for each point forces compactness
of every closed countably compact subspace. -/
private theorem compact_of_stages {s : Set X} (hs : IsCountablyCompact s) (hc : IsClosed s)
    (h : CoverRefinable X fun V ↦ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Countable) : IsCompact s := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover (insert sᶜ (range U))
    (forall_mem_insert.mpr ⟨hc.isOpen_compl, forall_mem_range.mpr ho⟩) (by
      rw [sUnion_insert, sUnion_range]
      exact eq_univ_of_forall fun x ↦ or_iff_not_imp_left.mpr fun hx ↦ hu (not_not.mp hx))
  let D (n : ℕ) := {x ∈ s | {v ∈ V n | x ∈ v}.Countable}
  choose F hF hstars using fun n ↦ finite_stars hs (d := D n) (fun _ h ↦ h.1)
    (hv n).isOpen (hv n).cover
  let B := ⋃ n, ⋃ x ∈ F n, {v ∈ V n | x ∈ v}
  have hb : B.Countable := countable_iUnion fun n ↦
    (F n).countable_toSet.biUnion fun x hx ↦ (hF n x hx).2
  have hsub : ∀ v ∈ B, ∃ i, v ⊆ U i := by
    intro v hm
    obtain ⟨n, hn⟩ := mem_iUnion.mp hm
    obtain ⟨x, hx, hv', hxv⟩ := mem_iUnion₂.mp hn
    obtain ⟨_, (rfl | ⟨i, rfl⟩), hsub⟩ := (hv n).refines _ hv'
    · exact (hsub hxv (hF n x hx).1).elim
    · exact ⟨i, hsub⟩
  choose f hf using fun v : B ↦ hsub v v.property
  have := hb.to_subtype
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover (U := fun v ↦ U (f v)) (fun _ ↦ ho _) (by
    intro y hy
    obtain ⟨n, hn⟩ := hp y
    obtain ⟨x, hx, v, hv', hxv, hyv⟩ := hstars n y ⟨hy, hn⟩
    have hm : v ∈ B := mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨x, hx, hv', hxv⟩⟩
    exact mem_iUnion.mpr ⟨⟨v, hm⟩, hf ⟨v, hm⟩ hyv⟩)
  refine ⟨t.image f, fun y hy ↦ ?_⟩
  obtain ⟨v, hv', hyv⟩ := mem_iUnion₂.mp (ht hy)
  exact mem_iUnion₂.mpr ⟨f v, Finset.mem_image_of_mem _ hv', hyv⟩

end Refinements

/-- A closed countably compact subset of a meta-Lindelöf space is compact. -/
theorem compact_of_meta [h : MetaLindelofSpace X] {s : Set X} (hc : IsClosed s)
    (hs : IsCountablyCompact s) : IsCompact s := by
  apply Refinements.compact_of_stages hs hc
  constructor
  intro U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hu
  exact ⟨V, hv, fun x ↦ ⟨0, hp x⟩⟩

/-- A closed countably compact subset of a submetacompact space is compact. -/
theorem compact_of_submeta [h : SubmetacompactSpace X] {s : Set X} (hc : IsClosed s)
    (hs : IsCountablyCompact s) : IsCompact s := by
  apply Refinements.compact_of_stages hs hc
  constructor
  intro U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hu
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hp x
  exact ⟨n, hn.countable⟩

/-- Countably compact meta-Lindelöf spaces are compact. -/
theorem compactSpace_of_meta [MetaLindelofSpace X] [CountablyCompactSpace X] : CompactSpace X :=
  ⟨compact_of_meta isClosed_univ CountablyCompactSpace.isCountablyCompact_univ⟩

/-- Countably compact submetacompact spaces are compact. -/
theorem compactSpace_of_submeta [SubmetacompactSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
  ⟨compact_of_submeta isClosed_univ CountablyCompactSpace.isCountablyCompact_univ⟩

private theorem ordinal_edge {f : OmegaOne → X} (hf : IsClosedEmbedding f) :
    IsClosed (range f) ∧ IsCountablyCompact (range f) ∧ ¬ IsCompact (range f) := by
  refine ⟨hf.isClosed_range, ?_, ?_⟩
  · rw [← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image hf.continuous
  · rw [← image_univ, ← hf.isEmbedding.isCompact_iff]
    exact fun h ↦ OmegaOne.not_compactSpace ⟨h⟩

/-- The closed top edge would have to be compact. -/
theorem DeletedTychonoffPlank.not_meta : ¬ MetaLindelofSpace DeletedTychonoffPlank := by
  intro h
  obtain ⟨hc, hs, hn⟩ := ordinal_edge isClosedEmbedding_mkCoe_infty
  exact hn (compact_of_meta hc hs)

/-- The top edge is closed and countably compact but not compact. -/
theorem DeletedTychonoffPlank.not_submeta : ¬ SubmetacompactSpace DeletedTychonoffPlank := by
  intro h
  obtain ⟨hc, hs, hn⟩ := ordinal_edge isClosedEmbedding_mkCoe_infty
  exact hn (compact_of_submeta hc hs)

/-- A closed plank chart carries a closed copy of the countable ordinals. -/
theorem TychonoffCorkscrew.not_submeta : ¬ SubmetacompactSpace Space := by
  intro h
  obtain ⟨hc, hs, hn⟩ := ordinal_edge
    ((closedEmbedding_chart 0).comp DeletedTychonoffPlank.isClosedEmbedding_mkCoe_infty)
  exact hn (compact_of_submeta hc hs)

/-- The final segment beyond a fixed point is closed and countably compact. -/
theorem OpenLongRay.not_meta : ¬ MetaLindelofSpace OpenLongRay := by
  intro h
  exact not_compactSpace_of_noMaxOrder (X := Ici (r 0))
    (isCompact_iff_compactSpace.mp (compact_of_meta isClosed_Ici (isCountablyCompact_Ici _)))

namespace Pol

private theorem generated_basis {x : Space} {U : Set Space}
    (ho : GenerateOpen (range initial) U) (hx : x ∈ U) :
    ∃ a, x ∈ initial a ∧ initial a ⊆ U := by
  induction ho with
  | basic u hu =>
    obtain ⟨a, rfl⟩ := hu
    exact ⟨a, hx, Subset.rfl⟩
  | univ =>
    obtain ⟨a, ha⟩ := exists_mem_initial x
    exact ⟨a, ha, subset_univ _⟩
  | inter u v _ _ ihu ihv =>
    obtain ⟨a, ha, hu⟩ := ihu hx.1
    obtain ⟨b, hb, hv⟩ := ihv hx.2
    exact ⟨min a b, fun n ↦ lt_min (ha n) (hb n), fun y hy ↦
      ⟨hu (fun n ↦ (hy n).trans_le (min_le_left _ _)),
       hv (fun n ↦ (hy n).trans_le (min_le_right _ _))⟩⟩
  | sUnion S _ ih =>
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨a, ha, hs⟩ := ih u hu hxu
    exact ⟨a, ha, hs.trans (subset_sUnion_of_mem hu)⟩

/-- Restrict a finite prefix and impose one ordinal bound on all coordinates. -/
private def cylinder {k : ℕ} (p : Fin k → Level) (a : Level) : Set Space :=
  {y ∈ initial a | ∀ i : Fin k, y.coord i = p i}

private theorem local_basis {x : Space} {U : Set Space} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ k a, x ∈ initial a ∧ cylinder (fun i : Fin k ↦ x.coord i) a ⊆ U := by
  let : TopologicalSpace Level := ⊥
  have h : U ∈ @nhds Space (induced Space.coord inferInstance ⊓ generateFrom (range initial)) x :=
    ho.mem_nhds hx
  rw [nhds_inf (t₁ := induced Space.coord inferInstance)
    (t₂ := generateFrom (range initial)), mem_inf_iff] at h
  obtain ⟨W, hw, Z, hz, hs⟩ := h
  obtain ⟨_, hw', ⟨A, ha, rfl⟩, hxw⟩ :=
    (@mem_nhds_iff Space (induced Space.coord inferInstance) _ _).mp hw
  obtain ⟨B, hb, hbo, hxb⟩ := (@mem_nhds_iff Space (generateFrom (range initial)) _ _).mp hz
  obtain ⟨a, hxa, hab⟩ := generated_basis hbo hxb
  obtain ⟨I, u, hi, hu⟩ := isOpen_pi_iff.mp ha _ hxw
  obtain ⟨k, hk⟩ := I.finite_toSet.bddAbove
  refine ⟨k+1, a, hxa, fun y hy ↦ hs.symm ▸ (show y ∈ W ∩ Z from ⟨hw' (hu ?_), hb (hab hy.1)⟩)⟩
  intro i hmem
  rw [show y.coord i = x.coord i from hy.2 ⟨i, Nat.lt_succ_of_le (hk hmem)⟩]
  exact (hi i hmem).2

/-- Diagonalise against all stages at once by escaping every bounded collection
of cylinder heights at each successive prefix. -/
private theorem not_stages :
    ¬ CoverRefinable Space (fun V ↦ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Countable) := by
  classical
  intro h
  obtain ⟨V, hv, hp⟩ := h.refineCover (range initial) (forall_mem_range.mpr isOpen_initial)
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨a, ha⟩ := exists_mem_initial x
      exact mem_sUnion.mpr ⟨_, mem_range_self a, ha⟩)
  have : Nonempty Level := ⟨(⊥ : OmegaOne)⟩
  let D (k : ℕ) (p : Fin k → Level) (n : ℕ) := {a | ∃ v ∈ V n, cylinder p a ⊆ v}
  have step (k : ℕ) (p : Fin k → Level) :
      ∃ b : Level, ∀ n, BddAbove (D k p n) → ∀ a ∈ D k p n, a ≤ b := by
    choose! c hc using fun n (hn : BddAbove (D k p n)) ↦ hn
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range c)
    exact ⟨b, fun n hn a ha ↦ (hc n hn ha).trans (hb (mem_range_self n))⟩
  choose f hf using step
  let next (k : ℕ) (g : ∀ j, j < k → Level) := f k (fun i ↦ g i i.isLt)
  let x : Space := ⟨Nat.strongRec (motive := fun _ ↦ Level) next⟩
  obtain ⟨n, hn⟩ := hp x
  have hall : ∀ v ∈ V n, ∃ a, v ⊆ initial a := by
    intro v hv'
    obtain ⟨_, ⟨a, rfl⟩, hsub⟩ := (hv n).refines v hv'
    exact ⟨a, hsub⟩
  choose! c hc using hall
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hn.image c)
  obtain ⟨v, hv', hx⟩ := member (hv n).cover x
  obtain ⟨k, a, hxa, hsub⟩ := local_basis ((hv n).isOpen v hv') hx
  let p : Fin k → Level := fun i ↦ x.coord i
  have hbd : BddAbove (D k p n) := by
    refine ⟨max a b, ?_⟩
    rintro d ⟨w, hw, hwd⟩
    by_contra! hd
    have hxd : x ∈ initial d := fun i ↦ (hxa i).trans ((le_max_left a b).trans_lt hd)
    have hcw : c w ≤ b := hb (mem_image_of_mem c (show w ∈ {w ∈ V n | x ∈ w} from
      ⟨hw, hwd ⟨hxd, fun _ ↦ rfl⟩⟩))
    let y : Space := ⟨fun i ↦ if i = k then b else x.coord i⟩
    have hy : y ∈ cylinder p d := by
      constructor
      · intro i
        by_cases hi : i = k
        · simpa [y, hi] using (le_max_right a b).trans_lt hd
        · simpa [y, hi] using hxd i
      · intro i
        simp [y, p, i.isLt.ne]
    have hlt : y.coord k < c w := hc w hw (hwd hy) k
    exact hcw.not_gt (by simpa [y] using hlt)
  have he : x.coord k = f k p := Nat.strongRec_eq next k
  exact (hxa k).not_ge (he.symm ▸ hf k p n hbd a ⟨v, hv', hsub⟩)

/-- No point-countable refinement of the cover by the initial segments exists. -/
theorem not_meta : ¬ MetaLindelofSpace Space := by
  intro h
  apply not_stages
  constructor
  intro U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hu
  exact ⟨V, hv, fun x ↦ ⟨0, hp x⟩⟩

/-- No sequence of refinements of the initial cover can attain finite order everywhere. -/
theorem not_submeta : ¬ SubmetacompactSpace Space := by
  intro h
  apply not_stages
  constructor
  intro U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hu
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hp x
  exact ⟨n, hn.countable⟩

end Pol

/-- Short oblique segments from uncountably many centres must meet a single
vertical neighbourhood near the axis. -/
theorem MysiorPlane.not_para : ¬ ParaLindelofSpace MysiorPlane := by
  classical
  intro h
  let U := {u : Set MysiorPlane | IsOpen u ∧ ∀ a b, axis a ∈ u → axis b ∈ u → a = b}
  have hc : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    by_cases hx : vertical x = 0
    · refine ⟨basic (horizontal x) 1, ⟨isOpen_basic _ one_pos, fun a b ha hb ↦ ?_⟩, ?_⟩
      · exact ((axis_mem_basic_iff one_pos).mp ha).trans ((axis_mem_basic_iff one_pos).mp hb).symm
      · exact Or.inl ⟨rfl, by rw [hx, abs_zero]; exact one_pos⟩
    · refine ⟨{x}, ⟨isOpen_singleton hx, fun a b ha hb ↦ ?_⟩, rfl⟩
      exact congrArg horizontal ((mem_singleton_iff.mp ha).trans (mem_singleton_iff.mp hb).symm)
  obtain ⟨V, hv, hp⟩ := h.refineCover U (fun _ h ↦ h.1) hc
  choose W hw haxis using fun x ↦ member (hv 0).cover (axis x)
  have hinj : Function.Injective W := by
    intro a b he
    obtain ⟨u, hu, hsub⟩ := (hv 0).refines _ (hw a)
    exact hu.2 a b (hsub (haxis a)) (hsub (he.symm ▸ haxis b))
  choose r hr hsub using fun x ↦ (hasBasis_axis x).mem_iff.mp
    (((hv 0).isOpen _ (hw x)).mem_nhds (haxis x))
  have count (x : ℝ) : ∃ e : ℝ, 0 < e ∧
      {a | (W a ∩ basic (x+1) e).Nonempty}.Countable := by
    obtain ⟨t, ht, hct⟩ := hp (axis (x+1))
    obtain ⟨e, he, hst⟩ := (hasBasis_axis (x+1)).mem_iff.mp ht
    refine ⟨e, he, (hct.preimage hinj).mono ?_⟩
    rintro a ⟨p, ha, hb⟩
    exact ⟨hw a, p, ha, hst hb⟩
  choose e he hct using count
  let S (n : ℕ) := {x | 1 / (n+1 : ℝ) < e x}
  choose D hd hdct hcl using fun n ↦ exists_countable_subset_mem_closure_inter_Ici (S n)
  apply not_countable_univ (α := ℝ)
  apply (countable_iUnion fun n ↦ (hdct n).biUnion fun x _ ↦ (hct x).insert x).mono
  intro a _
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (he a)
  let δ := min (r a) (1 / (n+1 : ℝ))
  have hdpos : 0 < δ := lt_min (hr a) (by positivity)
  obtain ⟨x, hx, hxd, hax⟩ := mem_closure_iff.mp (hcl n a hn)
    (Iio (a + δ)) isOpen_Iio (lt_add_of_pos_right _ hdpos)
  refine mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨x, hxd, ?_⟩⟩
  rcases (show a ≤ x from hax).eq_or_lt with hax | hax
  · exact Or.inl hax
  · have hlt : x - a < δ := by linarith [show x < a + δ from hx]
    have ht : 0 < x - a := sub_pos.mpr hax
    refine Or.inr ⟨point (x+1) (x-a),
      hsub a (Or.inr (Or.inl ⟨?_, ht, hlt.trans_le (min_le_left _ _)⟩)),
      Or.inl ⟨rfl, ?_⟩⟩
    · change x + 1 = a + 1 + (x-a)
      ring
    · change |x-a| < e x
      rw [abs_of_pos ht]
      exact (hlt.trans_le (min_le_right _ _)).trans (hd n hxd)

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.NiemytzkiNonMetaLindelof
section _Consolidated_006

/-!
# The Niemytzki plane is not meta-Lindelöf

Cover the Niemytzki plane by the open upper half-plane and, for each point `p` of the axis, the
tangent disc of radius `1` at `p` together with `p`.  A point-countable open refinement picks a
member `V p` for each `p`, and these are pairwise distinct; each contains a tangent disc of some
radius.  Uncountably many axis points have radius at least `1 / m` for one `m`, and uncountably
many of those lie within `1 / m` of one point `k / m`.  The point `(k / m, 1 / m)` lies in all the
corresponding discs, hence in uncountably many members, a contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatV2

open Niemytzki

/-- A point of the axis in a tangent disc together with its point of tangency lies at its centre. -/
theorem eq_of_axisPt_mem {x y : ℝ} {r : ℝ} (h : axisPt x ∈ insert (axisPt y) (disc y r)) :
    x = y := by
  rcases h with h | h
  · have := congrArg (fun p : Niemytzki ↦ p.toPlane.1) h
    simpa [toPlane_axisPt] using this
  · exact absurd h (notMem_disc_of_mem_axis (by simp [axis, toPlane_axisPt]))

/-- The point `(c, t)` lies in the tangent disc of radius `r` at `x` when
`(c - x)² + t² < 2 r t`. -/
theorem ofPlane_mem_disc' {x r c t : ℝ} (ht : 0 < t) (h : (c - x) ^ 2 + t ^ 2 < 2 * r * t) :
    ofPlane (c, t) ∈ disc x r := by
  simp only [disc, mem_ofPred_eq, toPlane_ofPlane (show 0 ≤ (c, t).2 from ht.le)]
  exact h

/-- **The Niemytzki plane is not meta-Lindelöf.** -/
theorem not_metaLindelofSpace : ¬ MetaLindelofSpace Niemytzki := by
  intro h
  let 𝒰 : Set (Set Niemytzki) := insert axisᶜ (range fun x : ℝ ↦ insert (axisPt x) (disc x 1))
  have hopen : ∀ u ∈ 𝒰, IsOpen u := by
    rintro u (rfl | ⟨x, rfl⟩)
    · exact isOpen_compl_axis
    · exact isOpen_insert_disc x one_pos
  have hcov : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    by_cases hp : p ∈ axis
    · refine mem_sUnion.mpr ⟨insert (axisPt p.toPlane.1) (disc p.toPlane.1 1),
        Or.inr ⟨_, rfl⟩, Or.inl ?_⟩
      exact eq_axisPt hp
    · exact mem_sUnion.mpr ⟨axisᶜ, Or.inl rfl, hp⟩
  obtain ⟨V, hV, hcount⟩ := h.refineCover 𝒰 hopen hcov
  have hmem : ∀ x : ℝ, ∃ v ∈ V 0, axisPt x ∈ v := fun x ↦
    mem_sUnion.mp (show axisPt x ∈ ⋃₀ V 0 by rw [(hV 0).cover]; trivial)
  choose v hvV hxv using hmem
  have hsub : ∀ x, v x ⊆ insert (axisPt x) (disc x 1) := by
    intro x
    obtain ⟨u, hu, hvu⟩ := (hV 0).refines (v x) (hvV x)
    rcases hu with rfl | ⟨y, rfl⟩
    · exact absurd (hvu (hxv x)) (by simp [axis, toPlane_axisPt])
    · have hxy := eq_of_axisPt_mem (hvu (hxv x))
      subst hxy
      exact hvu
  have hinj : Function.Injective v := by
    intro x x' hxx'
    have := hsub x' (hxx' ▸ hxv x)
    exact eq_of_axisPt_mem this
  have hrad : ∀ x : ℝ, ∃ r : ℝ, 0 < r ∧ insert (axisPt x) (disc x r) ⊆ v x := fun x ↦
    (hasBasis_nhds_axisPt x).mem_iff.mp (((hV 0).isOpen _ (hvV x)).mem_nhds (hxv x))
  choose r hr hrsub using hrad
  -- every real lies in one of the countable pieces
  have hpiece : ∀ (m : ℕ) (k : ℤ), {x : ℝ | 1 / ((m : ℝ) + 1) ≤ r x ∧
      |x - k / ((m : ℝ) + 1)| < 1 / ((m : ℝ) + 1)}.Countable := by
    intro m k
    have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    set z : Niemytzki := ofPlane (k / ((m : ℝ) + 1), 1 / ((m : ℝ) + 1)) with hz
    refine Set.MapsTo.countable_of_injOn (f := v) (t := {w ∈ V 0 | z ∈ w}) ?_ hinj.injOn
      ((hcount z))
    rintro x ⟨hrx, hxk⟩
    refine ⟨hvV x, hrsub x (Or.inr ?_)⟩
    refine disc_mono hrx ?_
    refine ofPlane_mem_disc' (by positivity) ?_
    have hsq : (k / ((m : ℝ) + 1) - x) ^ 2 < (1 / ((m : ℝ) + 1)) ^ 2 := by
      refine sq_lt_sq.mpr ?_
      rw [abs_sub_comm, abs_of_pos (by positivity : (0 : ℝ) < 1 / ((m : ℝ) + 1))]
      exact hxk
    nlinarith
  have hcover : (univ : Set ℝ) ⊆ ⋃ (m : ℕ) (k : ℤ), {x : ℝ | 1 / ((m : ℝ) + 1) ≤ r x ∧
      |x - k / ((m : ℝ) + 1)| < 1 / ((m : ℝ) + 1)} := by
    intro x _
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (hr x)
    refine mem_iUnion₂.mpr ⟨m, ⌊x * ((m : ℝ) + 1)⌋, hm.le, ?_⟩
    have hm0 : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    have h1 := Int.floor_le (x * ((m : ℝ) + 1))
    have h2 := Int.lt_floor_add_one (x * ((m : ℝ) + 1))
    have h3 : (⌊x * ((m : ℝ) + 1)⌋ : ℝ) / ((m : ℝ) + 1) ≤ x := by
      rw [div_le_iff₀ hm0]; exact h1
    have h4 : x < ((⌊x * ((m : ℝ) + 1)⌋ : ℝ) + 1) / ((m : ℝ) + 1) := by
      rw [lt_div_iff₀ hm0]; exact h2
    rw [abs_lt]
    constructor
    · have : (0 : ℝ) ≤ x - (⌊x * ((m : ℝ) + 1)⌋ : ℝ) / ((m : ℝ) + 1) := by linarith
      have : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
      linarith
    · have : ((⌊x * ((m : ℝ) + 1)⌋ : ℝ) + 1) / ((m : ℝ) + 1) =
          (⌊x * ((m : ℝ) + 1)⌋ : ℝ) / ((m : ℝ) + 1) + 1 / ((m : ℝ) + 1) := by ring
      linarith
  have hcnt : (univ : Set ℝ).Countable :=
    (Set.countable_iUnion fun m ↦ Set.countable_iUnion fun k ↦ hpiece m k).mono hcover
  exact Cardinal.not_countable_real hcnt

end TopologyByExample.SatV2

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.ScaleNonSigmaCompact
section _Consolidated_007

/-!
# Bounding-scale spaces are not sigma compact

Concentration on the countable finite-support core forces every compact
subset of the scale space to be countable. Since its cardinality is b, the
space cannot be sigma compact. It also contains no nonempty perfect subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- Every compact subset of the bounding-scale space is countable. -/
theorem countable_compact_scale (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) {K : Set (ℕ → Bool)} (hK : IsCompact K)
    (hKA : K ⊆ withFiniteSupport f) : K.Countable :=
  countable_compact_of_concentrated (concentrated_withFiniteSupport f hf hi hu)
    countable_finiteSupport boundingNumber_le_continuum hK hKA

/-- The uncountable scale space is not sigma compact. -/
theorem not_sigmaCompactSpace_scale (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) : ¬SigmaCompactSpace (withFiniteSupport f) := by
  intro h
  obtain ⟨K, hK, hcover⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr h
  have hc : (withFiniteSupport f).Countable := by
    rw [← hcover]
    exact Set.countable_iUnion fun n ↦ countable_compact_scale f hf hi hu (hK n)
      (hcover ▸ subset_iUnion K n)
  have hle := le_aleph0_iff_set_countable.mpr hc
  rw [cardinal_withFiniteSupport f hf hi] at hle
  exact not_le_of_gt aleph0_lt_boundingNumber hle

attribute [local instance] PiNat.metricSpace in
/-- The scale space contains no nonempty perfect subset of Cantor space. -/
theorem no_perfect_subset_scale (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) {P : Set (ℕ → Bool)} (hP : Perfect P)
    (hPA : P ⊆ withFiniteSupport f) : P = ∅ := by
  by_contra hp
  obtain ⟨e, heP, _, hei⟩ := hP.exists_nat_bool_injection (Set.ne_empty_iff_nonempty.mp hp)
  have hc := countable_compact_scale f hf hi hu hP.isClosed.isCompact hPA
  have hpre : e ⁻¹' P = Set.univ := Set.eq_univ_of_forall
    (fun x : ℕ → Bool ↦ heP (mem_range_self x))
  have hcount := hc.preimage hei
  rw [hpre, countable_univ_iff] at hcount
  exact not_countable_cantor hcount

end TopologyByExample.ScaleSets

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.TailCompactness
section _Consolidated_008

/-!
# Separability and compactness of right-order tails

A neighbourhood of a tail point contains the original space and all earlier tail points.
Thus initial segments ending at tail points are compact neighbourhoods, and every sequence
converges to an upper bound in the tail. Adjoining the first tail point to a countable dense
subset of the original space gives a countable dense subset even when the original space is
empty. The extension of the Bernstein connected set combines these properties with local
connectedness and failure of local path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TailSweep

open Filter Set Topology TopologicalSpace RightOrderOmegaOneTail

variable {X : Type*} [TopologicalSpace X]

/-- The tail extension preserves and reflects separability. -/
theorem separable_iff : SeparableSpace (RightOrderOmegaOneTail X) ↔ SeparableSpace X := by
  refine ⟨fun _ ↦ isOpenEmbedding_inl.separableSpace, fun _ ↦ ?_⟩
  obtain ⟨s, hs, hd⟩ := exists_countable_dense X
  refine ⟨⟨insert (inr ⊥) (inl '' s), (hs.image inl).insert _, fun z ↦ ?_⟩⟩
  refine mem_closure_iff.2 fun U hU hz ↦ ?_
  rcases z with x | α
  · obtain ⟨y, hy, hys⟩ := hd.inter_open_nonempty (inl ⁻¹' U) hU.1 ⟨x, hz⟩
    exact ⟨inl y, hy, Or.inr ⟨y, hys, rfl⟩⟩
  · exact ⟨inr ⊥, hU.2.1 α ⊥ bot_le hz, mem_insert _ _⟩

private theorem upTo_subset {U : Set (RightOrderOmegaOneTail X)} (hU : IsOpen U)
    {α : OmegaOne} (hα : inr α ∈ U) : upTo α ⊆ U := by
  rintro (x | β) h
  · exact hU.2.2 ⟨α, hα⟩ x
  · exact hU.2.1 α β h hα

/-- An open set covering the last point of an initial segment covers the whole segment. -/
theorem isCompact_upTo (α : OmegaOne) : IsCompact (upTo (X := X) α) := by
  refine isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (show inr α ∈ upTo α from (le_rfl : α ≤ α)))
  exact ⟨{i}, fun _ hx ↦ mem_biUnion (Finset.mem_singleton_self i) (upTo_subset (hU i) hi hx)⟩

/-- Every point has a compact open neighbourhood ending at a tail point. -/
theorem weaklyLocallyCompact : WeaklyLocallyCompactSpace (RightOrderOmegaOneTail X) := by
  refine ⟨fun z ↦ ?_⟩
  rcases z with x | α
  · exact ⟨_, isCompact_upTo ⊥, (isOpen_upTo ⊥).mem_nhds trivial⟩
  · exact ⟨_, isCompact_upTo α, (isOpen_upTo α).mem_nhds (le_rfl : α ≤ α)⟩

/-- Every sequence in the extension converges to a point in the tail. -/
theorem seqCompact : SeqCompactSpace (RightOrderOmegaOneTail X) := by
  refine ⟨fun {u} _ ↦ ?_⟩
  have h : ∀ n, ∃ α : OmegaOne, u n ∈ upTo α := by
    intro n
    rcases u n with x | α
    · exact ⟨⊥, trivial⟩
    · exact ⟨α, (le_rfl : α ≤ α)⟩
  choose a ha using h
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  refine ⟨inr β, mem_univ _, id, strictMono_id, tendsto_nhds.2 fun U hU hmem ↦ ?_⟩
  exact Eventually.of_forall fun n ↦
    upTo_subset hU (hU.2.1 β (a n) (hβ (mem_range_self n)) hmem) (ha n)

end TopologyByExample.OpenProblems.Solutions.TailSweep

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.TelgarskyMenger
section _Consolidated_009

/-!
# Regular strategically Menger spaces in which closed sets are `Gδ` are σ-compact

For a winning strategy `σ` of the second player in the Menger game, and a history `s`, the set
`K_s` of points lying in the closure of the response `σ(s, U)` for every open cover `U` is closed,
and compact in a regular space. If closed sets are `Gδ` and the space is Lindelöf, countably many
covers `U` already suffice to show that a point outside `K_s` is missed by a response. Following
these covers along a countable tree of histories shows that the compact sets `K_s` cover the space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.SatE

variable {X : Type*} [TopologicalSpace X]

/-- The points covered by the response to the cover `U` at turn `n` after the history `p`. -/
def resp (F : (ℕ → Set (Set X)) → ℕ → Set (Set X)) (p : ℕ → Set (Set X)) (n : ℕ)
    (U : Set (Set X)) : Set X :=
  ⋃₀ F (extend p n U) n

/-- The points in the closure of the response to every cover. -/
def kset (F : (ℕ → Set (Set X)) → ℕ → Set (Set X)) (p : ℕ → Set (Set X)) (n : ℕ) : Set X :=
  ⋂ U : {U : Set (Set X) // CoverGames.Legal .point U}, closure (resp F p n U.val)

theorem isClosed_kset (F : (ℕ → Set (Set X)) → ℕ → Set (Set X)) (p : ℕ → Set (Set X)) (n : ℕ) :
    IsClosed (kset F p n) :=
  isClosed_iInter fun _ ↦ isClosed_closure

theorem extend_legal {p : ℕ → Set (Set X)} {n : ℕ} {U : Set (Set X)}
    (hp : ∀ i < n, CoverGames.Legal .point (p i)) (hU : CoverGames.Legal .point U) (i : ℕ) :
    CoverGames.Legal .point (extend p n U i) := by
  by_cases hi : i < n
  · rw [extend_of_lt hi]
    exact hp i hi
  · rw [extend_of_le (not_lt.mp hi)]
    exact hU

theorem legal_range {O : X → Set X} (hne : Nonempty X) (hO : ∀ x, IsOpen (O x))
    (hx : ∀ x, x ∈ O x) : CoverGames.Legal .point (range O) := by
  refine ⟨⟨_, ⟨hne.some, rfl⟩⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact hO x
  · rintro _ ⟨x, rfl⟩
    exact ⟨_, ⟨x, rfl⟩, singleton_subset_iff.mpr (hx x)⟩

theorem exists_open_closure_subset [RegularSpace X] {x : X} {W : Set X} (hW : IsOpen W)
    (hx : x ∈ W) : ∃ O : Set X, IsOpen O ∧ x ∈ O ∧ closure O ⊆ W := by
  obtain ⟨s, hs, hsc, hsW⟩ := exists_mem_nhds_isClosed_subset (hW.mem_nhds hx)
  exact ⟨interior s, isOpen_interior, mem_interior_iff_mem_nhds.mpr hs,
    (closure_minimal interior_subset hsc).trans hsW⟩

/-- The set `K_s` is compact in a regular space. -/
theorem isCompact_kset [RegularSpace X] (hne : Nonempty X)
    {F : (ℕ → Set (Set X)) → ℕ → Set (Set X)}
    (hw : ∀ U : ℕ → Set (Set X), (∀ n, CoverGames.Legal .point (U n)) →
      (∀ n, F U n ⊆ U n ∧ (F U n).Finite))
    {p : ℕ → Set (Set X)} {n : ℕ} (hp : ∀ i < n, CoverGames.Legal .point (p i)) :
    IsCompact (kset F p n) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} W hWo hcov ↦ ?_
  by_cases hk : (kset F p n) = ∅
  · exact ⟨∅, by simp [hk]⟩
  obtain ⟨x0, hx0⟩ := Set.ne_empty_iff_nonempty.mp hk
  obtain ⟨i0, -⟩ := mem_iUnion.mp (hcov hx0)
  have hex : ∀ x : X, ∃ (i : ι) (O : Set X), IsOpen O ∧ x ∈ O ∧
      (x ∈ kset F p n → closure O ⊆ W i) ∧ (x ∉ kset F p n → closure O ⊆ (kset F p n)ᶜ) := by
    intro x
    by_cases hx : x ∈ kset F p n
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
      obtain ⟨O, hO, hxO, hOW⟩ := exists_open_closure_subset (hWo i) hi
      exact ⟨i, O, hO, hxO, fun _ ↦ hOW, fun h ↦ (h hx).elim⟩
    · obtain ⟨O, hO, hxO, hOW⟩ := exists_open_closure_subset (isClosed_kset F p n).isOpen_compl hx
      exact ⟨i0, O, hO, hxO, fun h ↦ (hx h).elim, fun _ ↦ hOW⟩
  choose ii O hOo hxO hO1 hO2 using hex
  have hL : CoverGames.Legal .point (range O) := legal_range hne hOo hxO
  obtain ⟨hs, -⟩ : (∀ n, _) ∧ True :=
    ⟨hw (extend p n (range O)) (extend_legal hp hL), trivial⟩
  have hFsub : F (extend p n (range O)) n ⊆ range O := by
    simpa [extend_of_le le_rfl] using (hs n).1
  have hFfin := (hs n).2
  have hK : kset F p n ⊆ closure (resp F p n (range O)) :=
    iInter_subset (fun U : {U : Set (Set X) // CoverGames.Legal .point U} ↦
      closure (resp F p n U.val)) ⟨range O, hL⟩
  choose! y hy using fun w (hw : w ∈ F (extend p n (range O)) n) ↦ hFsub hw
  have hT : (y '' F (extend p n (range O)) n).Finite := hFfin.image y
  refine ⟨hT.toFinset.image ii, fun z hz ↦ ?_⟩
  have hz' := hK hz
  rw [resp, hFfin.closure_sUnion] at hz'
  obtain ⟨w, hwF, hzw⟩ := mem_iUnion₂.mp hz'
  have hyw : O (y w) = w := hy w hwF
  by_cases hyk : y w ∈ kset F p n
  · refine mem_iUnion₂.mpr ⟨ii (y w), Finset.mem_image_of_mem _
      (hT.mem_toFinset.mpr (mem_image_of_mem _ hwF)), ?_⟩
    exact hO1 (y w) hyk (by rw [hyw]; exact hzw)
  · exact absurd hz (hO2 (y w) hyk (by rw [hyw]; exact hzw))

/-- Countably many covers suffice to see that a point is not in `K_s`. -/
theorem exists_countable_covers [GDeltaSpace X] [LindelofSpace X]
    (F : (ℕ → Set (Set X)) → ℕ → Set (Set X)) (p : ℕ → Set (Set X)) (n : ℕ) :
    ∃ e : ℕ → Set (Set X), (∀ k, CoverGames.Legal .point (e k)) ∧
      (kset F p n)ᶜ ⊆ ⋃ k, (closure (resp F p n (e k)))ᶜ := by
  classical
  have hL1 : CoverGames.Legal .point ({univ} : Set (Set X)) := by
    refine ⟨⟨_, rfl⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ rfl
      exact isOpen_univ
    · intro s _
      exact ⟨univ, rfl, subset_univ _⟩
  have : Nonempty {U : Set (Set X) // CoverGames.Legal .point U} := ⟨⟨_, hL1⟩⟩
  obtain ⟨G, hGo, hG⟩ := (GDeltaSpace.out (isClosed_kset F p n)).eq_iInter_nat
  have hLind : IsLindelof (kset F p n)ᶜ := by
    have : (kset F p n)ᶜ = ⋃ k, (G k)ᶜ := by rw [hG, compl_iInter]
    rw [this]
    exact isLindelof_iUnion fun k ↦ (hGo k).isClosed_compl.isLindelof
  obtain ⟨r, hr, hcov⟩ := hLind.elim_countable_subcover
    (fun U : {U : Set (Set X) // CoverGames.Legal .point U} ↦ (closure (resp F p n U.val))ᶜ)
    (fun U ↦ isClosed_closure.isOpen_compl) (by
      intro x hx
      simp only [mem_compl_iff, kset, mem_iInter, not_forall] at hx
      obtain ⟨U, hU⟩ := hx
      exact mem_iUnion.mpr ⟨U, hU⟩)
  obtain ⟨f, hf⟩ := Set.countable_iff_exists_subset_range.mp hr
  refine ⟨fun k ↦ (f k).val, fun k ↦ (f k).property, fun x hx ↦ ?_⟩
  obtain ⟨U, hUr, hxU⟩ := mem_iUnion₂.mp (hcov hx)
  obtain ⟨k, rfl⟩ := hf hUr
  exact mem_iUnion.mpr ⟨k, hxU⟩

theorem node_legal {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)}
    (hc : ∀ p n k, (∀ i < n, CoverGames.Legal .point (p i)) → CoverGames.Legal .point (c p n k)) :
    ∀ (s : List ℕ) (i : ℕ), i < s.length → CoverGames.Legal .point (node c s i) := by
  intro s
  induction s with
  | nil => intro i hi; simp at hi
  | cons k s ih =>
    intro i hi
    by_cases his : i < s.length
    · rw [node_cons_of_lt his]
      exact ih i his
    · have : i = s.length := by simp at hi; omega
      subst this
      rw [node_cons_self]
      exact hc _ _ _ ih

/-- **Telgársky's theorem.** A regular, strategically Menger space in which every closed set is a
`Gδ` is σ-compact. -/
theorem sigmaCompact_of_strategicallyMenger [RegularSpace X] [GDeltaSpace X]
    (h : CoverGames.Wins .point .fin .history X) : SigmaCompactSpace X := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  have : LindelofSpace X := CoverGames.menger_lindelof h.selection
  obtain ⟨F, hF, hw⟩ := h.out
  have hF' : ∀ U V n, (∀ i, i ≤ n → U i = V i) → F U n = F V n := fun U V n he ↦ hF U V n he
  have hw' : ∀ U : ℕ → Set (Set X), (∀ n, CoverGames.Legal .point (U n)) →
      (∀ n, F U n ⊆ U n ∧ (F U n).Finite) := fun U hU ↦ (hw U hU).1
  choose es hel hspec using exists_countable_covers F
  have hel' : ∀ p n k, (∀ i < n, CoverGames.Legal .point (p i)) →
      CoverGames.Legal .point (es p n k) := fun p n k _ ↦ hel p n k
  have hcomp : ∀ s : List ℕ, IsCompact (kset F (node es s) s.length) := fun s ↦
    isCompact_kset hX hw' (node_legal hel' s)
  refine isSigmaCompact_univ_iff.mp ?_
  have hcover : (univ : Set X) = ⋃ s : List ℕ, kset F (node es s) s.length := by
    refine eq_univ_of_forall (fun x ↦ ?_) |>.symm
    by_contra hx
    simp only [mem_iUnion, not_exists] at hx
    have hk : ∀ s : List ℕ,
        ∃ k, x ∉ closure (resp F (node es s) s.length (es (node es s) s.length k)) := by
      intro s
      obtain ⟨k, hk⟩ := mem_iUnion.mp (hspec (node es s) s.length (hx s))
      exact ⟨k, hk⟩
    choose g hg using hk
    have hlegal : ∀ n, CoverGames.Legal .point (play es g n) := play_legal g hel'
    obtain ⟨-, hcov⟩ := hw (play es g) hlegal
    obtain ⟨u, hu, hxu⟩ := hcov {x} ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    rw [response_play hF', play_def (c := es) (g := g) (n := n)] at hn
    have := hg (path g n)
    rw [length_path] at this
    exact this (subset_closure ⟨u, hn, hxu rfl⟩)
  rw [hcover]
  exact isSigmaCompact_iUnion_of_isCompact _ hcomp

end TopologyByExample.SatE

end

end _Consolidated_009
