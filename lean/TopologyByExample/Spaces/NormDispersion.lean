/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CorkscrewDispersionTree
public import TopologyByExample.Theorems.LeafBundle007
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle029
public import TopologyByExample.Theorems.TreeIncidenceRealisation
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.LeafBundle033
public import TopologyByExample.Theorems.TinyBundle006
public import TopologyByExample.Theorems.TinyBundle012
public import TopologyByExample.Theorems.TinyBundle033
public import TopologyByExample.Theorems.TinyBundle043
public import TopologyByExample.Theorems.TinyBundle047
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Finite-measure norm-shell one-point dispersion extension

Given a regular Lindelöf Hausdorff space `X` equipped with a continuous nonnegative norm
function `ν : X → ℝ` whose values are unbounded (or avoid every closed finite-measure set),
this module defines the one-point extension `NormDispersion.Space X ν := Option X` in which an
open neighbourhood of the added point `none` (`∞`) is any set `U ∋ none` whose trace on `X` is
open and whose complement in `X` maps under `ν` into a closed subset `F ⊆ ℝ` of finite Lebesgue
measure (`MeasureTheory.volume F < ⊤`).

This topology is regular and Lindelöf (hence paracompact and normal), preserves sequential
discreteness, separability, meagreness, the Baire property, `ContainsBetaNat`, and cardinality,
and turns a totally disconnected space with no bounded nonempty clopen sets (even after deleting
small sets) into a biconnected space with `∞` as its dispersion point.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter MeasureTheory Cardinal
open scoped ENNReal

namespace TopologyByExample.NormDispersion

/-- A subset `F ⊆ ℝ` is closed of finite Lebesgue measure. -/
def IsSmallClosed (F : Set ℝ) : Prop :=
  IsClosed F ∧ volume F < ⊤

theorem isSmallClosed_empty : IsSmallClosed ∅ :=
  ⟨isClosed_empty, by simp⟩

theorem isSmallClosed_union {F₁ F₂ : Set ℝ} (h₁ : IsSmallClosed F₁) (h₂ : IsSmallClosed F₂) :
    IsSmallClosed (F₁ ∪ F₂) :=
  ⟨h₁.1.union h₂.1, lt_of_le_of_lt (measure_union_le F₁ F₂) (ENNReal.add_lt_top.mpr ⟨h₁.2, h₂.2⟩)⟩

theorem isSmallClosed_Icc (a b : ℝ) : IsSmallClosed (Icc a b) :=
  ⟨isClosed_Icc, by rw [Real.volume_Icc]; exact ENNReal.ofReal_lt_top⟩

/-- Every closed subset of `[0, ∞)` of finite Lebesgue measure lies in the interior of a closed
set of finite Lebesgue measure. -/
theorem exists_open_closed_fin_volume {F : Set ℝ} (hF : IsSmallClosed F) :
    ∃ (V C : Set ℝ), IsOpen V ∧ IsClosed C ∧ volume C < ⊤ ∧
      F ∩ Ici 0 ⊆ V ∧ V ⊆ C := by
  classical
  have hpiece : ∀ k : ℕ, ∃ (Vk Ck : Set ℝ), IsOpen Vk ∧ IsClosed Ck ∧
      F ∩ Icc (k : ℝ) (k + 1) ⊆ Vk ∧ Vk ⊆ Ck ∧ Ck ⊆ Ioo ((k : ℝ) - 1) (k + 2) ∧
      volume Ck ≤ volume (F ∩ Icc (k : ℝ) (k + 1)) + (1 / 2 : ℝ≥0∞) ^ (k + 1) := by
    intro k
    let Fk : Set ℝ := F ∩ Icc (k : ℝ) (k + 1)
    have hFk_comp : IsCompact Fk := isCompact_Icc.of_isClosed_subset (hF.1.inter isClosed_Icc)
      inter_subset_right
    have hFk_fin : volume Fk < ⊤ := lt_of_le_of_lt (measure_mono inter_subset_left) hF.2
    have hpos : (0 : ℝ≥0∞) < (1 / 2 : ℝ≥0∞) ^ (k + 1) :=
      ENNReal.pow_pos (by norm_num) _
    obtain ⟨Uk, hFkUk, hUk_open, hUk_vol⟩ :=
      Fk.exists_isOpen_lt_add (μ := volume) hFk_fin.ne hpos.ne'
    let Uk' : Set ℝ := Uk ∩ Ioo ((k : ℝ) - 1) (k + 2)
    have hUk'_open : IsOpen Uk' := hUk_open.inter isOpen_Ioo
    have hFkUk' : Fk ⊆ Uk' := fun x hx ↦
      ⟨hFkUk hx, by linarith [hx.2.1], by linarith [hx.2.2]⟩
    have hball : ∀ x ∈ Fk, ∃ r : ℝ, 0 < r ∧ Metric.closedBall x r ⊆ Uk' := by
      intro x hx
      obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hUk'_open x (hFkUk' hx)
      refine ⟨ε / 2, half_pos hε, fun y hy ↦ hsub (Metric.mem_ball.mpr ?_)⟩
      exact lt_of_le_of_lt (Metric.mem_closedBall.mp hy) (half_lt_self hε)
    choose r hr_pos hr_sub using hball
    obtain ⟨s, hs⟩ := hFk_comp.elim_finite_subcover
      (fun x : Fk ↦ Metric.ball x.val (r x.val x.property))
      (fun _ ↦ Metric.isOpen_ball)
      (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, Metric.mem_ball_self (hr_pos x hx)⟩)
    let Vk : Set ℝ := ⋃ x ∈ s, Metric.ball x.val (r x.val x.property)
    let Ck : Set ℝ := ⋃ x ∈ s, Metric.closedBall x.val (r x.val x.property)
    have hVk_open : IsOpen Vk := isOpen_biUnion fun _ _ ↦ Metric.isOpen_ball
    have hCk_closed : IsClosed Ck :=
      (Finset.finite_toSet s).isClosed_biUnion fun _ _ ↦ Metric.isClosed_closedBall
    have hVkCk : Vk ⊆ Ck := biUnion_mono Subset.rfl fun _ _ ↦ Metric.ball_subset_closedBall
    have hCkUk' : Ck ⊆ Uk' := iUnion₂_subset fun x _ ↦ hr_sub x.val x.property
    refine ⟨Vk, Ck, hVk_open, hCk_closed, hs, hVkCk,
      hCkUk'.trans inter_subset_right, ?_⟩
    exact (measure_mono (hCkUk'.trans inter_subset_left)).trans hUk_vol.le
  choose Vk Ck hVk_open hCk_closed hFkVk hVkCk hCk_Ioo hCk_vol using hpiece
  let V : Set ℝ := ⋃ k : ℕ, Vk k
  let C : Set ℝ := ⋃ k : ℕ, Ck k
  have hV_open : IsOpen V := isOpen_iUnion hVk_open
  have hLF : LocallyFinite Ck := by
    intro x
    refine ⟨Ioo (x - 1) (x + 1), isOpen_Ioo.mem_nhds ⟨by linarith, by linarith⟩, ?_⟩
    have hbound : {k : ℕ | (Ck k ∩ Ioo (x - 1) (x + 1)).Nonempty} ⊆
        (Finset.range (Nat.ceil (max 0 (x + 2)) + 2) : Set ℕ) := by
      rintro k ⟨y, hyC, hyI⟩
      have hyk := hCk_Ioo k hyC
      have hk_lt : (k : ℝ) < x + 2 := by linarith [hyk.1, hyI.2]
      have hmax : (k : ℝ) < max 0 (x + 2) := lt_of_lt_of_le hk_lt (le_max_right _ _)
      have hceil : k < Nat.ceil (max 0 (x + 2)) + 2 := by
        have hle : (k : ℝ) ≤ Nat.ceil (max 0 (x + 2)) := hmax.le.trans (Nat.le_ceil _)
        have hnat : k ≤ Nat.ceil (max 0 (x + 2)) := by exact_mod_cast hle
        omega
      exact Finset.mem_range.mpr hceil
    exact (Finset.finite_toSet _).subset hbound
  have hC_closed : IsClosed C := hLF.isClosed_iUnion hCk_closed
  have hF_sub : F ∩ Ici 0 ⊆ V := by
    rintro x ⟨hxF, hx0⟩
    refine mem_iUnion.mpr ⟨Nat.floor x, hFkVk (Nat.floor x) ⟨hxF, ?_, ?_⟩⟩
    · exact Nat.floor_le hx0
    · exact (Nat.lt_floor_add_one x).le
  have hV_sub : V ⊆ C := iUnion_mono hVkCk
  -- Bound `volume C` by splitting even and odd `k`
  have hC_vol : volume C < ⊤ := by
    have hsum_le : volume C ≤ ∑' k : ℕ, volume (Ck k) := measure_iUnion_le Ck
    have htsum_bound : ∑' k : ℕ, volume (Ck k) ≤
        (∑' k : ℕ, volume (F ∩ Icc (k : ℝ) (k + 1))) + ∑' k : ℕ, (1 / 2 : ℝ≥0∞) ^ (k + 1) := by
      rw [← Summable.tsum_add CompleteLattice.summable CompleteLattice.summable]
      exact tsum_le_tsum hCk_vol
    have hgeom : ∑' k : ℕ, (1 / 2 : ℝ≥0∞) ^ (k + 1) < ⊤ := by
      have h1 : (∑' k : ℕ, (1 / 2 : ℝ≥0∞) ^ (k + 1)) =
          (1 / 2 : ℝ≥0∞) * ∑' k : ℕ, (1 / 2 : ℝ≥0∞) ^ k := by
        rw [← ENNReal.tsum_mul_left]
        congr 1; ext k; rw [pow_succ']
      rw [h1, ENNReal.tsum_geometric]
      refine ENNReal.mul_lt_top (by norm_num) ?_
      have hlt : (1 / 2 : ℝ≥0∞) < 1 := by norm_num
      exact ENNReal.inv_lt_top.mpr (tsub_pos_of_lt hlt)
    have hF_sum : ∑' k : ℕ, volume (F ∩ Icc (k : ℝ) (k + 1)) < ⊤ := by
      have heq : ∀ k : ℕ, volume (F ∩ Icc (k : ℝ) (k + 1)) = volume (F ∩ Ico (k : ℝ) (k + 1)) := by
        intro k
        apply le_antisymm
        · calc volume (F ∩ Icc (k : ℝ) (k + 1))
              ≤ volume ((F ∩ Ico (k : ℝ) (k + 1)) ∪ {(k : ℝ) + 1}) := measure_mono fun x hx ↦ by
                rcases eq_or_lt_of_le hx.2.2 with rfl | hlt
                · exact Or.inr rfl
                · exact Or.inl ⟨hx.1, hx.2.1, hlt⟩
            _ ≤ volume (F ∩ Ico (k : ℝ) (k + 1)) + volume ({(k : ℝ) + 1} : Set ℝ) :=
                measure_union_le _ _
            _ = volume (F ∩ Ico (k : ℝ) (k + 1)) := by simp
        · exact measure_mono (inter_subset_inter_right F Ico_subset_Icc_self)
      simp_rw [heq]
      have hdisj : Pairwise (Function.onFun Disjoint fun k : ℕ ↦ F ∩ Ico (k : ℝ) (k + 1)) := by
        intro i j hij
        refine disjoint_left.mpr fun x hxi hxj ↦ ?_
        wlog hlt : i < j generalizing i j
        · exact this hij.symm hxj hxi (lt_of_le_of_ne (not_lt.mp hlt) hij.symm)
        have h1 : x < (i : ℝ) + 1 := hxi.2.2
        have h2 : (i : ℝ) + 1 ≤ (j : ℝ) := by exact_mod_cast hlt
        linarith [hxj.2.1]
      have hmeas : ∀ k : ℕ, MeasurableSet (F ∩ Ico (k : ℝ) (k + 1)) :=
        fun k ↦ hF.1.measurableSet.inter measurableSet_Ico
      rw [← measure_iUnion hdisj hmeas]
      exact lt_of_le_of_lt (measure_mono (iUnion_subset fun _ ↦ inter_subset_left)) hF.2
    exact lt_of_le_of_lt (hsum_le.trans htsum_bound) (ENNReal.add_lt_top.mpr ⟨hF_sum, hgeom⟩)
  exact ⟨V, C, hV_open, hC_closed, hC_vol, hF_sub, hV_sub⟩

section SpaceDef

variable (X : Type*) [TopologicalSpace X] (ν : C(X, ℝ))

/-- Underlying carrier of the finite-measure norm-shell one-point extension of `X`. -/
@[ext]
structure Space (X : Type*) [TopologicalSpace X] (ν : C(X, ℝ)) where
  /-- Underlying `Option X` point (`none` is the added dispersion point `∞`). -/
  val : Option X

/-- The adjoined dispersion point at infinity. -/
def infty : Space X ν := ⟨none⟩

/-- Inclusion of the base space `X` into `NormDispersion.Space X ν`. -/
def embed (x : X) : Space X ν := ⟨some x⟩

theorem embed_injective : Function.Injective (embed X ν) :=
  fun _ _ h ↦ Option.some_injective _ (congrArg Space.val h)

theorem embed_ne_infty (x : X) : embed X ν x ≠ infty X ν :=
  fun h ↦ Option.some_ne_none x (congrArg Space.val h)

/-- Open sets of `NormDispersion.Space X ν`: open on `X`, and if `∞ ∈ U`, then `X \ U` maps
under `ν` into a closed set of finite Lebesgue measure. -/
def isOpenPred (U : Set (Space X ν)) : Prop :=
  IsOpen (embed X ν ⁻¹' U) ∧
    (infty X ν ∈ U → ∃ F : Set ℝ, IsSmallClosed F ∧ ∀ x : X, embed X ν x ∉ U → ν x ∈ F)

instance instTopologicalSpace : TopologicalSpace (Space X ν) where
  IsOpen := isOpenPred X ν
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨∅, isSmallClosed_empty, fun _ h ↦ (h trivial).elim⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun hUV ↦ ?_⟩
    obtain ⟨F₁, hF₁, hsub₁⟩ := hU.2 hUV.1
    obtain ⟨F₂, hF₂, hsub₂⟩ := hV.2 hUV.2
    refine ⟨F₁ ∪ F₂, isSmallClosed_union hF₁ hF₂, fun x hx ↦ ?_⟩
    by_cases hxU : embed X ν x ∈ U
    · exact Or.inr (hsub₂ x fun hxV ↦ hx ⟨hxU, hxV⟩)
    · exact Or.inl (hsub₁ x hxU)
  isOpen_sUnion S hS := by
    refine ⟨?_, fun hmem ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hUS, hUmem⟩ := mem_sUnion.mp hmem
      obtain ⟨F, hF, hsub⟩ := (hS U hUS).2 hUmem
      exact ⟨F, hF, fun x hx ↦ hsub x fun hxU ↦ hx (mem_sUnion.mpr ⟨U, hUS, hxU⟩)⟩

theorem isOpenEmbedding_embed : IsOpenEmbedding (embed X ν) := by
  refine Topology.IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ (embed_injective X ν) ?_
  · rw [continuous_def]
    intro U hU
    exact hU.1
  · intro U hU
    refine ⟨?_, fun hnone ↦ ?_⟩
    · have : embed X ν ⁻¹' (embed X ν '' U) = U := preimage_image_eq U (embed_injective X ν)
      rwa [this]
    · obtain ⟨x, _, hx⟩ := hnone
      exact (embed_ne_infty X ν x hx).elim

theorem isOpen_nhds_infty {F : Set ℝ} (hF : IsSmallClosed F) :
    IsOpen ({z : Space X ν | match z.val with | none => True | some x => ν x ∉ F}) := by
  refine ⟨?_, fun _ ↦ ⟨F, hF, fun x hx ↦ not_not.mp hx⟩⟩
  exact hF.1.isOpen_compl.preimage ν.continuous

theorem t2Space [T2Space X] : T2Space (Space X ν) := by
  refine ⟨fun ⟨a⟩ ⟨b⟩ hab ↦ ?_⟩
  cases a with
  | none =>
    cases b with
    | none => exact (hab rfl).elim
    | some y =>
      let R : ℝ := max 0 (ν y) + 1
      let U : Set (Space X ν) :=
        {z | match z.val with | none => True | some x => ν x ∉ Icc (min 0 (ν y) - 1) R}
      let V : Set (Space X ν) :=
        embed X ν '' {x : X | ν x ∈ Ioo (min 0 (ν y) - 1) R}
      have hU : IsOpen U := isOpen_nhds_infty X ν (isSmallClosed_Icc _ _)
      have hV : IsOpen V := (isOpenEmbedding_embed X ν).isOpenMap _
        (isOpen_Ioo.preimage ν.continuous)
      refine ⟨U, V, hU, hV, trivial, ⟨y, ⟨by linarith [min_le_right (0 : ℝ) (ν y)],
        by linarith [le_max_right (0 : ℝ) (ν y)]⟩, rfl⟩, disjoint_left.mpr ?_⟩
      rintro z hzU ⟨x, hx, rfl⟩
      exact hzU ⟨hx.1.le, hx.2.le⟩
  | some x =>
    cases b with
    | none =>
      let R : ℝ := max 0 (ν x) + 1
      let U : Set (Space X ν) :=
        embed X ν '' {y : X | ν y ∈ Ioo (min 0 (ν x) - 1) R}
      let V : Set (Space X ν) :=
        {z | match z.val with | none => True | some y => ν y ∉ Icc (min 0 (ν x) - 1) R}
      have hU : IsOpen U := (isOpenEmbedding_embed X ν).isOpenMap _
        (isOpen_Ioo.preimage ν.continuous)
      have hV : IsOpen V := isOpen_nhds_infty X ν (isSmallClosed_Icc _ _)
      refine ⟨U, V, hU, hV, ⟨x, ⟨by linarith [min_le_right (0 : ℝ) (ν x)],
        by linarith [le_max_right (0 : ℝ) (ν x)]⟩, rfl⟩, trivial, disjoint_left.mpr ?_⟩
      rintro z ⟨y, hy, rfl⟩ hzV
      exact hzV ⟨hy.1.le, hy.2.le⟩
    | some y =>
      have hxy : x ≠ y := fun h ↦ hab (congrArg (fun t ↦ (⟨some t⟩ : Space X ν)) h)
      obtain ⟨U, V, hU, hV, hxU, hyV, hdisj⟩ := t2_separation hxy
      exact ⟨embed X ν '' U, embed X ν '' V,
        (isOpenEmbedding_embed X ν).isOpenMap _ hU,
        (isOpenEmbedding_embed X ν).isOpenMap _ hV,
        mem_image_of_mem _ hxU, mem_image_of_mem _ hyV,
        disjoint_image_of_injective (embed_injective X ν) hdisj⟩

theorem regularSpace [RegularSpace X] (hν : ∀ x : X, 0 ≤ ν x) :
    RegularSpace (Space X ν) := by
  rw [regularSpace_iff]
  intro s ⟨a⟩ hs ha
  cases a with
  | none =>
    obtain ⟨F, hF, hsub⟩ := hs.isOpen_compl.2 ha
    obtain ⟨V, C, hV_open, hC_closed, hC_vol, hFV, hVC⟩ := exists_open_closed_fin_volume hF
    let U₁ : Set (Space X ν) :=
      {z | match z.val with | none => True | some x => ν x ∉ C}
    let U₂ : Set (Space X ν) := embed X ν '' {x : X | ν x ∈ V}
    have hU₁ : IsOpen U₁ := isOpen_nhds_infty X ν ⟨hC_closed, hC_vol⟩
    have hU₂ : IsOpen U₂ := (isOpenEmbedding_embed X ν).isOpenMap _ (hV_open.preimage ν.continuous)
    have hsU₂ : s ⊆ U₂ := by
      rintro ⟨z⟩ hzs
      cases z with
      | none => exact (ha hzs).elim
      | some x => exact ⟨x, hFV ⟨hsub x (fun h ↦ h hzs), hν x⟩, rfl⟩
    have hdisj : Disjoint U₂ U₁ := disjoint_left.mpr fun z hz₂ hz₁ ↦ by
      rcases hz₂ with ⟨x, hxV, rfl⟩
      exact hz₁ (hVC hxV)
    exact Filter.disjoint_iff.mpr ⟨U₂, hU₂.mem_nhdsSet.mpr hsU₂, U₁, hU₁.mem_nhds trivial, hdisj⟩
  | some x =>
    let R : ℝ := ν x + 1
    let B₀ : Set X := {y : X | ν y < R}
    have hB₀_open : IsOpen B₀ := isOpen_Iio.preimage ν.continuous
    have hxB₀ : x ∈ B₀ := by dsimp [B₀, R]; linarith
    let sX : Set X := (embed X ν ⁻¹' s) ∪ B₀ᶜ
    have hsX_closed : IsClosed sX :=
      (hs.preimage (isOpenEmbedding_embed X ν).continuous).union hB₀_open.isClosed_compl
    have hx_not_sX : x ∉ sX := fun h ↦ by
      rcases h with h | h
      · exact ha h
      · exact h hxB₀
    have hdisj : Disjoint (𝓝ˢ sX) (𝓝 x) :=
      (regularSpace_iff (X := X)).mp inferInstance hsX_closed hx_not_sX
    obtain ⟨A, hA_nhdsSet, B, hB_nhds, hAB⟩ := Filter.disjoint_iff.mp hdisj
    obtain ⟨W₁, hW₁_open, hsX_W₁, hW₁_sub⟩ := mem_nhdsSet_iff_exists.mp hA_nhdsSet
    obtain ⟨O, hO_sub, hO_open, hxO⟩ := mem_nhds_iff.mp hB_nhds
    let U₁ : Set (Space X ν) := insert (infty X ν) (embed X ν '' W₁)
    have hU₁_open : IsOpen U₁ := by
      refine ⟨?_, fun _ ↦ ⟨Icc 0 R, isSmallClosed_Icc 0 R, fun y hy ↦ ?_⟩⟩
      · have hpre : embed X ν ⁻¹' U₁ = W₁ := by
          ext y; simp [U₁, embed, infty]
        rwa [hpre]
      · have hyW₁ : y ∉ W₁ := fun h ↦ hy (Or.inr (mem_image_of_mem _ h))
        have hyB₀ : y ∈ B₀ := by
          by_contra hnot
          exact hyW₁ (hsX_W₁ (Or.inr hnot))
        exact ⟨hν y, hyB₀.le⟩
    have hsU₁ : s ⊆ U₁ := by
      rintro ⟨z⟩ hzs
      cases z with
      | none => exact Or.inl rfl
      | some y => exact Or.inr (mem_image_of_mem _ (hsX_W₁ (Or.inl hzs)))
    have hO_disj : Disjoint U₁ (embed X ν '' O) := disjoint_left.mpr fun z hz₁ hz₂ ↦ by
      rcases hz₂ with ⟨y, hyO, rfl⟩
      rcases hz₁ with hnone | ⟨y', hy'W₁, heq⟩
      · exact embed_ne_infty X ν y hnone
      · have hyy : y' = y := embed_injective X ν heq
        subst hyy
        exact disjoint_left.mp hAB (hW₁_sub hy'W₁) (hO_sub hyO)
    exact Filter.disjoint_iff.mpr ⟨U₁, hU₁_open.mem_nhdsSet.mpr hsU₁, embed X ν '' O,
      ((isOpenEmbedding_embed X ν).isOpenMap _ hO_open).mem_nhds (mem_image_of_mem _ hxO),
      hO_disj⟩

theorem lindelofSpace [LindelofSpace X] : LindelofSpace (Space X ν) := by
  refine isLindelof_univ_iff.mp (isLindelof_iff_countable_subcover.mpr fun U hU hcov ↦ ?_)
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_univ (infty X ν)))
  let F : Set X := (embed X ν ⁻¹' U i₀)ᶜ
  have hF_closed : IsClosed F := (hU i₀).1.isClosed_compl
  have hF_cov : F ⊆ ⋃ i, embed X ν ⁻¹' U i := fun x _ ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (embed X ν x)))
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨S, hScnt, hScov⟩ := hF_closed.isLindelof.elim_countable_subcover
    (fun i ↦ embed X ν ⁻¹' U i) (fun i ↦ (hU i).1) hF_cov
  refine ⟨insert i₀ S, hScnt.insert i₀, fun ⟨z⟩ _ ↦ ?_⟩
  cases z with
  | none => exact mem_biUnion (mem_insert i₀ S) hi₀
  | some x =>
    by_cases hx : embed X ν x ∈ U i₀
    · exact mem_biUnion (mem_insert i₀ S) hx
    · obtain ⟨i, hiS, hxi⟩ := mem_iUnion₂.mp (hScov hx)
      exact mem_biUnion (mem_insert_of_mem i₀ hiS) hxi

theorem paracompactSpace [RegularSpace X] [LindelofSpace X] (hν : ∀ x : X, 0 ≤ ν x) :
    ParacompactSpace (Space X ν) := by
  have : RegularSpace (Space X ν) := regularSpace X ν hν
  have : LindelofSpace (Space X ν) := lindelofSpace X ν
  exact paracompactSpace_of_regularSpace_of_lindelofSpace

theorem normalSpace [T2Space X] [RegularSpace X] [LindelofSpace X] (hν : ∀ x : X, 0 ≤ ν x) :
    NormalSpace (Space X ν) := by
  have : T2Space (Space X ν) := t2Space X ν
  have : ParacompactSpace (Space X ν) := paracompactSpace X ν hν
  exact normalSpace_of_paracompactSpace_of_t2Space

theorem sequentiallyDiscreteSpace [SequentiallyDiscreteSpace X] (hν : ∀ x : X, 0 ≤ ν x) :
    SequentiallyDiscreteSpace (Space X ν) := by
  classical
  refine ⟨fun u ⟨z⟩ hu ↦ ?_⟩
  cases z with
  | some x =>
    have hev_some : ∀ᶠ n in atTop, u n ∈ range (embed X ν) :=
      hu ((isOpenEmbedding_embed X ν).isOpen_range.mem_nhds (mem_range_self x))
    let w : ℕ → X := fun n ↦ (u n).val.getD x
    have hw_lim : Tendsto w atTop (𝓝 x) := by
      rw [(isOpenEmbedding_embed X ν).isInducing.tendsto_nhds_iff]
      refine hu.congr' (hev_some.mono fun n hn ↦ ?_)
      obtain ⟨y, hy⟩ := hn
      simp [w, ← hy, embed]
    filter_upwards [hev_some, SequentiallyDiscreteSpace.eventually_eq_of_tendsto w x hw_lim]
      with n hn hwn
    obtain ⟨y, hy⟩ := hn
    simp only [w, ← hy, embed, Option.getD_some] at hwn
    rw [← hy, hwn]; rfl
  | none =>
    by_contra hnot
    rw [Filter.not_eventually] at hnot
    have hex : ∀ N, ∃ k ≥ N, u k ≠ infty X ν := fun N ↦ (Filter.frequently_atTop.mp hnot) N
    let idx : ℕ → ℕ := Nat.rec (hex 0).choose fun _ prev ↦ (hex (prev + 1)).choose
    have hidx_mono : StrictMono idx := strictMono_nat_of_lt_succ fun n ↦
      Nat.lt_of_succ_le (hex (idx n + 1)).choose_spec.1
    let v : ℕ → Space X ν := u ∘ idx
    have hv_lim : Tendsto v atTop (𝓝 (infty X ν)) := hu.comp hidx_mono.tendsto_atTop
    have hv_ne : ∀ n, (v n).val ≠ none := fun n h ↦ by
      have hne : v n ≠ infty X ν := by
        cases n with
        | zero => exact (hex 0).choose_spec.2
        | succ n => exact (hex (idx n + 1)).choose_spec.2
      exact hne (Space.ext h)
    let xseq : ℕ → X := fun n ↦ Option.get (v n).val (Option.isSome_iff_ne_none.mpr (hv_ne n))
    have hxseq_eq : ∀ n, embed X ν (xseq n) = v n := fun n ↦ Space.ext (Option.some_get _)
    have hν_top : Tendsto (fun n ↦ ν (xseq n)) atTop atTop := by
      rw [Filter.tendsto_atTop_atTop]
      intro R
      let U : Set (Space X ν) :=
        {z | match z.val with | none => True | some y => ν y ∉ Icc 0 (max 0 R)}
      have hU : IsOpen U := isOpen_nhds_infty X ν (isSmallClosed_Icc _ _)
      obtain ⟨N, hN⟩ := eventually_atTop.mp (hv_lim (hU.mem_nhds trivial))
      refine ⟨N, fun n hn ↦ ?_⟩
      have hvn := hN n hn
      rw [← hxseq_eq n] at hvn
      change ν (xseq n) ∉ Icc 0 (max 0 R) at hvn
      have hgt : max 0 R < ν (xseq n) := by
        by_contra hle
        push Not at hle
        exact hvn ⟨hν (xseq n), hle⟩
      exact le_trans (le_max_right 0 R) hgt.le
    let F : Set ℝ := range fun n ↦ ν (xseq n)
    have hF_closed : IsClosed F := by
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro r hr
      obtain ⟨N, hN⟩ := eventually_atTop.mp (hν_top (Filter.Ioi_mem_atTop (r + 1)))
      let S : Set ℝ := (fun n ↦ ν (xseq n)) '' (Finset.range N : Set ℕ)
      have hS_closed : IsClosed S := ((Finset.finite_toSet _).image _).isClosed
      have hrS : r ∉ S := fun ⟨n, _, hn⟩ ↦ hr ⟨n, hn⟩
      refine Filter.mem_of_superset
        ((isOpen_Iio (a := r + 1)).inter hS_closed.isOpen_compl |>.mem_nhds
          ⟨show r < r + 1 by linarith, hrS⟩) ?_
      rintro y ⟨hylt, hyS⟩ ⟨n, rfl⟩
      by_cases hn : n < N
      · exact hyS ⟨n, Finset.mem_range.mpr hn, rfl⟩
      · have hgt : r + 1 < ν (xseq n) := hN n (not_lt.mp hn)
        have hlt : ν (xseq n) < r + 1 := hylt
        linarith
    have hF_vol : volume F = 0 := (countable_range _).measure_zero volume
    let U : Set (Space X ν) := {z | match z.val with | none => True | some y => ν y ∉ F}
    have hU : IsOpen U := isOpen_nhds_infty X ν ⟨hF_closed, by simp [hF_vol]⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hv_lim (hU.mem_nhds trivial))
    have hvn := hN N le_rfl
    rw [← hxseq_eq N] at hvn
    exact hvn (mem_range_self N)

theorem dense_range_embed
    (hunb : ∀ F : Set ℝ, IsSmallClosed F → ∃ x : X, ν x ∉ F) :
    DenseRange (embed X ν) := by
  rintro ⟨z⟩
  cases z with
  | some x => exact subset_closure (mem_range_self x)
  | none =>
    refine mem_closure_iff.mpr fun U hU hnone ↦ ?_
    obtain ⟨F, hF, hsub⟩ := hU.2 hnone
    obtain ⟨x, hxF⟩ := hunb F hF
    refine ⟨embed X ν x, ?_, mem_range_self x⟩
    by_contra hnot
    exact hxF (hsub x hnot)

theorem separableSpace [SeparableSpace X]
    (hunb : ∀ F : Set ℝ, IsSmallClosed F → ∃ x : X, ν x ∉ F) :
    SeparableSpace (Space X ν) := by
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense X
  refine ⟨embed X ν '' D, hDcnt.image _, fun z ↦ ?_⟩
  have hcl : closure (embed X ν '' D) = closure (range (embed X ν)) := by
    apply Subset.antisymm
    · exact closure_mono (image_subset_range _ _)
    · refine closure_minimal ?_ isClosed_closure
      rintro _ ⟨x, rfl⟩
      exact image_closure_subset_closure_image (isOpenEmbedding_embed X ν).continuous
        (mem_image_of_mem _ (hDdense x))
  rw [hcl]
  exact dense_range_embed X ν hunb z

theorem containsBetaNat (h : ContainsBetaNat X) : ContainsBetaNat (Space X ν) := by
  obtain ⟨e, he⟩ := h.out
  exact ⟨⟨embed X ν ∘ e, (isOpenEmbedding_embed X ν).isEmbedding.comp he⟩⟩

theorem isMeagre_univ
    (hunb : ∀ F : Set ℝ, IsSmallClosed F → ∃ x : X, ν x ∉ F)
    (hm : IsMeagre (Set.univ : Set X)) :
    IsMeagre (Set.univ : Set (Space X ν)) := by
  have h1 : IsMeagre (embed X ν '' (Set.univ : Set X)) := by
    obtain ⟨S, hSnd, hScnt, hScov⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
    rw [isMeagre_iff_countable_union_isNowhereDense]
    refine ⟨(fun E ↦ embed X ν '' E) '' S, ?_, hScnt.image _, ?_⟩
    · rintro _ ⟨E, hES, rfl⟩
      have hnd := hSnd E hES
      change interior (closure (embed X ν '' E)) = ∅
      by_contra hne
      obtain ⟨z, hz⟩ := ne_empty_iff_nonempty.mp hne
      have hopen : IsOpen (interior (closure (embed X ν '' E))) := isOpen_interior
      have hd : DenseRange (embed X ν) := dense_range_embed X ν hunb
      obtain ⟨x, hx⟩ := hd.exists_mem_open hopen ⟨z, hz⟩
      have hx' : x ∈ interior (closure E) := by
        rw [mem_interior_iff_mem_nhds]
        have hnh : embed X ν ⁻¹' interior (closure (embed X ν '' E)) ∈ 𝓝 x :=
          (isOpenEmbedding_embed X ν).continuous.continuousAt (hopen.mem_nhds hx)
        refine Filter.mem_of_superset hnh fun y hy ↦ ?_
        have hycl : embed X ν y ∈ closure (embed X ν '' E) := interior_subset hy
        rw [(isOpenEmbedding_embed X ν).isInducing.closure_eq_preimage_closure_image]
        exact hycl
      have hem : interior (closure E) = ∅ := hnd
      rw [hem] at hx'
      exact hx'
    · rintro _ ⟨x, _, rfl⟩
      obtain ⟨E, hES, hxE⟩ := mem_sUnion.mp (hScov (mem_univ x))
      exact mem_sUnion.mpr ⟨embed X ν '' E, mem_image_of_mem _ hES, mem_image_of_mem _ hxE⟩
  have h2 : IsMeagre ({infty X ν} : Set (Space X ν)) := by
    have hnd : IsNowhereDense ({infty X ν} : Set (Space X ν)) := by
      change interior (closure ({infty X ν} : Set (Space X ν))) = ∅
      have hcl : closure ({infty X ν} : Set (Space X ν)) = {infty X ν} := by
        have hopen : IsOpen (range (embed X ν)) := (isOpenEmbedding_embed X ν).isOpen_range
        have hcompl : (range (embed X ν))ᶜ = {infty X ν} := by
          ext ⟨z⟩; cases z <;> simp [infty, embed]
        rw [← hcompl]
        exact hopen.isClosed_compl.closure_eq
      rw [hcl]
      by_contra hne
      obtain ⟨z, hz⟩ := ne_empty_iff_nonempty.mp hne
      have hz_eq : z = infty X ν := interior_subset hz
      subst hz_eq
      have hopen : IsOpen ({infty X ν} : Set (Space X ν)) := by
        have hsub : interior ({infty X ν} : Set (Space X ν)) = {infty X ν} :=
          Subset.antisymm interior_subset (singleton_subset_iff.mpr hz)
        rw [← hsub]; exact isOpen_interior
      obtain ⟨F, hF, hsub⟩ := hopen.2 rfl
      obtain ⟨x, hxF⟩ := hunb F hF
      exact hxF (hsub x (embed_ne_infty X ν x))
    exact hnd.isMeagre
  have huniv : (Set.univ : Set (Space X ν)) = embed X ν '' Set.univ ∪ {infty X ν} := by
    ext ⟨z⟩; cases z <;> simp [embed, infty]
  rw [huniv]
  exact h1.union h2

theorem baireSpace [BaireSpace X]
    (hunb : ∀ F : Set ℝ, IsSmallClosed F → ∃ x : X, ν x ∉ F) :
    BaireSpace (Space X ν) := by
  refine ⟨fun D hD_open hD_dense ↦ ?_⟩
  have hDX_open : ∀ n, IsOpen (embed X ν ⁻¹' D n) :=
    fun n ↦ (hD_open n).preimage (isOpenEmbedding_embed X ν).continuous
  have hDX_dense : ∀ n, Dense (embed X ν ⁻¹' D n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro U hU ⟨x, hxU⟩
    obtain ⟨z, hzU, hzD⟩ := (hD_dense n).inter_open_nonempty (embed X ν '' U)
      ((isOpenEmbedding_embed X ν).isOpenMap _ hU) ⟨embed X ν x, mem_image_of_mem _ hxU⟩
    obtain ⟨y, hyU, rfl⟩ := hzU
    exact ⟨y, hyU, hzD⟩
  have hX_inter : Dense (⋂ n, embed X ν ⁻¹' D n) := dense_iInter_of_isOpen hDX_open hDX_dense
  rw [dense_iff_inter_open]
  intro V hV hVne
  obtain ⟨x, hxV⟩ := (dense_range_embed X ν hunb).exists_mem_open hV hVne
  obtain ⟨y, hyV, hyI⟩ := hX_inter.inter_open_nonempty (embed X ν ⁻¹' V)
    (hV.preimage (isOpenEmbedding_embed X ν).continuous) ⟨x, hxV⟩
  exact ⟨embed X ν y, hyV, mem_iInter.mpr fun n ↦ mem_iInter.mp hyI n⟩

theorem not_sigmaCompactSpace (hν : ∀ x : X, 0 ≤ ν x) (hns : ¬ SigmaCompactSpace X) :
    ¬ SigmaCompactSpace (Space X ν) := by
  intro hsc
  apply hns
  obtain ⟨K, hKc, hKcov⟩ := hsc.exists_compact_covering
  have hX_fsig : ∀ k : ℕ, IsClosed (embed X ν '' {x : X | ν x ≤ k}) := fun k ↦ by
    rw [← isOpen_compl_iff]
    refine ⟨?_, fun _ ↦ ⟨Icc 0 k, isSmallClosed_Icc 0 k, fun x hx ↦ ?_⟩⟩
    · have hpre : embed X ν ⁻¹' (embed X ν '' {x : X | ν x ≤ k})ᶜ = {x : X | (k : ℝ) < ν x} := by
        ext x; simp [embed]
      rw [hpre]
      exact isOpen_Ioi.preimage ν.continuous
    · have hxmem : embed X ν x ∈ embed X ν '' {y : X | ν y ≤ k} := not_not.mp hx
      obtain ⟨y, hy, heq⟩ := hxmem
      rw [← embed_injective X ν heq]
      exact ⟨hν y, hy⟩
  have hcomp : ∀ n k : ℕ, IsCompact (embed X ν ⁻¹' (K n ∩ embed X ν '' {x : X | ν x ≤ k})) := by
    intro n k
    have hc : IsCompact (K n ∩ embed X ν '' {x : X | ν x ≤ k}) :=
      (hKc n).inter_right (hX_fsig k)
    have hsub : K n ∩ embed X ν '' {x : X | ν x ≤ k} ⊆ range (embed X ν) :=
      inter_subset_right.trans (image_subset_range _ _)
    rw [(isOpenEmbedding_embed X ν).isInducing.isCompact_iff]
    rwa [image_preimage_eq_iff.mpr hsub]
  let e := Nat.pairEquiv
  refine ⟨⟨fun m ↦ embed X ν ⁻¹' (K (e.symm m).1 ∩ embed X ν '' {x : X | ν x ≤ (e.symm m).2}),
    fun m ↦ hcomp (e.symm m).1 (e.symm m).2, ?_⟩⟩
  ext x; simp only [mem_iUnion, mem_univ, iff_true]
  obtain ⟨n, hn⟩ := mem_iUnion.mp (by rw [hKcov]; exact mem_univ (embed X ν x))
  refine ⟨e (n, Nat.ceil (ν x)), ?_⟩
  rw [Equiv.symm_apply_apply]
  exact ⟨hn, ⟨x, Nat.le_ceil (ν x), rfl⟩⟩

theorem not_locallyConnectedSpace [TotallyDisconnectedSpace X]
    (hnoiso : ∀ x : X, ¬ IsOpen ({x} : Set X)) [Nonempty X] :
    ¬ LocallyConnectedSpace (Space X ν) := by
  intro hlc
  have : LocallyConnectedSpace X := (isOpenEmbedding_embed X ν).locallyConnectedSpace
  obtain ⟨x⟩ := ‹Nonempty X›
  have hopen : IsOpen (connectedComponent x) := isOpen_connectedComponent
  rw [connectedComponent_eq_singleton x] at hopen
  exact hnoiso x hopen

theorem connectedSpace
    (hno_small_clopen : ∀ C : Set X, IsClopen C → C.Nonempty →
      ∀ F : Set ℝ, IsSmallClosed F → ¬ (∀ x ∈ C, ν x ∈ F)) :
    ConnectedSpace (Space X ν) := by
  refine connectedSpace_iff_clopen.mpr ⟨⟨infty X ν⟩, fun U hU ↦ ?_⟩
  by_cases hnone : infty X ν ∈ U
  · right
    by_contra hne
    have hcompl_ne : Uᶜ.Nonempty := nonempty_compl.mpr hne
    obtain ⟨⟨z⟩, hz⟩ := hcompl_ne
    cases z with
    | none => exact hz hnone
    | some x =>
      let C : Set X := embed X ν ⁻¹' Uᶜ
      have hC_clopen : IsClopen C := hU.compl.preimage (isOpenEmbedding_embed X ν).continuous
      obtain ⟨F, hF, hsub⟩ := hU.isOpen.2 hnone
      exact hno_small_clopen C hC_clopen ⟨x, hz⟩ F hF (fun y hy ↦ hsub y hy)
  · left
    by_contra hne
    obtain ⟨⟨z⟩, hz⟩ := ne_empty_iff_nonempty.mp hne
    cases z with
    | none => exact hnone hz
    | some x =>
      let C : Set X := embed X ν ⁻¹' U
      have hC_clopen : IsClopen C := hU.preimage (isOpenEmbedding_embed X ν).continuous
      obtain ⟨F, hF, hsub⟩ := hU.compl.isOpen.2 hnone
      exact hno_small_clopen C hC_clopen ⟨x, hz⟩ F hF (fun y hy ↦ hsub y (not_not.mpr hy))

theorem hasDispersionPoint [TotallyDisconnectedSpace X]
    (hno_small_clopen : ∀ C : Set X, IsClopen C → C.Nonempty →
      ∀ F : Set ℝ, IsSmallClosed F → ¬ (∀ x ∈ C, ν x ∈ F)) :
    HasDispersionPoint (Space X ν) := by
  have : ConnectedSpace (Space X ν) := connectedSpace X ν hno_small_clopen
  refine ⟨infty X ν, ?_⟩
  intro t ht hconn
  have hsub : t ⊆ range (embed X ν) := fun z hzt ↦ by
    cases z with
    | mk o =>
      cases o with
      | none => exact (ht hzt rfl).elim
      | some x => exact mem_range_self x
  have hpre : IsPreconnected (embed X ν ⁻¹' t) := by
    rw [← (isOpenEmbedding_embed X ν).isInducing.isPreconnected_image,
      image_preimage_eq_iff.mpr hsub]
    exact hconn
  have hss : (embed X ν ⁻¹' t).Subsingleton :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre
  intro z₁ hz₁ z₂ hz₂
  obtain ⟨x₁, rfl⟩ := hsub hz₁
  obtain ⟨x₂, rfl⟩ := hsub hz₂
  exact congrArg (embed X ν) (hss hz₁ hz₂)

theorem card_le (h : #X ≤ 2 ^ 𝔠) : #(Space X ν) ≤ 2 ^ 𝔠 := by
  have heq : #(Space X ν) = #(Option X) :=
    Cardinal.mk_congr ⟨Space.val, Space.mk, fun ⟨_⟩ ↦ rfl, fun _ ↦ rfl⟩
  rw [heq, mk_option]
  exact (add_le_add h le_rfl).trans
    (add_le_of_le (le_trans aleph0_le_continuum (cantor 𝔠).le) le_rfl
      (le_trans (by norm_num) (le_trans aleph0_le_continuum (cantor 𝔠).le)))

end SpaceDef

end TopologyByExample.NormDispersion
