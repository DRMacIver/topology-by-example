/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.Operators.DiscreteProductTransfers
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Local connectivity and homogeneity of two disjoint circles

We formalize the example recorded in issue 46. The two circles form a homogeneous
compact metrizable space of dimension at most one. They admit real charts, so
every map from a sphere into a sufficiently small neighbourhood extends over the
disk, by the interval form of Tietze extension. A homeomorphism preserves whether
two points lie in the same component. The example therefore answers the two
questions as stated, leaving their connected variants open.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Topology TopologicalSpace Set

namespace TopologyByExample.OpenProblems.Resolved.TwoCirclesLocalConnectivity

open PearlTopologyProceedings1

private abbrev Pair := Bool × Circle

private theorem homogeneous : IsHomogeneousSpace Pair := by
  rintro ⟨i, x⟩ ⟨j, y⟩
  let e : Bool ≃ₜ Bool :=
    ⟨Equiv.swap i j, continuous_of_discreteTopology, continuous_of_discreteTopology⟩
  refine ⟨e.prodCongr (Homeomorph.mulLeft (y * x⁻¹)), ?_⟩
  exact Prod.ext (Equiv.swap_apply_left i j) (inv_mul_cancel_right y x)

private theorem not_two : ¬ IsTwoHomogeneous Pair := by
  have : Infinite Circle := Circle.infinite
  exact fun h ↦ HomeoGroups.Copies.not_stronglyTwoHomogeneousSpace
    (D := Bool) (X := Circle) ⟨h⟩

private theorem dimension : OpenProblems.CoveringDimLe 1 Pair := by
  have : DimAtMostOneSpace Circle := PolishSpaces.circle_dimAtMostOne
  exact Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.prod_dimAtMostOne_of_discrete (X := Bool) (Y := Circle)).out

private theorem chart (x : Pair) :
    ∃ f : ℝ → Pair, IsOpenEmbedding f ∧ f 0 = x := by
  let e := Circle.nonempty_onePoint_real_homeomorph.some
  let h := e.trans (Homeomorph.mulLeft (x.2 * (e (0 : ℝ))⁻¹))
  have hi : IsOpenEmbedding (Prod.mk x.1 : Circle → Pair) := by
    refine ⟨isEmbedding_prodMkRight _, ?_⟩
    have hr : range (Prod.mk x.1 : Circle → Pair) = Prod.fst ⁻¹' {x.1} := by
      ext p
      exact ⟨by rintro ⟨z, rfl⟩; rfl, fun h ↦ ⟨p.2, Prod.ext (Eq.symm h) rfl⟩⟩
    rw [hr]
    exact (isOpen_discrete _).preimage continuous_fst
  refine ⟨_, hi.comp (h.isOpenEmbedding.comp OnePoint.isOpenEmbedding_coe), ?_⟩
  simp [h]

private theorem local_extension (x : Pair) (U : Set Pair) (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set Pair, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      ∀ (S D : Type) [TopologicalSpace S] [TopologicalSpace D] [NormalSpace D]
        (i : S → D), IsClosedEmbedding i → ∀ g : S → V, Continuous g →
          ∃ G : D → U, Continuous G ∧ ∀ v, (G (i v)).val = (g v).val := by
  obtain ⟨f, hf, hf0⟩ := chart x
  have h0 : (0 : ℝ) ∈ f ⁻¹' U := by simpa only [mem_preimage, hf0]
  obtain ⟨a, b, hm, hs⟩ :=
    mem_nhds_iff_exists_Ioo_subset.mp ((ho.preimage hf.continuous).mem_nhds h0)
  refine ⟨f '' Ioo a b, hf.isOpenMap _ isOpen_Ioo, ⟨0, hm, hf0⟩,
    image_subset_iff.mpr hs, ?_⟩
  intro S D _ _ _ i hi g hg
  choose v hv he using fun s ↦ (g s).property
  have hc : Continuous v := by
    apply hf.isEmbedding.isInducing.continuous_iff.mpr
    exact (show f ∘ v = Subtype.val ∘ g from funext he).symm ▸
      (continuous_subtypeVal.comp hg)
  obtain ⟨w, hw, hwv⟩ :=
    (⟨v, hc⟩ : C(S, ℝ)).exists_extension_forall_mem_of_isClosedEmbedding hv ⟨0, hm⟩ hi
  refine ⟨fun d ↦ ⟨f (w d), hs (hw d)⟩, (hf.continuous.comp w.continuous).subtype_mk _, ?_⟩
  intro s
  exact (congrArg f (congrFun hwv s)).trans (he s)

private theorem lc (k : ℕ) (x : Pair) (U : Set Pair) (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set Pair, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      let q := fun v : Fin (k + 1) → ℝ ↦ ∑ i, (v i) ^ 2
      ∀ g : {v // q v = 1} → V, Continuous g →
        ∃ G : {v // q v ≤ 1} → U, Continuous G ∧
          ∀ v, (G ⟨v.val, v.property.le⟩).val = (g v).val := by
  obtain ⟨V, hv, h, hs, he⟩ := local_extension x U ho hx
  refine ⟨V, hv, h, hs, ?_⟩
  let q := fun v : Fin (k + 1) → ℝ ↦ ∑ i, (v i) ^ 2
  have hq : Continuous q := by unfold q; fun_prop
  have hsub : {v | q v = 1} ⊆ {v | q v ≤ 1} := fun _ h ↦ le_of_eq h
  exact he _ _ (inclusion hsub) (IsClosedEmbedding.inclusion hsub
    ((isClosed_eq hq continuous_const).preimage continuous_subtypeVal))

/-- TBE-OP-1229 fails for two disjoint circles. -/
theorem not_two_homogeneous : ¬ PearlG31HomogeneousCompactMetricLcInfTwoHomog :=
  fun h ↦ not_two (h Pair inferInstance inferInstance homogeneous lc)

/-- TBE-OP-4307 holds with n = 0 for the same compact metric space. -/
theorem exists_example : PearlH39HomogCompactMetricLcNDimLtNPlusTwo :=
  ⟨0, Pair, inferInstance, inferInstance, inferInstance, homogeneous, dimension, not_two,
    fun k _ ↦ lc k⟩

end TopologyByExample.OpenProblems.Resolved.TwoCirclesLocalConnectivity
