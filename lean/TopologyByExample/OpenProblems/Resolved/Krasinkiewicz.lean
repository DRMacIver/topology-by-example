/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.SpiralSet
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.Consolidated.Deep
import Mathlib.Tactic

/-!
# Two problems of Krasinkiewicz on one-dimensional sets in space

Let `A` be the one-dimensional subset `spiral` of `ℝ³`. A continuum in the complement of `A` that
joins a point at height `0` to a point at height `1` has dimension at least two, which refutes the
statement of Houston Problem 190.

Houston Problem 191 asks for a set `B ⊇ A` of the same dimension as `A` whose complement has the
complementary dimension, here one. Given such a `B`, two pairs of opposite faces of the unit cube
have partitions `L₀` and `L₁` with `L₀ ∩ L₁ ∩ B = ∅`. By Alexandroff's theorem on essential
partitions `L₀ ∩ L₁` meets every level between `0` and `1`, so it is a compact subset of `Bᶜ` of
dimension at least two.

The two problems are Problems 190 and 191 of the University of Houston Problem Book.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.WobblingLines

open HoustonAndNadlerContinua PolishSpaces

/-- Houston Problem 190 has a negative answer in `ℝ³`. -/
theorem op0703 : ¬ KrasinkiewiczCodimensionTwoComplementOneDimContinuum := by
  intro h
  have h0 : (0 : Fin 3 → ℝ) ∉ spiral := fun hx ↦ hx.1.ne_zero rfl
  have h1 : (1 : Fin 3 → ℝ) ∉ spiral := fun hx ↦ hx.1.ne_one rfl
  obtain ⟨K, hKA, hKc, hKconn, hx, hy, hdim⟩ := h 3 le_rfl spiral coveringDimLe_spiral 0 1 h0 h1
  refine not_coveringDimLe_one_of_crossing hKc.isClosed (disjoint_left.2 hKA) ?_ hdim
  intro t ht _
  have hI := (hKconn.isPreconnected.image (fun x : Fin 3 → ℝ ↦ x 2)
    (continuous_apply 2).continuousOn).ordConnected.out (mem_image_of_mem _ hx)
    (mem_image_of_mem _ hy)
  exact hI ⟨ht.1.le, ht.2.le⟩

private theorem disjoint_closure_aux {X : Type*} [TopologicalSpace X] {S : Set X} {U V : Set S}
    (hU : IsOpen U) (hUV : Disjoint U V) {A₀ A₁ N : Set X} (hA₁ : IsClosed A₁) (hN : IsOpen N)
    (hA₀N : A₀ ⊆ N) (hNU : (Subtype.val ⁻¹' N : Set S) ⊆ U) (hA : Disjoint A₀ A₁)
    (hUA : (Subtype.val ⁻¹' A₁ : Set S) ⊆ V) :
    Disjoint (Subtype.val '' U ∪ A₀) (closure (Subtype.val '' V ∪ A₁)) := by
  rw [closure_union, hA₁.closure_eq]
  refine disjoint_left.2 ?_
  rintro x (⟨y, hy, rfl⟩ | hx) (hxV | hxA)
  · obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
    obtain ⟨_, hzO, z, hz, rfl⟩ := mem_closure_iff.1 hxV O hO hy
    exact disjoint_left.1 hUV hzO hz
  · exact disjoint_left.1 hUV hy (hUA hxA)
  · obtain ⟨_, hzN, z, hz, rfl⟩ := mem_closure_iff.1 hxV N hN (hA₀N hx)
    exact disjoint_left.1 hUV (hNU hzN) hz
  · exact disjoint_left.1 hA hx hxA

/-- A partition in a subspace between the traces of closed neighbourhoods extends to a partition in
the whole space. -/
theorem exists_partition_extension {X : Type*} [TopologicalSpace X] [CompletelyNormalSpace X]
    {S : Set X} {P : Set S} {A₀ A₁ N₀ N₁ C₀ C₁ : Set X} (hA₀ : IsClosed A₀) (hA₁ : IsClosed A₁)
    (hN₀ : IsOpen N₀) (hN₁ : IsOpen N₁) (h₀ : A₀ ⊆ N₀) (h₁ : A₁ ⊆ N₁) (hC₀ : N₀ ⊆ C₀)
    (hC₁ : N₁ ⊆ C₁) (hA : Disjoint A₀ A₁)
    (hP : IsPartitionBetween P (Subtype.val ⁻¹' C₀) (Subtype.val ⁻¹' C₁)) :
    ∃ L : Set X, IsPartitionBetween L A₀ A₁ ∧ (Subtype.val ⁻¹' L : Set S) ⊆ P := by
  obtain ⟨-, U, V, hU, hV, hUV, hCU, hCV, hP⟩ := hP
  have d₁ : Disjoint (Subtype.val '' U ∪ A₀) (closure (Subtype.val '' V ∪ A₁)) :=
    disjoint_closure_aux hU hUV hA₁ hN₀ h₀ ((preimage_mono hC₀).trans hCU) hA
      ((preimage_mono (h₁.trans hC₁)).trans hCV)
  have d₂ : Disjoint (Subtype.val '' V ∪ A₁) (closure (Subtype.val '' U ∪ A₀)) :=
    disjoint_closure_aux hV hUV.symm hA₀ hN₁ h₁ ((preimage_mono hC₁).trans hCV) hA.symm
      ((preimage_mono (h₀.trans hC₀)).trans hCU)
  obtain ⟨O₀, O₁, ho₀, ho₁, hs₀, hs₁, hd⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal d₂.symm d₁)
  refine ⟨(O₀ ∪ O₁)ᶜ, ⟨(ho₀.union ho₁).isClosed_compl, O₀, O₁, ho₀, ho₁, hd,
    subset_union_right.trans hs₀, subset_union_right.trans hs₁, (compl_compl _).symm⟩, ?_⟩
  intro x hx
  by_contra hxP
  have : x ∈ U ∪ V := hP ▸ hxP
  rcases this with h | h
  · exact hx (Or.inl (hs₀ (Or.inl ⟨x, h, rfl⟩)))
  · exact hx (Or.inr (hs₁ (Or.inl ⟨x, h, rfl⟩)))

/-- The inclusion of the unit cube in space. -/
private def cubeVal (y : Fin 3 → unitInterval) : Fin 3 → ℝ := fun i ↦ (y i : ℝ)

private theorem continuous_cubeVal : Continuous cubeVal :=
  continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)

private theorem injective_cubeVal : Function.Injective cubeVal := fun _ _ h ↦
  funext fun i ↦ Subtype.ext (congrFun h i)

/-- If `B` has covering dimension at most one, some compact set in the complement of `B` meets every
level between `0` and `1`. -/
theorem exists_crossing {B : Set (Fin 3 → ℝ)} (hB : OpenProblems.CoveringDimLe 1 B) :
    ∃ K : Set (Fin 3 → ℝ), IsCompact K ∧ Disjoint K B ∧
      ∀ t ∈ Ioo (0 : ℝ) 1, ∃ x ∈ K, x 2 = t := by
  let S : Set (Fin 3 → unitInterval) := cubeVal ⁻¹' B
  have hS : TopologyByExample.CoveringDimLe S 1 := by
    let f : S → B := fun y ↦ ⟨cubeVal y.val, y.property⟩
    have he : IsClosedEmbedding cubeVal := continuous_cubeVal.isClosedEmbedding injective_cubeVal
    have hf : IsClosedEmbedding f := by
      refine ⟨⟨?_, fun x y h ↦ Subtype.ext (injective_cubeVal (congrArg Subtype.val h))⟩, ?_⟩
      · exact IsInducing.subtypeVal.of_comp_iff.1 (he.isInducing.comp IsInducing.subtypeVal)
      · have : range f = Subtype.val ⁻¹' range cubeVal := by
          ext x
          constructor
          · rintro ⟨y, rfl⟩
            exact ⟨y.val, rfl⟩
          · rintro ⟨y, hy⟩
            exact ⟨⟨y, by change cubeVal y ∈ B; rw [hy]; exact x.property⟩, Subtype.ext hy⟩
        rw [this]
        exact he.isClosed_range.preimage continuous_subtypeVal
    exact DimBasic.coveringDimLe_iff.1 (DimBasic.coveringDimLe_of_isClosedEmbedding hf hB)
  have hco : ∀ i : Fin 3, Continuous fun y : Fin 3 → unitInterval ↦ (y i : ℝ) := fun i ↦
    continuous_subtypeVal.comp (continuous_apply i)
  let lo : Fin 3 → Set (Fin 3 → unitInterval) := fun i ↦ {y | (y i : ℝ) ≤ 1 / 4}
  let hi : Fin 3 → Set (Fin 3 → unitInterval) := fun i ↦ {y | 3 / 4 ≤ (y i : ℝ)}
  obtain ⟨P, hP, hPe⟩ :=
    OpenProblems.Solutions.Deep1PolishHighDimTD.exists_empty_iInter_partitions_of_coveringDimLe
      hS (fun i ↦ Subtype.val ⁻¹' lo i.castSucc) (fun i ↦ Subtype.val ⁻¹' hi i.castSucc)
      (fun i ↦ ⟨(isClosed_le (hco _) continuous_const).preimage continuous_subtypeVal,
        (isClosed_le continuous_const (hco _)).preimage continuous_subtypeVal,
        disjoint_left.2 fun x h1 h2 ↦ by
          have h1' : (x.val i.castSucc : ℝ) ≤ 1 / 4 := h1
          have h2' : 3 / 4 ≤ (x.val i.castSucc : ℝ) := h2
          linarith⟩)
  have hface : ∀ (i : Fin 3) (c : unitInterval), IsClosed {y : Fin 3 → unitInterval | y i = c} :=
    fun i c ↦ isClosed_eq (continuous_apply i) continuous_const
  have hL : ∀ i : Fin 2, ∃ L : Set (Fin 3 → unitInterval),
      IsPartitionBetween L {y | y i.castSucc = 0} {y | y i.castSucc = 1} ∧
        (Subtype.val ⁻¹' L : Set S) ⊆ P i := fun i ↦
    exists_partition_extension (N₀ := {y | (y i.castSucc : ℝ) < 1 / 4})
      (N₁ := {y | 3 / 4 < (y i.castSucc : ℝ)}) (hface _ _) (hface _ _)
      (isOpen_lt (hco _) continuous_const) (isOpen_lt continuous_const (hco _))
      (fun y hy ↦ by
        have : y i.castSucc = 0 := hy
        change (y i.castSucc : ℝ) < 1 / 4
        rw [this]; norm_num)
      (fun y hy ↦ by
        have : y i.castSucc = 1 := hy
        change 3 / 4 < (y i.castSucc : ℝ)
        rw [this]; norm_num)
      (fun y hy ↦ le_of_lt (show (y i.castSucc : ℝ) < 1 / 4 from hy))
      (fun y hy ↦ le_of_lt (show 3 / 4 < (y i.castSucc : ℝ) from hy))
      (disjoint_left.2 fun y h1 h2 ↦ zero_ne_one ((show y _ = 0 from h1).symm.trans h2)) (hP i)
  choose L hLp hLP using hL
  let K' : Set (Fin 3 → unitInterval) := L 0 ∩ L 1
  have hK' : IsCompact K' := ((hLp 0).1.inter (hLp 1).1).isCompact
  refine ⟨cubeVal '' K', hK'.image continuous_cubeVal, disjoint_left.2 ?_, fun t ht ↦ ?_⟩
  · rintro _ ⟨y, hy, rfl⟩ hyB
    have hmem : (⟨y, hyB⟩ : S) ∈ ⋂ i, P i := mem_iInter.2 fun i ↦ by
      fin_cases i
      · exact hLP 0 hy.1
      · exact hLP 1 hy.2
    rw [hPe] at hmem
    exact hmem
  · let c : unitInterval := ⟨t, ht.1.le, ht.2.le⟩
    have hc0 : (0 : unitInterval) < c := ht.1
    have hc1 : c < (1 : unitInterval) := ht.2
    have hlast : IsPartitionBetween {y : Fin 3 → unitInterval | y 2 = c} {y | y 2 = 0}
        {y | y 2 = 1} := by
      refine ⟨hface 2 c, {y | y 2 < c}, {y | c < y 2},
        isOpen_lt (continuous_apply 2) continuous_const,
        isOpen_lt continuous_const (continuous_apply 2),
        disjoint_left.2 fun y h1 h2 ↦ lt_asymm (show y 2 < c from h1) h2,
        fun y hy ↦ ?_, fun y hy ↦ ?_, ?_⟩
      · change y 2 < c
        rwa [show y 2 = 0 from hy]
      · change c < y 2
        rwa [show y 2 = 1 from hy]
      · ext y
        exact (lt_or_lt_iff_ne (a := y 2) (b := c))
    obtain ⟨y, hy⟩ := cube_partition_nonempty_iInter 3
      ![L 0, L 1, {y : Fin 3 → unitInterval | y 2 = c}] (fun i ↦ by
        fin_cases i
        · exact hLp 0
        · exact hLp 1
        · exact hlast)
    rw [mem_iInter] at hy
    have h2 : y 2 = c := hy 2
    exact ⟨cubeVal y, ⟨y, ⟨hy 0, hy 1⟩, rfl⟩, congrArg Subtype.val h2⟩

/-- Houston Problem 191 has a negative answer for one-dimensional sets in `ℝ³`. -/
theorem op0497 : ¬ KrasinkiewiczEuclideanDimensionComplementTightEnlargement := by
  intro h
  obtain ⟨B, hAB, hB, -, hBc, -⟩ := h 3 1 (by norm_num) spiral coveringDimLe_spiral
    fun _ ↦ not_coveringDimLe_zero_spiral
  obtain ⟨K, hK, hKB, hl⟩ := exists_crossing hB
  refine not_coveringDimLe_one_of_crossing hK.isClosed (hKB.mono_right hAB)
    (fun t ht _ ↦ hl t ht) ?_
  have hsub : K ⊆ Bᶜ := fun x hx hxB ↦ disjoint_left.1 hKB hx hxB
  refine DimBasic.coveringDimLe_of_isClosedEmbedding (f := inclusion hsub) ?_ hBc
  exact ⟨IsEmbedding.inclusion hsub, by
    rw [range_inclusion]
    exact hK.isClosed.preimage continuous_subtypeVal⟩

end TopologyByExample.OpenProblems.Resolved.WobblingLines
