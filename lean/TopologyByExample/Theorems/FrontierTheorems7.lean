/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Basic
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Order.Filter.CountablyGenerated
public import Mathlib.Order.Filter.Finite
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.Group.Neighborhood
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.Monotone
public import Mathlib.Topology.Order.MonotoneConvergence
public import Mathlib.Topology.Order.ProjIcc
public import Mathlib.Topology.Order.Real
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Separation.SeparatedNhds
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullyT4Pseudocompact
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PseudoExtremal
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SparseTwin021
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.TinyBundle003

/-!
# Round 5 Frontier Theorems A (Harvested from `pilot_hardcore_k5`)

General ZFC theorems harvested from the Wave 4 `pilot_hardcore_k5` audit:
1. Completely regular, countably tight F-spaces are extremally disconnected; Tychonoff,
   pseudocompact, countably tight F-spaces are finite.
2. Completely regular, pseudocompact zero-set F-spaces with `Gδ` points are discrete.
3. Well-based, punctiform, pseudocompact topological groups are compact, second countable, and
   of cardinality at most `2 ^ 𝔠`.
4. Countably compact, regular, countably tight spaces have countable fan tightness; contractible,
   hereditarily collectionwise normal, pseudocompact `T₁` spaces have countable fan tightness.
5. Regular, sequentially compact, countably tight spaces have countable strong fan tightness;
   contractible, completely normal, sequentially compact, regular spaces have countable strong
   fan tightness.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

universe u

/-! ### 1. Tychonoff, pseudocompact, countably tight F-spaces are finite -/

private noncomputable def minTail {X : Type u} (g : ℕ → X → ℝ) : ℕ → X → ℝ
  | 0 => fun y ↦ max (g 0 y - 1 / 2) 0
  | n + 1 => fun y ↦ min (minTail g n y) (max (g (n + 1) y - 1 / 2) 0)

private theorem continuous_minTail {X : Type u} [TopologicalSpace X] {g : ℕ → X → ℝ}
    (hg : ∀ n, Continuous (g n)) (n : ℕ) : Continuous (minTail g n) := by
  induction n with
  | zero => exact ((hg 0).sub continuous_const).max continuous_const
  | succ n ih => exact ih.min (((hg (n + 1)).sub continuous_const).max continuous_const)

private theorem minTail_nonneg {X : Type u} (g : ℕ → X → ℝ) (n : ℕ) (y : X) :
    0 ≤ minTail g n y := by
  induction n with
  | zero => exact le_max_right _ _
  | succ n ih => exact le_min ih (le_max_right _ _)

private theorem minTail_pos_iff {X : Type u} (g : ℕ → X → ℝ) (n : ℕ) (y : X) :
    0 < minTail g n y ↔ ∀ j ≤ n, (1 : ℝ) / 2 < g j y := by
  induction n with
  | zero =>
    simp only [minTail, lt_max_iff, lt_self_iff_false, or_false, sub_pos, Nat.le_zero]
    exact ⟨fun h j hj ↦ by rw [hj]; exact h, fun h ↦ h 0 rfl⟩
  | succ n ih =>
    simp only [minTail, lt_min_iff, ih, lt_max_iff, lt_self_iff_false, or_false, sub_pos]
    constructor
    · rintro ⟨h1, h2⟩ j hj
      by_cases hje : j = n + 1
      · rwa [hje]
      · exact h1 j (by omega)
    · intro h
      exact ⟨fun j hj ↦ h j (Nat.le_succ_of_le hj), h (n + 1) le_rfl⟩

private theorem isCozero_ne {X : Type u} [TopologicalSpace X] {f : X → ℝ} (hf : Continuous f) :
    IsCozero {x | f x ≠ 0} :=
  ⟨f, hf, Set.ext fun _ ↦ not_not.symm⟩

private theorem disjoint_closure_of_separated {X : Type u} [TopologicalSpace X]
    [CompletelyRegularSpace X] [CountablyTightSpace X] [FSpace X]
    {A B : Set X} (hAB : Disjoint A (closure B)) (hBA : Disjoint (closure A) B) :
    Disjoint (closure A) (closure B) := by
  refine disjoint_left.mpr fun x hxA hxB ↦ ?_
  obtain ⟨C, hCA, hCc, hxC⟩ := CountablyTightSpace.out A x hxA
  obtain ⟨D, hDB, hDc, hxD⟩ := CountablyTightSpace.out B x hxB
  obtain ⟨a, ha⟩ := hCc.exists_eq_range (closure_nonempty_iff.mp ⟨x, hxC⟩)
  obtain ⟨b, hb⟩ := hDc.exists_eq_range (closure_nonempty_iff.mp ⟨x, hxD⟩)
  have haC (n : ℕ) : a n ∈ C := by rw [ha]; exact mem_range_self n
  have hbD (n : ℕ) : b n ∈ D := by rw [hb]; exact mem_range_self n
  have haD : ∀ n, a n ∉ closure D := fun n h ↦
    disjoint_left.mp hAB (hCA (haC n)) (closure_mono hDB h)
  have hbC : ∀ n, b n ∉ closure C := fun n h ↦
    disjoint_left.mp hBA (closure_mono hCA h) (hDB (hbD n))
  have hφ : ∀ n, ∃ φ : X → ℝ, Continuous φ ∧ φ (a n) = 0 ∧ ∀ y ∈ closure D, φ y = 1 := by
    intro n
    obtain ⟨u, hu, h0, h1⟩ :=
      CompletelyRegularSpace.completely_regular (a n) (closure D) isClosed_closure (haD n)
    refine ⟨fun y ↦ (u y : ℝ), continuous_subtypeVal.comp hu, ?_, fun y hy ↦ ?_⟩
    · simp only [h0, Set.Icc.coe_zero]
    · have h1y : u y = 1 := h1 hy
      simp only [h1y, Set.Icc.coe_one]
  have hψ : ∀ n, ∃ ψ : X → ℝ, Continuous ψ ∧ ψ (b n) = 0 ∧ ∀ y ∈ closure C, ψ y = 1 := by
    intro n
    obtain ⟨v, hv, h0, h1⟩ :=
      CompletelyRegularSpace.completely_regular (b n) (closure C) isClosed_closure (hbC n)
    refine ⟨fun y ↦ (v y : ℝ), continuous_subtypeVal.comp hv, ?_, fun y hy ↦ ?_⟩
    · simp only [h0, Set.Icc.coe_zero]
    · have h1y : v y = 1 := h1 hy
      simp only [h1y, Set.Icc.coe_one]
  choose φ hφc hφ0 hφ1 using hφ
  choose ψ hψc hψ0 hψ1 using hψ
  let u (n : ℕ) (y : X) : ℝ := min (max ((1 : ℝ) / 2 - φ n y) 0) (minTail ψ n y)
  let v (n : ℕ) (y : X) : ℝ := min (max ((1 : ℝ) / 2 - ψ n y) 0) (minTail φ n y)
  have huc (n : ℕ) : Continuous (u n) :=
    ((continuous_const.sub (hφc n)).max continuous_const).min (continuous_minTail hψc n)
  have hvc (n : ℕ) : Continuous (v n) :=
    ((continuous_const.sub (hψc n)).max continuous_const).min (continuous_minTail hφc n)
  have hu_iff (n : ℕ) (y : X) : u n y ≠ 0 ↔ φ n y < 1 / 2 ∧ ∀ j ≤ n, 1 / 2 < ψ j y := by
    have hnn : 0 ≤ u n y := le_min (le_max_right _ _) (minTail_nonneg ψ n y)
    have hpos : u n y ≠ 0 ↔ 0 < u n y :=
      ⟨fun hne ↦ lt_of_le_of_ne hnn hne.symm, fun hlt ↦ ne_of_gt hlt⟩
    rw [hpos]
    simp only [u, lt_min_iff, lt_max_iff, lt_self_iff_false, or_false, sub_pos, minTail_pos_iff]
  have hv_iff (n : ℕ) (y : X) : v n y ≠ 0 ↔ ψ n y < 1 / 2 ∧ ∀ i ≤ n, 1 / 2 < φ i y := by
    have hnn : 0 ≤ v n y := le_min (le_max_right _ _) (minTail_nonneg φ n y)
    have hpos : v n y ≠ 0 ↔ 0 < v n y :=
      ⟨fun hne ↦ lt_of_le_of_ne hnn hne.symm, fun hlt ↦ ne_of_gt hlt⟩
    rw [hpos]
    simp only [v, lt_min_iff, lt_max_iff, lt_self_iff_false, or_false, sub_pos, minTail_pos_iff]
  let U : Set X := ⋃₀ range (fun n ↦ {y | u n y ≠ 0})
  let V : Set X := ⋃₀ range (fun n ↦ {y | v n y ≠ 0})
  have hUcoz : IsCozero U :=
    isCozero_sUnion (countable_range _) (by rintro _ ⟨n, rfl⟩; exact isCozero_ne (huc n))
  have hVcoz : IsCozero V :=
    isCozero_sUnion (countable_range _) (by rintro _ ⟨n, rfl⟩; exact isCozero_ne (hvc n))
  have hUV : Disjoint U V := by
    refine disjoint_left.mpr fun y hyU hyV ↦ ?_
    obtain ⟨_, ⟨m, rfl⟩, hm⟩ := mem_sUnion.mp hyU
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := mem_sUnion.mp hyV
    obtain ⟨hm1, hm2⟩ := (hu_iff m y).mp hm
    obtain ⟨hn1, hn2⟩ := (hv_iff n y).mp hn
    rcases le_total m n with hmn | hnm
    · exact lt_asymm hm1 (hn2 m hmn)
    · exact lt_asymm hn1 (hm2 n hnm)
  have hCU : C ⊆ U := by
    intro y hy
    rw [ha] at hy
    obtain ⟨n, rfl⟩ := hy
    refine mem_sUnion.mpr ⟨{z | u n z ≠ 0}, mem_range_self n, (hu_iff n (a n)).mpr ?_⟩
    refine ⟨by rw [hφ0 n]; exact one_half_pos, fun j _ ↦ ?_⟩
    rw [hψ1 j (a n) (subset_closure (haC n))]
    exact one_half_lt_one
  have hDV : D ⊆ V := by
    intro y hy
    rw [hb] at hy
    obtain ⟨n, rfl⟩ := hy
    refine mem_sUnion.mpr ⟨{z | v n z ≠ 0}, mem_range_self n, (hv_iff n (b n)).mpr ?_⟩
    refine ⟨by rw [hψ0 n]; exact one_half_pos, fun i _ ↦ ?_⟩
    rw [hφ1 i (b n) (subset_closure (hbD n))]
    exact one_half_lt_one
  obtain ⟨F, hFc, hFeq⟩ := hUcoz
  obtain ⟨G, hGc, hGeq⟩ := hVcoz
  let f : C(X, ℝ) := ⟨F, hFc⟩
  let g : C(X, ℝ) := ⟨G, hGc⟩
  have hFU : {y | f y ≠ 0} = U := by
    change (F ⁻¹' {0})ᶜ = U
    rw [hFeq, compl_compl]
  have hGV : {y | g y ≠ 0} = V := by
    change (G ⁻¹' {0})ᶜ = V
    rw [hGeq, compl_compl]
  have hdisjFG : Disjoint (closure U) (closure V) := by
    rw [← hFU, ← hGV]
    exact FSpace.out f g (by rwa [hFU, hGV])
  exact disjoint_left.mp hdisjFG (closure_mono hCU hxC) (closure_mono hDV hxD)

/-- Every completely regular, countably tight F-space is extremally disconnected. -/
theorem extremallyDisconnected_of_completelyRegular_countablyTight_fSpace
    {X : Type u} [TopologicalSpace X]
    [CompletelyRegularSpace X] [CountablyTightSpace X] [FSpace X] :
    ExtremallyDisconnected X := by
  constructor
  intro U hUo
  let V : Set X := (closure U)ᶜ
  have hUV : Disjoint U (closure V) := by
    refine disjoint_left.mpr fun x hxU hxV ↦ ?_
    obtain ⟨y, hyU, hyV⟩ := mem_closure_iff.mp hxV U hUo hxU
    exact hyV (subset_closure hyU)
  have hVU : Disjoint (closure U) V := disjoint_compl_right
  have hdisj := disjoint_closure_of_separated hUV hVU
  have heq : closure U = (closure V)ᶜ := by
    ext x
    constructor
    · exact fun hx ↦ disjoint_left.mp hdisj hx
    · intro hx
      by_contra hnu
      exact hx (subset_closure hnu)
  rw [heq]
  exact isClosed_closure.isOpen_compl

private theorem exists_isClopen_subset {X : Type u} [TopologicalSpace X]
    [CompletelyRegularSpace X] [ExtremallyDisconnected X]
    {x : X} {W : Set X} (hWo : IsOpen W) (hxW : x ∈ W) :
    ∃ C : Set X, IsClopen C ∧ x ∈ C ∧ C ⊆ W := by
  obtain ⟨f, hf, h0, h1⟩ :=
    CompletelyRegularSpace.completely_regular x Wᶜ hWo.isClosed_compl (not_not.mpr hxW)
  let U : Set X := {y | (f y : ℝ) < 1 / 2}
  have hUo : IsOpen U := isOpen_lt (continuous_subtypeVal.comp hf) continuous_const
  have hxU : x ∈ U := by
    change (f x : ℝ) < 1 / 2
    simp only [h0, Set.Icc.coe_zero]
    exact one_half_pos
  have hcl_sub : closure U ⊆ {y | (f y : ℝ) ≤ 1 / 2} :=
    closure_minimal (fun y (hy : (f y : ℝ) < 1 / 2) ↦ hy.le)
      (isClosed_le (continuous_subtypeVal.comp hf) continuous_const)
  refine ⟨closure U, ⟨isClosed_closure, ExtremallyDisconnected.open_closure U hUo⟩,
    subset_closure hxU, fun y hy ↦ ?_⟩
  by_contra hny
  have h1y : f y = 1 := h1 hny
  have hle : (f y : ℝ) ≤ 1 / 2 := hcl_sub hy
  simp only [h1y, Set.Icc.coe_one] at hle
  exact not_le_of_gt one_half_lt_one hle

private theorem exists_pairwise_disjoint_clopen {X : Type u} [TopologicalSpace X]
    [CompletelyRegularSpace X] [T2Space X] [ExtremallyDisconnected X] [Infinite X] :
    ∃ V : ℕ → Set X, (∀ n, IsClopen (V n)) ∧ (∀ n, (V n).Nonempty) ∧
      Pairwise (fun i j ↦ Disjoint (V i) (V j)) := by
  have split_inf : ∀ S : Set X, IsClopen S → S.Infinite →
      ∃ V R : Set X, IsClopen V ∧ V.Nonempty ∧ IsClopen R ∧ R.Infinite ∧
        V ⊆ S ∧ R ⊆ S ∧ Disjoint V R := by
    intro S hS hSinf
    obtain ⟨x, hxS⟩ := hSinf.nonempty
    obtain ⟨y, hyS, hyx⟩ := hSinf.exists_notMem_finite (finite_singleton x)
    have hxy : x ≠ y := fun h ↦ hyx (mem_singleton_iff.mpr h.symm)
    obtain ⟨U, W, hUo, -, hxU, hyW, hUW⟩ := t2_separation hxy
    obtain ⟨C, hCc, hxC, hCU⟩ := exists_isClopen_subset hUo hxU
    have hyC : y ∉ C := fun hy ↦ disjoint_left.mp hUW (hCU hy) hyW
    let A := S ∩ C
    let B := S ∩ Cᶜ
    have hAc : IsClopen A := ⟨hS.isClosed.inter hCc.isClosed, hS.isOpen.inter hCc.isOpen⟩
    have hBc : IsClopen B :=
      ⟨hS.isClosed.inter hCc.isOpen.isClosed_compl,
        hS.isOpen.inter hCc.isClosed.isOpen_compl⟩
    have hAne : A.Nonempty := ⟨x, hxS, hxC⟩
    have hBne : B.Nonempty := ⟨y, hyS, hyC⟩
    have hdisj : Disjoint A B := disjoint_left.mpr fun _ ha hb ↦ hb.2 ha.2
    have hunion : A ∪ B = S := by
      rw [← inter_union_distrib_left, union_compl_self, inter_univ]
    have hor : A.Infinite ∨ B.Infinite := by
      by_contra h
      have hAfin : A.Finite := by
        by_contra hA
        exact h (.inl hA)
      have hBfin : B.Finite := by
        by_contra hB
        exact h (.inr hB)
      exact hSinf (by rw [← hunion]; exact hAfin.union hBfin)
    rcases hor with hAinf | hBinf
    · exact ⟨B, A, hBc, hBne, hAc, hAinf, inter_subset_left, inter_subset_left, hdisj.symm⟩
    · exact ⟨A, B, hAc, hAne, hBc, hBinf, inter_subset_left, inter_subset_left, hdisj⟩
  let State := {R : Set X // IsClopen R ∧ R.Infinite}
  have step (s : State) : ∃ V : Set X, ∃ s' : State,
      IsClopen V ∧ V.Nonempty ∧ V ⊆ s.val ∧ s'.val ⊆ s.val ∧ Disjoint V s'.val := by
    obtain ⟨V, R, hVc, hVne, hRc, hRinf, hVS, hRS, hdisj⟩ :=
      split_inf s.val s.property.1 s.property.2
    exact ⟨V, ⟨R, hRc, hRinf⟩, hVc, hVne, hVS, hRS, hdisj⟩
  choose fV fS hfVc hfVne hfVsub hfSsub hfdisj using step
  let R : ℕ → State := Nat.rec ⟨univ, isClopen_univ, infinite_univ⟩ fun _ s ↦ fS s
  have hR_anti : Antitone (fun n ↦ (R n).val) :=
    antitone_nat_of_succ_le fun n ↦ hfSsub (R n)
  let V : ℕ → Set X := fun n ↦ fV (R n)
  refine ⟨V, fun n ↦ hfVc (R n), fun n ↦ hfVne (R n), fun i j hij ↦ ?_⟩
  rcases lt_or_gt_of_ne hij with hlt | hgt
  · exact (hfdisj (R i)).mono_right ((hfVsub (R j)).trans (hR_anti (Nat.succ_le_of_lt hlt)))
  · exact ((hfdisj (R j)).mono_right ((hfVsub (R i)).trans (hR_anti (Nat.succ_le_of_lt hgt)))).symm

private theorem nonempty_boundary_of_pseudocompact {X : Type u} [TopologicalSpace X]
    [PseudocompactSpace X] [ExtremallyDisconnected X]
    {E : ℕ → Set X} (hEc : ∀ n, IsClopen (E n))
    (hEd : Pairwise (fun i j ↦ Disjoint (E i) (E j)))
    {I : Set ℕ} (hI : I.Infinite) (hEne : ∀ n ∈ I, (E n).Nonempty) :
    (closure (⋃ n ∈ I, E n) \ ⋃ n ∈ I, E n).Nonempty := by
  let U : Set X := ⋃ n ∈ I, E n
  have hUo : IsOpen U := isOpen_biUnion fun n _ ↦ (hEc n).isOpen
  have hclU : IsClopen (closure U) := ⟨isClosed_closure, ExtremallyDisconnected.open_closure U hUo⟩
  let C (N : ℕ) : Set X := closure U \ ⋃ n ∈ I ∩ Iio N, E n
  have hCc (N : ℕ) : IsClopen (C N) := by
    have hfin : (I ∩ Iio N).Finite := (finite_Iio N).subset inter_subset_right
    have hcl : IsClosed (⋃ n ∈ I ∩ Iio N, E n) := hfin.isClosed_biUnion fun n _ ↦ (hEc n).isClosed
    have hop : IsOpen (⋃ n ∈ I ∩ Iio N, E n) := isOpen_biUnion fun n _ ↦ (hEc n).isOpen
    exact ⟨hclU.isClosed.sdiff hop, hclU.isOpen.sdiff hcl⟩
  have hCne (N : ℕ) : (C N).Nonempty := by
    obtain ⟨m, hmI, hNm⟩ := hI.exists_gt N
    obtain ⟨y, hym⟩ := hEne m hmI
    refine ⟨y, subset_closure (mem_biUnion hmI hym), fun hy ↦ ?_⟩
    obtain ⟨n, ⟨-, hnlt⟩, hyn⟩ := mem_iUnion₂.mp hy
    exact disjoint_left.mp (hEd (ne_of_lt (lt_trans hnlt hNm))) hyn hym
  have hCanti : Antitone C := by
    intro N M hNM y hy
    refine ⟨hy.1, fun h ↦ hy.2 ?_⟩
    obtain ⟨n, ⟨hnI, hnlt⟩, hyn⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨n, ⟨hnI, lt_of_lt_of_le hnlt hNM⟩, hyn⟩
  obtain ⟨y, hy⟩ := PseudocompactSpace.clopen_intersection C hCc hCne hCanti
  refine ⟨y, (mem_iInter.mp hy 0).1, fun hyU ↦ ?_⟩
  obtain ⟨n, hnI, hyn⟩ := mem_iUnion₂.mp hyU
  exact (mem_iInter.mp hy (n + 1)).2 (mem_iUnion₂.mpr ⟨n, ⟨hnI, Nat.lt_succ_self n⟩, hyn⟩)

private def clopenUnion {X : Type u} (V : ℕ → Set X) (I : Set ℕ) : Set X :=
  ⋃ n ∈ I, V n

private def clopenBoundary {X : Type u} [TopologicalSpace X] (V : ℕ → Set X) : Set X :=
  closure (clopenUnion V univ) \ clopenUnion V univ

private theorem isOpen_clopenUnion {X : Type u} [TopologicalSpace X] {V : ℕ → Set X}
    (hVc : ∀ n, IsClopen (V n)) (I : Set ℕ) : IsOpen (clopenUnion V I) :=
  isOpen_biUnion fun n _ ↦ (hVc n).isOpen

private theorem disjoint_closure_clopenUnion {X : Type u} [TopologicalSpace X]
    [ExtremallyDisconnected X] {V : ℕ → Set X} (hVc : ∀ n, IsClopen (V n))
    (hVd : Pairwise fun i j ↦ Disjoint (V i) (V j)) {I J : Set ℕ} (hIJ : Disjoint I J) :
    Disjoint (closure (clopenUnion V I)) (closure (clopenUnion V J)) := by
  have hO : Disjoint (clopenUnion V I) (clopenUnion V J) := by
    refine disjoint_left.mpr fun y hyI hyJ ↦ ?_
    obtain ⟨i, hiI, hyi⟩ := mem_iUnion₂.mp hyI
    obtain ⟨j, hjJ, hyj⟩ := mem_iUnion₂.mp hyJ
    have hij : i ≠ j := fun h ↦ disjoint_left.mp hIJ hiI (by rwa [h])
    exact disjoint_left.mp (hVd hij) hyi hyj
  exact ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
    hO (isOpen_clopenUnion hVc I) (isOpen_clopenUnion hVc J)

private theorem not_mem_closure_clopenUnion_of_finite {X : Type u} [TopologicalSpace X]
    {V : ℕ → Set X} (hVc : ∀ n, IsClopen (V n)) {y : X} (hyB : y ∈ clopenBoundary V)
    {I : Set ℕ} (hIfin : I.Finite) : y ∉ closure (clopenUnion V I) := by
  have hclosed : IsClosed (clopenUnion V I) := hIfin.isClosed_biUnion fun n _ ↦ (hVc n).isClosed
  intro h
  rw [hclosed.closure_eq] at h
  exact hyB.2 (biUnion_subset_biUnion_left (subset_univ I) h)

private theorem mem_closure_clopenUnion_compl_iff {X : Type u} [TopologicalSpace X]
    [ExtremallyDisconnected X] {V : ℕ → Set X} (hVc : ∀ n, IsClopen (V n))
    (hVd : Pairwise fun i j ↦ Disjoint (V i) (V j)) {y : X} (hyB : y ∈ clopenBoundary V)
    (I : Set ℕ) : y ∈ closure (clopenUnion V I) ↔ y ∉ closure (clopenUnion V Iᶜ) := by
  constructor
  · intro h hc
    exact disjoint_left.mp (disjoint_closure_clopenUnion hVc hVd disjoint_compl_right) h hc
  · intro hnc
    have hun : clopenUnion V I ∪ clopenUnion V Iᶜ = clopenUnion V univ := by
      rw [clopenUnion, clopenUnion, ← biUnion_union, union_compl_self, clopenUnion]
    have hmem : y ∈ closure (clopenUnion V I) ∪ closure (clopenUnion V Iᶜ) := by
      rw [← closure_union, hun]
      exact hyB.1
    exact Or.resolve_right hmem hnc

private theorem mem_closure_clopenUnion_inter {X : Type u} [TopologicalSpace X]
    [ExtremallyDisconnected X] {V : ℕ → Set X} (hVc : ∀ n, IsClopen (V n))
    (hVd : Pairwise fun i j ↦ Disjoint (V i) (V j)) {y : X} {I J : Set ℕ}
    (hI : y ∈ closure (clopenUnion V I)) (hJ : y ∈ closure (clopenUnion V J)) :
    y ∈ closure (clopenUnion V (I ∩ J)) := by
  have hun_ij : (I ∩ J) ∪ (I \ J) = I := Set.ext fun n ↦
    ⟨fun h ↦ h.elim And.left And.left, fun hn ↦ by
      by_cases h : n ∈ J
      · exact .inl ⟨hn, h⟩
      · exact .inr ⟨hn, h⟩⟩
  have hun : clopenUnion V (I ∩ J) ∪ clopenUnion V (I \ J) = clopenUnion V I := by
    rw [clopenUnion, clopenUnion, ← biUnion_union, hun_ij, clopenUnion]
  have hmem : y ∈ closure (clopenUnion V (I ∩ J)) ∪ closure (clopenUnion V (I \ J)) := by
    rw [← closure_union, hun]
    exact hI
  refine Or.resolve_right hmem fun hdiff ↦ ?_
  have hdisj : Disjoint (I \ J) J := disjoint_left.mpr fun _ h1 h2 ↦ h1.2 h2
  exact disjoint_left.mp (disjoint_closure_clopenUnion hVc hVd hdisj) hdiff hJ

private theorem mem_closure_clopenUnion_mod_fin {X : Type u} [TopologicalSpace X]
    {V : ℕ → Set X} (hVc : ∀ n, IsClopen (V n)) {y : X} (hyB : y ∈ clopenBoundary V)
    {I J : Set ℕ} (hI : y ∈ closure (clopenUnion V I)) (hfin : (I \ J).Finite) :
    y ∈ closure (clopenUnion V J) := by
  have hsub : I ⊆ (I \ J) ∪ J := fun n hn ↦ by
    by_cases h : n ∈ J
    · exact .inr h
    · exact .inl ⟨hn, h⟩
  have hmem : y ∈ closure (clopenUnion V (I \ J)) ∪ closure (clopenUnion V J) := by
    rw [← closure_union, clopenUnion, clopenUnion, ← biUnion_union]
    exact closure_mono (biUnion_subset_biUnion_left hsub) hI
  exact Or.resolve_left hmem (not_mem_closure_clopenUnion_of_finite hVc hyB hfin)

private theorem mem_closure_clopenUnion_nhd {X : Type u} [TopologicalSpace X]
    [ExtremallyDisconnected X] {V : ℕ → Set X} (hVc : ∀ n, IsClopen (V n))
    (hVd : Pairwise fun i j ↦ Disjoint (V i) (V j)) {y : X} (hyB : y ∈ clopenBoundary V)
    {W : Set X} (hWc : IsClopen W) (hyW : y ∈ W) :
    y ∈ closure (clopenUnion V {n : ℕ | (W ∩ V n).Nonempty}) := by
  refine (mem_closure_clopenUnion_compl_iff hVc hVd hyB _).mpr fun hc ↦ ?_
  obtain ⟨z, hzW, hzO⟩ := mem_closure_iff.mp hc W hWc.isOpen hyW
  obtain ⟨n, hn, hzn⟩ := mem_iUnion₂.mp hzO
  exact hn ⟨z, hzW, hzn⟩

private theorem exists_cluster_in_clopenBoundary {X : Type u} [TopologicalSpace X]
    [PseudocompactSpace X] [ExtremallyDisconnected X] {V : ℕ → Set X}
    (hVc : ∀ n, IsClopen (V n)) (hVd : Pairwise fun i j ↦ Disjoint (V i) (V j))
    {W : Set X} (hWc : IsClopen W) {E : Set ℕ} (hEinf : E.Infinite)
    (hEsub : ∀ n ∈ E, (W ∩ V n).Nonempty) :
    ∃ z ∈ clopenBoundary V, z ∈ W ∧ z ∈ closure (clopenUnion V E) := by
  let G (n : ℕ) : Set X := W ∩ V n
  have hGc (n : ℕ) : IsClopen (G n) :=
    ⟨hWc.isClosed.inter (hVc n).isClosed, hWc.isOpen.inter (hVc n).isOpen⟩
  have hGd : Pairwise (fun i j ↦ Disjoint (G i) (G j)) := fun i j hij ↦
    (hVd hij).mono inter_subset_right inter_subset_right
  obtain ⟨z, hzcl, hznot⟩ := nonempty_boundary_of_pseudocompact hGc hGd hEinf hEsub
  have hzW : z ∈ W :=
    closure_minimal (iUnion₂_subset fun _ _ ↦ inter_subset_left) hWc.isClosed hzcl
  have hGE : (⋃ n ∈ E, G n) ⊆ clopenUnion V E :=
    iUnion₂_subset fun n hn _ hy ↦ mem_iUnion₂.mpr ⟨n, hn, hy.2⟩
  have hzPE : z ∈ closure (clopenUnion V E) := closure_mono hGE hzcl
  have hznotO : z ∉ clopenUnion V univ := by
    intro hzO
    obtain ⟨m, -, hzm⟩ := mem_iUnion₂.mp hzO
    by_cases hmE : m ∈ E
    · exact hznot (mem_iUnion₂.mpr ⟨m, hmE, hzW, hzm⟩)
    · obtain ⟨w, hwm, hwG⟩ := mem_closure_iff.mp hzcl (V m) (hVc m).isOpen hzm
      obtain ⟨n, hnE, -, hwn⟩ := mem_iUnion₂.mp hwG
      exact disjoint_left.mp (hVd (show m ≠ n from fun h ↦ hmE (by rwa [h]))) hwm hwn
  exact ⟨z, ⟨closure_mono (biUnion_subset_biUnion_left (subset_univ E)) hzPE, hznotO⟩, hzW, hzPE⟩

private theorem fSpace_not_pPoint_contradiction {X : Type u} [TopologicalSpace X]
    [PseudocompactSpace X] [CountablyTightSpace X] [CompletelyRegularSpace X]
    [FSpace X] [ExtremallyDisconnected X] {V : ℕ → Set X}
    (hVc : ∀ n, IsClopen (V n)) (hVd : Pairwise fun i j ↦ Disjoint (V i) (V j))
    {x : X} (hxB : x ∈ clopenBoundary V)
    {A : ℕ → Set ℕ} (hAx : ∀ k, x ∈ closure (clopenUnion V (A k)))
    (hno : ∀ E : Set ℕ, x ∈ closure (clopenUnion V E) → ∃ k, (E \ A k).Infinite) : False := by
  classical
  let A' (k : ℕ) : Set ℕ := ⋂ j ≤ k, A j
  have hA'x (k : ℕ) : x ∈ closure (clopenUnion V (A' k)) := by
    induction k with
    | zero =>
      have heq : A' 0 = A 0 := by
        ext n
        simp only [A', mem_iInter]
        exact ⟨fun h ↦ h 0 le_rfl, fun h j hj ↦ by rw [Nat.le_zero.mp hj]; exact h⟩
      rw [heq]
      exact hAx 0
    | succ k ih =>
      have heq : A' (k + 1) = A' k ∩ A (k + 1) := by
        ext n
        simp only [A', mem_iInter, mem_inter_iff]
        constructor
        · intro h
          exact ⟨fun j hj ↦ h j (Nat.le_succ_of_le hj), h (k + 1) le_rfl⟩
        · rintro ⟨h1, h2⟩ j hj
          by_cases hje : j = k + 1
          · rwa [hje]
          · exact h1 j (by omega)
      rw [heq]
      exact mem_closure_clopenUnion_inter hVc hVd ih (hAx (k + 1))
  have hA'anti : Antitone A' := fun _ _ hij _ hn ↦
    mem_iInter₂.mpr fun l hl ↦ mem_iInter₂.mp hn l (hl.trans hij)
  have hno' : ∀ E : Set ℕ, x ∈ closure (clopenUnion V E) → ∃ k, (E \ A' k).Infinite := by
    intro E hPxE
    obtain ⟨k, hkinf⟩ := hno E hPxE
    have hsub : E \ A k ⊆ E \ A' k := fun n hn ↦
      ⟨hn.1, fun h ↦ hn.2 (mem_iInter₂.mp h k le_rfl)⟩
    exact ⟨k, hkinf.mono hsub⟩
  let UB : Set X := {y | y ∈ clopenBoundary V ∧ ∃ k, y ∉ closure (clopenUnion V (A' k))}
  let VB : Set X :=
    {y | y ∈ clopenBoundary V ∧
      ∃ E : Set ℕ, y ∈ closure (clopenUnion V E) ∧ ∀ k, (E \ A' k).Finite}
  have hUV : Disjoint UB (closure VB) := by
    refine disjoint_left.mpr fun y ⟨hyB, k, hyk⟩ hycl ↦ ?_
    have hyc : y ∈ closure (clopenUnion V (A' k)ᶜ) := by
      by_contra hnc
      exact hyk ((mem_closure_clopenUnion_compl_iff hVc hVd hyB (A' k)).mpr hnc)
    obtain ⟨z, hzc, hzB, E, hzE, hEfin⟩ := mem_closure_iff.mp hycl
      (closure (clopenUnion V (A' k)ᶜ))
      (ExtremallyDisconnected.open_closure _ (isOpen_clopenUnion hVc (A' k)ᶜ)) hyc
    exact ((mem_closure_clopenUnion_compl_iff hVc hVd hzB (A' k)).mp
      (mem_closure_clopenUnion_mod_fin hVc hzB hzE (hEfin k))) hzc
  have hVU : Disjoint (closure UB) VB := by
    refine disjoint_right.mpr fun y ⟨hyB, E, hyE, hEfin⟩ hycl ↦ ?_
    obtain ⟨z, hzE, hzB, k, hzk⟩ := mem_closure_iff.mp hycl
      (closure (clopenUnion V E))
      (ExtremallyDisconnected.open_closure _ (isOpen_clopenUnion hVc E)) hyE
    exact hzk (mem_closure_clopenUnion_mod_fin hVc hzB hzE (hEfin k))
  have hxU : x ∈ closure UB := by
    refine mem_closure_iff.mpr fun W₀ hW₀o hxW₀ ↦ ?_
    obtain ⟨W, hWc, hxW, hWW₀⟩ := exists_isClopen_subset hW₀o hxW₀
    let J : Set ℕ := {n : ℕ | (W ∩ V n).Nonempty}
    obtain ⟨k, hk⟩ := hno' J (mem_closure_clopenUnion_nhd hVc hVd hxB hWc hxW)
    obtain ⟨z, hzB, hzW, hzP⟩ :=
      exists_cluster_in_clopenBoundary hVc hVd hWc hk (fun _ hn ↦ hn.1)
    refine ⟨z, hWW₀ hzW, hzB, k, fun hzk ↦ ?_⟩
    have hsub : J \ A' k ⊆ (A' k)ᶜ := fun _ hn ↦ hn.2
    exact (mem_closure_clopenUnion_compl_iff hVc hVd hzB (A' k)).mp hzk
      (closure_mono (biUnion_subset_biUnion_left hsub) hzP)
  have hxV : x ∈ closure VB := by
    refine mem_closure_iff.mpr fun W₀ hW₀o hxW₀ ↦ ?_
    obtain ⟨W, hWc, hxW, hWW₀⟩ := exists_isClopen_subset hW₀o hxW₀
    let J : Set ℕ := {n : ℕ | (W ∩ V n).Nonempty}
    have hPxJ : x ∈ closure (clopenUnion V J) :=
      mem_closure_clopenUnion_nhd hVc hVd hxB hWc hxW
    have hJAinf (k : ℕ) : (J ∩ A' k).Infinite := fun hfin ↦
      not_mem_closure_clopenUnion_of_finite hVc hxB hfin
        (mem_closure_clopenUnion_inter hVc hVd hPxJ (hA'x k))
    have hstep (k n : ℕ) : ∃ m ∈ J ∩ A' (k + 1), n < m := (hJAinf (k + 1)).exists_gt n
    choose next hnext_mem hnext_gt using hstep
    obtain ⟨e0, he0⟩ := (hJAinf 0).nonempty
    let e : ℕ → ℕ := Nat.rec e0 fun k cur ↦ next k cur
    have he_mem (k : ℕ) : e k ∈ J ∩ A' k := by
      cases k with
      | zero => exact he0
      | succ k => exact hnext_mem k (e k)
    have he_mono : StrictMono e := strictMono_nat_of_lt_succ fun k ↦ hnext_gt k (e k)
    let E : Set ℕ := range e
    have hEinf : E.Infinite := infinite_range_of_injective he_mono.injective
    have hEsub : ∀ n ∈ E, (W ∩ V n).Nonempty := by
      rintro _ ⟨k, rfl⟩
      exact (he_mem k).1
    have hEfin (k : ℕ) : (E \ A' k).Finite := by
      refine ((finite_Iio k).image e).subset ?_
      rintro _ ⟨⟨m, rfl⟩, hmnot⟩
      refine ⟨m, show m < k from by_contra fun hmk ↦
        hmnot (hA'anti (le_of_not_gt hmk) (he_mem m).2), rfl⟩
    obtain ⟨w, hwB, hwW, hwP⟩ := exists_cluster_in_clopenBoundary hVc hVd hWc hEinf hEsub
    exact ⟨w, hWW₀ hwW, hwB, E, hwP, hEfin⟩
  exact disjoint_left.mp (disjoint_closure_of_separated hUV hVU) hxU hxV

private theorem fSpace_pPoint_contradiction {X : Type u} [TopologicalSpace X]
    [PseudocompactSpace X] [CountablyTightSpace X] [CompletelyRegularSpace X]
    [ExtremallyDisconnected X] {V : ℕ → Set X}
    (hVc : ∀ n, IsClopen (V n)) (hVd : Pairwise fun i j ↦ Disjoint (V i) (V j))
    {x : X} (hxB : x ∈ clopenBoundary V)
    (hnotP : ¬ ∃ A : ℕ → Set ℕ, (∀ k, x ∈ closure (clopenUnion V (A k))) ∧
      ∀ E : Set ℕ, x ∈ closure (clopenUnion V E) → ∃ k, (E \ A k).Infinite) : False := by
  classical
  let S : Set X :=
    {y | y ∈ clopenBoundary V ∧
      ∃ I : Set ℕ, x ∈ closure (clopenUnion V I) ∧ y ∉ closure (clopenUnion V I)}
  have hxS : x ∈ closure S := by
    refine mem_closure_iff.mpr fun W₀ hW₀o hxW₀ ↦ ?_
    obtain ⟨W, hWc, hxW, hWW₀⟩ := exists_isClopen_subset hW₀o hxW₀
    let J : Set ℕ := {n : ℕ | (W ∩ V n).Nonempty}
    have hPxJ : x ∈ closure (clopenUnion V J) :=
      mem_closure_clopenUnion_nhd hVc hVd hxB hWc hxW
    have hJinf : J.Infinite := fun hfin ↦
      not_mem_closure_clopenUnion_of_finite hVc hxB hfin hPxJ
    let e : ℕ ↪ J := Set.Infinite.natEmbedding J hJinf
    let J₀ : Set ℕ := range (fun k ↦ (e (2 * k)).val)
    let J₁ : Set ℕ := range (fun k ↦ (e (2 * k + 1)).val)
    have hJ₀inf : J₀.Infinite := infinite_range_of_injective fun a b h ↦ by
      have := e.injective (Subtype.ext h); omega
    have hJ₁inf : J₁.Infinite := infinite_range_of_injective fun a b h ↦ by
      have := e.injective (Subtype.ext h); omega
    have hJ₀sub : ∀ n ∈ J₀, (W ∩ V n).Nonempty := by
      rintro _ ⟨k, rfl⟩; exact (e (2 * k)).property
    have hJ₁sub : ∀ n ∈ J₁, (W ∩ V n).Nonempty := by
      rintro _ ⟨k, rfl⟩; exact (e (2 * k + 1)).property
    have hJdisj : Disjoint J₀ J₁ := by
      refine disjoint_left.mpr ?_
      rintro _ ⟨a, rfl⟩ ⟨b, hab⟩
      have := e.injective (Subtype.ext hab)
      omega
    obtain ⟨z₀, hz₀B, hz₀W, hz₀P⟩ := exists_cluster_in_clopenBoundary hVc hVd hWc hJ₀inf hJ₀sub
    obtain ⟨z₁, hz₁B, hz₁W, hz₁P⟩ := exists_cluster_in_clopenBoundary hVc hVd hWc hJ₁inf hJ₁sub
    by_cases hxJ₀ : x ∈ closure (clopenUnion V J₀)
    · refine ⟨z₁, hWW₀ hz₁W, hz₁B, J₀, hxJ₀, fun h1 ↦ ?_⟩
      exact disjoint_left.mp (disjoint_closure_clopenUnion hVc hVd hJdisj) h1 hz₁P
    · have hxJ₀c : x ∈ closure (clopenUnion V J₀ᶜ) := by
        by_contra hnc
        exact hxJ₀ ((mem_closure_clopenUnion_compl_iff hVc hVd hxB J₀).mpr hnc)
      refine ⟨z₀, hWW₀ hz₀W, hz₀B, J₀ᶜ, hxJ₀c, ?_⟩
      exact (mem_closure_clopenUnion_compl_iff hVc hVd hz₀B J₀).mp hz₀P
  obtain ⟨C, hCS, hCc, hxC⟩ := CountablyTightSpace.out S x hxS
  obtain ⟨c, hc⟩ := hCc.exists_eq_range (closure_nonempty_iff.mp ⟨x, hxC⟩)
  have hcC (k : ℕ) : c k ∈ C := by rw [hc]; exact mem_range_self k
  have hexA (k : ℕ) :
      ∃ I : Set ℕ, x ∈ closure (clopenUnion V I) ∧ c k ∉ closure (clopenUnion V I) :=
    (hCS (hcC k)).2
  choose A hAx hAc using hexA
  have hexE : ∃ E : Set ℕ, x ∈ closure (clopenUnion V E) ∧ ∀ k, (E \ A k).Finite := by
    by_contra hnone
    refine hnotP ⟨A, hAx, fun E hPxE ↦ ?_⟩
    by_contra hfin
    refine hnone ⟨E, hPxE, fun k ↦ ?_⟩
    by_contra hinf
    exact hfin ⟨k, hinf⟩
  obtain ⟨E, hPxE, hEfin⟩ := hexE
  obtain ⟨y, hyE, hyC⟩ := mem_closure_iff.mp hxC (closure (clopenUnion V E))
    (ExtremallyDisconnected.open_closure _ (isOpen_clopenUnion hVc E)) hPxE
  rw [hc] at hyC
  obtain ⟨k, rfl⟩ := hyC
  exact hAc k (mem_closure_clopenUnion_mod_fin hVc (hCS (hcC k)).1 hyE (hEfin k))

/-- Every Tychonoff, pseudocompact, countably tight F-space is finite. -/
theorem finite_of_tychonoff_pseudocompact_countablyTight_fSpace
    {X : Type u} [TopologicalSpace X]
    [CompletelyRegularSpace X] [T2Space X] [PseudocompactSpace X]
    [CountablyTightSpace X] [FSpace X] : Finite X := by
  by_contra hnotfin
  have : Infinite X := not_finite_iff_infinite.mp hnotfin
  have : ExtremallyDisconnected X :=
    extremallyDisconnected_of_completelyRegular_countablyTight_fSpace
  obtain ⟨V, hVc, hVne, hVd⟩ := exists_pairwise_disjoint_clopen (X := X)
  obtain ⟨x, hxB⟩ := nonempty_boundary_of_pseudocompact hVc hVd infinite_univ (fun n _ ↦ hVne n)
  by_cases hnotP : ∃ A : ℕ → Set ℕ, (∀ k, x ∈ closure (clopenUnion V (A k))) ∧
      ∀ E : Set ℕ, x ∈ closure (clopenUnion V E) → ∃ k, (E \ A k).Infinite
  · obtain ⟨A, hAx, hno⟩ := hnotP
    exact fSpace_not_pPoint_contradiction hVc hVd hxB hAx hno
  · exact fSpace_pPoint_contradiction hVc hVd hxB hnotP

/-! ### 2. Completely regular, pseudocompact zero-set F-spaces with `Gδ` points are discrete -/

private theorem isCozero_Ioo (a b : ℝ) : IsCozero (Ioo a b) := by
  refine ⟨fun t ↦ max 0 (min (t - a) (b - t)),
    continuous_const.max
      ((continuous_id.sub continuous_const).min (continuous_const.sub continuous_id)), ?_⟩
  ext t
  simp only [mem_preimage, mem_singleton_iff, mem_compl_iff, mem_Ioo]
  constructor
  · intro ht ⟨hat, htb⟩
    have hpos : 0 < min (t - a) (b - t) := lt_min (sub_pos.mpr hat) (sub_pos.mpr htb)
    exact (hpos.trans_le (le_max_right 0 _)).ne' ht
  · intro ht
    apply le_antisymm _ (le_max_left 0 _)
    apply max_le le_rfl
    by_cases hat : a < t
    · exact (min_le_right _ _).trans (sub_nonpos.mpr (not_lt.mp fun htb ↦ ht ⟨hat, htb⟩))
    · exact (min_le_left _ _).trans (sub_nonpos.mpr (not_lt.mp hat))

private theorem exists_zero_fn_singleton {X : Type u} [TopologicalSpace X]
    [CompletelyRegularSpace X] {x : X} (hx : IsGδ ({x} : Set X)) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ y, 0 ≤ f y) ∧ ∀ y, f y = 0 ↔ y = x := by
  obtain ⟨U, hUo, hUeq⟩ := isGδ_iff_eq_iInter_nat.mp hx
  have hxU : ∀ n, x ∈ U n := fun n ↦ by
    have hxmem : x ∈ ⋂ k, U k := by
      rw [← hUeq]
      exact mem_singleton x
    exact mem_iInter.mp hxmem n
  choose g hg hg0 hg1 using fun n ↦
    CompletelyRegularSpace.completely_regular_isOpen x (U n) (hUo n) (hxU n)
  let V : ℕ → Set X := fun n ↦ {y | (g n y : ℝ) ≠ 0}
  have hVcoz : ∀ n, IsCozero (V n) := fun n ↦
    ⟨fun y ↦ (g n y : ℝ), continuous_subtypeVal.comp (hg n), Set.ext fun _ ↦ not_not.symm⟩
  have hVeq : ⋃ n, V n = ({x} : Set X)ᶜ := by
    ext y
    simp only [mem_iUnion, mem_compl_iff, mem_singleton_iff, V, mem_ofPred_eq]
    constructor
    · rintro ⟨n, hny⟩ rfl
      exact hny (by rw [hg0 n]; rfl)
    · intro hyx
      have hy : y ∉ ⋂ n, U n := by
        rw [← hUeq, mem_singleton_iff]
        exact hyx
      rw [mem_iInter, not_forall] at hy
      obtain ⟨n, hyn⟩ := hy
      refine ⟨n, ?_⟩
      have h1 : g n y = 1 := hg1 n hyn
      rw [h1, Set.Icc.coe_one]
      exact one_ne_zero
  have hzero : ZeroSets.IsZeroSet ({x} : Set X) := by
    have hcoz : IsCozero ({x} : Set X)ᶜ := by
      rw [← hVeq, ← sUnion_range]
      exact isCozero_sUnion (countable_range V) (by rintro _ ⟨n, rfl⟩; exact hVcoz n)
    unfold IsCozero at hcoz
    rwa [compl_compl] at hcoz
  obtain ⟨f₀, hf₀, hf₀eq⟩ := hzero
  refine ⟨fun y ↦ (f₀ y) ^ 2, hf₀.pow 2, fun y ↦ sq_nonneg (f₀ y), fun y ↦ ?_⟩
  have hmem : f₀ y = 0 ↔ y = x := by
    have h := Set.ext_iff.mp hf₀eq y
    simpa only [mem_preimage, mem_singleton_iff] using h
  rw [sq_eq_zero_iff, hmem]

private theorem false_of_zeroSet_notMem_and_small {X : Type u} [TopologicalSpace X]
    [PseudocompactSpace X] {x : X} {f : X → ℝ}
    (hf : Continuous f) (hf_nonneg : ∀ y, 0 ≤ f y) (hf_zero : ∀ y, f y = 0 ↔ y = x)
    {A : Set X} (hA : ZeroSets.IsZeroSet A) (hxA : x ∉ A)
    (hsmall : ∀ ε : ℝ, 0 < ε → ∃ z ∈ A, f z < ε) : False := by
  obtain ⟨g, hg, hAg⟩ := hA
  let h : X → ℝ := fun w ↦ f w + (g w) ^ 2
  have hh_cont : Continuous h := hf.add (hg.pow 2)
  have hh_pos : ∀ w, 0 < h w := fun w ↦ by
    have hnonneg : 0 ≤ h w := add_nonneg (hf_nonneg w) (sq_nonneg (g w))
    refine lt_of_le_of_ne hnonneg ?_
    intro heq
    have hsum : f w + (g w) ^ 2 = 0 := heq.symm
    have hpair := (add_eq_zero_iff_of_nonneg (hf_nonneg w) (sq_nonneg (g w))).mp hsum
    have hwx : w = x := (hf_zero w).mp hpair.1
    have hgw : g w = 0 := sq_eq_zero_iff.mp hpair.2
    have hwA : w ∈ A := by
      rw [← hAg, mem_preimage, mem_singleton_iff]
      exact hgw
    rw [hwx] at hwA
    exact hxA hwA
  let invH : C(X, ℝ) := ⟨fun w ↦ (h w)⁻¹, hh_cont.inv₀ fun w ↦ (hh_pos w).ne'⟩
  obtain ⟨M, hM⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range invH).1
  let C : ℝ := max M 1
  have hC_pos : 0 < C := lt_of_lt_of_le zero_lt_one (le_max_right M 1)
  have hbound : ∀ w, (h w)⁻¹ ≤ C := fun w ↦ (hM ⟨w, rfl⟩).trans (le_max_left M 1)
  obtain ⟨z, hzA, hfz⟩ := hsmall C⁻¹ (inv_pos.mpr hC_pos)
  have hgz : g z = 0 := by
    rw [← hAg, mem_preimage, mem_singleton_iff] at hzA
    exact hzA
  have hhz : h z = f z := by
    change f z + (g z) ^ 2 = f z
    rw [hgz]
    ring
  have hhz_lt : h z < C⁻¹ := by
    rw [hhz]
    exact hfz
  have h1 : 1 ≤ C * h z := by
    have := mul_le_mul_of_nonneg_right (hbound z) (hh_pos z).le
    rwa [inv_mul_cancel₀ (hh_pos z).ne'] at this
  have h2 : C * h z < 1 := by
    have := mul_lt_mul_of_pos_left hhz_lt hC_pos
    rwa [mul_inv_cancel₀ hC_pos.ne'] at this
  exact not_lt_of_ge h1 h2

private theorem isOpen_singleton_of_zeroSetFSpace {X : Type u} [TopologicalSpace X]
    [CompletelyRegularSpace X] [PseudocompactSpace X] [ZeroSetFSpace X]
    {x : X} (hx : IsGδ ({x} : Set X)) : IsOpen ({x} : Set X) := by
  by_contra hx_not_open
  obtain ⟨f, hf, hf_nonneg, hf_zero⟩ := exists_zero_fn_singleton hx
  have hfx : f x = 0 := (hf_zero x).mpr rfl
  have hsmall : ∀ ε : ℝ, 0 < ε → ∃ y : X, 0 < f y ∧ f y < ε := by
    intro ε hε
    by_contra hno
    have heq : ({x} : Set X) = f ⁻¹' Iio ε := by
      ext y
      simp only [mem_singleton_iff, mem_preimage, mem_Iio]
      constructor
      · rintro rfl
        rw [hfx]
        exact hε
      · intro hlt
        by_contra hyx
        have hpos : 0 < f y := lt_of_le_of_ne (hf_nonneg y) (Ne.symm ((hf_zero y).not.mpr hyx))
        exact hno ⟨y, hpos, hlt⟩
    apply hx_not_open
    rw [heq]
    exact isOpen_Iio.preimage hf
  obtain ⟨z0, hz0_pos, hz0_lt⟩ := hsmall 1 zero_lt_one
  have hstep : ∀ z : {z : X // 0 < f z}, ∃ w : {w : X // 0 < f w}, f w.val < f z.val / 4 := by
    rintro ⟨z, hz⟩
    obtain ⟨w, hw_pos, hw_lt⟩ := hsmall (f z / 4) (by linarith)
    exact ⟨⟨w, hw_pos⟩, hw_lt⟩
  choose next hnext using hstep
  let seq : ℕ → {z : X // 0 < f z} := fun n ↦ next^[n] ⟨z0, hz0_pos⟩
  let y : ℕ → X := fun n ↦ (seq n).val
  let r : ℕ → ℝ := fun n ↦ f (y n)
  have hr_pos : ∀ n, 0 < r n := fun n ↦ (seq n).property
  have hr_step : ∀ n, r (n + 1) < r n / 4 := fun n ↦ by
    simpa only [r, y, seq, Function.iterate_succ_apply'] using hnext (seq n)
  have hr_bound : ∀ n, r n < (1 / 4 : ℝ) ^ n := by
    intro n
    induction n with
    | zero =>
      rw [pow_zero]
      exact hz0_lt
    | succ n ih =>
      calc
        r (n + 1) < r n / 4 := hr_step n
        _ < (1 / 4 : ℝ) ^ n / 4 := by linarith
        _ = (1 / 4 : ℝ) ^ (n + 1) := by rw [pow_succ]; ring
  have hr_anti : Antitone r := antitone_nat_of_succ_le fun n ↦ by
    linarith [hr_step n, hr_pos n]
  have hr_lt_quarter : ∀ {m n : ℕ}, m < n → r n < r m / 4 := fun {m n} hmn ↦
    (hr_anti (Nat.succ_le_of_lt hmn)).trans_lt (hr_step m)
  let I : ℕ → Set ℝ := fun n ↦ Ioo (r n / 2) (3 * r n / 2)
  have hr_mem_I : ∀ n, r n ∈ I n := fun n ↦
    ⟨by linarith [hr_pos n], by linarith [hr_pos n]⟩
  have hI_disj : ∀ {m n : ℕ}, m ≠ n → Disjoint (I m) (I n) := fun {m n} hmn ↦ by
    rw [Set.disjoint_left]
    intro t htm htn
    rcases lt_or_gt_of_ne hmn with hlt | hgt
    · have hq := hr_lt_quarter hlt
      linarith [htm.1, htn.2, hr_pos m]
    · have hq := hr_lt_quarter hgt
      linarith [htn.1, htm.2, hr_pos n]
  let U : Set X := ⋃ k : ℕ, f ⁻¹' I (2 * k)
  let V : Set X := ⋃ k : ℕ, f ⁻¹' I (2 * k + 1)
  have hU : IsCozero U := by
    have hUeq : U = ⋃₀ range (fun k : ℕ ↦ f ⁻¹' I (2 * k)) := (sUnion_range _).symm
    rw [hUeq]
    refine isCozero_sUnion (countable_range _) ?_
    rintro _ ⟨k, rfl⟩
    exact (isCozero_Ioo (r (2 * k) / 2) (3 * r (2 * k) / 2)).preimage hf
  have hV : IsCozero V := by
    have hVeq : V = ⋃₀ range (fun k : ℕ ↦ f ⁻¹' I (2 * k + 1)) := (sUnion_range _).symm
    rw [hVeq]
    refine isCozero_sUnion (countable_range _) ?_
    rintro _ ⟨k, rfl⟩
    exact (isCozero_Ioo (r (2 * k + 1) / 2) (3 * r (2 * k + 1) / 2)).preimage hf
  have hUV : Disjoint U V := by
    rw [Set.disjoint_left]
    intro z hzU hzV
    obtain ⟨k, hk⟩ := mem_iUnion.mp hzU
    obtain ⟨j, hj⟩ := mem_iUnion.mp hzV
    have hne : 2 * k ≠ 2 * j + 1 := by omega
    exact Set.disjoint_left.mp (hI_disj hne) hk hj
  obtain ⟨A, B, hA, hB, hUA, hVB, hAB⟩ := ZeroSetFSpace.out U V hU hV hUV
  by_cases hxA : x ∈ A
  · have hxB : x ∉ B := Set.disjoint_left.mp hAB hxA
    refine false_of_zeroSet_notMem_and_small hf hf_nonneg hf_zero hB hxB fun ε hε ↦ ?_
    obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 4 : ℝ) < 1)
    refine ⟨y (2 * k + 1), hVB (mem_iUnion.mpr ⟨k, hr_mem_I (2 * k + 1)⟩), ?_⟩
    calc
      f (y (2 * k + 1)) = r (2 * k + 1) := rfl
      _ < (1 / 4 : ℝ) ^ (2 * k + 1) := hr_bound (2 * k + 1)
      _ ≤ (1 / 4 : ℝ) ^ k := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      _ < ε := hk
  · refine false_of_zeroSet_notMem_and_small hf hf_nonneg hf_zero hA hxA fun ε hε ↦ ?_
    obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 4 : ℝ) < 1)
    refine ⟨y (2 * k), hUA (mem_iUnion.mpr ⟨k, hr_mem_I (2 * k)⟩), ?_⟩
    calc
      f (y (2 * k)) = r (2 * k) := rfl
      _ < (1 / 4 : ℝ) ^ (2 * k) := hr_bound (2 * k)
      _ ≤ (1 / 4 : ℝ) ^ k := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      _ < ε := hk

/-- Every completely regular, pseudocompact zero-set F-space with `Gδ` points is discrete.
Note that complete regularity with `Gδ` points already implies `T₁` and Hausdorffness. -/
theorem discrete_of_tychonoff_pseudocompact_gdeltaPoints_zeroSetFSpace
    {X : Type u} [TopologicalSpace X]
    [CompletelyRegularSpace X] [PseudocompactSpace X] [ZeroSetFSpace X]
    (hgd : ∀ x : X, IsGδ ({x} : Set X)) : DiscreteTopology X :=
  discreteTopology_iff_isOpen_singleton.mpr fun x ↦ isOpen_singleton_of_zeroSetFSpace (hgd x)

/-! ### 3. Well-based, punctiform, pseudocompact topological groups -/

private theorem t1Space_of_punctiform {X : Type u} [TopologicalSpace X]
    [hPunct : PunctiformSpace X] : T1Space X :=
  ⟨fun x ↦ isClosed_of_closure_subset fun y hy ↦ by
    have hcomp : IsCompact ({x, y} : Set X) :=
      (isCompact_singleton : IsCompact ({y} : Set X)).insert x
    have hconn : IsPreconnected ({x, y} : Set X) :=
      (isPreconnected_singleton : IsPreconnected ({x} : Set X)).subset_closure
        (Set.singleton_subset_iff.mpr (Set.mem_insert x {y}))
        (Set.insert_subset (_root_.subset_closure (Set.mem_singleton x))
          (Set.singleton_subset_iff.mpr hy))
    exact Set.mem_singleton_iff.mpr
      (hPunct.out {x, y} hcomp hconn
        (Set.mem_insert_of_mem x (Set.mem_singleton y))
        (Set.mem_insert x {y}))⟩

private theorem compact_and_secondCountable_of_topGroup_wellBased_punctiform_pseudocompact
    {X : Type u} [TopologicalSpace X]
    [hGroup : AdmitsTopologicalGroupStructure X] [hWell : RadialMore.WellBased X]
    [PunctiformSpace X] [PseudocompactSpace X] :
    CompactSpace X ∧ SecondCountableTopology X := by
  obtain ⟨_, _⟩ := hGroup.out
  have : T1Space X := t1Space_of_punctiform
  have : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  have : RegularSpace X := inferInstance
  have : T0Space X := inferInstance
  have : T2Space X := inferInstance
  by_cases hcg : (𝓝 (1 : X)).IsCountablyGenerated
  · have : FirstCountableTopology X := by
      refine ⟨fun x ↦ ?_⟩
      rw [← map_mul_left_nhds_one x]
      exact Filter.map.isCountablyGenerated (𝓝 (1 : X)) (x * ·)
    have : PseudoMetrizableSpace X :=
      pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable (G := X)
    have : FullyT4Space X := by
      let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
      exact fullyT4Space_of_normalSpace_of_paracompactSpace
    have : CompactSpace X := compactSpace_of_fullyT4Space_of_pseudocompactSpace
    have : LindelofSpace X := inferInstance
    exact ⟨inferInstance, inferInstance⟩
  · obtain ⟨I, _, _, _, B, hB⟩ := hWell.out (1 : X)
    have hInter_one : ∀ f : ℕ → Set X, (∀ n, f n ∈ 𝓝 (1 : X)) → (⋂ n, f n) ∈ 𝓝 (1 : X) := by
      intro f hf
      let idx : ℕ → I := fun n ↦ (hB.mem_iff.mp (hf n)).choose
      have hidx : ∀ n, B (idx n) ⊆ f n := fun n ↦ (hB.mem_iff.mp (hf n)).choose_spec
      have hbdd : ∃ j : I, ∀ n : ℕ, idx n ≤ j := Classical.byContradiction fun hnot ↦ by
        have hcof : ∀ j : I, ∃ n : ℕ, j ≤ idx n := fun j ↦
          Classical.byContradiction fun hlt ↦
            hnot ⟨j, fun n ↦ le_of_not_ge fun hle ↦ hlt ⟨n, hle⟩⟩
        have hbasis : (𝓝 (1 : X)).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ B (idx n)) := by
          refine ⟨fun t ↦ ?_⟩
          rw [hB.mem_iff]
          constructor
          · rintro ⟨j, hj⟩
            obtain ⟨n, hn⟩ := hcof j
            exact ⟨n, trivial, (hB.antitone hn).trans hj⟩
          · rintro ⟨n, _, hn⟩
            exact ⟨idx n, hn⟩
        exact hcg hbasis.isCountablyGenerated
      obtain ⟨j, hj⟩ := hbdd
      exact Filter.mem_of_superset (hB.mem j)
        (Set.subset_iInter fun n ↦ (hB.antitone (hj n)).trans (hidx n))
    have : PSpace X := by
      refine ⟨fun s hs ↦ ?_⟩
      obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
      rw [isOpen_iff_mem_nhds]
      intro x hx
      rw [← map_mul_left_nhds_one x, Filter.mem_map, Set.preimage_iInter]
      refine hInter_one _ fun n ↦ ?_
      have hxu : u n ∈ 𝓝 x := (hu n).mem_nhds (Set.mem_iInter.mp hx n)
      rwa [← map_mul_left_nhds_one x, Filter.mem_map] at hxu
    have : Finite X := finite_of_pseudo_p ⟨inferInstance, inferInstance⟩
    exact ⟨Finite.compactSpace, Finite.toSecondCountableTopology⟩

/-- Every well-based, punctiform, pseudocompact topological group is compact. -/
theorem compact_of_topGroup_wellBased_punctiform_pseudocompact
    {X : Type u} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [RadialMore.WellBased X]
    [PunctiformSpace X] [PseudocompactSpace X] : CompactSpace X :=
  (compact_and_secondCountable_of_topGroup_wellBased_punctiform_pseudocompact (X := X)).1

/-- Every well-based, punctiform, pseudocompact topological group is second countable. -/
theorem secondCountable_of_topGroup_wellBased_punctiform_pseudocompact
    {X : Type u} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [RadialMore.WellBased X]
    [PunctiformSpace X] [PseudocompactSpace X] : SecondCountableTopology X :=
  (compact_and_secondCountable_of_topGroup_wellBased_punctiform_pseudocompact (X := X)).2

/-- Every well-based, punctiform, pseudocompact topological group has cardinality at most
`2 ^ 𝔠`. -/
theorem card_le_two_pow_continuum_of_topGroup_wellBased_punctiform_pseudocompact
    {X : Type u} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [RadialMore.WellBased X]
    [PunctiformSpace X] [PseudocompactSpace X] :
    #X ≤ 2 ^ Cardinal.continuum.{u} := by
  have : T1Space X := t1Space_of_punctiform
  have : T0Space X := inferInstance
  have : SecondCountableTopology X :=
    secondCountable_of_topGroup_wellBased_punctiform_pseudocompact
  exact cardinalityAtMostTwoToContinuum_of_secondCountable_t0

/-! ### 4. Contractible, hereditarily collectionwise normal, pseudocompact `T₁` spaces -/

section FanTightness

open Order

private theorem exists_open_closure_subset {X : Type u} [TopologicalSpace X] [RegularSpace X]
    {z : X} {U : Set X} (hUo : IsOpen U) (hzU : z ∈ U) :
    ∃ V : Set X, IsOpen V ∧ z ∈ V ∧ closure V ⊆ U := by
  obtain ⟨K, hKz, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset (hUo.mem_nhds hzU)
  exact ⟨interior K, isOpen_interior, mem_of_mem_nhds (interior_mem_nhds.2 hKz),
    (closure_minimal interior_subset hKc).trans hKU⟩

/-- Every countably compact, regular, countably tight space has countable fan tightness. -/
theorem countableFanTightness_of_countablyCompact_regular_countablyTight
    {X : Type u} [TopologicalSpace X] [CountablyCompactSpace X] [RegularSpace X]
    [hct : CountablyTightSpace X] : FanTightness .fin X := by
  constructor
  intro x S hS
  let T : Set X := {y | ∃ a : ℕ → X, (∀ n, a n ∈ S n) ∧ MapClusterPt y atTop a}
  have hxT : x ∈ closure T := by
    rw [mem_closure_iff]
    intro U hUo hxU
    obtain ⟨V, hVo, hxV, hVcl⟩ := exists_open_closure_subset hUo hxU
    have hex : ∀ n, ∃ y, y ∈ V ∧ y ∈ S n := fun n ↦ mem_closure_iff.1 (hS n) V hVo hxV
    choose a haV haS using hex
    obtain ⟨y, -, hy⟩ :=
      (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt a
        (Eventually.of_forall fun _ ↦ mem_univ _)
    have hyV : y ∈ closure V :=
      isClosed_closure.mem_of_mapClusterPt hy
        (Eventually.of_forall fun n ↦ subset_closure (haV n))
    exact ⟨y, hVcl hyV, a, haS, hy⟩
  obtain ⟨C, hCT, hCcnt, hxC⟩ := hct.out T x hxT
  have hCne : C.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty.1 h, closure_empty] at hxC
    exact hxC
  obtain ⟨c, hc⟩ := hCcnt.exists_eq_range hCne
  have hcT : ∀ k, c k ∈ T := fun k ↦ hCT (hc.symm ▸ mem_range_self k)
  choose a haS haCl using hcT
  let B : ℕ → Set X := fun n ↦ (fun k ↦ a k n) '' Iic n
  refine ⟨B, ?_, ?_, ?_⟩
  · rintro n _ ⟨k, -, rfl⟩
    exact haS k n
  · intro n
    exact (finite_Iic n).image _
  · refine closure_minimal (fun y hy ↦ ?_) isClosed_closure hxC
    rw [hc] at hy
    obtain ⟨k, rfl⟩ := hy
    have hk : c k ∈ closure (a k '' Ici k) :=
      mapClusterPt_atTop_iff_forall_mem_closure.1 (haCl k) k
    refine closure_mono ?_ hk
    rintro _ ⟨n, hkn, rfl⟩
    exact mem_iUnion.2 ⟨n, k, hkn, rfl⟩

private theorem exists_freeSeq_of_not_countablyTight_cc {X : Type u} [TopologicalSpace X]
    [CountablyCompactSpace X] [RegularSpace X] (hnt : ¬ CountablyTightSpace X) :
    ∃ x : OmegaOne → X,
      ∀ α : OmegaOne, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)) := by
  classical
  obtain ⟨A₀, p, hpA₀, hpcnt⟩ :
      ∃ (A₀ : Set X) (p : X), p ∈ closure A₀ ∧ ∀ C ⊆ A₀, C.Countable → p ∉ closure C := by
    by_contra h
    apply hnt
    refine ⟨fun A x hx ↦ ?_⟩
    by_contra h'
    exact h ⟨A, x, hx, fun C hCA hCc hxC ↦ h' ⟨C, hCA, hCc, hxC⟩⟩
  let B₀ : Set X := {y | ∃ C ⊆ A₀, C.Countable ∧ y ∈ closure C}
  have hpB₀ : p ∈ closure B₀ :=
    closure_mono (s := A₀) (t := B₀)
      (fun y hy ↦ ⟨{y}, singleton_subset_iff.2 hy, countable_singleton y,
        subset_closure (mem_singleton y)⟩) hpA₀
  have hpnotB₀ : p ∉ B₀ := fun ⟨C, hCA, hCc, hpC⟩ ↦ hpcnt C hCA hCc hpC
  have hB₀_closed : ∀ D ⊆ B₀, D.Countable → closure D ⊆ B₀ := by
    intro D hDB hDc y hy
    have hD : ∀ d : D, ∃ C ⊆ A₀, C.Countable ∧ d.val ∈ closure C := fun d ↦ hDB d.property
    choose f hfA hfC hfd using hD
    have : Countable D := hDc.to_subtype
    refine ⟨⋃ d : D, f d, iUnion_subset hfA, countable_iUnion hfC, ?_⟩
    refine closure_minimal (fun d hd ↦ ?_) isClosed_closure hy
    exact closure_mono (subset_iUnion f ⟨d, hd⟩) (hfd ⟨d, hd⟩)
  have hB₀_inter : ∀ (ι : Type) [Countable ι] (U : ι → Set X),
      (∀ i, IsOpen (U i) ∧ p ∈ U i) → (B₀ ∩ ⋂ i, closure (U i)).Nonempty := by
    intro ι _ U hU
    by_cases hne : Nonempty ι
    · have : Nonempty ι := hne
      obtain ⟨e, he⟩ := exists_surjective_nat ι
      have hpick : ∀ n : ℕ, ∃ y, y ∈ (⋂ k ∈ Finset.range (n + 1), U (e k)) ∧ y ∈ B₀ := by
        intro n
        have hopen : IsOpen (⋂ k ∈ Finset.range (n + 1), U (e k)) :=
          isOpen_biInter_finset fun k _ ↦ (hU (e k)).1
        have hpU : p ∈ ⋂ k ∈ Finset.range (n + 1), U (e k) :=
          mem_iInter₂.2 fun k _ ↦ (hU (e k)).2
        exact mem_closure_iff.1 hpB₀ _ hopen hpU
      choose y hyU hyB using hpick
      obtain ⟨z, -, hz⟩ :=
        (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt y
          (Eventually.of_forall fun _ ↦ mem_univ _)
      refine ⟨z, hB₀_closed (range y) (range_subset_iff.2 hyB) (countable_range y)
          (isClosed_closure.mem_of_mapClusterPt hz
            (Eventually.of_forall fun n ↦ subset_closure (mem_range_self n))),
        mem_iInter.2 fun i ↦ ?_⟩
      obtain ⟨k, rfl⟩ := he i
      exact isClosed_closure.mem_of_mapClusterPt hz <|
        eventually_atTop.2 ⟨k, fun n hkn ↦
          subset_closure (mem_iInter₂.1 (hyU n) k (Finset.mem_range.2 (Nat.lt_succ_of_le hkn)))⟩
    · obtain ⟨z, -, hzB⟩ := mem_closure_iff.1 hpB₀ univ isOpen_univ (mem_univ p)
      exact ⟨z, hzB, mem_iInter.2 fun i ↦ (hne ⟨i⟩).elim⟩
  have hstep : ∀ (α : OmegaOne)
      (f : ∀ β < α, {q : X × Set X // q.fst ∈ B₀ ∧ IsOpen q.snd ∧ p ∈ q.snd}),
      ∃ q : X × Set X, q.fst ∈ B₀ ∧ IsOpen q.snd ∧ p ∈ q.snd ∧
        Disjoint (closure q.snd) (closure (range fun β : Iio α ↦ (f β.val β.property).val.fst)) ∧
        q.fst ∈ closure q.snd ∧ ∀ β (hβ : β < α), q.fst ∈ closure (f β hβ).val.snd := by
    intro α f
    let S : Set X := range fun β : Iio α ↦ (f β.val β.property).val.fst
    have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    have hSB₀ : S ⊆ B₀ := by
      rintro _ ⟨⟨β, hβ⟩, rfl⟩
      exact (f β hβ).property.1
    have hpS : p ∉ closure S := fun hp ↦ hpnotB₀ (hB₀_closed S hSB₀ (countable_range _) hp)
    obtain ⟨V, hVo, hpV, hVcl⟩ :=
      exists_open_closure_subset isClosed_closure.isOpen_compl hpS
    have hVdisj : Disjoint (closure V) (closure S) :=
      disjoint_left.2 fun w hwV hwS ↦ hVcl hwV hwS
    let U : Option (Iio α) → Set X := fun o ↦
      match o with
      | none => V
      | some β => (f β.val β.property).val.snd
    have hUo : ∀ o, IsOpen (U o) ∧ p ∈ U o := by
      rintro (_ | ⟨β, hβ⟩)
      · exact ⟨hVo, hpV⟩
      · exact ⟨(f β hβ).property.2.1, (f β hβ).property.2.2⟩
    obtain ⟨y, hyB₀, hyInter⟩ := hB₀_inter (Option (Iio α)) U hUo
    exact ⟨(y, V), hyB₀, hVo, hpV, hVdisj, mem_iInter.1 hyInter none,
      fun β hβ ↦ mem_iInter.1 hyInter (some ⟨β, hβ⟩)⟩
  let recF : OmegaOne → {q : X × Set X // q.fst ∈ B₀ ∧ IsOpen q.snd ∧ p ∈ q.snd} :=
    wellFounded_lt.fix fun α f ↦
      let h := hstep α f
      ⟨h.choose, h.choose_spec.1, h.choose_spec.2.1, h.choose_spec.2.2.1⟩
  have hrec_spec (α : OmegaOne) :
      Disjoint (closure (recF α).val.snd)
        (closure (range fun β : Iio α ↦ (recF β.val).val.fst)) ∧
      (recF α).val.fst ∈ closure (recF α).val.snd ∧
      ∀ β < α, (recF α).val.fst ∈ closure (recF β).val.snd := by
    have hfix : recF α =
        ⟨(hstep α (fun β _ ↦ recF β)).choose,
         (hstep α (fun β _ ↦ recF β)).choose_spec.1,
         (hstep α (fun β _ ↦ recF β)).choose_spec.2.1,
         (hstep α (fun β _ ↦ recF β)).choose_spec.2.2.1⟩ :=
      wellFounded_lt.fix_eq _ α
    have hsp := (hstep α (fun β _ ↦ recF β)).choose_spec.2.2.2
    have hv : (recF α).val = (hstep α (fun β _ ↦ recF β)).choose := congrArg Subtype.val hfix
    rw [hv]
    exact hsp
  refine ⟨fun α ↦ (recF α).val.fst, fun α ↦ ?_⟩
  have hleft :
      (fun γ ↦ (recF γ).val.fst) '' Iio α = range (fun β : Iio α ↦ (recF β.val).val.fst) := by
    ext w
    exact ⟨fun ⟨a, ha, h⟩ ↦ ⟨⟨a, ha⟩, h⟩, fun ⟨⟨a, ha⟩, h⟩ ↦ ⟨a, ha, h⟩⟩
  have hright : (fun γ ↦ (recF γ).val.fst) '' Ici α ⊆ closure (recF α).val.snd := by
    rintro _ ⟨γ, hγ, rfl⟩
    rcases eq_or_lt_of_le (mem_Ici.1 hγ) with rfl | hlt
    · exact (hrec_spec α).2.1
    · exact (hrec_spec γ).2.2 α hlt
  rw [hleft]
  exact ((hrec_spec α).1.mono_left (closure_minimal hright isClosed_closure)).symm

private theorem exists_isSuccLimit_gt (a : OmegaOne) : ∃ μ, IsSuccLimit μ ∧ a < μ := by
  let t : ℕ → OmegaOne := fun n ↦ Nat.rec (succ a) (fun _ b ↦ succ b) n
  have ht : StrictMono t := strictMono_nat_of_lt_succ fun n ↦ lt_succ (t n)
  have hbdd : BddAbove (range t) := OmegaOne.bddAbove_of_countable (countable_range t)
  set μ := ⨆ n, t n
  have hle : ∀ n, t n ≤ μ := le_ciSup hbdd
  have hlt : ∀ n, t n < μ := fun n ↦ (ht n.lt_succ_self).trans_le (hle (n + 1))
  refine ⟨μ, ⟨not_isMin_of_lt (hlt 0), isSuccPrelimit_iff_succ_lt.2 fun b hb ↦ ?_⟩,
    (lt_succ a).trans (hlt 0)⟩
  obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hb
  exact (succ_le_of_lt hn).trans_lt (hlt n)

private theorem exists_strictMono_cofinal_of_isSuccLimit {μ : OmegaOne} (hμ : IsSuccLimit μ) :
    ∃ c : ℕ → OmegaOne, StrictMono c ∧ (∀ n, c n < μ) ∧ ∀ β < μ, ∃ n, β < c n := by
  have hne : (Iio μ).Nonempty := ⟨⊥, hμ.bot_lt⟩
  let e : ℕ → OmegaOne := OmegaOne.enumIio μ
  have he_lt : ∀ n, e n < μ := OmegaOne.enumIio_lt hne
  let c : ℕ → OmegaOne := fun n ↦ Nat.rec (e 0) (fun k d ↦ succ (max d (e k))) n
  have hc_lt : ∀ n, c n < μ := by
    intro n
    induction n with
    | zero => exact he_lt 0
    | succ k ih => exact hμ.succ_lt (max_lt ih (he_lt k))
  have hc_mono : StrictMono c := strictMono_nat_of_lt_succ fun k ↦
    (le_max_left (c k) (e k)).trans_lt (lt_succ _)
  refine ⟨c, hc_mono, hc_lt, fun β hβ ↦ ?_⟩
  obtain ⟨k, hk⟩ := OmegaOne.exists_enumIio_eq hβ
  refine ⟨k + 1, ?_⟩
  rw [← hk]
  exact (le_max_right (c k) (e k)).trans_lt (lt_succ _)

private theorem exists_strictMono_above_sup {S : Set OmegaOne}
    (hS : ∀ a : OmegaOne, ∃ b ∈ S, a < b) (a₀ : OmegaOne) :
    ∃ f : OmegaOne → OmegaOne,
      (∀ β, f β ∈ S) ∧ ∀ β, sSup (insert a₀ (f '' Iio β)) < f β := by
  classical
  have hstep : ∀ (β : OmegaOne) (rec : ∀ γ < β, OmegaOne),
      ∃ b ∈ S, sSup (insert a₀ (range fun γ : Iio β ↦ rec γ.val γ.property)) < b :=
    fun _ _ ↦ hS _
  let f : OmegaOne → OmegaOne := wellFounded_lt.fix fun β rec ↦ (hstep β rec).choose
  refine ⟨f, fun β ↦ ?_, fun β ↦ ?_⟩
  · have hfix : f β = (hstep β (fun γ _ ↦ f γ)).choose := wellFounded_lt.fix_eq _ β
    rw [hfix]
    exact (hstep β (fun γ _ ↦ f γ)).choose_spec.1
  · have hfix : f β = (hstep β (fun γ _ ↦ f γ)).choose := wellFounded_lt.fix_eq _ β
    have hrange : f '' Iio β = range (fun γ : Iio β ↦ f γ.val) := by
      ext w
      exact ⟨fun ⟨a, ha, h⟩ ↦ ⟨⟨a, ha⟩, h⟩, fun ⟨⟨a, ha⟩, h⟩ ↦ ⟨a, ha, h⟩⟩
    rw [hrange, hfix]
    exact (hstep β (fun γ _ ↦ f γ)).choose_spec.2

private theorem exists_freeSeq_avoiding_pt {X : Type u} [TopologicalSpace X]
    [CountablyCompactSpace X] [RegularSpace X] (hnt : ¬ CountablyTightSpace X) (x₀ : X) :
    ∃ x : OmegaOne → X,
      (∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α))) ∧
      ∀ α, x₀ ∉ closure (x '' Iio α) := by
  obtain ⟨x_raw, hfree_raw⟩ := exists_freeSeq_of_not_countablyTight_cc hnt
  by_cases hx₀_ex : ∃ α₀, x₀ ∈ closure (x_raw '' Iio α₀)
  · obtain ⟨α₀, hα₀⟩ := hx₀_ex
    obtain ⟨φ, -, hφ_sup⟩ :=
      exists_strictMono_above_sup (S := univ) (fun a ↦ ⟨succ a, mem_univ _, lt_succ a⟩) α₀
    have hφ_gt : ∀ β, α₀ < φ β := fun β ↦
      (le_csSup (OmegaOne.bddAbove_of_countable (((OmegaOne.countable_Iio β).image φ).insert α₀))
        (mem_insert _ _)).trans_lt (hφ_sup β)
    have hφ_mono : StrictMono φ := fun γ β hlt ↦
      (le_csSup (OmegaOne.bddAbove_of_countable (((OmegaOne.countable_Iio β).image φ).insert α₀))
        (mem_insert_of_mem _ ⟨γ, hlt, rfl⟩)).trans_lt (hφ_sup β)
    refine ⟨x_raw ∘ φ, fun α ↦ ?_, fun α hx ↦ ?_⟩
    · refine (hfree_raw (φ α)).mono (closure_mono ?_) (closure_mono ?_)
      · rintro _ ⟨γ, hγ, rfl⟩
        exact ⟨φ γ, hφ_mono hγ, rfl⟩
      · rintro _ ⟨γ, hγ, rfl⟩
        exact ⟨φ γ, hφ_mono.monotone hγ, rfl⟩
    · have hsub : (x_raw ∘ φ) '' Iio α ⊆ x_raw '' Ici α₀ := by
        rintro _ ⟨γ, -, rfl⟩
        exact ⟨φ γ, (hφ_gt γ).le, rfl⟩
      exact disjoint_left.1 (hfree_raw α₀) hα₀ (closure_mono hsub hx)
  · exact ⟨x_raw, hfree_raw, fun α hmem ↦ hx₀_ex ⟨α, hmem⟩⟩

private noncomputable def freeLimitLayer {X : Type u} [TopologicalSpace X] (x : OmegaOne → X)
    (μ : OmegaOne) : Set X :=
  closure (x '' Iio μ) ∩ ⋂ α < μ, closure (x '' Ici α)

private noncomputable def exitTime {X : Type u} [TopologicalSpace X]
    (h : ℝ → X → X) (A : Set X) (z : X) : ℝ :=
  sInf (insert (1 : ℝ) {t ∈ Icc (0 : ℝ) 1 | h t z ∉ closure A})

private theorem closure_range_eq_union {X : Type u} [TopologicalSpace X]
    (x : OmegaOne → X) (α : OmegaOne) :
    closure (range x) = closure (x '' Iio α) ∪ closure (x '' Ici α) := by
  rw [← closure_union, ← image_union, Iio_union_Ici, image_univ]

private theorem freeLimitLayer_nonempty {X : Type u} [TopologicalSpace X]
    [CountablyCompactSpace X] (x : OmegaOne → X) {μ : OmegaOne} (hμ : IsSuccLimit μ) :
    (freeLimitLayer x μ).Nonempty := by
  obtain ⟨c, hc_mono, hc_lt, hc_cof⟩ := exists_strictMono_cofinal_of_isSuccLimit hμ
  obtain ⟨y, -, hy⟩ :=
    (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt (fun n ↦ x (c n))
      (Eventually.of_forall fun _ ↦ mem_univ _)
  refine ⟨y, ?_, mem_iInter₂.2 fun α hαμ ↦ ?_⟩
  · exact isClosed_closure.mem_of_mapClusterPt hy
      (Eventually.of_forall fun n ↦ subset_closure ⟨c n, hc_lt n, rfl⟩)
  · obtain ⟨N, hN⟩ := hc_cof α hαμ
    exact isClosed_closure.mem_of_mapClusterPt hy <|
      eventually_atTop.2 ⟨N, fun n hNn ↦
        subset_closure ⟨c n, hN.le.trans (hc_mono.monotone hNn), rfl⟩⟩

private theorem exitTime_nonneg {X : Type u} [TopologicalSpace X]
    (h : ℝ → X → X) (A : Set X) (z : X) : 0 ≤ exitTime h A z := by
  refine le_csInf ⟨1, mem_insert _ _⟩ ?_
  rintro t (rfl | ⟨⟨ht0, _⟩, _⟩)
  · exact zero_le_one
  · exact ht0

private theorem exitTime_lt_iff {X : Type u} [TopologicalSpace X]
    (h : ℝ → X → X) (A : Set X) {z : X} {r : ℝ} (hr : r ≤ 1) :
    exitTime h A z < r ↔ ∃ t ∈ Icc (0 : ℝ) 1, t < r ∧ h t z ∉ closure A := by
  have hne : (insert (1 : ℝ) {t ∈ Icc (0 : ℝ) 1 | h t z ∉ closure A}).Nonempty :=
    ⟨1, mem_insert _ _⟩
  have hbdd : BddBelow (insert (1 : ℝ) {t ∈ Icc (0 : ℝ) 1 | h t z ∉ closure A}) := by
    refine ⟨0, ?_⟩
    rintro t (rfl | ⟨⟨ht0, _⟩, _⟩)
    · exact zero_le_one
    · exact ht0
  rw [exitTime, csInf_lt_iff hbdd hne]
  constructor
  · rintro ⟨t, rfl | ⟨htI, hth⟩, htr⟩
    · linarith
    · exact ⟨t, htI, htr, hth⟩
  · rintro ⟨t, htI, htr, hth⟩
    exact ⟨t, Or.inr ⟨htI, hth⟩, htr⟩

private theorem isClosed_exitTime_ge {X : Type u} [TopologicalSpace X]
    {h : ℝ → X → X} (hcont_x : ∀ t : ℝ, Continuous fun z ↦ h t z)
    (A : Set X) {r : ℝ} (hr : r ≤ 1) : IsClosed {z : X | r ≤ exitTime h A z} := by
  rw [← isOpen_compl_iff]
  have heq : {z : X | r ≤ exitTime h A z}ᶜ =
      ⋃ t : {t : ℝ // t ∈ Icc (0 : ℝ) 1 ∧ t < r}, {z : X | h t.val z ∉ closure A} := by
    ext z
    simp only [mem_compl_iff, mem_ofPred_eq, not_le, exitTime_lt_iff h A hr, mem_iUnion,
      Subtype.exists]
    exact ⟨fun ⟨t, htI, htr, hth⟩ ↦ ⟨t, ⟨htI, htr⟩, hth⟩,
      fun ⟨t, ⟨htI, htr⟩, hth⟩ ↦ ⟨t, htI, htr, hth⟩⟩
  rw [heq]
  exact isOpen_iUnion fun t ↦ isClosed_closure.isOpen_compl.preimage (hcont_x t.val)

private theorem exitTime_on_limit_layer {X : Type u} [TopologicalSpace X]
    {x : OmegaOne → X} (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {h : ℝ → X → X} (hcont_t : ∀ z, Continuous fun t ↦ h t z)
    (h_zero : ∀ z, h 0 z = z) {x₀ : X} (h_one : ∀ z, h 1 z = x₀)
    (hx₀ : ∀ α, x₀ ∉ closure (x '' Iio α))
    {μ : OmegaOne} {y : X} (hyE : y ∈ freeLimitLayer x μ) :
    exitTime h (range x) y < 1 ∧
      (∀ t ∈ Icc (0 : ℝ) (exitTime h (range x) y), h t y ∈ freeLimitLayer x μ) ∧
      ∀ ε > 0, ∃ t ∈ Ioo (exitTime h (range x) y) (min 1 (exitTime h (range x) y + ε)),
        h t y ∉ closure (range x) := by
  let A : Set X := range x
  let K : OmegaOne → Set X := fun α ↦ closure (x '' Iio α)
  let R : OmegaOne → Set X := fun α ↦ closure (x '' Ici α)
  have hK_sub : ∀ α, K α ⊆ closure A := fun α ↦ closure_mono (image_subset_range x _)
  let S_K : Set ℝ := insert (1 : ℝ) {t ∈ Icc (0 : ℝ) 1 | h t y ∉ K μ}
  have hs_ne : S_K.Nonempty := ⟨1, mem_insert _ _⟩
  have hs_bdd : BddBelow S_K := by
    refine ⟨0, ?_⟩
    rintro t (rfl | ⟨⟨ht0, _⟩, _⟩)
    · exact zero_le_one
    · exact ht0
  let s : ℝ := sInf S_K
  have hs_nonneg : 0 ≤ s := by
    refine le_csInf hs_ne ?_
    rintro t (rfl | ⟨⟨ht0, _⟩, _⟩)
    · exact zero_le_one
    · exact ht0
  have hs_lt_one : s < 1 := by
    have h1notK : h 1 y ∉ K μ := by rw [h_one]; exact hx₀ μ
    have hnhds : {t : ℝ | h t y ∉ K μ} ∈ 𝓝 (1 : ℝ) :=
      (isClosed_closure.isOpen_compl.preimage (hcont_t y)).mem_nhds h1notK
    obtain ⟨l, u, ⟨hl1, h1u⟩, hlu⟩ := mem_nhds_iff_exists_Ioo_subset.1 hnhds
    let t₀ : ℝ := max 0 ((l + 1) / 2)
    have ht₀_nonneg : 0 ≤ t₀ := le_max_left _ _
    have ht₀_lt_one : t₀ < 1 := max_lt zero_lt_one (by linarith)
    have hl_lt_t₀ : l < t₀ := (show l < (l + 1) / 2 by linarith).trans_le (le_max_right _ _)
    have ht₀_lt_u : t₀ < u := ht₀_lt_one.trans h1u
    have hmem : t₀ ∈ S_K := Or.inr ⟨⟨ht₀_nonneg, ht₀_lt_one.le⟩, hlu ⟨hl_lt_t₀, ht₀_lt_u⟩⟩
    exact (csInf_le hs_bdd hmem).trans_lt ht₀_lt_one
  have h_in_K : ∀ t ∈ Icc (0 : ℝ) s, h t y ∈ K μ := by
    intro t ⟨ht0, hts⟩
    rcases eq_or_lt_of_le hts with rfl | ht_lt
    · rcases eq_or_lt_of_le hs_nonneg with hs0 | hs_pos
      · rw [← hs0, h_zero]; exact hyE.1
      · by_contra hs_notK
        have hnhds : {r : ℝ | h r y ∉ K μ} ∈ 𝓝 s :=
          (isClosed_closure.isOpen_compl.preimage (hcont_t y)).mem_nhds hs_notK
        obtain ⟨l, u, ⟨hls, hsu⟩, hlu⟩ := mem_nhds_iff_exists_Ioo_subset.1 hnhds
        let r : ℝ := (max 0 l + s) / 2
        have hml_lt_s : max 0 l < s := max_lt hs_pos hls
        have hr_nonneg : 0 ≤ r := by dsimp only [r]; have := le_max_left (0 : ℝ) l; linarith
        have hr_lt_s : r < s := by dsimp only [r]; linarith
        have hl_lt_r : l < r := by dsimp only [r]; have := le_max_right (0 : ℝ) l; linarith
        have hr_lt_u : r < u := hr_lt_s.trans hsu
        have hr_le_one : r ≤ 1 := hr_lt_s.le.trans hs_lt_one.le
        have hs_le_r : s ≤ r :=
          csInf_le hs_bdd (Or.inr ⟨⟨hr_nonneg, hr_le_one⟩, hlu ⟨hl_lt_r, hr_lt_u⟩⟩)
        linarith
    · by_contra ht_notK
      have hs_le_t : s ≤ t :=
        csInf_le hs_bdd (Or.inr ⟨⟨ht0, (ht_lt.trans hs_lt_one).le⟩, ht_notK⟩)
      linarith
  have hs_le_tStar : s ≤ exitTime h A y := by
    refine le_csInf ⟨1, mem_insert _ _⟩ ?_
    rintro t (rfl | ⟨htI, hth⟩)
    · exact hs_lt_one.le
    · exact csInf_le hs_bdd (Or.inr ⟨htI, fun hK ↦ hth (hK_sub μ hK)⟩)
  have hs_notR : h s y ∉ R μ := disjoint_left.1 (hfree μ) (h_in_K s ⟨hs_nonneg, le_rfl⟩)
  have hnhds_R : {t : ℝ | h t y ∉ R μ} ∈ 𝓝 s :=
    (isClosed_closure.isOpen_compl.preimage (hcont_t y)).mem_nhds hs_notR
  obtain ⟨lR, uR, ⟨hlRs, hsuR⟩, hluR⟩ := mem_nhds_iff_exists_Ioo_subset.1 hnhds_R
  have hexit_s : ∀ ε > 0, ∃ t ∈ Ioo s (min 1 (s + ε)), h t y ∉ closure A := by
    intro ε hε
    let r : ℝ := min uR (min 1 (s + ε))
    have hs_lt_r : s < r := lt_min hsuR (lt_min hs_lt_one (by linarith))
    have hr_le_one : r ≤ 1 := (min_le_right _ _).trans (min_le_left _ _)
    obtain ⟨t, htmem, htr⟩ := (csInf_lt_iff hs_bdd hs_ne).1 hs_lt_r
    rcases htmem with rfl | ⟨htI, htnotK⟩
    · linarith
    have hs_lt_t : s < t := by
      by_contra hle
      exact htnotK (h_in_K t ⟨htI.1, not_lt.1 hle⟩)
    have ht_lt_uR : t < uR := htr.trans_le (min_le_left _ _)
    have ht_notR : h t y ∉ R μ := hluR ⟨hlRs.trans hs_lt_t, ht_lt_uR⟩
    have ht_notclA : h t y ∉ closure A := by
      rw [closure_range_eq_union x μ]
      rintro (hK | hR)
      · exact htnotK hK
      · exact ht_notR hR
    exact ⟨t, ⟨hs_lt_t, htr.trans_le (min_le_right _ _)⟩, ht_notclA⟩
  have hS_bdd : BddBelow (insert (1 : ℝ) {t ∈ Icc (0 : ℝ) 1 | h t y ∉ closure A}) := by
    refine ⟨0, ?_⟩
    rintro t (rfl | ⟨⟨ht0, _⟩, _⟩)
    · exact zero_le_one
    · exact ht0
  have htStar_eq_s : exitTime h A y = s := by
    refine le_antisymm ?_ hs_le_tStar
    by_contra hgt
    have hlt : s < exitTime h A y := not_le.1 hgt
    obtain ⟨t, htIoo, htnotclA⟩ := hexit_s (exitTime h A y - s) (sub_pos.2 hlt)
    have htIcc : t ∈ Icc (0 : ℝ) 1 :=
      ⟨hs_nonneg.trans htIoo.1.le, htIoo.2.le.trans (min_le_left _ _)⟩
    have hle : exitTime h A y ≤ t := csInf_le hS_bdd (Or.inr ⟨htIcc, htnotclA⟩)
    have ht_lt : t < exitTime h A y :=
      htIoo.2.trans_le (by have := min_le_right (1 : ℝ) (s + (exitTime h A y - s)); linarith)
    linarith
  rw [htStar_eq_s]
  refine ⟨hs_lt_one, fun t htIcc ↦ ⟨h_in_K t htIcc, mem_iInter₂.2 fun α hαμ ↦ ?_⟩, hexit_s⟩
  have hpre : IsPreconnected ((fun r ↦ h r y) '' Icc 0 s) :=
    (isConnected_Icc hs_nonneg).isPreconnected.image _ (hcont_t y).continuousOn
  by_contra hnotR
  have hne_u : (((fun r ↦ h r y) '' Icc 0 s) ∩ (K α)ᶜ).Nonempty :=
    ⟨y, ⟨0, left_mem_Icc.2 hs_nonneg, h_zero y⟩,
      disjoint_right.1 (hfree α) (mem_iInter₂.1 hyE.2 α hαμ)⟩
  have hne_v : (((fun r ↦ h r y) '' Icc 0 s) ∩ (R α)ᶜ).Nonempty :=
    ⟨h t y, ⟨t, htIcc, rfl⟩, hnotR⟩
  obtain ⟨_, ⟨r, hrIcc, rfl⟩, hrK, hrR⟩ :=
    hpre (K α)ᶜ (R α)ᶜ isClosed_closure.isOpen_compl isClosed_closure.isOpen_compl
      (fun w _ ↦ by
        by_cases hw : w ∈ K α
        · exact Or.inr (disjoint_left.1 (hfree α) hw)
        · exact Or.inl hw)
      hne_u hne_v
  have hr_clA : h r y ∈ closure A := hK_sub μ (h_in_K r hrIcc)
  rw [closure_range_eq_union x α] at hr_clA
  rcases hr_clA with hK | hR
  · exact hrK hK
  · exact hrR hR

private theorem exists_stabilized_exitTime {X : Type u} [TopologicalSpace X]
    [CountablyCompactSpace X]
    {x : OmegaOne → X} (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {h : ℝ → X → X} (hcont_t : ∀ z, Continuous fun t ↦ h t z)
    (hcont_x : ∀ t, Continuous fun z ↦ h t z)
    (h_zero : ∀ z, h 0 z = z) {x₀ : X} (h_one : ∀ z, h 1 z = x₀)
    (hx₀ : ∀ α, x₀ ∉ closure (x '' Iio α)) :
    ∃ (m : ℝ) (αStar : OmegaOne), 0 ≤ m ∧ m ≤ 1 ∧
      (∀ μ, IsSuccLimit μ → αStar < μ → ∀ y ∈ freeLimitLayer x μ,
        exitTime h (range x) y ≤ m) ∧
      ∀ β : OmegaOne, ∃ μ, IsSuccLimit μ ∧ β < μ ∧
        ∃ y ∈ freeLimitLayer x μ, m ≤ exitTime h (range x) y := by
  let tStar : X → ℝ := exitTime h (range x)
  let S_b : Set ℝ :=
    {r ∈ Icc (0 : ℝ) 1 |
      ∃ α : OmegaOne, ∀ μ, IsSuccLimit μ → α < μ → ∀ y ∈ freeLimitLayer x μ, tStar y < r}
  have h1_Sb : (1 : ℝ) ∈ S_b :=
    ⟨⟨zero_le_one, le_rfl⟩, ⊥, fun μ _ _ y hy ↦
      (exitTime_on_limit_layer hfree hcont_t h_zero h_one hx₀ hy).1⟩
  have hSb_ne : S_b.Nonempty := ⟨1, h1_Sb⟩
  have hSb_bdd : BddBelow S_b := ⟨0, fun _ hr ↦ hr.1.1⟩
  let m : ℝ := sInf S_b
  have hm_nonneg : 0 ≤ m := le_csInf hSb_ne fun _ hr ↦ hr.1.1
  have hm_le_one : m ≤ 1 := csInf_le hSb_bdd h1_Sb
  have hα_exists : ∀ n : ℕ, ∃ α : OmegaOne,
      ∀ μ, IsSuccLimit μ → α < μ → ∀ y ∈ freeLimitLayer x μ,
        tStar y < m + 1 / ((n : ℝ) + 1) := by
    intro n
    have hm_lt : m < m + 1 / ((n : ℝ) + 1) := by
      have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      linarith
    obtain ⟨r, hrSb, hrlt⟩ := (csInf_lt_iff hSb_bdd hSb_ne).1 hm_lt
    obtain ⟨α, hα⟩ := hrSb.2
    exact ⟨α, fun μ hμ hαμ y hy ↦ (hα μ hμ hαμ y hy).trans hrlt⟩
  choose α_seq hα_seq using hα_exists
  obtain ⟨αStar, hαStar⟩ := OmegaOne.bddAbove_of_countable (countable_range α_seq)
  have hαStar_bound : ∀ μ, IsSuccLimit μ → αStar < μ →
      ∀ y ∈ freeLimitLayer x μ, tStar y ≤ m := by
    intro μ hμ hαμ y hy
    by_contra hgt
    have hlt : m < tStar y := not_le.1 hgt
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 hlt)
    have hαn : α_seq n < μ := (hαStar (mem_range_self n)).trans_lt hαμ
    have hyn := hα_seq n μ hμ hαn y hy
    linarith
  refine ⟨m, αStar, hm_nonneg, hm_le_one, hαStar_bound, fun β ↦ ?_⟩
  rcases eq_or_lt_of_le hm_nonneg with hm0 | hm_pos
  · obtain ⟨μ, hμ, hβμ⟩ := exists_isSuccLimit_gt β
    obtain ⟨y, hy⟩ := freeLimitLayer_nonempty x hμ
    exact ⟨μ, hμ, hβμ, y, hy, hm0 ▸ exitTime_nonneg h (range x) y⟩
  · let r : ℕ → ℝ := fun n ↦ max 0 (m - 1 / ((n : ℝ) + 1))
    have hr_nonneg : ∀ n, 0 ≤ r n := fun _ ↦ le_max_left _ _
    have hr_lt_m : ∀ n, r n < m := fun n ↦ by
      refine max_lt hm_pos ?_
      have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      linarith
    have hr_le_one : ∀ n, r n ≤ 1 := fun n ↦ (hr_lt_m n).le.trans hm_le_one
    have hr_mono : Monotone r := by
      intro k n hkn
      have hkn' : (k : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 hkn
      have h1 : 1 / ((n : ℝ) + 1) ≤ 1 / ((k : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) (by linarith)
      exact max_le_max_left 0 (by linarith)
    have hpick : ∀ (n : ℕ) (γ : OmegaOne),
        ∃ μ, IsSuccLimit μ ∧ γ < μ ∧ ∃ y ∈ freeLimitLayer x μ, r n ≤ tStar y := by
      intro n γ
      by_contra hno
      have hrSb : r n ∈ S_b := by
        refine ⟨⟨hr_nonneg n, hr_le_one n⟩, γ, fun μ hμ hγμ y hy ↦ ?_⟩
        by_contra hge
        exact hno ⟨μ, hμ, hγμ, y, hy, not_lt.1 hge⟩
      exact (hr_lt_m n).not_ge (csInf_le hSb_bdd hrSb)
    choose nextμ _ hnextμ_gt hnexty using hpick
    let μ_seq : ℕ → OmegaOne := fun n ↦ Nat.rec (nextμ 0 β) (fun k d ↦ nextμ (k + 1) d) n
    have hμ_step : ∀ n, ∃ y ∈ freeLimitLayer x (μ_seq n), r n ≤ tStar y := by
      intro n
      cases n with
      | zero => exact hnexty 0 β
      | succ k => exact hnexty (k + 1) (μ_seq k)
    choose y_seq hy_E hy_r using hμ_step
    have hμ_mono : StrictMono μ_seq :=
      strictMono_nat_of_lt_succ fun k ↦ hnextμ_gt (k + 1) (μ_seq k)
    have hμ_bdd : BddAbove (range μ_seq) := OmegaOne.bddAbove_of_countable (countable_range μ_seq)
    set μ := ⨆ n, μ_seq n
    have hμ_lt : ∀ n, μ_seq n < μ := fun n ↦
      (hμ_mono n.lt_succ_self).trans_le (le_ciSup hμ_bdd (n + 1))
    have hβμ : β < μ := (hnextμ_gt 0 β).trans (hμ_lt 0)
    have hμ_lim : IsSuccLimit μ := by
      refine ⟨not_isMin_of_lt (hμ_lt 0), isSuccPrelimit_iff_succ_lt.2 fun a ha ↦ ?_⟩
      obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup ha
      exact (succ_le_of_lt hn).trans_lt (hμ_lt n)
    obtain ⟨y, -, hy⟩ :=
      (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt y_seq
        (Eventually.of_forall fun _ ↦ mem_univ _)
    have hyK : y ∈ closure (x '' Iio μ) :=
      isClosed_closure.mem_of_mapClusterPt hy
        (Eventually.of_forall fun n ↦
          closure_mono (image_mono (Iio_subset_Iio (hμ_lt n).le)) (hy_E n).1)
    have hyR : ∀ ξ < μ, y ∈ closure (x '' Ici ξ) := by
      intro ξ hξμ
      obtain ⟨N, hN⟩ := exists_lt_of_lt_ciSup hξμ
      exact isClosed_closure.mem_of_mapClusterPt hy <|
        eventually_atTop.2 ⟨N, fun n hNn ↦
          mem_iInter₂.1 (hy_E n).2 ξ (hN.trans_le (hμ_mono.monotone hNn))⟩
    have hy_ge_rk : ∀ k, r k ≤ tStar y := fun k ↦
      (isClosed_exitTime_ge hcont_x (range x) (hr_le_one k)).mem_of_mapClusterPt hy <|
        eventually_atTop.2 ⟨k, fun n hkn ↦ (hr_mono hkn).trans (hy_r n)⟩
    have hym : m ≤ tStar y := by
      by_contra hlt
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt (sub_pos.2 (not_le.1 hlt))
      have hrk : m - 1 / ((k : ℝ) + 1) ≤ tStar y := (le_max_right _ _).trans (hy_ge_rk k)
      linarith
    exact ⟨μ, hμ_lim, hβμ, y, ⟨hyK, mem_iInter₂.2 hyR⟩, hym⟩

private theorem countable_outside_open_containing_limit_layers {X : Type u} [TopologicalSpace X]
    [CountablyCompactSpace X] (w : OmegaOne → X) {G : Set X} (hGo : IsOpen G)
    (hE'G : (⋃ ν : {ν : OmegaOne // IsSuccLimit ν}, freeLimitLayer w ν.val) ⊆ G) :
    {β : OmegaOne | w β ∉ G}.Countable := by
  by_contra hnc
  have hunbdd : ¬ BddAbove {β : OmegaOne | w β ∉ G} := by
    rintro ⟨b, hb⟩
    exact hnc ((OmegaOne.countable_Iic b).mono fun β hβ ↦ hb hβ)
  rw [not_bddAbove_iff] at hunbdd
  choose nextβ hnextβ_out hnextβ_gt using hunbdd
  let β_seq : ℕ → OmegaOne := fun n ↦ Nat.rec (nextβ ⊥) (fun _ d ↦ nextβ d) n
  have hβ_out : ∀ n, w (β_seq n) ∉ G := by
    intro n
    cases n with
    | zero => exact hnextβ_out ⊥
    | succ k => exact hnextβ_out (β_seq k)
  have hβ_mono : StrictMono β_seq := strictMono_nat_of_lt_succ fun k ↦ hnextβ_gt (β_seq k)
  have hβ_bdd : BddAbove (range β_seq) := OmegaOne.bddAbove_of_countable (countable_range β_seq)
  set ν := ⨆ n, β_seq n
  have hβ_lt : ∀ n, β_seq n < ν := fun n ↦
    (hβ_mono n.lt_succ_self).trans_le (le_ciSup hβ_bdd (n + 1))
  have hν_lim : IsSuccLimit ν := by
    refine ⟨not_isMin_of_lt (hβ_lt 0), isSuccPrelimit_iff_succ_lt.2 fun a ha ↦ ?_⟩
    obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup ha
    exact (succ_le_of_lt hn).trans_lt (hβ_lt n)
  obtain ⟨z, -, hz⟩ :=
    (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt (fun n ↦ w (β_seq n))
      (Eventually.of_forall fun _ ↦ mem_univ _)
  have hzK' : z ∈ closure (w '' Iio ν) :=
    isClosed_closure.mem_of_mapClusterPt hz
      (Eventually.of_forall fun n ↦ subset_closure ⟨β_seq n, hβ_lt n, rfl⟩)
  have hzR' : ∀ γ < ν, z ∈ closure (w '' Ici γ) := by
    intro γ hγν
    obtain ⟨N, hN⟩ := exists_lt_of_lt_ciSup hγν
    exact isClosed_closure.mem_of_mapClusterPt hz <|
      eventually_atTop.2 ⟨N, fun n hNn ↦
        subset_closure ⟨β_seq n, hN.le.trans (hβ_mono.monotone hNn), rfl⟩⟩
  have hzG : z ∈ G := hE'G (mem_iUnion.2 ⟨⟨ν, hν_lim⟩, hzK', mem_iInter₂.2 hzR'⟩)
  obtain ⟨n, hn⟩ := (hz.frequently (hGo.mem_nhds hzG)).exists
  exact hβ_out n hn

private theorem limit_layer_image_and_exit {X : Type u} [TopologicalSpace X]
    {x : OmegaOne → X} (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {h : ℝ → X → X} (hcont_t : ∀ z, Continuous fun t ↦ h t z)
    (hcont_x : ∀ t, Continuous fun z ↦ h t z)
    (h_zero : ∀ z, h 0 z = z) {x₀ : X} (h_one : ∀ z, h 1 z = x₀)
    (hx₀ : ∀ α, x₀ ∉ closure (x '' Iio α))
    {m : ℝ} (hm_nonneg : 0 ≤ m) (hm_le_one : m ≤ 1) {αStar : OmegaOne}
    (hαStar_bound : ∀ μ, IsSuccLimit μ → αStar < μ → ∀ y ∈ freeLimitLayer x μ,
      exitTime h (range x) y ≤ m)
    {lam : OmegaOne → OmegaOne}
    (hlam_sup : ∀ β, sSup (insert αStar (lam '' Iio β)) < lam β)
    {w : OmegaOne → X} (hw_E : ∀ β, w β ∈ freeLimitLayer x (lam β))
    (hw_m : ∀ β, m ≤ exitTime h (range x) (w β))
    {ν : OmegaOne} {z : X} (hν : IsSuccLimit ν) (hzE' : z ∈ freeLimitLayer w ν) :
    h m z ∈ freeLimitLayer x (sSup (lam '' Iio ν)) ∧
      ∀ ε > 0, ∃ t ∈ Ioo m (min 1 (m + ε)), h t z ∉ closure (range x) := by
  have hσ_bdd (β : OmegaOne) : BddAbove (insert αStar (lam '' Iio β)) :=
    OmegaOne.bddAbove_of_countable (((OmegaOne.countable_Iio β).image lam).insert αStar)
  have hαStar_lt_lam (β : OmegaOne) : αStar < lam β :=
    (le_csSup (hσ_bdd β) (mem_insert _ _)).trans_lt (hlam_sup β)
  have hlam_mono : StrictMono lam := fun _ _ hlt ↦
    (le_csSup (hσ_bdd _) (mem_insert_of_mem _ ⟨_, hlt, rfl⟩)).trans_lt (hlam_sup _)
  let μ : OmegaOne := sSup (lam '' Iio ν)
  have hne : (lam '' Iio ν).Nonempty := ⟨lam ⊥, ⊥, hν.bot_lt, rfl⟩
  have hbdd : BddAbove (lam '' Iio ν) :=
    OmegaOne.bddAbove_of_countable ((OmegaOne.countable_Iio ν).image lam)
  have hαμ : αStar < μ := (hαStar_lt_lam ⊥).trans_le (le_csSup hbdd ⟨⊥, hν.bot_lt, rfl⟩)
  have hμ_lim : IsSuccLimit μ := by
    refine ⟨not_isMin_of_lt hαμ, isSuccPrelimit_iff_succ_lt.2 fun c hc ↦ ?_⟩
    obtain ⟨_, ⟨γ, hγν, rfl⟩, hcγ⟩ := exists_lt_of_lt_csSup hne hc
    exact (succ_le_of_lt hcγ).trans_lt
      ((hlam_mono (lt_succ γ)).trans_le (le_csSup hbdd ⟨succ γ, hν.succ_lt hγν, rfl⟩))
  have hzK : z ∈ closure (x '' Iio μ) := by
    refine closure_minimal ?_ isClosed_closure hzE'.1
    rintro _ ⟨γ, hγν, rfl⟩
    exact closure_mono (image_mono (Iio_subset_Iio (le_csSup hbdd ⟨γ, hγν, rfl⟩))) (hw_E γ).1
  have hzR : ∀ ξ < μ, z ∈ closure (x '' Ici ξ) := by
    intro ξ hξ
    obtain ⟨_, ⟨γ₀, hγ₀ν, rfl⟩, hξγ₀⟩ := exists_lt_of_lt_csSup hne hξ
    have hR'sub : closure (w '' Ici γ₀) ⊆ closure (x '' Ici ξ) := by
      refine closure_minimal ?_ isClosed_closure
      rintro _ ⟨γ, hγ, rfl⟩
      exact mem_iInter₂.1 (hw_E γ).2 ξ (hξγ₀.trans_le (hlam_mono.monotone hγ))
    exact hR'sub (mem_iInter₂.1 hzE'.2 γ₀ hγ₀ν)
  have hzE : z ∈ freeLimitLayer x μ := ⟨hzK, mem_iInter₂.2 hzR⟩
  have hzm : m ≤ exitTime h (range x) z := by
    refine closure_minimal ?_ (isClosed_exitTime_ge hcont_x (range x) hm_le_one) hzE'.1
    rintro _ ⟨γ, -, rfl⟩
    exact hw_m γ
  have hztStar : exitTime h (range x) z = m :=
    le_antisymm (hαStar_bound μ hμ_lim hαμ z hzE) hzm
  have hex := exitTime_on_limit_layer hfree hcont_t h_zero h_one hx₀ hzE
  rw [hztStar] at hex
  exact ⟨hex.2.1 m ⟨hm_nonneg, le_rfl⟩, hex.2.2⟩

private theorem exists_escape_open_of_hcwn {X : Type u} [TopologicalSpace X]
    [hhcwn : HereditarilyCollectionwiseNormalSpace X] [T1Space X] [RegularSpace X]
    {x : OmegaOne → X} (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {h : ℝ → X → X} (hcont_t : ∀ z, Continuous fun t ↦ h t z)
    {m : ℝ} {αStar : OmegaOne} {lam : OmegaOne → OmegaOne}
    (hlam_sup : ∀ β, sSup (insert αStar (lam '' Iio β)) < lam β)
    {w : OmegaOne → X} (hu_E : ∀ β, h m (w β) ∈ freeLimitLayer x (lam β))
    (hE'_spec : ∀ {ν : OmegaOne} {z : X}, IsSuccLimit ν → z ∈ freeLimitLayer w ν →
      h m z ∈ freeLimitLayer x (sSup (lam '' Iio ν)) ∧
        ∀ ε > 0, ∃ t ∈ Ioo m (min 1 (m + ε)), h t z ∉ closure (range x)) :
    ∃ U W : Set X, IsOpen U ∧ IsOpen W ∧ range (fun β ↦ h m (w β)) ⊆ U ∧ Disjoint U W ∧
      ∀ z ∈ (⋃ ν : {ν : OmegaOne // IsSuccLimit ν}, freeLimitLayer w ν.val),
        ∀ ε > 0, ∃ t ∈ Ioo m (min 1 (m + ε)), h t z ∈ W := by
  have : CompletelyNormalSpace X := completelyNormal_of_hereditaryCollectionwise
  let σ : OmegaOne → OmegaOne := fun β ↦ sSup (insert αStar (lam '' Iio β))
  have hσ_bdd (β : OmegaOne) : BddAbove (insert αStar (lam '' Iio β)) :=
    OmegaOne.bddAbove_of_countable (((OmegaOne.countable_Iio β).image lam).insert αStar)
  have hlam_le_σ {γ β : OmegaOne} (hlt : γ < β) : lam γ ≤ σ β :=
    le_csSup (hσ_bdd β) (mem_insert_of_mem _ ⟨γ, hlt, rfl⟩)
  have hlam_mono : StrictMono lam := fun _ _ hlt ↦ (hlam_le_σ hlt).trans_lt (hlam_sup _)
  let K : OmegaOne → Set X := fun α ↦ closure (x '' Iio α)
  let R : OmegaOne → Set X := fun α ↦ closure (x '' Ici α)
  have hK_mono {α β : OmegaOne} (hle : α ≤ β) : K α ⊆ K β :=
    closure_mono (image_mono (Iio_subset_Iio hle))
  let u : OmegaOne → X := fun β ↦ h m (w β)
  let A' : Set X := range u
  have hclA'_sub : closure A' ⊆ closure (range x) := by
    refine closure_minimal ?_ isClosed_closure
    rintro _ ⟨β, rfl⟩
    exact closure_mono (image_subset_range x _) (hu_E β).1
  let W' : OmegaOne → Set X := fun β ↦ (K (σ β) ∪ R (lam β))ᶜ
  have hW'o (β : OmegaOne) : IsOpen (W' β) := (isClosed_closure.union isClosed_closure).isOpen_compl
  have huW' (β : OmegaOne) : u β ∈ W' β := by
    rintro (hK | hR)
    · exact disjoint_left.1 (hfree (σ β)) hK (mem_iInter₂.1 (hu_E β).2 (σ β) (hlam_sup β))
    · exact disjoint_left.1 (hfree (lam β)) (hu_E β).1 hR
  have hW'_inter_A' (β γ : OmegaOne) (hmem : u γ ∈ W' β) : γ = β := by
    rcases lt_trichotomy γ β with hlt | rfl | hgt
    · exact (hmem (Or.inl (hK_mono (hlam_le_σ hlt) (hu_E γ).1))).elim
    · rfl
    · exact (hmem (Or.inr (mem_iInter₂.1 (hu_E γ).2 (lam β) (hlam_mono hgt)))).elim
  have hW'_disj_Emu (β ν : OmegaOne) (hν : IsSuccLimit ν) :
      Disjoint (W' β) (freeLimitLayer x (sSup (lam '' Iio ν))) := by
    have hne : (lam '' Iio ν).Nonempty := ⟨lam ⊥, ⊥, hν.bot_lt, rfl⟩
    have hbdd : BddAbove (lam '' Iio ν) :=
      OmegaOne.bddAbove_of_countable ((OmegaOne.countable_Iio ν).image lam)
    refine disjoint_left.2 fun y hyW hyE ↦ ?_
    rcases le_or_gt ν β with hνβ | hβν
    · have hle : sSup (lam '' Iio ν) ≤ σ β :=
        csSup_le hne fun _ ⟨γ, hγν, heq⟩ ↦ heq ▸ hlam_le_σ (hγν.trans_le hνβ)
      exact hyW (Or.inl (hK_mono hle hyE.1))
    · have hlt : lam β < sSup (lam '' Iio ν) :=
        (hlam_mono (lt_succ β)).trans_le (le_csSup hbdd ⟨succ β, hν.succ_lt hβν, rfl⟩)
      exact hyW (Or.inr (mem_iInter₂.1 hyE.2 (lam β) hlt))
  let O : Set X := ⋃ β, W' β
  have hOo : IsOpen O := isOpen_iUnion hW'o
  have huO (β : OmegaOne) : u β ∈ O := mem_iUnion.2 ⟨β, huW' β⟩
  have : CollectionwiseNormalSpace O := hhcwn.subspace O
  let F : OmegaOne → Set O := fun β ↦ {(⟨u β, huO β⟩ : O)}
  have hF_disc : IsDiscreteFamily F := by
    intro z
    obtain ⟨β, hzW⟩ := mem_iUnion.1 z.property
    refine ⟨((↑) : O → X) ⁻¹' W' β, (hW'o β).preimage continuous_subtypeVal, hzW, ?_⟩
    rintro γ δ ⟨y₁, hy₁W, hy₁F⟩ ⟨y₂, hy₂W, hy₂F⟩
    have h1 : y₁.val = u γ := congrArg Subtype.val (mem_singleton_iff.1 hy₁F)
    have h2 : y₂.val = u δ := congrArg Subtype.val (mem_singleton_iff.1 hy₂F)
    exact (hW'_inter_A' β γ (h1 ▸ hy₁W)).trans (hW'_inter_A' β δ (h2 ▸ hy₂W)).symm
  obtain ⟨P, hPo, hFP, hPdisj⟩ :=
    CollectionwiseNormalSpace.disjoint_open_expansion F (fun _ ↦ isClosed_singleton) hF_disc
  let P' : OmegaOne → Set X := fun β ↦ ((↑) : O → X) '' P β
  have hP'o (β : OmegaOne) : IsOpen (P' β) := hOo.isOpenEmbedding_subtypeVal.isOpenMap _ (hPo β)
  have huP' (β : OmegaOne) : u β ∈ P' β := ⟨⟨u β, huO β⟩, hFP β (mem_singleton _), rfl⟩
  have hP'disj : Pairwise fun β γ ↦ Disjoint (P' β) (P' γ) := by
    intro β γ hne
    refine disjoint_left.2 ?_
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
    exact disjoint_left.1 (hPdisj hne) ha (Subtype.ext hab ▸ hb)
  have hQ_exists (β : OmegaOne) : ∃ Q : Set X, IsOpen Q ∧ u β ∈ Q ∧ closure Q ⊆ P' β ∩ W' β :=
    exists_open_closure_subset ((hP'o β).inter (hW'o β)) ⟨huP' β, huW' β⟩
  choose Q hQo huQ hQcl using hQ_exists
  let Q_union : Set X := ⋃ β, Q β
  have hQ_union_open : IsOpen Q_union := isOpen_iUnion hQo
  have hA'_sub_Q : A' ⊆ Q_union := by
    rintro _ ⟨β, rfl⟩
    exact mem_iUnion.2 ⟨β, huQ β⟩
  let B : Set X := (closure A' ∪ Q_union)ᶜ
  have hdisj1 : Disjoint (closure A') B := disjoint_left.2 fun _ hA hB ↦ hB (Or.inl hA)
  have hdisj2 : Disjoint A' (closure B) := by
    refine disjoint_left.2 fun y hyA' hyclB ↦ ?_
    obtain ⟨z, hzQ, hzB⟩ := mem_closure_iff.1 hyclB Q_union hQ_union_open (hA'_sub_Q hyA')
    exact hzB (Or.inr hzQ)
  obtain ⟨U, W, hUo, hWo, hA'U, hBW, hUW⟩ :=
    separatedNhds_iff_disjoint.2 (completely_normal hdisj1 hdisj2)
  refine ⟨U, W, hUo, hWo, hA'U, hUW, fun z hz ε hε ↦ ?_⟩
  obtain ⟨⟨ν, hν⟩, hzE'⟩ := mem_iUnion.1 hz
  obtain ⟨hmzE, hexit⟩ := hE'_spec hν hzE'
  obtain ⟨t₁, ht₁Ioo, ht₁notA⟩ := hexit ε hε
  have ht₁notA' : h t₁ z ∉ closure A' := fun hmem ↦ ht₁notA (hclA'_sub hmem)
  by_cases ht₁Q : h t₁ z ∈ Q_union
  · obtain ⟨β, ht₁Qβ⟩ := mem_iUnion.1 ht₁Q
    let J : Set ℝ := {t ∈ Icc m t₁ | h t z ∈ Q β}
    have hJne : J.Nonempty := ⟨t₁, ⟨ht₁Ioo.1.le, le_rfl⟩, ht₁Qβ⟩
    have hJbdd : BddBelow J := ⟨m, fun _ ht ↦ ht.1.1⟩
    let s : ℝ := sInf J
    have hm_le_s : m ≤ s := le_csInf hJne fun _ ht ↦ ht.1.1
    have hs_le_t₁ : s ≤ t₁ := csInf_le hJbdd ⟨⟨ht₁Ioo.1.le, le_rfl⟩, ht₁Qβ⟩
    have hsz_clQ : h s z ∈ closure (Q β) :=
      closure_mono (s := (fun t ↦ h t z) '' J) (t := Q β)
        (fun _ ⟨t, ht, heq⟩ ↦ heq ▸ ht.2)
        (image_closure_subset_closure_image (hcont_t z) ⟨s, csInf_mem_closure hJne hJbdd, rfl⟩)
    have hm_lt_s : m < s := by
      refine lt_of_le_of_ne hm_le_s fun hms ↦ ?_
      rw [← hms] at hsz_clQ
      exact disjoint_left.1 (hW'_disj_Emu β ν hν) (hQcl β hsz_clQ).2 hmzE
    have hsz_notQβ : h s z ∉ Q β := by
      intro hszQ
      have hnhds : {t : ℝ | h t z ∈ Q β} ∈ 𝓝 s :=
        ((hQo β).preimage (hcont_t z)).mem_nhds hszQ
      obtain ⟨l, u_b, ⟨hls, hsu⟩, hlu⟩ := mem_nhds_iff_exists_Ioo_subset.1 hnhds
      let s' : ℝ := (max m l + s) / 2
      have hml_lt_s : max m l < s := max_lt hm_lt_s hls
      have hm_le_s' : m ≤ s' := by dsimp only [s']; have := le_max_left m l; linarith
      have hs'_lt_s : s' < s := by dsimp only [s']; linarith
      have hl_lt_s' : l < s' := by dsimp only [s']; have := le_max_right m l; linarith
      have hs_le_s' : s ≤ s' :=
        csInf_le hJbdd ⟨⟨hm_le_s', hs'_lt_s.le.trans hs_le_t₁⟩,
          hlu ⟨hl_lt_s', hs'_lt_s.trans hsu⟩⟩
      linarith
    have hsz_notclA' : h s z ∉ closure A' := by
      intro hszA'
      have hszW : h s z ∈ W' β := (hQcl β hsz_clQ).2
      have hsz_eq : h s z = u β := by
        by_contra hne
        have hopen : IsOpen (W' β \ {u β}) := (hW'o β).sdiff isClosed_singleton
        obtain ⟨y, ⟨hyW, hyne⟩, γ, rfl⟩ := mem_closure_iff.1 hszA' _ hopen ⟨hszW, hne⟩
        exact hyne (congrArg u (hW'_inter_A' β γ hyW))
      exact hsz_notQβ (hsz_eq ▸ huQ β)
    have hsz_notQ : h s z ∉ Q_union := by
      intro hszQ
      obtain ⟨γ, hszQγ⟩ := mem_iUnion.1 hszQ
      have hγβ : γ ≠ β := fun heq ↦ hsz_notQβ (heq ▸ hszQγ)
      obtain ⟨y, hyQγ, hyQβ⟩ := mem_closure_iff.1 hsz_clQ (Q γ) (hQo γ) hszQγ
      exact disjoint_left.1 (hP'disj hγβ) (hQcl γ (subset_closure hyQγ)).1
        (hQcl β (subset_closure hyQβ)).1
    exact ⟨s, ⟨hm_lt_s, hs_le_t₁.trans_lt ht₁Ioo.2⟩, hBW fun hmem ↦ hmem.elim hsz_notclA' hsz_notQ⟩
  · exact ⟨t₁, ht₁Ioo, hBW fun hmem ↦ hmem.elim ht₁notA' ht₁Q⟩

/-- Every contractible, hereditarily collectionwise normal, pseudocompact `T₁` space has
countable fan tightness. Note that hereditarily collectionwise normal `T₁` spaces are already
Tychonoff. -/
theorem countableFanTightness_of_contractible_hcwn_pseudocompact_tychonoff
    {X : Type u} [TopologicalSpace X] [ContractibleSpace X]
    [HereditarilyCollectionwiseNormalSpace X] [PseudocompactSpace X] [T1Space X] :
    FanTightness .fin X := by
  classical
  by_contra hnft
  have : CompletelyNormalSpace X := completelyNormal_of_hereditaryCollectionwise
  have : NormalSpace X := inferInstance
  have : CompletelyRegularSpace X := inferInstance
  have : RegularSpace X := inferInstance
  have : CountablyCompactSpace X :=
    countablyCompactSpace_of_limitPointCompact
      limitPointCompact_of_normalSpace_of_pseudocompactSpace
  have hnt : ¬ CountablyTightSpace X := fun hct ↦ by
    have : CountablyTightSpace X := hct
    exact hnft countableFanTightness_of_countablyCompact_regular_countablyTight
  obtain ⟨x₀, ⟨H⟩⟩ := id_nullhomotopic X
  let h : ℝ → X → X := fun t z ↦ H (Set.projIcc (0 : ℝ) 1 zero_le_one t, z)
  have hcont : Continuous (fun p : ℝ × X ↦ h p.fst p.snd) :=
    H.continuous.comp ((continuous_projIcc.comp continuous_fst).prodMk continuous_snd)
  have hcont_t (z : X) : Continuous (fun t : ℝ ↦ h t z) :=
    hcont.comp (continuous_id.prodMk continuous_const)
  have hcont_x (t : ℝ) : Continuous (fun z : X ↦ h t z) :=
    hcont.comp (continuous_const.prodMk continuous_id)
  have h_zero (z : X) : h 0 z = z := by
    change H (Set.projIcc (0 : ℝ) 1 zero_le_one 0, z) = z
    rw [projIcc_eq_zero.mpr le_rfl]
    exact H.apply_zero z
  have h_one (z : X) : h 1 z = x₀ := by
    change H (Set.projIcc (0 : ℝ) 1 zero_le_one 1, z) = x₀
    rw [projIcc_eq_one.mpr le_rfl]
    exact H.apply_one z
  obtain ⟨x, hfree, hx₀⟩ := exists_freeSeq_avoiding_pt hnt x₀
  obtain ⟨m, αStar, hm_nonneg, hm_le_one, hαStar_bound, hE_Fm_unbdd⟩ :=
    exists_stabilized_exitTime hfree hcont_t hcont_x h_zero h_one hx₀
  let S_good : Set OmegaOne := {μ | IsSuccLimit μ ∧ ∃ y ∈ freeLimitLayer x μ,
    m ≤ exitTime h (range x) y}
  obtain ⟨lam, hlam_S, hlam_sup⟩ :=
    exists_strictMono_above_sup (S := S_good)
      (fun a ↦ by obtain ⟨μ, hμ, haμ, hy⟩ := hE_Fm_unbdd a; exact ⟨μ, ⟨hμ, hy⟩, haμ⟩) αStar
  choose w hw_E hw_m using fun β ↦ (hlam_S β).2
  have hαStar_lt_lam (β : OmegaOne) : αStar < lam β :=
    (le_csSup (OmegaOne.bddAbove_of_countable (((OmegaOne.countable_Iio β).image lam).insert αStar))
      (mem_insert _ _)).trans_lt (hlam_sup β)
  have hu_E (β : OmegaOne) : h m (w β) ∈ freeLimitLayer x (lam β) := by
    have hwt : exitTime h (range x) (w β) = m :=
      le_antisymm (hαStar_bound _ (hlam_S β).1 (hαStar_lt_lam β) _ (hw_E β)) (hw_m β)
    exact (exitTime_on_limit_layer hfree hcont_t h_zero h_one hx₀ (hw_E β)).2.1 m
      ⟨hm_nonneg, hwt.ge⟩
  obtain ⟨U, W, hUo, hWo, hA'U, hUW, hClaim⟩ := exists_escape_open_of_hcwn hfree hcont_t hlam_sup
    hu_E (fun hν hzE' ↦ limit_layer_image_and_exit hfree hcont_t hcont_x h_zero h_one hx₀
      hm_nonneg hm_le_one hαStar_bound hlam_sup hw_E hw_m hν hzE')
  let G : ℕ → Set X := fun n ↦
    {y : X | ∃ t ∈ Ioo m (min 1 (m + 1 / ((n : ℝ) + 1))), h t y ∈ W}
  have hGo (n : ℕ) : IsOpen (G n) := by
    have heq : G n = ⋃ t : Ioo m (min 1 (m + 1 / ((n : ℝ) + 1))), {y : X | h t.val y ∈ W} := by
      ext y
      simp only [G, mem_ofPred_eq, mem_iUnion, Subtype.exists, exists_prop]
    rw [heq]
    exact isOpen_iUnion fun t ↦ hWo.preimage (hcont_x t.val)
  have hE'_sub (n : ℕ) : (⋃ ν : {ν : OmegaOne // IsSuccLimit ν}, freeLimitLayer w ν.val) ⊆ G n :=
    fun z hz ↦ hClaim z hz (1 / ((n : ℝ) + 1)) (by positivity)
  have hBad_cnt : (⋃ n : ℕ, {β : OmegaOne | w β ∉ G n}).Countable :=
    countable_iUnion fun n ↦
      countable_outside_open_containing_limit_layers w (hGo n) (hE'_sub n)
  obtain ⟨β, hβ⟩ : ∃ β : OmegaOne, ∀ n : ℕ, w β ∈ G n := by
    by_contra hno
    refine not_countable_univ (α := OmegaOne) (hBad_cnt.mono fun β _ ↦ ?_)
    by_contra hβ
    apply hno
    refine ⟨β, fun n ↦ ?_⟩
    by_contra hn
    exact hβ (mem_iUnion.2 ⟨n, hn⟩)
  choose t ht_Ioo ht_W using hβ
  have ht_tend : Tendsto t atTop (𝓝 m) := by
    refine tendsto_order.2 ⟨fun a ha ↦ Eventually.of_forall fun n ↦ ha.trans (ht_Ioo n).1,
      fun b hb ↦ ?_⟩
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (sub_pos.2 hb)
    refine eventually_atTop.2 ⟨N, fun n hNn ↦ ?_⟩
    have hNn' : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 hNn
    have hle : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    have htn : t n < m + 1 / ((n : ℝ) + 1) := (ht_Ioo n).2.trans_le (min_le_right _ _)
    linarith
  have htend : Tendsto (fun n ↦ h (t n) (w β)) atTop (𝓝 (h m (w β))) :=
    ((hcont_t (w β)).tendsto m).comp ht_tend
  obtain ⟨n, hn⟩ := (htend.eventually (hUo.mem_nhds (hA'U ⟨β, rfl⟩))).exists
  exact disjoint_left.1 hUW hn (ht_W n)

end FanTightness

/-! ### 5. Contractible, completely normal, sequentially compact, regular spaces -/

section StrongFanTightness

private theorem omegaOne_inter_clubs_not_bddAbove
    (S : ℕ → Set OmegaOne) (hclosed : ∀ n, IsClosed (S n)) (hunb : ∀ n, ¬ BddAbove (S n)) :
    ¬ BddAbove (⋂ n, S n) := by
  rw [not_bddAbove_iff]
  intro b
  choose next hnext_mem hnext_gt using fun n a ↦ not_bddAbove_iff.mp (hunb n) a
  let c : ℕ → OmegaOne := Nat.rec b (fun k prev ↦ next (Nat.unpair k).fst prev)
  have hc_lt : ∀ k, c k < c (k + 1) := fun k ↦ hnext_gt (Nat.unpair k).fst (c k)
  have hc_mono : StrictMono c := strictMono_nat_of_lt_succ hc_lt
  have hbdd : BddAbove (range c) := OmegaOne.bddAbove_of_countable (countable_range c)
  let l : OmegaOne := ⨆ k, c k
  have hlim : Tendsto c atTop (𝓝 l) := tendsto_atTop_ciSup hc_mono.monotone hbdd
  refine ⟨l, mem_iInter.mpr fun n ↦ ?_, (hc_lt 0).trans_le (le_ciSup hbdd 1)⟩
  refine (hclosed n).mem_of_frequently_of_tendsto ?_ hlim
  rw [Filter.frequently_atTop]
  intro N
  refine ⟨Nat.pair n N + 1, le_trans (Nat.right_le_pair n N) (Nat.le_succ _), ?_⟩
  change next (Nat.unpair (Nat.pair n N)).fst (c (Nat.pair n N)) ∈ S n
  rw [Nat.unpair_pair]
  exact hnext_mem n _

private theorem omegaOne_open_superset_club_contains_tail
    {F W : Set OmegaOne} (hFc : IsClosed F) (hFu : ¬ BddAbove F)
    (hWo : IsOpen W) (hFW : F ⊆ W) : ∃ β : OmegaOne, Ioi β ⊆ W := by
  by_contra h
  have hWcu : ¬ BddAbove Wᶜ := by
    rw [not_bddAbove_iff]
    intro β
    have hns : ¬ Ioi β ⊆ W := fun hsub ↦ h ⟨β, hsub⟩
    obtain ⟨α, hα, hαW⟩ := Set.not_subset.mp hns
    exact ⟨α, hαW, hα⟩
  let S : ℕ → Set OmegaOne := fun n ↦ if n = 0 then F else Wᶜ
  have hScl : ∀ n, IsClosed (S n) := fun n ↦ by
    dsimp only [S]
    split_ifs
    · exact hFc
    · exact hWo.isClosed_compl
  have hSunb : ∀ n, ¬ BddAbove (S n) := fun n ↦ by
    dsimp only [S]
    split_ifs
    · exact hFu
    · exact hWcu
  have hinter := omegaOne_inter_clubs_not_bddAbove S hScl hSunb
  obtain ⟨α, hα, -⟩ := not_bddAbove_iff.mp hinter (⊥ : OmegaOne)
  have hα0 : α ∈ F := by
    have h0 : α ∈ S 0 := mem_iInter.mp hα 0
    change α ∈ (if (0 : ℕ) = 0 then F else Wᶜ) at h0
    rwa [ite_eq_left (rfl : (0 : ℕ) = 0)] at h0
  have hα1 : α ∈ Wᶜ := by
    have h1 : α ∈ S 1 := mem_iInter.mp hα 1
    change α ∈ (if (1 : ℕ) = 0 then F else Wᶜ) at h1
    rwa [ite_eq_right one_ne_zero] at h1
  exact hα1 (hFW hα0)

private theorem fanTightness_supports {B : ℕ → Type u} (hc : ∀ n, Countable (B n)) :
    ∃ I : (∀ n, B n) → ℕ → ℕ, ∀ f g, f ≠ g → ∀ᶠ k in atTop, I f k ∉ range (I g) := by
  choose q hq using fun n ↦ Countable.exists_injective_nat (B n)
  obtain ⟨enc, henc⟩ := Countable.exists_injective_nat (Σ n : ℕ, Fin n → ℕ)
  let I (f : ∀ n, B n) (k : ℕ) := enc ⟨k, fun j ↦ q j.val (f j.val)⟩
  refine ⟨I, fun f g hfg ↦ ?_⟩
  obtain ⟨n, hn⟩ := Function.ne_iff.mp hfg
  filter_upwards [eventually_gt_atTop n] with k hk
  rintro ⟨l, hl⟩
  obtain ⟨rfl, he⟩ := Sigma.mk.inj (henc hl)
  exact hn ((hq n) (congrFun (eq_of_heq he) ⟨n, hk⟩).symm)

private theorem fanTightness_combine {B : ℕ → Type u} {C : Type u} [Countable C]
    (d : ∀ n, B n) (f : C → ∀ n, B n)
    (I : (∀ n, B n) → ℕ → ℕ)
    (hi : ∀ f g, f ≠ g → ∀ᶠ k in atTop, I f k ∉ range (I g)) :
    ∃ g : ∀ n, B n, ∀ y, ∀ᶠ k in atTop, g (I (f y) k) = f y (I (f y) k) := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C
  let D (n : ℕ) := {y : C | n ∈ range (I (f y))}
  have sel (n : ℕ) : ∃ v : B n, ∀ y ∈ D n, ∃ z ∈ D n, e z ≤ e y ∧ v = f z n := by
    by_cases h : (D n).Nonempty
    · have hex : ∃ m, m ∈ e '' D n := h.image e
      obtain ⟨z, hz, hez⟩ := Nat.find_spec hex
      refine ⟨f z n, fun y hy ↦ ⟨z, hz, ?_, rfl⟩⟩
      rw [hez]
      exact Nat.find_min' hex (mem_image_of_mem e hy)
    · exact ⟨d n, fun y hy ↦ (h ⟨y, hy⟩).elim⟩
  choose g hg using sel
  refine ⟨g, fun y ↦ ?_⟩
  have h : ∀ᶠ k in atTop, ∀ z ∈ e ⁻¹' Iic (e y), z ∈ D (I (f y) k) → f z = f y := by
    refine (eventually_all_finite ((finite_Iic _).preimage he.injOn)).mpr fun z _ ↦ ?_
    by_cases eq : f y = f z
    · exact Eventually.of_forall fun _ _ ↦ eq.symm
    · filter_upwards [hi _ _ eq] with k hk
      exact fun hz ↦ (hk hz).elim
  filter_upwards [h] with k hk
  obtain ⟨z, hz, hle, eq⟩ := hg _ y (mem_range_self k)
  rw [eq, hk z hle hz]

/-- Every regular, sequentially compact, countably tight space has countable strong fan
tightness. -/
theorem countableStrongFanTightness_of_regular_seqCompact_countablyTight
    {X : Type u} [TopologicalSpace X] [RegularSpace X] [SeqCompactSpace X]
    [CountablyTightSpace X] : FanTightness .one X := by
  constructor
  intro x A ha
  choose B hb hc hB using fun n ↦ CountablyTightSpace.out (A n) x (ha n)
  obtain ⟨I, hi⟩ := fanTightness_supports (B := fun n ↦ B n) (fun n ↦ (hc n).to_subtype)
  let F (f : ∀ n, B n) (k : ℕ) : X := (f (I f k)).val
  let S : Set X := {y : X | ∃ f : ∀ n, B n, MapClusterPt y atTop (F f)}
  have hx : x ∈ closure S := by
    refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
    obtain ⟨K, hKnhds, hKcl, hKU⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hxu)
    have hBK (n : ℕ) : ∃ a : X, a ∈ K ∧ a ∈ B n := by
      obtain ⟨a, haK, haB⟩ := mem_closure_iff_nhds.mp (hB n) K hKnhds
      exact ⟨a, haK, haB⟩
    choose a haK haB using hBK
    let f : ∀ n, B n := fun n ↦ ⟨a n, haB n⟩
    obtain ⟨y, -, φ, hφ, hlim⟩ := SeqCompactSpace.isSeqCompact_univ (x := F f) (fun _ ↦ mem_univ _)
    have hyK : y ∈ K := hKcl.mem_of_tendsto hlim (Eventually.of_forall fun k ↦ haK (I f (φ k)))
    have hycl : MapClusterPt y atTop (F f) := by
      rw [mapClusterPt_iff_frequently]
      intro W hW
      rw [Filter.frequently_atTop]
      intro N
      obtain ⟨M, hM⟩ := eventually_atTop.mp (hlim hW)
      exact ⟨φ (max N M), le_trans (le_max_left N M) (hφ.id_le (max N M)),
        hM (max N M) (le_max_right N M)⟩
    exact ⟨y, hKU hyK, f, hycl⟩
  obtain ⟨C, hC, hcc, hxC⟩ := CountablyTightSpace.out S x hx
  have : Countable C := hcc.to_subtype
  choose f hcl using fun y : C ↦ hC y.property
  have hBne (n : ℕ) : ∃ a : X, a ∈ B n := by
    obtain ⟨a, -, haB⟩ := mem_closure_iff.mp (hB n) univ isOpen_univ (mem_univ x)
    exact ⟨a, haB⟩
  choose d hd using hBne
  obtain ⟨g, hg⟩ := fanTightness_combine (fun n ↦ ⟨d n, hd n⟩) f I hi
  refine ⟨fun n ↦ {(g n).val}, fun n ↦ singleton_subset_iff.mpr (hb n (g n).property),
    fun n ↦ CoverGames.Size.allows_singleton _ _,
    closure_minimal (s := C) ?_ isClosed_closure hxC⟩
  intro z hz
  let y : C := ⟨z, hz⟩
  refine mem_closure_iff.mpr fun U hu hzu ↦ ?_
  obtain ⟨k, hk, heq⟩ := ((mapClusterPt_iff_frequently.mp (hcl y) U
    (hu.mem_nhds hzu)).and_eventually (hg y)).exists
  refine ⟨F (f y) k, hk, mem_iUnion.mpr ⟨I (f y) k, ?_⟩⟩
  exact (congrArg Subtype.val heq).symm

private theorem exists_freeSeq_of_not_countablyTight_seq
    {X : Type u} [TopologicalSpace X] [RegularSpace X] [SeqCompactSpace X]
    (hnt : ¬ CountablyTightSpace X) :
    ∃ x : OmegaOne → X,
      ∀ α : OmegaOne, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)) := by
  classical
  have hnot : ∃ A : Set X, ∃ p : X, p ∈ closure A ∧ ∀ C ⊆ A, C.Countable → p ∉ closure C := by
    by_contra h
    apply hnt
    refine ⟨fun A p hp ↦ ?_⟩
    by_contra hc
    exact h ⟨A, p, hp, fun C hCA hCc hpCl ↦ hc ⟨C, hCA, hCc, hpCl⟩⟩
  obtain ⟨A, p, hpA, hpC⟩ := hnot
  let F : Set X := {y : X | ∃ C ⊆ A, C.Countable ∧ y ∈ closure C}
  have hpF : p ∈ closure F :=
    closure_mono (s := A) (t := F) (fun a ha ↦ ⟨{a}, singleton_subset_iff.mpr ha,
      countable_singleton a, subset_closure (mem_singleton a)⟩) hpA
  have hpnotF : p ∉ F := fun ⟨C, hCA, hCc, hpCl⟩ ↦ hpC C hCA hCc hpCl
  have hF_count : ∀ S ⊆ F, S.Countable → closure S ⊆ F := by
    intro S hSF hSc
    choose C hCA hCc hCcl using fun y : S ↦ hSF y.property
    have : Countable S := hSc.to_subtype
    let U : Set X := ⋃ y : S, C y
    have hUA : U ⊆ A := iUnion_subset hCA
    have hUc : U.Countable := countable_iUnion hCc
    have hSU : S ⊆ closure U := fun y hy ↦
      closure_mono (subset_iUnion C ⟨y, hy⟩) (hCcl ⟨y, hy⟩)
    intro z hz
    exact ⟨U, hUA, hUc, closure_minimal hSU isClosed_closure hz⟩
  have hF_seq : IsSeqClosed F := by
    intro u z hu hlim
    have hcl : z ∈ closure (range u) :=
      mem_closure_of_tendsto hlim (Eventually.of_forall fun n ↦ mem_range_self n)
    exact hF_count (range u) (range_subset_iff.mpr hu) (countable_range u) hcl
  let Inv (zK : X × Set X) : Prop := zK.fst ∈ F ∧ IsClosed zK.snd ∧ zK.snd ∈ 𝓝 p
  have step : ∀ (α : OmegaOne) (prev : ∀ β, β < α → Subtype Inv),
      ∃ zK : Subtype Inv,
        Disjoint zK.val.snd (closure {y : X | ∃ β, ∃ h : β < α, y = (prev β h).val.fst}) ∧
        zK.val.fst ∈ zK.val.snd ∧ ∀ β (h : β < α), zK.val.fst ∈ (prev β h).val.snd := by
    intro α prev
    let S : Set X := {y : X | ∃ β, ∃ h : β < α, y = (prev β h).val.fst}
    have hSF : S ⊆ F := by
      rintro _ ⟨β, h, rfl⟩
      exact (prev β h).property.1
    have hSc : S.Countable := by
      have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
      refine (countable_range (fun b : Iio α ↦ (prev b.val b.property).val.fst)).mono ?_
      rintro _ ⟨β, h, rfl⟩
      exact ⟨⟨β, h⟩, rfl⟩
    have hpnotS : p ∉ closure S := fun hpS ↦ hpnotF (hF_count S hSF hSc hpS)
    obtain ⟨K, hKnhds, hKcl, hKsub⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hpnotS)
    have hKdisj : Disjoint K (closure S) := disjoint_left.mpr fun z hzK hzS ↦ hKsub hzK hzS
    let fam : OmegaOne → Set X := fun β ↦ if h : β < α then (prev β h).val.snd else K
    have hfam_cl : ∀ β : OmegaOne, IsClosed (fam β) := fun β ↦ by
      dsimp only [fam]
      split_ifs with h
      · exact (prev β h).property.2.1
      · exact hKcl
    have hfam_nhds : ∀ β : OmegaOne, fam β ∈ 𝓝 p := fun β ↦ by
      dsimp only [fam]
      split_ifs with h
      · exact (prev β h).property.2.2
      · exact hKnhds
    obtain ⟨e, he⟩ := (OmegaOne.countable_Iic α).exists_eq_range ⟨α, mem_Iic.mpr le_rfl⟩
    let D (n : ℕ) : Set X := ⋂ j ∈ Finset.range (n + 1), fam (e j)
    have hD_nhds (n : ℕ) : D n ∈ 𝓝 p :=
      (biInter_finset_mem (Finset.range (n + 1))).mpr fun j _ ↦ hfam_nhds (e j)
    have hDF (n : ℕ) : ∃ y : X, y ∈ D n ∧ y ∈ F := by
      obtain ⟨y, hyD, hyF⟩ := mem_closure_iff_nhds.mp hpF (D n) (hD_nhds n)
      exact ⟨y, hyD, hyF⟩
    choose y hyD hyF using hDF
    obtain ⟨z, -, φ, hφ, hlim⟩ :=
      SeqCompactSpace.isSeqCompact_univ (x := y) (fun _ ↦ mem_univ _)
    have hzF : z ∈ F := hF_seq (fun k ↦ hyF (φ k)) hlim
    have hz_fam : ∀ β ≤ α, z ∈ fam β := by
      intro β hβα
      have hβrange : β ∈ range e := he.symm ▸ mem_Iic.mpr hβα
      obtain ⟨j, rfl⟩ := hβrange
      refine (hfam_cl (e j)).mem_of_tendsto hlim ?_
      filter_upwards [eventually_ge_atTop j] with k hk
      have hjlt : j ∈ Finset.range (φ k + 1) :=
        Finset.mem_range.mpr (Nat.lt_succ_of_le (le_trans hk (hφ.id_le k)))
      exact mem_iInter₂.mp (hyD (φ k)) j hjlt
    refine ⟨⟨(z, K), hzF, hKcl, hKnhds⟩, hKdisj, ?_, ?_⟩
    · have hα : z ∈ fam α := hz_fam α le_rfl
      change z ∈ (if h : α < α then (prev α h).val.snd else K) at hα
      rwa [dite_eq_right (lt_irrefl α)] at hα
    · intro β hβα
      have hβ : z ∈ fam β := hz_fam β hβα.le
      change z ∈ (if h : β < α then (prev β h).val.snd else K) at hβ
      rwa [dite_eq_left hβα] at hβ
  let G : (α : OmegaOne) → ((β : OmegaOne) → β < α → Subtype Inv) → Subtype Inv :=
    fun α prev ↦ (step α prev).choose
  let f : OmegaOne → Subtype Inv := (wellFounded_lt (α := OmegaOne)).fix G
  let x : OmegaOne → X := fun α ↦ (f α).val.fst
  refine ⟨x, fun α ↦ ?_⟩
  have hfα : f α = G α (fun β _ ↦ f β) := WellFounded.fix_eq _ G α
  have hspecα := (step α (fun β _ ↦ f β)).choose_spec
  have hdisjα : Disjoint (f α).val.snd (closure (x '' Iio α)) := by
    have heq : {y : X | ∃ β, ∃ _ : β < α, y = (f β).val.fst} = x '' Iio α := by
      ext y
      exact ⟨fun ⟨β, hβ, hy⟩ ↦ ⟨β, hβ, hy.symm⟩, fun ⟨β, hβ, hy⟩ ↦ ⟨β, hβ, hy.symm⟩⟩
    rw [hfα, ← heq]
    exact hspecα.1
  have hsubα : closure (x '' Ici α) ⊆ (f α).val.snd := by
    refine closure_minimal ?_ (f α).property.2.1
    rintro _ ⟨γ, hαγ, rfl⟩
    rcases (Set.mem_Ici.mp hαγ).eq_or_lt with rfl | hlt
    · change (f α).val.fst ∈ (f α).val.snd
      rw [hfα]
      exact hspecα.2.1
    · have hfγ : f γ = G γ (fun β _ ↦ f β) := WellFounded.fix_eq _ G γ
      have hspecγ := (step γ (fun β _ ↦ f β)).choose_spec
      change (f γ).val.fst ∈ (f α).val.snd
      rw [hfγ]
      exact hspecγ.2.2 α hlt
  exact hdisjα.symm.mono_right hsubα

private noncomputable def freeUnion {X : Type u} [TopologicalSpace X] (x : OmegaOne → X) : Set X :=
  ⋃ α : OmegaOne, closure (x '' Iio α)

private noncomputable def freeLevelMap {X : Type u} [TopologicalSpace X]
    (x : OmegaOne → X) (z : freeUnion x) : OmegaOne :=
  wellFounded_lt.min {α : OmegaOne | z.val ∈ closure (x '' Iio α)} (mem_iUnion.mp z.property)

private def staySet {X : Type u} (H' : ℝ × X → X) (L : Set X) (z : X) : Set ℝ :=
  {t : ℝ | t ∈ Icc (0 : ℝ) 1 ∧ ∀ s ∈ Icc (0 : ℝ) t, H' (s, z) ∈ L}

private noncomputable def stayTime {X : Type u} (H' : ℝ × X → X) (L : Set X) (z : X) : ℝ :=
  sSup (staySet H' L z)

private theorem freeUnion_subset_closure_range {X : Type u} [TopologicalSpace X]
    (x : OmegaOne → X) : freeUnion x ⊆ closure (range x) :=
  iUnion_subset fun _ ↦ closure_mono (image_subset_range x _)

private theorem freeSeq_connected_side {X : Type u} [TopologicalSpace X]
    {x : OmegaOne → X} (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {C : Set X} (hC : IsPreconnected C) (hCL : C ⊆ closure (range x)) (α : OmegaOne)
    {a b : X} (ha : a ∈ C) (hb : b ∈ C) :
    a ∈ closure (x '' Iio α) ↔ b ∈ closure (x '' Iio α) := by
  have hL_eq : closure (range x) = closure (x '' Iio α) ∪ closure (x '' Ici α) := by
    rw [← closure_union, ← image_union, Iio_union_Ici, image_univ]
  have hsub : C ⊆ closure (x '' Iio α) ∪ closure (x '' Ici α) := hCL.trans hL_eq.subset
  constructor
  · intro haL
    by_contra hbnotL
    have hbR : b ∈ closure (x '' Ici α) := (hsub hb).resolve_left hbnotL
    obtain ⟨z, -, hzL, hzR⟩ :=
      isPreconnected_closed_iff.mp hC _ _ isClosed_closure isClosed_closure
        hsub ⟨a, ha, haL⟩ ⟨b, hb, hbR⟩
    exact disjoint_left.mp (hfree α) hzL hzR
  · intro hbL
    by_contra hanotL
    have haR : a ∈ closure (x '' Ici α) := (hsub ha).resolve_left hanotL
    obtain ⟨z, -, hzL, hzR⟩ :=
      isPreconnected_closed_iff.mp hC _ _ isClosed_closure isClosed_closure
        hsub ⟨b, hb, hbL⟩ ⟨a, ha, haR⟩
    exact disjoint_left.mp (hfree α) hzL hzR

private theorem isSeqClosed_freeUnion {X : Type u} [TopologicalSpace X] (x : OmegaOne → X) :
    IsSeqClosed (freeUnion x) := by
  intro u z hu hlim
  choose α hα using fun n ↦ mem_iUnion.mp (hu n)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
  exact mem_iUnion.mpr ⟨β, isClosed_closure.mem_of_tendsto hlim
    (Eventually.of_forall fun n ↦
      closure_mono (image_mono (Iio_subset_Iio (hβ ⟨n, rfl⟩))) (hα n))⟩

private theorem mem_closure_Iio_freeLevelMap {X : Type u} [TopologicalSpace X]
    (x : OmegaOne → X) (z : freeUnion x) :
    z.val ∈ closure (x '' Iio (freeLevelMap x z)) :=
  wellFounded_lt.min_mem {α : OmegaOne | z.val ∈ closure (x '' Iio α)} (mem_iUnion.mp z.property)

private theorem freeLevelMap_le_iff {X : Type u} [TopologicalSpace X]
    (x : OmegaOne → X) (z : freeUnion x) (α : OmegaOne) :
    freeLevelMap x z ≤ α ↔ z.val ∈ closure (x '' Iio α) :=
  ⟨fun h ↦ closure_mono (image_mono (Iio_subset_Iio h)) (mem_closure_Iio_freeLevelMap x z),
    fun h ↦ le_of_not_gt
      (wellFounded_lt.not_lt_min {β : OmegaOne | z.val ∈ closure (x '' Iio β)} h)⟩

private theorem continuous_freeLevelMap {X : Type u} [TopologicalSpace X]
    {x : OmegaOne → X} (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α))) :
    Continuous (freeLevelMap x) := by
  have hL_eq (α : OmegaOne) :
      closure (range x) = closure (x '' Iio α) ∪ closure (x '' Ici α) := by
    rw [← closure_union, ← image_union, Iio_union_Ici, image_univ]
  have hiff {α : OmegaOne} {z : X} (hz : z ∈ closure (range x)) :
      z ∈ closure (x '' Iio α) ↔ z ∉ closure (x '' Ici α) :=
    ⟨fun h1 h2 ↦ disjoint_left.mp (hfree α) h1 h2,
      fun hnot ↦
        (hL_eq α ▸ hz : z ∈ closure (x '' Iio α) ∪ closure (x '' Ici α)).resolve_right hnot⟩
  rw [OrderTopology.continuous_iff]
  intro α
  constructor
  · have heq : freeLevelMap x ⁻¹' Ioi α = Subtype.val ⁻¹' (closure (x '' Iio α))ᶜ := by
      ext z
      simp only [mem_preimage, mem_Ioi, mem_compl_iff, ← freeLevelMap_le_iff x z α, not_le]
    rw [heq]
    exact isClosed_closure.isOpen_compl.preimage continuous_subtypeVal
  · have heq : freeLevelMap x ⁻¹' Iio α =
        Subtype.val ⁻¹' (⋃ β ∈ Iio α, (closure (x '' Ici β))ᶜ) := by
      ext z
      simp only [mem_preimage, mem_Iio, mem_iUnion₂, mem_compl_iff]
      constructor
      · intro hlt
        exact ⟨freeLevelMap x z, hlt,
          (hiff (freeUnion_subset_closure_range x z.property)).mp
            (mem_closure_Iio_freeLevelMap x z)⟩
      · rintro ⟨β, hβα, hznotR⟩
        have hzL : z.val ∈ closure (x '' Iio β) :=
          (hiff (freeUnion_subset_closure_range x z.property)).mpr hznotR
        exact ((freeLevelMap_le_iff x z β).mpr hzL).trans_lt hβα
    rw [heq]
    exact (isOpen_biUnion fun _ _ ↦ isClosed_closure.isOpen_compl).preimage continuous_subtypeVal

private theorem isClosed_image_freeLevelMap {X : Type u} [TopologicalSpace X] [SeqCompactSpace X]
    {x : OmegaOne → X} (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {D : Set (freeUnion x)} (hD : IsClosed D) : IsClosed (freeLevelMap x '' D) := by
  refine IsSeqClosed.isClosed fun u l hu hlim ↦ ?_
  choose z hzD hzπ using hu
  obtain ⟨w, -, φ, hφ, hwlim⟩ :=
    SeqCompactSpace.isSeqCompact_univ (x := fun n ↦ (z n).val) (fun _ ↦ mem_univ _)
  have hwM : w ∈ freeUnion x := isSeqClosed_freeUnion x (fun k ↦ (z (φ k)).property) hwlim
  have hwlimM : Tendsto (fun k ↦ z (φ k)) atTop (𝓝 ⟨w, hwM⟩) := tendsto_subtype_rng.mpr hwlim
  have hwD : ⟨w, hwM⟩ ∈ D := hD.mem_of_tendsto hwlimM (Eventually.of_forall fun k ↦ hzD (φ k))
  have hπlim : Tendsto (fun k ↦ freeLevelMap x (z (φ k))) atTop (𝓝 (freeLevelMap x ⟨w, hwM⟩)) :=
    ((continuous_freeLevelMap hfree).tendsto _).comp hwlimM
  have hulim : Tendsto (fun k ↦ freeLevelMap x (z (φ k))) atTop (𝓝 l) :=
    (hlim.comp (tendsto_atTop_mono hφ.id_le tendsto_id)).congr fun k ↦ (hzπ (φ k)).symm
  exact ⟨⟨w, hwM⟩, hwD, tendsto_nhds_unique hπlim hulim⟩

private theorem freeLevelMap_apply_x {X : Type u} [TopologicalSpace X]
    {x : OmegaOne → X} (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    (α : OmegaOne) : ∃ hx : x α ∈ freeUnion x, freeLevelMap x ⟨x α, hx⟩ = Order.succ α := by
  have hxL : x α ∈ closure (x '' Iio (Order.succ α)) := subset_closure ⟨α, Order.lt_succ α, rfl⟩
  have hxM : x α ∈ freeUnion x := mem_iUnion.mpr ⟨Order.succ α, hxL⟩
  refine ⟨hxM, le_antisymm ((freeLevelMap_le_iff x ⟨x α, hxM⟩ (Order.succ α)).mpr hxL) ?_⟩
  apply Order.succ_le_of_lt
  by_contra hle
  have hxLα : x α ∈ closure (x '' Iio α) := (freeLevelMap_le_iff x ⟨x α, hxM⟩ α).mp (not_lt.mp hle)
  have hxRα : x α ∈ closure (x '' Ici α) := subset_closure ⟨α, Set.mem_Ici.mpr le_rfl, rfl⟩
  exact disjoint_left.mp (hfree α) hxLα hxRα

private theorem zero_mem_staySet {X : Type u} {H' : ℝ × X → X} {L : Set X} {z : X}
    (hH'_0 : ∀ w, H' (0, w) = w) (hzL : z ∈ L) : (0 : ℝ) ∈ staySet H' L z :=
  ⟨⟨le_rfl, zero_le_one⟩, fun s hs ↦ by
    have hs0 : s = 0 := le_antisymm hs.2 hs.1
    rw [hs0, hH'_0]
    exact hzL⟩

private theorem stayTime_mem_Icc {X : Type u} {H' : ℝ × X → X} {L : Set X} {z : X}
    (hH'_0 : ∀ w, H' (0, w) = w) (hzL : z ∈ L) : stayTime H' L z ∈ Icc (0 : ℝ) 1 :=
  ⟨le_csSup ⟨1, fun _ ht ↦ ht.1.2⟩ (zero_mem_staySet hH'_0 hzL),
    csSup_le ⟨0, zero_mem_staySet hH'_0 hzL⟩ fun _ ht ↦ ht.1.2⟩

private theorem stayTime_stay {X : Type u} [TopologicalSpace X]
    {H' : ℝ × X → X} (hH'_cont : Continuous H') (hH'_0 : ∀ w, H' (0, w) = w)
    {L : Set X} (hLcl : IsClosed L) {z : X} (hzL : z ∈ L) :
    ∀ s ∈ Icc (0 : ℝ) (stayTime H' L z), H' (s, z) ∈ L := by
  have h0 := zero_mem_staySet hH'_0 hzL
  have hmem := stayTime_mem_Icc hH'_0 hzL
  have hlt : ∀ s : ℝ, 0 ≤ s → s < stayTime H' L z → H' (s, z) ∈ L := by
    intro s hs0 hsr
    obtain ⟨t, ht, hst⟩ := exists_lt_of_lt_csSup ⟨0, h0⟩ hsr
    exact ht.2 s ⟨hs0, hst.le⟩
  intro s hs
  rcases hs.2.eq_or_lt with rfl | hsr
  · rcases hmem.1.eq_or_lt with h0eq | hrpos
    · rw [← h0eq, hH'_0]
      exact hzL
    · let u : ℕ → ℝ := fun n ↦ max 0 (stayTime H' L z - (1 : ℝ) / ((n : ℝ) + 1))
      have hu_lt (n : ℕ) : u n < stayTime H' L z :=
        max_lt hrpos (sub_lt_self (stayTime H' L z) (by positivity))
      have hu_nonneg (n : ℕ) : 0 ≤ u n := le_max_left _ _
      have hsub_lim :
          Tendsto (fun n : ℕ ↦ stayTime H' L z - (1 : ℝ) / ((n : ℝ) + 1)) atTop
            (𝓝 (stayTime H' L z)) := by
        simpa only [sub_zero] using
          (tendsto_const_nhds (x := stayTime H' L z)).sub tendsto_one_div_add_atTop_nhds_zero_nat
      have hu_lim : Tendsto u atTop (𝓝 (stayTime H' L z)) :=
        tendsto_of_tendsto_of_tendsto_of_le_of_le hsub_lim tendsto_const_nhds
          (fun n ↦ le_max_right _ _) (fun n ↦ (hu_lt n).le)
      have hH_lim :
          Tendsto (fun n ↦ H' (u n, z)) atTop (𝓝 (H' (stayTime H' L z, z))) :=
        (hH'_cont.tendsto (stayTime H' L z, z)).comp (hu_lim.prodMk_nhds tendsto_const_nhds)
      exact hLcl.mem_of_tendsto hH_lim
        (Eventually.of_forall fun n ↦ hlt (u n) (hu_nonneg n) (hu_lt n))
  · exact hlt s hs.1 hsr

private theorem stayTime_lt_one_of_sep {X : Type u} [TopologicalSpace X]
    {x : OmegaOne → X} (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {H' : ℝ × X → X} (hH'_cont : Continuous H') (hH'_0 : ∀ w, H' (0, w) = w)
    {x₀ : X} (hH'_1 : ∀ w, H' (1, w) = x₀) {z : freeUnion x}
    (hsep : ∃ γ : OmegaOne,
      (z.val ∈ closure (x '' Iio γ) ∧ x₀ ∉ closure (x '' Iio γ)) ∨
      (z.val ∉ closure (x '' Iio γ) ∧ x₀ ∈ closure (x '' Iio γ))) :
    stayTime H' (closure (range x)) z.val < 1 := by
  have hzL : z.val ∈ closure (range x) := freeUnion_subset_closure_range x z.property
  by_contra hge
  have hr1 : stayTime H' (closure (range x)) z.val = 1 :=
    le_antisymm (stayTime_mem_Icc hH'_0 hzL).2 (not_lt.mp hge)
  let pathSet : Set X := (fun s : ℝ ↦ H' (s, z.val)) '' Icc (0 : ℝ) 1
  have hpc : IsPreconnected pathSet :=
    isPreconnected_Icc.image _
      (hH'_cont.comp (continuous_id.prodMk continuous_const)).continuousOn
  have hpL : pathSet ⊆ closure (range x) := by
    rintro _ ⟨s, hs, rfl⟩
    exact stayTime_stay hH'_cont hH'_0 isClosed_closure hzL s ⟨hs.1, hs.2.trans_eq hr1.symm⟩
  have hz_in : z.val ∈ pathSet := ⟨0, ⟨le_rfl, zero_le_one⟩, hH'_0 z.val⟩
  have hx₀_in : x₀ ∈ pathSet := ⟨1, ⟨zero_le_one, le_rfl⟩, hH'_1 z.val⟩
  obtain ⟨γ, ⟨hzG, hx₀nG⟩ | ⟨hznG, hx₀G⟩⟩ := hsep
  · exact hx₀nG ((freeSeq_connected_side hfree hpc hpL γ hz_in hx₀_in).mp hzG)
  · exact hznG ((freeSeq_connected_side hfree hpc hpL γ hz_in hx₀_in).mpr hx₀G)

private theorem stayTime_same_level {X : Type u} [TopologicalSpace X]
    {x : OmegaOne → X} (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {H' : ℝ × X → X} (hH'_cont : Continuous H') (hH'_0 : ∀ w, H' (0, w) = w)
    (z : freeUnion x) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) (stayTime H' (closure (range x)) z.val)) :
    ∃ hM : H' (t, z.val) ∈ freeUnion x,
      freeLevelMap x ⟨H' (t, z.val), hM⟩ = freeLevelMap x z := by
  have hzL : z.val ∈ closure (range x) := freeUnion_subset_closure_range x z.property
  let pathSet : Set X :=
    (fun s : ℝ ↦ H' (s, z.val)) '' Icc (0 : ℝ) (stayTime H' (closure (range x)) z.val)
  have hpc : IsPreconnected pathSet :=
    isPreconnected_Icc.image _
      (hH'_cont.comp (continuous_id.prodMk continuous_const)).continuousOn
  have hpL : pathSet ⊆ closure (range x) := by
    rintro _ ⟨s, hs, rfl⟩
    exact stayTime_stay hH'_cont hH'_0 isClosed_closure hzL s hs
  have hz_in : z.val ∈ pathSet := ⟨0, ⟨le_rfl, (stayTime_mem_Icc hH'_0 hzL).1⟩, hH'_0 z.val⟩
  have ht_in : H' (t, z.val) ∈ pathSet := ⟨t, ht, rfl⟩
  have hiff (α : OmegaOne) : H' (t, z.val) ∈ closure (x '' Iio α) ↔ z.val ∈ closure (x '' Iio α) :=
    (freeSeq_connected_side hfree hpc hpL α hz_in ht_in).symm
  have hM : H' (t, z.val) ∈ freeUnion x :=
    mem_iUnion.mpr ⟨freeLevelMap x z,
      (hiff (freeLevelMap x z)).mpr (mem_closure_Iio_freeLevelMap x z)⟩
  refine ⟨hM, le_antisymm ?_ ?_⟩
  · exact (freeLevelMap_le_iff x ⟨H' (t, z.val), hM⟩ (freeLevelMap x z)).mpr
      ((hiff (freeLevelMap x z)).mpr (mem_closure_Iio_freeLevelMap x z))
  · exact (freeLevelMap_le_iff x z (freeLevelMap x ⟨H' (t, z.val), hM⟩)).mpr
      ((hiff _).mp (mem_closure_Iio_freeLevelMap x ⟨H' (t, z.val), hM⟩))

private theorem stayTime_escape {X : Type u} [TopologicalSpace X]
    {H' : ℝ × X → X} (hH'_cont : Continuous H') (hH'_0 : ∀ w, H' (0, w) = w)
    {L : Set X} (hLcl : IsClosed L) {z : X} (hzL : z ∈ L)
    (hlt : stayTime H' L z < 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ t : ℝ, stayTime H' L z < t ∧ t < min 1 (stayTime H' L z + ε) ∧ H' (t, z) ∉ L := by
  by_contra hall
  have hlt_min : stayTime H' L z < min 1 (stayTime H' L z + ε) :=
    lt_min hlt (lt_add_of_pos_right (stayTime H' L z) hε)
  let t₁ : ℝ := (stayTime H' L z + min 1 (stayTime H' L z + ε)) / 2
  have hrt₁ : stayTime H' L z < t₁ := by dsimp only [t₁]; linarith
  have ht₁_lt : t₁ < min 1 (stayTime H' L z + ε) := by dsimp only [t₁]; linarith
  have ht₁_le1 : t₁ ≤ 1 := ht₁_lt.le.trans (min_le_left _ _)
  have ht₁_nn : 0 ≤ t₁ := (stayTime_mem_Icc hH'_0 hzL).1.trans hrt₁.le
  have ht₁_good : t₁ ∈ staySet H' L z := by
    refine ⟨⟨ht₁_nn, ht₁_le1⟩, fun s hs ↦ ?_⟩
    rcases le_or_gt s (stayTime H' L z) with hle | hgt
    · exact stayTime_stay hH'_cont hH'_0 hLcl hzL s ⟨hs.1, hle⟩
    · by_contra hnotL
      exact hall ⟨s, hgt, lt_of_le_of_lt hs.2 ht₁_lt, hnotL⟩
  exact not_le_of_gt hrt₁ (le_csSup ⟨1, fun _ ht ↦ ht.1.2⟩ ht₁_good)

private theorem isClosed_stayTime_ge {X : Type u} [TopologicalSpace X]
    {H' : ℝ × X → X} (hH'_cont : Continuous H') (hH'_0 : ∀ w, H' (0, w) = w)
    {x : OmegaOne → X} {M' : Set (freeUnion x)} (hM'_cl : IsClosed M')
    {q : ℝ} (hqI : q ∈ Icc (0 : ℝ) 1) :
    IsClosed {z : freeUnion x | z ∈ M' ∧ q ≤ stayTime H' (closure (range x)) z.val} := by
  have hDeq :
      {z : freeUnion x | z ∈ M' ∧ q ≤ stayTime H' (closure (range x)) z.val} =
        M' ∩ ⋂ s ∈ Icc (0 : ℝ) q, {z : freeUnion x | H' (s, z.val) ∈ closure (range x)} := by
    ext z
    simp only [mem_ofPred_eq, mem_inter_iff, mem_iInter]
    constructor
    · rintro ⟨hzM', hqr⟩
      refine ⟨hzM', fun s hs ↦ ?_⟩
      exact stayTime_stay hH'_cont hH'_0 isClosed_closure
        (freeUnion_subset_closure_range x z.property) s ⟨hs.1, hs.2.trans hqr⟩
    · rintro ⟨hzM', hstay⟩
      exact ⟨hzM', le_csSup ⟨1, fun _ ht ↦ ht.1.2⟩ ⟨hqI, hstay⟩⟩
  rw [hDeq]
  exact hM'_cl.inter (isClosed_biInter fun s _ ↦
    isClosed_closure.preimage (hH'_cont.comp (continuous_const.prodMk continuous_subtypeVal)))

private theorem omegaOne_club_limits_and_isolated
    {C : Set OmegaOne} (hCcl : IsClosed C) (hCunb : ¬ BddAbove C) (βStar : OmegaOne) :
    let C_club : Set OmegaOne := C ∩ Ioi βStar
    let F_C : Set OmegaOne := {l ∈ C_club | ∀ γ < l, ∃ α ∈ C_club, γ < α ∧ α < l}
    IsClosed F_C ∧ ¬ BddAbove F_C ∧ ¬ BddAbove (C_club \ F_C) := by
  let C_club : Set OmegaOne := C ∩ Ioi βStar
  let F_C : Set OmegaOne := {l ∈ C_club | ∀ γ < l, ∃ α ∈ C_club, γ < α ∧ α < l}
  have hIoi_closed : IsClosed (Ioi βStar) := by
    rw [← compl_Iic]
    exact (OmegaOne.isOpen_Iic βStar).isClosed_compl
  have hCclub_closed : IsClosed C_club := hCcl.inter hIoi_closed
  have hFC_closed : IsClosed F_C := by
    refine IsSeqClosed.isClosed fun u l hu hlim ↦ ?_
    refine ⟨hCclub_closed.mem_of_tendsto hlim (Eventually.of_forall fun n ↦ (hu n).1), ?_⟩
    intro γ hγl
    have h1 : ∀ᶠ n in atTop, γ < u n := hlim (isOpen_Ioi.mem_nhds hγl)
    have h2 : ∀ᶠ n in atTop, u n ≤ l :=
      hlim ((OmegaOne.isOpen_Iic l).mem_nhds (mem_Iic.mpr le_rfl))
    obtain ⟨n, hγun, hunl⟩ := (h1.and h2).exists
    rcases hunl.eq_or_lt with heq | hlt
    · obtain ⟨α, hαC, hγα, hαun⟩ := (hu n).2 γ (heq.symm ▸ hγl)
      exact ⟨α, hαC, hγα, heq ▸ hαun⟩
    · exact ⟨u n, (hu n).1, hγun, hlt⟩
  have hFC_unb : ¬ BddAbove F_C := by
    rw [not_bddAbove_iff]
    intro γ₀
    choose next hnext_mem hnext_gt using not_bddAbove_iff.mp hCunb
    let a : ℕ → OmegaOne := Nat.rec (next (max γ₀ βStar)) (fun _ prev ↦ next prev)
    have ha_lt : ∀ n, a n < a (n + 1) := fun n ↦ hnext_gt (a n)
    have ha_mono : StrictMono a := strictMono_nat_of_lt_succ ha_lt
    have ha_club : ∀ n, a n ∈ C_club := by
      intro n
      induction n with
      | zero =>
        exact ⟨hnext_mem (max γ₀ βStar),
          (le_max_right γ₀ βStar).trans_lt (hnext_gt (max γ₀ βStar))⟩
      | succ k ih => exact ⟨hnext_mem (a k), ih.2.trans (ha_lt k)⟩
    have hbdd : BddAbove (range a) := OmegaOne.bddAbove_of_countable (countable_range a)
    let l : OmegaOne := ⨆ n, a n
    have hlim : Tendsto a atTop (𝓝 l) := tendsto_atTop_ciSup ha_mono.monotone hbdd
    have hl_club : l ∈ C_club := hCclub_closed.mem_of_tendsto hlim (Eventually.of_forall ha_club)
    have hl_lim : ∀ γ < l, ∃ α ∈ C_club, γ < α ∧ α < l := by
      intro γ hγl
      have hex : ∃ n : ℕ, γ < a n :=
        Classical.byContradiction fun hall ↦
          not_le_of_gt hγl (ciSup_le fun n ↦ le_of_not_gt fun hn ↦ hall ⟨n, hn⟩)
      obtain ⟨n, hn⟩ := hex
      exact ⟨a n, ha_club n, hn, (ha_lt n).trans_le (le_ciSup hbdd (n + 1))⟩
    exact ⟨l, ⟨hl_club, hl_lim⟩,
      ((le_max_left γ₀ βStar).trans_lt (hnext_gt (max γ₀ βStar))).trans_le (le_ciSup hbdd 0)⟩
  have hSC_unb : ¬ BddAbove (C_club \ F_C) := by
    rw [not_bddAbove_iff]
    intro γ₀
    have hCclub_unb : ¬ BddAbove C_club := fun hbdd ↦ hFC_unb (hbdd.mono fun _ h ↦ h.1)
    have hne : {α : OmegaOne | α ∈ C_club ∧ γ₀ < α}.Nonempty := by
      obtain ⟨α, hαC, hγα⟩ := not_bddAbove_iff.mp hCclub_unb γ₀
      exact ⟨α, hαC, hγα⟩
    let α : OmegaOne := wellFounded_lt.min {α : OmegaOne | α ∈ C_club ∧ γ₀ < α} hne
    have hα_mem : α ∈ C_club ∧ γ₀ < α :=
      wellFounded_lt.min_mem {α : OmegaOne | α ∈ C_club ∧ γ₀ < α} hne
    have hα_notFC : α ∉ F_C := by
      intro hαFC
      obtain ⟨δ, hδC, hγδ, hδα⟩ := hαFC.2 γ₀ hα_mem.2
      exact wellFounded_lt.not_lt_min {α : OmegaOne | α ∈ C_club ∧ γ₀ < α}
        (show δ ∈ {α : OmegaOne | α ∈ C_club ∧ γ₀ < α} from ⟨hδC, hγδ⟩) hδα
    exact ⟨α, ⟨hα_mem.1, hα_notFC⟩, hα_mem.2⟩
  exact ⟨hFC_closed, hFC_unb, hSC_unb⟩

private theorem exists_band_avoiding_pt {X : Type u} [TopologicalSpace X]
    [SeqCompactSpace X] [RegularSpace X] {H' : ℝ × X → X} (hH'_cont : Continuous H')
    {qStar : ℝ} {Y P_F : Set X} (hYcl : IsClosed Y) (hH'Y : ∀ y ∈ Y, H' (qStar, y) ∈ closure P_F)
    {pt : X} (hpt : pt ∉ closure P_F) :
    ∃ n : ℕ, pt ∉ closure (H' '' (Icc qStar (qStar + (1 : ℝ) / ((n : ℝ) + 1)) ×ˢ Y)) := by
  obtain ⟨W, hWnhds, hWcl, hWsub⟩ :=
    exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hpt)
  have hdisj_ex :
      ∃ n : ℕ, Disjoint (H' '' (Icc qStar (qStar + (1 : ℝ) / ((n : ℝ) + 1)) ×ˢ Y)) W := by
    by_contra hnot
    have hmeet (n : ℕ) : ∃ ty : ℝ × X,
        ty.fst ∈ Icc qStar (qStar + (1 : ℝ) / ((n : ℝ) + 1)) ∧ ty.snd ∈ Y ∧ H' ty ∈ W := by
      have hnd : ¬ Disjoint (H' '' (Icc qStar (qStar + (1 : ℝ) / ((n : ℝ) + 1)) ×ˢ Y)) W :=
        fun hd ↦ hnot ⟨n, hd⟩
      rw [Set.not_disjoint_iff] at hnd
      obtain ⟨_, ⟨ty, ⟨ht, hy⟩, rfl⟩, hW⟩ := hnd
      exact ⟨ty, ht, hy, hW⟩
    choose ty ht hy hW using hmeet
    obtain ⟨yStar, -, φ, hφ, hylim⟩ :=
      SeqCompactSpace.isSeqCompact_univ (x := fun n ↦ (ty n).snd) (fun _ ↦ mem_univ _)
    have hyStarY : yStar ∈ Y := hYcl.mem_of_tendsto hylim (Eventually.of_forall fun k ↦ hy (φ k))
    have hφ_top : Tendsto φ atTop atTop := tendsto_atTop_mono hφ.id_le tendsto_id
    have hdiv_lim : Tendsto (fun k : ℕ ↦ (1 : ℝ) / ((φ k : ℝ) + 1)) atTop (𝓝 0) :=
      tendsto_one_div_add_atTop_nhds_zero_nat.comp hφ_top
    have hadd_lim : Tendsto (fun k : ℕ ↦ qStar + (1 : ℝ) / ((φ k : ℝ) + 1)) atTop (𝓝 qStar) := by
      have h := (tendsto_const_nhds (x := qStar)).add hdiv_lim
      rw [add_zero] at h
      exact h
    have htlim : Tendsto (fun k ↦ (ty (φ k)).fst) atTop (𝓝 qStar) :=
      tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hadd_lim
        (fun k ↦ (ht (φ k)).1) (fun k ↦ (ht (φ k)).2)
    have hHlim : Tendsto (fun k ↦ H' (ty (φ k))) atTop (𝓝 (H' (qStar, yStar))) :=
      (hH'_cont.tendsto (qStar, yStar)).comp (htlim.prodMk_nhds hylim)
    have hWmem : H' (qStar, yStar) ∈ W :=
      hWcl.mem_of_tendsto hHlim (Eventually.of_forall fun k ↦ hW (φ k))
    exact hWsub hWmem (hH'Y yStar hyStarY)
  obtain ⟨n, hdisj⟩ := hdisj_ex
  refine ⟨n, fun hpE ↦ ?_⟩
  obtain ⟨z, hzW, hzH⟩ := mem_closure_iff_nhds.mp hpE W hWnhds
  exact disjoint_left.mp hdisj hzH hzW

private theorem exists_critical_stayTime_club {X : Type u} [TopologicalSpace X] [SeqCompactSpace X]
    {x : OmegaOne → X} (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {H' : ℝ × X → X} (hH'_cont : Continuous H') (hH'_0 : ∀ w, H' (0, w) = w)
    {x₀ : X} (hH'_1 : ∀ w, H' (1, w) = x₀) {α₀ : OmegaOne}
    (hsep_x₀ : ∀ z : freeUnion x, z.val ∈ closure (x '' Ici α₀) →
      ∃ γ : OmegaOne,
        (z.val ∈ closure (x '' Iio γ) ∧ x₀ ∉ closure (x '' Iio γ)) ∨
        (z.val ∉ closure (x '' Iio γ) ∧ x₀ ∈ closure (x '' Iio γ))) :
    let M' : Set (freeUnion x) := Subtype.val ⁻¹' closure (x '' Ici α₀)
    let D (q : ℝ) : Set (freeUnion x) :=
      {z : freeUnion x | z ∈ M' ∧ q ≤ stayTime H' (closure (range x)) z.val}
    ∃ (qStar : ℝ) (βStar : OmegaOne), qStar ∈ Icc (0 : ℝ) 1 ∧ qStar < 1 ∧
      (∀ z : freeUnion x, z ∈ M' → βStar < freeLevelMap x z →
        stayTime H' (closure (range x)) z.val ≤ qStar) ∧
      let C_club : Set OmegaOne := freeLevelMap x '' D qStar ∩ Ioi βStar
      let F_C : Set OmegaOne := {l ∈ C_club | ∀ γ < l, ∃ α ∈ C_club, γ < α ∧ α < l}
      IsClosed F_C ∧ ¬ BddAbove F_C ∧ ¬ BddAbove (C_club \ F_C) := by
  let M' : Set (freeUnion x) := Subtype.val ⁻¹' closure (x '' Ici α₀)
  have hM'_closed : IsClosed M' := isClosed_closure.preimage continuous_subtypeVal
  let D (q : ℝ) : Set (freeUnion x) :=
    {z : freeUnion x | z ∈ M' ∧ q ≤ stayTime H' (closure (range x)) z.val}
  let C (q : ℝ) : Set OmegaOne := freeLevelMap x '' D q
  have hD_closed {q : ℝ} (hqI : q ∈ Icc (0 : ℝ) 1) : IsClosed (D q) :=
    isClosed_stayTime_ge hH'_cont hH'_0 hM'_closed hqI
  have hC_closed {q : ℝ} (hqI : q ∈ Icc (0 : ℝ) 1) : IsClosed (C q) :=
    isClosed_image_freeLevelMap hfree (hD_closed hqI)
  have hC0_unb : ¬ BddAbove (C 0) := by
    rw [not_bddAbove_iff]
    intro β
    let α : OmegaOne := max α₀ β
    obtain ⟨hxM, hπα⟩ := freeLevelMap_apply_x hfree α
    have hxM' : (⟨x α, hxM⟩ : freeUnion x) ∈ M' := subset_closure ⟨α, le_max_left α₀ β, rfl⟩
    refine ⟨Order.succ α,
      ⟨⟨x α, hxM⟩, ⟨hxM', (stayTime_mem_Icc hH'_0 (freeUnion_subset_closure_range x hxM)).1⟩, hπα⟩,
      (le_max_right α₀ β).trans_lt (Order.lt_succ α)⟩
  let Q : Set ℝ := {q : ℝ | q ∈ Icc (0 : ℝ) 1 ∧ ¬ BddAbove (C q)}
  have h0Q : (0 : ℝ) ∈ Q := ⟨⟨le_rfl, zero_le_one⟩, hC0_unb⟩
  have hQ_bdd : BddAbove Q := ⟨1, fun _ hq ↦ hq.1.2⟩
  let qStar : ℝ := sSup Q
  have hqStar_I : qStar ∈ Icc (0 : ℝ) 1 :=
    ⟨le_csSup hQ_bdd h0Q, csSup_le ⟨0, h0Q⟩ fun _ hq ↦ hq.1.2⟩
  have hCqStar_unb : ¬ BddAbove (C qStar) := by
    rcases hqStar_I.1.eq_or_lt with hq0 | _
    · rw [← hq0]
      exact hC0_unb
    · let p : ℕ → ℝ := fun n ↦ max 0 (qStar - (1 : ℝ) / ((n : ℝ) + 1))
      have hp_I (n : ℕ) : p n ∈ Icc (0 : ℝ) 1 :=
        ⟨le_max_left _ _, max_le zero_le_one ((sub_le_self qStar (by positivity)).trans hqStar_I.2)⟩
      have hp_mono : Monotone p := by
        intro m n hmn
        have hdiv : (1 : ℝ) / ((n : ℝ) + 1) ≤ (1 : ℝ) / ((m : ℝ) + 1) :=
          one_div_le_one_div_of_le (by positivity) (add_le_add (Nat.cast_le.mpr hmn) le_rfl)
        exact max_le_max le_rfl (by linarith)
      have hp_unb (n : ℕ) : ¬ BddAbove (C (p n)) := by
        have hlt : qStar - (1 : ℝ) / ((n : ℝ) + 1) < qStar := sub_lt_self qStar (by positivity)
        obtain ⟨q', hq'Q, hlt'⟩ := exists_lt_of_lt_csSup ⟨0, h0Q⟩ hlt
        have hp_le : p n ≤ q' := max_le hq'Q.1.1 hlt'.le
        intro hbdd
        apply hq'Q.2
        refine hbdd.mono ?_
        rintro _ ⟨z, ⟨hzM', hqr⟩, rfl⟩
        exact ⟨z, ⟨hzM', hp_le.trans hqr⟩, rfl⟩
      have hinter_unb := omegaOne_inter_clubs_not_bddAbove (fun n ↦ C (p n))
        (fun n ↦ hC_closed (hp_I n)) hp_unb
      intro hbdd
      apply hinter_unb
      refine hbdd.mono ?_
      intro α hα
      have hαn : ∀ n, ∃ z : freeUnion x, z ∈ D (p n) ∧ freeLevelMap x z = α :=
        fun n ↦ mem_iInter.mp hα n
      choose z hzD hzπ using hαn
      obtain ⟨w, -, φ, hφ, hwlim⟩ :=
        SeqCompactSpace.isSeqCompact_univ (x := fun n ↦ (z n).val) (fun _ ↦ mem_univ _)
      have hwM : w ∈ freeUnion x := isSeqClosed_freeUnion x (fun k ↦ (z (φ k)).property) hwlim
      let wM : freeUnion x := ⟨w, hwM⟩
      have hwlimM : Tendsto (fun k ↦ z (φ k)) atTop (𝓝 wM) := tendsto_subtype_rng.mpr hwlim
      have hwπ : freeLevelMap x wM = α := by
        have h1 : Tendsto (fun k ↦ freeLevelMap x (z (φ k))) atTop (𝓝 (freeLevelMap x wM)) :=
          ((continuous_freeLevelMap hfree).tendsto wM).comp hwlimM
        have h2 : Tendsto (fun k ↦ freeLevelMap x (z (φ k))) atTop (𝓝 α) :=
          tendsto_const_nhds.congr fun k ↦ (hzπ (φ k)).symm
        exact tendsto_nhds_unique h1 h2
      have hwD_pm (m : ℕ) : wM ∈ D (p m) := by
        refine (hD_closed (hp_I m)).mem_of_tendsto hwlimM ?_
        filter_upwards [eventually_ge_atTop m] with k hk
        exact ⟨(hzD (φ k)).1, (hp_mono (le_trans hk (hφ.id_le k))).trans (hzD (φ k)).2⟩
      have hqr : qStar ≤ stayTime H' (closure (range x)) wM.val := by
        by_contra hlt
        obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.mpr (not_le.mp hlt))
        have hpm_le : p m ≤ stayTime H' (closure (range x)) wM.val := (hwD_pm m).2
        have hsub_le : qStar - (1 : ℝ) / ((m : ℝ) + 1) ≤ p m := le_max_right _ _
        linarith
      exact ⟨wM, ⟨(hwD_pm 0).1, hqr⟩, hwπ⟩
  have hqStar_lt_one : qStar < 1 := by
    obtain ⟨-, ⟨z, hzD, -⟩, -⟩ := not_bddAbove_iff.mp hCqStar_unb (⊥ : OmegaOne)
    exact lt_of_le_of_lt hzD.2 (stayTime_lt_one_of_sep hfree hH'_cont hH'_0 hH'_1 (hsep_x₀ z hzD.1))
  have htbdd (n : ℕ) : BddAbove (C (min 1 (qStar + (1 : ℝ) / ((n : ℝ) + 1)))) := by
    by_contra hunb
    let tn : ℝ := min 1 (qStar + (1 : ℝ) / ((n : ℝ) + 1))
    have htn_gt : qStar < tn := lt_min hqStar_lt_one (lt_add_of_pos_right qStar (by positivity))
    have htn_I : tn ∈ Icc (0 : ℝ) 1 := ⟨hqStar_I.1.trans htn_gt.le, min_le_left _ _⟩
    exact not_le_of_gt htn_gt (le_csSup hQ_bdd ⟨htn_I, hunb⟩)
  choose b hb using htbdd
  obtain ⟨βStar, hβStar_ub⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  have hβStar : ∀ z : freeUnion x, z ∈ M' → βStar < freeLevelMap x z →
      stayTime H' (closure (range x)) z.val ≤ qStar := by
    intro z hzM' hπgt
    by_contra hgt
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr (not_le.mp hgt))
    have htn_le : min 1 (qStar + (1 : ℝ) / ((n : ℝ) + 1)) ≤
        stayTime H' (closure (range x)) z.val := (min_le_right _ _).trans (by linarith)
    have hmem : freeLevelMap x z ∈ C (min 1 (qStar + (1 : ℝ) / ((n : ℝ) + 1))) :=
      ⟨z, ⟨hzM', htn_le⟩, rfl⟩
    exact not_le_of_gt hπgt ((hb n hmem).trans (hβStar_ub ⟨n, rfl⟩))
  obtain ⟨hFC_closed, hFC_unb, hSC_unb⟩ :=
    omegaOne_club_limits_and_isolated (hC_closed hqStar_I) hCqStar_unb βStar
  exact ⟨qStar, βStar, hqStar_I, hqStar_lt_one, hβStar, hFC_closed, hFC_unb, hSC_unb⟩

private theorem countablyTight_of_contractible_completelyNormal_seqCompact_regular
    {X : Type u} [TopologicalSpace X] [ContractibleSpace X] [CompletelyNormalSpace X]
    [SeqCompactSpace X] [RegularSpace X] : CountablyTightSpace X := by
  classical
  by_contra hnt
  obtain ⟨x, hfree⟩ := exists_freeSeq_of_not_countablyTight_seq hnt
  let L : Set X := closure (range x)
  obtain ⟨x₀, ⟨H⟩⟩ := id_nullhomotopic X
  let H' : ℝ × X → X := fun p ↦ H (Set.projIcc (0 : ℝ) 1 zero_le_one p.fst, p.snd)
  have hH'_cont : Continuous H' :=
    H.continuous.comp ((continuous_projIcc.comp continuous_fst).prodMk continuous_snd)
  have hH'_0 (z : X) : H' (0, z) = z := by
    change H (Set.projIcc (0 : ℝ) 1 zero_le_one 0, z) = z
    rw [projIcc_eq_zero.mpr le_rfl]
    exact H.apply_zero z
  have hH'_1 (z : X) : H' (1, z) = x₀ := by
    change H (Set.projIcc (0 : ℝ) 1 zero_le_one 1, z) = x₀
    rw [projIcc_eq_one.mpr le_rfl]
    exact H.apply_one z
  have hsep_ex : ∃ α₀ : OmegaOne, ∀ z : freeUnion x, z.val ∈ closure (x '' Ici α₀) →
      ∃ γ : OmegaOne,
        (z.val ∈ closure (x '' Iio γ) ∧ x₀ ∉ closure (x '' Iio γ)) ∨
        (z.val ∉ closure (x '' Iio γ) ∧ x₀ ∈ closure (x '' Iio γ)) := by
    by_cases hx₀ : x₀ ∈ freeUnion x
    · refine ⟨freeLevelMap x ⟨x₀, hx₀⟩, fun z hzR ↦
        ⟨freeLevelMap x ⟨x₀, hx₀⟩, Or.inr ⟨?_, mem_closure_Iio_freeLevelMap x ⟨x₀, hx₀⟩⟩⟩⟩
      exact fun hzL ↦ disjoint_left.mp (hfree _) hzL hzR
    · refine ⟨(⊥ : OmegaOne), fun z _ ↦
        ⟨freeLevelMap x z, Or.inl ⟨mem_closure_Iio_freeLevelMap x z,
          fun hx₀L ↦ hx₀ (mem_iUnion.mpr ⟨freeLevelMap x z, hx₀L⟩)⟩⟩⟩
  obtain ⟨α₀, hsep_x₀⟩ := hsep_ex
  let M' : Set (freeUnion x) := Subtype.val ⁻¹' closure (x '' Ici α₀)
  have hM'_closed : IsClosed M' := isClosed_closure.preimage continuous_subtypeVal
  let D (q : ℝ) : Set (freeUnion x) :=
    {z : freeUnion x | z ∈ M' ∧ q ≤ stayTime H' L z.val}
  obtain ⟨qStar, βStar, hqStar_I, -, hβStar, hFC_closed, hFC_unb, hSC_unb⟩ :=
    exists_critical_stayTime_club hfree hH'_cont hH'_0 hH'_1 hsep_x₀
  let C_club : Set OmegaOne := freeLevelMap x '' D qStar ∩ Ioi βStar
  let F_C : Set OmegaOne := {l ∈ C_club | ∀ γ < l, ∃ α ∈ C_club, γ < α ∧ α < l}
  let S_C : Set OmegaOne := C_club \ F_C
  let K_F : Set X := Subtype.val '' {z : freeUnion x | z ∈ D qStar ∧ freeLevelMap x z ∈ F_C}
  let Y : Set X := closure K_F
  let P_F : Set X := Subtype.val '' (freeLevelMap x ⁻¹' F_C)
  have hH'qStar_Y : ∀ y ∈ Y, H' (qStar, y) ∈ closure P_F := by
    have hcl : IsClosed ((fun y : X ↦ H' (qStar, y)) ⁻¹' closure P_F) :=
      isClosed_closure.preimage (hH'_cont.comp (continuous_const.prodMk continuous_id))
    have hsub : K_F ⊆ (fun y : X ↦ H' (qStar, y)) ⁻¹' closure P_F := by
      rintro _ ⟨z, ⟨hzD, hzFC⟩, rfl⟩
      obtain ⟨hM, hπeq⟩ := stayTime_same_level hfree hH'_cont hH'_0 z ⟨hqStar_I.1, hzD.2⟩
      refine subset_closure ⟨⟨H' (qStar, z.val), hM⟩, ?_, rfl⟩
      change freeLevelMap x ⟨H' (qStar, z.val), hM⟩ ∈ F_C
      rw [hπeq]
      exact hzFC
    exact fun y hy ↦ closure_minimal hsub hcl hy
  have hw_ex : ∀ γ : S_C, ∃ z : freeUnion x, z ∈ D qStar ∧ freeLevelMap x z = γ.val :=
    fun γ ↦ γ.property.1.1
  choose w hwD hwπ using hw_ex
  let p (γ : S_C) : X := H' (qStar, (w γ).val)
  have hp_level (γ : S_C) : ∃ hM : p γ ∈ freeUnion x, freeLevelMap x ⟨p γ, hM⟩ = γ.val := by
    obtain ⟨hM, hπeq⟩ := stayTime_same_level hfree hH'_cont hH'_0 (w γ) ⟨hqStar_I.1, (hwD γ).2⟩
    exact ⟨hM, hπeq.trans (hwπ γ)⟩
  have hp_not_clPF (γ : S_C) : p γ ∉ closure P_F := by
    obtain ⟨hpM, hpπ⟩ := hp_level γ
    have hopenM : IsOpen (freeLevelMap x ⁻¹' F_Cᶜ) :=
      hFC_closed.isOpen_compl.preimage (continuous_freeLevelMap hfree)
    obtain ⟨O, hOo, hOeq⟩ := isOpen_induced_iff.mp hopenM
    have hpO : p γ ∈ O := by
      have : (⟨p γ, hpM⟩ : freeUnion x) ∈ Subtype.val ⁻¹' O := by
        rw [hOeq]
        change freeLevelMap x ⟨p γ, hpM⟩ ∉ F_C
        rw [hpπ]
        exact γ.property.2
      exact this
    intro hcl
    obtain ⟨z, hzO, ⟨m, hmFC, rfl⟩⟩ := mem_closure_iff.mp hcl O hOo hpO
    exact (hOeq ▸ (show m ∈ Subtype.val ⁻¹' O from hzO)) hmFC
  let E (n : ℕ) : Set X := closure (H' '' (Icc qStar (qStar + (1 : ℝ) / ((n : ℝ) + 1)) ×ˢ Y))
  have h_escape_E (γ : S_C) : ∃ n : ℕ, p γ ∉ E n :=
    exists_band_avoiding_pt hH'_cont isClosed_closure hH'qStar_Y (hp_not_clPF γ)
  have hN_ex : ∃ N : ℕ, ¬ BddAbove {γ : OmegaOne | ∃ h : γ ∈ S_C, p ⟨γ, h⟩ ∉ E N} := by
    by_contra hnot
    have hall : ∀ N : ℕ, BddAbove {γ : OmegaOne | ∃ h : γ ∈ S_C, p ⟨γ, h⟩ ∉ E N} :=
      fun N ↦ not_not.mp fun hunb ↦ hnot ⟨N, hunb⟩
    choose b hb using hall
    obtain ⟨bStar, hbStar⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
    apply hSC_unb
    refine ⟨bStar, fun γ hγ ↦ ?_⟩
    obtain ⟨n, hn⟩ := h_escape_E ⟨γ, hγ⟩
    exact (hb n ⟨hγ, hn⟩).trans (hbStar ⟨n, rfl⟩)
  obtain ⟨N, hB_unb⟩ := hN_ex
  let A_sep : Set X := E N \ L
  let B_sep : Set X := {z : X | ∃ γ : S_C, p γ ∉ E N ∧ z = p γ}
  have hdisj1 : Disjoint (closure A_sep) B_sep := by
    refine disjoint_left.mpr ?_
    rintro z hzA ⟨γ, hγnotE, rfl⟩
    exact hγnotE (closure_minimal sdiff_subset isClosed_closure hzA)
  have hdisj2 : Disjoint A_sep (closure B_sep) := by
    refine disjoint_left.mpr fun z hzA hzB ↦ ?_
    have hBL : B_sep ⊆ L := by
      rintro _ ⟨γ, -, rfl⟩
      exact freeUnion_subset_closure_range x (hp_level γ).1
    exact hzA.2 (closure_minimal hBL isClosed_closure hzB)
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal hdisj1 hdisj2)
  let G (m : ℕ) : Set (freeUnion x) :=
    {z : freeUnion x |
      ∃ t : ℝ, qStar < t ∧ t < min 1 (qStar + (1 : ℝ) / ((m : ℝ) + 1)) ∧ H' (t, z.val) ∈ U}
  have hGo (m : ℕ) : IsOpen (G m) := by
    have heq : G m = ⋃ t ∈ Ioo qStar (min 1 (qStar + (1 : ℝ) / ((m : ℝ) + 1))),
        {z : freeUnion x | H' (t, z.val) ∈ U} := by
      ext z
      simp only [G, mem_ofPred_eq, mem_iUnion₂, mem_Ioo]
      exact ⟨fun ⟨t, h1, h2, h3⟩ ↦ ⟨t, ⟨h1, h2⟩, h3⟩, fun ⟨t, ⟨h1, h2⟩, h3⟩ ↦ ⟨t, h1, h2, h3⟩⟩
    rw [heq]
    exact isOpen_biUnion fun t _ ↦
      hUo.preimage (hH'_cont.comp (continuous_const.prodMk continuous_subtypeVal))
  let W (m : ℕ) : Set OmegaOne := (freeLevelMap x '' (D qStar \ G m))ᶜ
  have hWo (m : ℕ) : IsOpen (W m) :=
    (isClosed_image_freeLevelMap hfree
      ((isClosed_stayTime_ge hH'_cont hH'_0 hM'_closed hqStar_I).inter
        (hGo m).isClosed_compl)).isOpen_compl
  have hFW (k : ℕ) : F_C ⊆ W (N + k) := by
    intro l hlFC hlnotW
    obtain ⟨z, ⟨hzD, hznotG⟩, hzπ⟩ := hlnotW
    have hrz_eq : stayTime H' L z.val = qStar :=
      le_antisymm (hβStar z hzD.1 (hzπ.symm ▸ hlFC.1.2)) hzD.2
    obtain ⟨t, hrt, htlt, htnotL⟩ := stayTime_escape hH'_cont hH'_0 isClosed_closure
      (freeUnion_subset_closure_range x z.property)
      (stayTime_lt_one_of_sep hfree hH'_cont hH'_0 hH'_1 (hsep_x₀ z hzD.1))
      (by positivity : (0 : ℝ) < (1 : ℝ) / (((N + k : ℕ) : ℝ) + 1))
    rw [hrz_eq] at hrt htlt
    have hdiv_le : (1 : ℝ) / (((N + k : ℕ) : ℝ) + 1) ≤ (1 : ℝ) / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity)
        (add_le_add (Nat.cast_le.mpr (Nat.le_add_right N k)) le_rfl)
    have ht_Icc : t ∈ Icc qStar (qStar + (1 : ℝ) / ((N : ℝ) + 1)) :=
      ⟨hrt.le, (htlt.le.trans (min_le_right _ _)).trans (by linarith)⟩
    have hzY : z.val ∈ Y := subset_closure ⟨z, ⟨hzD, hzπ.symm ▸ hlFC⟩, rfl⟩
    exact hznotG ⟨t, hrt, htlt, hAU ⟨subset_closure ⟨(t, z.val), ⟨ht_Icc, hzY⟩, rfl⟩, htnotL⟩⟩
  choose β hβ using fun k : ℕ ↦
    omegaOne_open_superset_club_contains_tail hFC_closed hFC_unb (hWo (N + k)) (hFW k)
  obtain ⟨β₀, hβ₀⟩ := OmegaOne.bddAbove_of_countable (countable_range β)
  obtain ⟨γ, ⟨hγSC, hpnotE⟩, hβ₀γ⟩ := not_bddAbove_iff.mp hB_unb β₀
  let γS : S_C := ⟨γ, hγSC⟩
  have hpV : H' (qStar, (w γS).val) ∈ V := hBV ⟨γS, hpnotE, rfl⟩
  have hVnhds : (fun t : ℝ ↦ H' (t, (w γS).val)) ⁻¹' V ∈ 𝓝 qStar :=
    (hVo.preimage (hH'_cont.comp (continuous_id.prodMk continuous_const))).mem_nhds hpV
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.mp hVnhds
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hδ
  have hγW : γ ∈ W (N + k) := hβ k ((hβ₀ ⟨k, rfl⟩).trans_lt hβ₀γ)
  have hwG : w γS ∈ G (N + k) := by
    by_contra hnotG
    exact hγW ⟨w γS, ⟨hwD γS, hnotG⟩, hwπ γS⟩
  obtain ⟨t, hqt, htlt, htU⟩ := hwG
  have hdiv_le : (1 : ℝ) / (((N + k : ℕ) : ℝ) + 1) ≤ (1 : ℝ) / ((k : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity)
      (add_le_add (Nat.cast_le.mpr (Nat.le_add_left k N)) le_rfl)
  have ht_ball : t ∈ Metric.ball qStar δ := by
    rw [Metric.mem_ball, Real.dist_eq, abs_of_pos (sub_pos.mpr hqt)]
    have hlt_add : t < qStar + (1 : ℝ) / (((N + k : ℕ) : ℝ) + 1) :=
      lt_of_lt_of_le htlt (min_le_right _ _)
    linarith
  exact disjoint_left.mp hUV htU (hball ht_ball)

/-- Every contractible, completely normal, sequentially compact, regular space has countable
strong fan tightness. -/
theorem countableStrongFanTightness_of_contractible_completelyNormal_seqCompact_regular_t2
    {X : Type u} [TopologicalSpace X] [ContractibleSpace X] [CompletelyNormalSpace X]
    [SeqCompactSpace X] [RegularSpace X] :
    FanTightness .one X := by
  have : CountablyTightSpace X :=
    countablyTight_of_contractible_completelyNormal_seqCompact_regular
  exact countableStrongFanTightness_of_regular_seqCompact_countablyTight

end StrongFanTightness

end TopologyByExample
