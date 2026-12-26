/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GoodSets
public import TopologyByExample.OpenProblems.Resolved.RayRecognition
import TopologyByExample.OpenProblems.Resolved.SymmetricDendrites
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Tactic

/-!
# The union of the members of a piece of a symmetric product

Let `𝒲` be an open, dense and connected set of good points with small connected neighbourhoods in
the `n`-th symmetric product of a continuum `Y`. The union `G` of the members of `𝒲` is an open,
dense, connected and locally path connected subset of `Y`, and its points are ordinary. If one of
them is not an inner point of an arc, then `Y` has a dense open subset homeomorphic to `[0, ∞)`
(`exists_ray_of_isEnd`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {Y : Type} [TopologicalSpace Y] {n : ℕ}

/-- The union of the members. -/
@[expose] public def carrier (𝒲 : Set (SymmetricProductSpace Y n)) : Set Y := ⋃ A ∈ 𝒲, pts A

public theorem subset_carrier {𝒲 : Set (SymmetricProductSpace Y n)} {A : SymmetricProductSpace Y n}
    (hA : A ∈ 𝒲) : pts A ⊆ carrier 𝒲 := subset_biUnion_of_mem (u := pts) hA

variable [T2Space Y] [ConnectedSpace Y] [Nontrivial Y] [NeZero n]
  {𝒲 : Set (SymmetricProductSpace Y n)}

theorem infinite_open (U : Set Y) (hU : IsOpen U) (hne : U.Nonempty) : U.Infinite := by
  obtain ⟨x, hx⟩ := hne
  exact infinite_of_mem_nhds x (hU.mem_nhds hx)

omit [ConnectedSpace Y] [Nontrivial Y] in
theorem exists_sub_member (hW : IsPiece n 𝒲) {U : Set Y} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ A ∈ 𝒲, pts A ⊆ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨A, hA, hAW⟩ := hW.dense.inter_open_nonempty _ (isOpen_subset hU)
    ⟨tuple fun _ ↦ x, by rintro _ ⟨i, rfl⟩; exact hx⟩
  exact ⟨A, hAW, hA⟩

omit [ConnectedSpace Y] [Nontrivial Y] in
public theorem dense_carrier (hW : IsPiece n 𝒲) : Dense (carrier 𝒲) :=
  dense_iff_inter_open.2 fun U hU hne ↦ by
    obtain ⟨A, hA, hAU⟩ := exists_sub_member hW hU hne
    obtain ⟨x, hx⟩ := pts_nonempty A
    exact ⟨x, hAU hx, subset_carrier hA hx⟩

/-- The points of the carrier have small connected neighbourhoods inside the carrier. -/
theorem exists_connected_nhds (hW : IsPiece n 𝒲) {b : Y} (hb : b ∈ carrier 𝒲) {U : Set Y}
    (hU : U ∈ 𝓝 b) : ∃ C ∈ 𝓝 b, IsPreconnected C ∧ C ⊆ U ∩ carrier 𝒲 := by
  classical
  obtain ⟨A, hA, hbA⟩ := mem_iUnion₂.1 hb
  obtain ⟨y, i₀, hy, rfl, hyW⟩ := exists_distinct infinite_open hW.isOpen hA hbA
  obtain ⟨V, hV, hyV, hVd, hVW⟩ := exists_box hy (hW.isOpen.mem_nhds hyW)
  let V' : Fin n → Set Y := fun i ↦ if i = i₀ then V i ∩ interior U else V i
  have hV'V : ∀ i, V' i ⊆ V i := fun i ↦ by
    dsimp only [V']
    split_ifs
    · exact inter_subset_left
    · exact subset_rfl
  have hV'o : ∀ i, IsOpen (V' i) := fun i ↦ by
    dsimp only [V']
    split_ifs
    · exact (hV i).inter isOpen_interior
    · exact hV i
  have hyV' : ∀ i, y i ∈ V' i := fun i ↦ by
    dsimp only [V']
    split_ifs with h
    · exact ⟨hyV i, h ▸ mem_interior_iff_mem_nhds.2 hU⟩
    · exact hyV i
  have hV'U : V' i₀ ⊆ U := by
    dsimp only [V']
    rw [ite_eq_left rfl]
    exact inter_subset_right.trans interior_subset
  obtain ⟨q, hq, hqU, -, hqt⟩ := exists_coords hV'o fun i k h ↦
    (hVd i k h).mono (hV'V i) (hV'V k)
  obtain ⟨𝒞, hC, hCc, hCV⟩ := hW.small _ hyW _
    ((isOpen_family' hV'o).mem_nhds (tuple_mem_family hyV'))
  have hupd : ∀ z ∈ V' i₀, ∀ i, Function.update y i₀ z i ∈ V' i := by
    intro z hz i
    by_cases hi : i = i₀
    · rw [hi, Function.update_self]
      exact hz
    · rw [Function.update_of_ne hi]
      exact hyV' i
  have h2 : Continuous fun z ↦ tuple (Function.update y i₀ z) :=
    continuous_tuple.comp (continuous_const.update i₀ continuous_id)
  refine ⟨q i₀ '' 𝒞, ?_, hCc.image _ ((hq i₀).mono hCV), ?_⟩
  · filter_upwards [(hV'o i₀).mem_nhds (hyV' i₀), h2.continuousAt.preimage_mem_nhds
      (by rwa [Function.update_eq_self])] with z hz hzC
    exact ⟨_, hzC, by rw [hqt _ (hupd z hz), Function.update_self]⟩
  · rintro _ ⟨B, hB, rfl⟩
    have h3 := hqU B (hCV hB) i₀
    refine ⟨hV'U h3, subset_carrier (hVW _ fun i ↦ hV'V i (hupd _ h3 i)) ⟨i₀, ?_⟩⟩
    exact Function.update_self ..

public theorem isOpen_carrier (hW : IsPiece n 𝒲) : IsOpen (carrier 𝒲) :=
  isOpen_iff_mem_nhds.2 fun _ hb ↦ by
    obtain ⟨C, hC, -, hCU⟩ := exists_connected_nhds hW hb univ_mem
    exact mem_of_superset hC (hCU.trans inter_subset_right)

public theorem isConnected_carrier (hW : IsPiece n 𝒲) : IsConnected (carrier 𝒲) := by
  refine ⟨(dense_carrier hW).nonempty, ?_⟩
  intro U V hU hV hc hUne hVne
  obtain ⟨x, hx, hxU⟩ := hUne
  obtain ⟨z, hz, hzV⟩ := hVne
  by_contra hne
  obtain ⟨A, hA, hAU⟩ := exists_sub_member hW ((isOpen_carrier hW).inter hU) ⟨x, hx, hxU⟩
  obtain ⟨B, hB, hzB⟩ := mem_iUnion₂.1 hz
  obtain ⟨C, hC, h1, x', h2, h3⟩ := hW.preconnected _ _ (isOpen_subset hU) (isOpen_meets hV)
    (fun C hC ↦ by
      by_cases h : pts C ⊆ U
      · exact Or.inl h
      · obtain ⟨x, hx, hxU⟩ := not_subset.1 h
        exact Or.inr ⟨x, hx, (hc (subset_carrier hC hx)).resolve_left hxU⟩)
    ⟨A, hA, hAU.trans inter_subset_right⟩ ⟨B, hB, z, hzB, hzV⟩
  exact hne ⟨x', subset_carrier hC h2, h1 h2, h3⟩

theorem locallyConnectedSpace_carrier (hW : IsPiece n 𝒲) : LocallyConnectedSpace (carrier 𝒲) := by
  refine locallyConnectedSpace_iff_connected_subsets.2 fun b U hU ↦ ?_
  obtain ⟨C, hC, hCc, hCU⟩ := exists_connected_nhds hW b.property
    ((isOpen_carrier hW).isOpenMap_subtypeVal.image_mem_nhds hU)
  refine ⟨Subtype.val ⁻¹' C, continuous_subtypeVal.continuousAt.preimage_mem_nhds hC, ?_, ?_⟩
  · rw [← IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
      inter_eq_right.2 (hCU.trans inter_subset_right)]
    exact hCc
  · intro z hz
    obtain ⟨z', hz', h⟩ := (hCU hz).1
    rwa [← Subtype.ext h]

variable [CompactSpace Y] [MetrizableSpace Y]

public theorem locallyPathConnectedSpace_carrier (hW : IsPiece n 𝒲) :
    LocallyPathConnectedSpace (carrier 𝒲) := by
  let := metrizableSpaceMetric Y
  have := (isOpen_carrier hW).isCompletelyMetrizableSpace
  have := locallyConnectedSpace_carrier hW
  exact locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected

omit [CompactSpace Y] [MetrizableSpace Y] in
theorem nontrivial_carrier (hW : IsPiece n 𝒲) : Nontrivial (carrier 𝒲) :=
  (infinite_open _ (isOpen_carrier hW) (dense_carrier hW).nonempty).nontrivial.coe_sort

/-- The continuum has small arcs everywhere. -/
public theorem hasArcs_of_isPiece (hW : IsPiece n 𝒲) : HasArcs Y := by
  intro U hU hne
  have := isConnected_iff_connectedSpace.1 (isConnected_carrier hW)
  have := locallyPathConnectedSpace_carrier hW
  have := nontrivial_carrier hW
  obtain ⟨x, hxU, hx⟩ := (dense_carrier hW).inter_open_nonempty U hU hne
  obtain ⟨J, hJ, hJi, hJU⟩ := SymmetricDendrites.exists_arc_subset
    (hU.preimage (continuous_subtypeVal (p := (· ∈ carrier 𝒲)))) ⟨⟨x, hx⟩, hxU⟩
  obtain ⟨K, h1, h2, -, h3⟩ := exists_line_of_injOn
    (f := fun s : ℝ ↦ (J (projIcc 0 1 zero_le_one s) : Y)) (a := 0) (b := 1) (t := 1 / 2)
    (by norm_num) (continuous_subtypeVal.comp (hJ.comp continuous_projIcc)).continuousOn (by
      intro s hs s' hs' h
      have h3 := hJi (Subtype.ext h)
      rwa [projIcc_of_mem zero_le_one ⟨hs.1.le, hs.2.le⟩,
        projIcc_of_mem zero_le_one ⟨hs'.1.le, hs'.2.le⟩, Subtype.mk.injEq] at h3)
  refine ⟨K, h1, h2, h3.trans ?_⟩
  rintro _ ⟨s, -, rfl⟩
  exact hJU (mem_range_self _)

public theorem ordinary_of_mem_carrier (hW : IsPiece n 𝒲) {b : Y} (hb : b ∈ carrier 𝒲) :
    Ordinary b := by
  obtain ⟨A, hA, hbA⟩ := mem_iUnion₂.1 hb
  exact ordinary_of_good (hasArcs_of_isPiece hW) hW.isOpen hW.good hA hbA

/-- If the carrier has a point which is not an inner point of an arc, then it contains a dense open
ray. -/
public theorem exists_ray_of_isEnd (hW : IsPiece n 𝒲) {y : Y} (hy : y ∈ carrier 𝒲)
    (hye : IsEnd y) :
    ∃ r : Ici (0 : ℝ) → Y, IsEmbedding r ∧ Dense (range r) ∧ IsOpen (range r) := by
  have := isConnected_iff_connectedSpace.1 (isConnected_carrier hW)
  have := locallyPathConnectedSpace_carrier hW
  have := nontrivial_carrier hW
  let := metrizableSpaceMetric Y
  have hGo := isOpen_carrier hW
  obtain ⟨r, hr, hrd, hro⟩ := exists_ray (Z := carrier 𝒲) (fun z J hJ hJi hJz ↦ by
      have h1 := ordinary_of_mem_carrier hW z.property (fun s ↦ (J s : Y))
        (continuous_subtypeVal.comp hJ) (Subtype.val_injective.comp hJi)
        (congrArg Subtype.val hJz)
      refine mem_of_superset (continuous_subtypeVal.continuousAt.preimage_mem_nhds h1) ?_
      rintro x ⟨s, hs⟩
      exact ⟨s, Subtype.ext hs⟩) (y := ⟨y, hy⟩) fun J hJ hJi hJy ↦
        hye (fun s ↦ (J s : Y)) (continuous_subtypeVal.comp hJ) (Subtype.val_injective.comp hJi)
          (congrArg Subtype.val hJy)
  refine ⟨fun s ↦ (r s : Y), IsEmbedding.subtypeVal.comp hr, ?_, ?_⟩
  · have h2 : DenseRange (Subtype.val : carrier 𝒲 → Y) := by
      rw [DenseRange, Subtype.range_coe]
      exact dense_carrier hW
    exact h2.comp hrd continuous_subtypeVal
  · rw [show range (fun s ↦ (r s : Y)) = Subtype.val '' range r from range_comp _ _]
    exact hGo.isOpenMap_subtypeVal _ hro

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
