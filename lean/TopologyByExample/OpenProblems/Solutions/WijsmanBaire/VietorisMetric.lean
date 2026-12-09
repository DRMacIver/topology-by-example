/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.Vietoris
public import TopologyByExample.OpenProblems.DefinitionsExt
public import Mathlib.Topology.MetricSpace.Thickening

/-!
# Vietoris hyperspaces of metric spaces, and induced maps of subcontinuum hyperspaces

For a metric space `α` and the Vietoris topology on `VietorisHyperspace α` (the topology generated
by the sets `{F | F ⊆ U}` and `{F | F ∩ U ≠ ∅}`, `U` open):

* `CloseTo ε L K`: each of `L`, `K` lies in the open `ε`-thickening of the other (Hausdorff
  distance less than `ε`, up to the boundary case);
* `exists_closeTo_mem`: a Vietoris-open set containing a compact `K` contains every closed set
  that is `ε`-close to `K`, for some `ε > 0`;
* `tendsto_of_closeTo`: subcontinua eventually `ε`-close to a compact `M`, for every `ε`, converge
  to `M`;
* `eventually_subset_of_tendsto`, `eventually_inter_nonempty_of_tendsto`: the defining
  neighbourhoods, along a convergent sequence of subcontinua;
* `subset_of_tendsto_of_subset`: limits are monotone under termwise inclusion;
* `hyperMap`: the map of subcontinuum hyperspaces induced by a homeomorphism, continuous
  (`continuous_hyperMap`).

All are standard facts (one direction of the comparison between the Vietoris topology and the
Hausdorff metric); they are proved here directly from the definitions.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

/-- `L` is `ε`-close to `K`: each lies in the open `ε`-thickening of the other. -/
def CloseTo {α : Type*} [PseudoMetricSpace α] (ε : ℝ) (L K : Set α) : Prop :=
  L ⊆ thickening ε K ∧ K ⊆ thickening ε L

section Metric

variable {α : Type*} [MetricSpace α]

/-- A Vietoris-open set containing a compact `K` contains every closed set `ε`-close to `K`, for
some `ε > 0`. -/
theorem exists_closeTo_mem {𝒰 : Set (VietorisHyperspace α)} (h𝒰 : IsOpen 𝒰)
    {K : VietorisHyperspace α} (hK : IsCompact K.val) (hK𝒰 : K ∈ 𝒰) :
    ∃ ε > 0, ∀ L : VietorisHyperspace α, CloseTo ε L.val K.val → L ∈ 𝒰 := by
  obtain ⟨U₀, 𝒱, hU₀, hKU₀, hf, hV, hB⟩ := exists_basic_nhd h𝒰 hK𝒰
  obtain ⟨ε₀, hε₀, hε₀U⟩ := hK.exists_thickening_subset_open hU₀ hKU₀
  have hev : ∀ V ∈ 𝒱, ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∃ k ∈ K.val, ball k ε ⊆ V := by
    intro V hV𝒱
    obtain ⟨hVo, k, hkK, hkV⟩ := hV V hV𝒱
    obtain ⟨r, hr, hrV⟩ := Metric.isOpen_iff.1 hVo k hkV
    filter_upwards [Ioo_mem_nhdsGT hr] with ε hε
    exact ⟨k, hkK, (ball_subset_ball hε.2.le).trans hrV⟩
  have hall := (hf.eventually_all).2 hev
  obtain ⟨ε, ⟨hεV, hεε₀⟩, hεpos⟩ :=
    ((hall.and (Ioo_mem_nhdsGT hε₀)).and self_mem_nhdsWithin).exists
  refine ⟨ε, hεpos, fun L hL => hB L ?_ ?_⟩
  · exact hL.1.trans ((thickening_mono hεε₀.2.le _).trans hε₀U)
  · intro V hV𝒱
    obtain ⟨k, hkK, hkV⟩ := hεV V hV𝒱
    obtain ⟨l, hlL, hkl⟩ := mem_thickening_iff.1 (hL.2 hkK)
    exact ⟨l, hlL, hkV (by rw [mem_ball, dist_comm]; exact hkl)⟩

/-- Subcontinua eventually `ε`-close to a compact `M`, for every `ε > 0`, converge to `M`. -/
theorem tendsto_of_closeTo {s : ℕ → SubcontinuumHyperspace α} {M : SubcontinuumHyperspace α}
    (hM : IsCompact M.val.val)
    (h : ∀ ε > 0, ∀ᶠ n in atTop, CloseTo ε (s n).val.val M.val.val) :
    Tendsto s atTop (𝓝 M) := by
  have hI : Topology.IsInducing
      (Subtype.val : SubcontinuumHyperspace α → VietorisHyperspace α) := ⟨rfl⟩
  refine hI.tendsto_nhds_iff.2 ?_
  apply TopologicalSpace.tendsto_nhds_generateFrom_iff.2
  rintro S (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩) hMS
  · obtain ⟨ε, hε, hεU⟩ := hM.exists_thickening_subset_open hU hMS
    filter_upwards [h ε hε] with n hn
    exact hn.1.trans hεU
  · obtain ⟨m, hmM, hmU⟩ := hMS
    obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.1 hU m hmU
    filter_upwards [h ε hε] with n hn
    obtain ⟨l, hl, hml⟩ := mem_thickening_iff.1 (hn.2 hmM)
    exact ⟨l, hl, hεU (by rw [mem_ball, dist_comm]; exact hml)⟩

end Metric

section Top

variable {α : Type*} [TopologicalSpace α]

/-- Along a convergent sequence of subcontinua, the terms eventually lie in any open set
containing the limit. -/
theorem eventually_subset_of_tendsto {s : ℕ → SubcontinuumHyperspace α}
    {M : SubcontinuumHyperspace α} (hs : Tendsto s atTop (𝓝 M)) {O : Set α} (hO : IsOpen O)
    (hMO : M.val.val ⊆ O) : ∀ᶠ n in atTop, (s n).val.val ⊆ O := by
  have h1 : IsOpen ((Subtype.val : SubcontinuumHyperspace α → VietorisHyperspace α) ⁻¹'
      {F : VietorisHyperspace α | F.val ⊆ O}) :=
    continuous_subtypeVal.isOpen_preimage _ (isOpen_upper hO)
  exact hs (h1.mem_nhds hMO)

/-- Along a convergent sequence of subcontinua, the terms eventually meet any open set meeting
the limit. -/
theorem eventually_inter_nonempty_of_tendsto {s : ℕ → SubcontinuumHyperspace α}
    {M : SubcontinuumHyperspace α} (hs : Tendsto s atTop (𝓝 M)) {O : Set α} (hO : IsOpen O)
    (hMO : (M.val.val ∩ O).Nonempty) : ∀ᶠ n in atTop, ((s n).val.val ∩ O).Nonempty := by
  have h1 : IsOpen ((Subtype.val : SubcontinuumHyperspace α → VietorisHyperspace α) ⁻¹'
      {F : VietorisHyperspace α | (F.val ∩ O).Nonempty}) :=
    continuous_subtypeVal.isOpen_preimage _ (isOpen_lower hO)
  exact hs (h1.mem_nhds hMO)

end Top

/-- Limits of subcontinua are monotone under termwise inclusion. -/
theorem subset_of_tendsto_of_subset {α : Type*} [MetricSpace α]
    {s s' : ℕ → SubcontinuumHyperspace α} {M M' : SubcontinuumHyperspace α}
    (hs : Tendsto s atTop (𝓝 M)) (hs' : Tendsto s' atTop (𝓝 M'))
    (h : ∀ n, (s n).val.val ⊆ (s' n).val.val) : M.val.val ⊆ M'.val.val := by
  intro z hzM
  by_contra hz
  have hpos : 0 < infDist z M'.val.val :=
    (M'.val.property.1.notMem_iff_infDist_pos M'.val.property.2).1 hz
  set r := infDist z M'.val.val
  have hW := eventually_subset_of_tendsto hs' (isOpen_thickening (δ := r / 2))
    (self_subset_thickening (half_pos hpos) _)
  have hU := eventually_inter_nonempty_of_tendsto hs (isOpen_ball (x := z) (ε := r / 2))
    ⟨z, hzM, mem_ball_self (half_pos hpos)⟩
  obtain ⟨n, hnW, w, hws, hwU⟩ := (hW.and hU).exists
  obtain ⟨m, hm, hwm⟩ := mem_thickening_iff.1 (hnW (h n hws))
  have h1 : r ≤ dist z m := infDist_le_dist_of_mem hm
  have h2 : dist z w < r / 2 := by rw [dist_comm]; exact hwU
  have := dist_triangle z w m
  linarith

section Map

variable {α β : Type*} [TopologicalSpace α] [TopologicalSpace β]

/-- The map of subcontinuum hyperspaces induced by a homeomorphism. -/
def hyperMap (h : α ≃ₜ β) (K : SubcontinuumHyperspace α) : SubcontinuumHyperspace β :=
  ⟨⟨h '' K.val.val, (h.isClosed_image).2 K.val.property.1, K.val.property.2.image _⟩,
    K.property.image _ h.continuous.continuousOn⟩

@[simp] theorem hyperMap_val (h : α ≃ₜ β) (K : SubcontinuumHyperspace α) :
    (hyperMap h K).val.val = h '' K.val.val := rfl

/-- The induced map of subcontinuum hyperspaces is continuous. -/
theorem continuous_hyperMap (h : α ≃ₜ β) : Continuous (hyperMap h) := by
  apply Continuous.subtype_mk
  apply continuous_generateFrom_iff.2
  rintro S (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have : IsOpen ((Subtype.val : SubcontinuumHyperspace α → VietorisHyperspace α) ⁻¹'
        {F : VietorisHyperspace α | F.val ⊆ h ⁻¹' U}) :=
      continuous_subtypeVal.isOpen_preimage _ (isOpen_upper (hU.preimage h.continuous))
    refine Eq.subst (motive := fun T => IsOpen T) ?_ this
    ext K
    exact image_subset_iff.symm
  · have : IsOpen ((Subtype.val : SubcontinuumHyperspace α → VietorisHyperspace α) ⁻¹'
        {F : VietorisHyperspace α | (F.val ∩ h ⁻¹' U).Nonempty}) :=
      continuous_subtypeVal.isOpen_preimage _ (isOpen_lower (hU.preimage h.continuous))
    refine Eq.subst (motive := fun T => IsOpen T) ?_ this
    ext K
    constructor
    · rintro ⟨a, ha, hu⟩
      exact ⟨h a, ⟨a, ha, rfl⟩, hu⟩
    · rintro ⟨_, ⟨a, ha, rfl⟩, hu⟩
      exact ⟨a, ha, hu⟩

/-- Convergent sequences of subcontinua are carried to convergent sequences by a
homeomorphism. -/
theorem tendsto_hyperMap (h : α ≃ₜ β) {s : ℕ → SubcontinuumHyperspace α}
    {M : SubcontinuumHyperspace α} (hs : Tendsto s atTop (𝓝 M)) :
    Tendsto (fun n => hyperMap h (s n)) atTop (𝓝 (hyperMap h M)) :=
  ((continuous_hyperMap h).tendsto M).comp hs

end Map


end TopologyByExample.OpenProblems.Solutions.WijsmanBaire
