/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.UltrafilterCorkscrewTreeSpaces
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesProperties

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
theorem not_firstCountableTopology [T1Space B] :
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
