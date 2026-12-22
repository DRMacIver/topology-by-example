/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Theorems.Consolidated.Sweep30Part03
import TopologyByExample.Theorems.VectorRecognition
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# A countable sum of Euclidean spaces with countable dense sets removed

Deleting a countable dense set from each Euclidean space of dimension at least two
preserves countable dense homogeneity by simultaneous matching of two colours.
Each summand still contains a cube of codimension one but has no compact neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section
open Set Topology TopologicalSpace unitInterval Function
open TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Resolved.DeletedEuclideanSum

open Solutions.Sweep30F1Toolkit

private abbrev E (n : ℕ) := Fin (n + 2) → ℝ
private def D (n : ℕ) : Set (E n) := (exists_countable_dense (E n)).choose
private abbrev Y (n : ℕ) := ↥(D n)ᶜ
private abbrev X := Σ n : ℕ, Y n

private theorem small (n : ℕ) : (D n).Countable :=
  (exists_countable_dense (E n)).choose_spec.1

private theorem dense (n : ℕ) : Dense (D n) :=
  (exists_countable_dense (E n)).choose_spec.2

private theorem cdh (n : ℕ) : CountableDenseHomogeneousSpace (Y n) := by
  refine ⟨fun A B ha hA hb hB ↦ ?_⟩
  have hd := ((small n).dense_compl ℝ).denseRange_subtypeVal
  have hs (F : Set (Y n)) : Disjoint (Subtype.val '' F) (D n) := by
    rw [disjoint_left]
    rintro _ ⟨a, -, rfl⟩ h
    exact a.property h
  obtain ⟨g, hg, he⟩ := twoColor_cdh_of_complete_normedSpace
    (ha.image Subtype.val) (hd.dense_image continuous_subtypeVal hA)
    (hb.image Subtype.val) (hd.dense_image continuous_subtypeVal hB)
    (small n) (dense n) (hs A) (hs B)
  have hm (x : E n) : x ∈ D n ↔ g x ∈ D n := by
    conv_rhs => rw [← he]
    exact (g.injective.mem_set_image).symm
  let f : Y n ≃ₜ Y n := g.subtype (fun x ↦ not_congr (hm x))
  refine ⟨f, ?_⟩
  apply (image_injective.mpr (Subtype.val_injective (p := fun x ↦ x ∈ (D n)ᶜ)))
  rw [image_image, ← hg, image_image]
  rfl

private theorem no_compact (n : ℕ) : NowhereLocallyCompactSpace (Y n) := by
  rw [nowhereLocallyCompactSpace_iff_no_compact_nhds]
  rintro x ⟨K, hk, hc⟩
  rw [nhds_subtype_eq_comap, Filter.mem_comap] at hk
  obtain ⟨U, hx, hs⟩ := hk
  obtain ⟨V, hv, hvo, hxv⟩ := mem_nhds_iff.mp hx
  obtain ⟨d, hd, hd'⟩ := (dense n).inter_open_nonempty V hvo ⟨_, hxv⟩
  have hclosed := (hc.image continuous_subtypeVal).isClosed
  have hn : d ∉ Subtype.val '' K := by
    rintro ⟨z, -, rfl⟩
    exact z.property hd'
  obtain ⟨w, ⟨hw, hout⟩, hw'⟩ := ((small n).dense_compl ℝ).inter_open_nonempty _
    (hvo.inter hclosed.isOpen_compl) ⟨d, hd, hn⟩
  exact hout ⟨⟨w, hw'⟩, hs (hv hw), rfl⟩

private theorem nowhere : NowhereLocallyCompactSpace X := by
  rw [nowhereLocallyCompactSpace_iff_no_compact_nhds]
  rintro ⟨n, x⟩ ⟨K, hk, hc⟩
  exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.mp (no_compact n)) x
    ⟨Sigma.mk n ⁻¹' K, continuous_sigmaMk.continuousAt hk,
      IsClosedEmbedding.sigmaMk.isCompact_preimage hc⟩

private theorem countdim : CountableDimensionalSpace X := by
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  have : DimAtMostOneSpace ℝ := embeddableInRealLine_dimAtMostOne
  have : CountableDimensionalSpace ℝ := dimAtMostOne_secondCountable_regular_countableDimensional
  apply countableDimensional_of_countable_union (S := fun n ↦ range (Sigma.mk (β := Y) n))
  · exact eq_univ_of_forall fun ⟨n, x⟩ ↦ mem_iUnion.mpr ⟨n, x, rfl⟩
  intro n
  have : CountableDimensionalSpace (E n) := fin_countableDimensional (n + 2)
  have : CountableDimensionalSpace (Y n) :=
    countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal
  have h : IsEmbedding (Sigma.mk (β := Y) n) := IsOpenEmbedding.sigmaMk.isEmbedding
  exact Homeomorph.countableDimensionalSpace_of_homeomorph h.toHomeomorph

private theorem cube (n : ℕ) : ∃ f : (Fin (n + 1) → I) → X, Continuous f ∧ Injective f := by
  obtain ⟨r, hr⟩ := (((small n).image (fun x ↦ x 0)).dense_compl ℝ).nonempty
  let g (x : Fin (n + 1) → I) : E n := Fin.cons r (fun i ↦ (x i : ℝ))
  have hg (x : Fin (n + 1) → I) : g x ∈ (D n)ᶜ := fun h ↦ hr ⟨g x, h, rfl⟩
  have hc : Continuous g := by
    apply continuous_pi
    intro i
    cases i using Fin.cases with
    | zero => exact continuous_const
    | succ j => exact continuous_subtypeVal.comp (continuous_apply j)
  refine ⟨fun x ↦ ⟨n, g x, hg x⟩, continuous_sigmaMk.comp (hc.subtype_mk _), ?_⟩
  intro x y h
  have he' : (⟨g x, hg x⟩ : Y n) = ⟨g y, hg y⟩ := eq_of_heq (Sigma.mk.inj h).2
  have he : g x = g y := congrArg Subtype.val he'
  exact funext fun i ↦ Subtype.ext (congrFun he i.succ)

private theorem unbounded : ¬ FiniteDimensionalSpace X := by
  rintro ⟨n, hn⟩
  obtain ⟨f, hf, hi⟩ := cube n
  exact not_coveringDimLe_fin_unitInterval n
    (coveringDimLe_of_isClosedEmbedding (hf.isClosedEmbedding hi) hn)

private theorem complete : IsCompletelyMetrizableSpace X := by
  have : ∀ n, IsCompletelyMetrizableSpace (Y n) := fun n ↦
    (small n).isGδ_compl.isCompletelyMetrizableSpace
  infer_instance

private theorem matching : CountableDenseHomogeneousSpace X := by
  have : ∀ n, CountableDenseHomogeneousSpace (Y n) := cdh
  exact sigma_cdh

private theorem weak : WeaklyInfiniteDimensionalSpace X := by
  have : IsCompletelyMetrizableSpace X := complete
  have : CountableDimensionalSpace X := countdim
  exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- TBE-OP-11610. The sum is weakly infinite-dimensional and exceeds dimension one. -/
public theorem op11610 : FrontierMined.PolishObstructionRowMUA11610 :=
  ⟨X, inferInstance, complete, inferInstance, nowhere, matching,
    fun h ↦ unbounded ⟨1, h.out⟩, weak⟩

/-- TBE-OP-11636. The sum has countable dimension but no finite dimension bound. -/
public theorem op11636 : FrontierMined.PolishObstructionRowMUA11636 :=
  ⟨X, inferInstance, complete, inferInstance, matching, unbounded, countdim, nowhere⟩

private theorem ball_connected (n : ℕ) (x : Y n) (r : ℝ) (hr : 0 < r) :
    IsConnected (Metric.ball x r) := by
  let e : OpenPartialHomeomorph (E n) (E n) := OpenPartialHomeomorph.univBall x.val r
  have heu : e.source = univ := OpenPartialHomeomorph.univBall_source _ _
  have het : e.target = Metric.ball x.val r := OpenPartialHomeomorph.univBall_target _ hr
  have he : Injective e := injOn_univ.mp (heu ▸ e.injOn)
  have hk := (small n).preimage he
  have hn : 1 < Module.rank ℝ (E n) :=
    Module.one_lt_rank_of_one_lt_finrank (by simp [E])
  have hd := (hk.isPathConnected_compl_of_one_lt_rank hn).isConnected
  refine ⟨⟨x, Metric.mem_ball_self hr⟩, IsInducing.subtypeVal.isPreconnected_image.mp ?_⟩
  have heq : Subtype.val '' Metric.ball x r = e '' (e ⁻¹' D n)ᶜ := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩
      have hzt : z.val ∈ e.target := het.symm ▸ (show z.val ∈ Metric.ball x.val r from hz)
      refine ⟨e.symm z.val, ?_, e.right_inv hzt⟩
      change e (e.symm z.val) ∉ D n
      rw [e.right_inv hzt]
      exact z.property
    · rintro ⟨z, hz, rfl⟩
      refine ⟨⟨e z, hz⟩, ?_, rfl⟩
      change e z ∈ Metric.ball x.val r
      rw [← het]
      exact e.map_source (heu.symm ▸ mem_univ _)
  rw [heq]
  exact hd.isPreconnected.image _ (OpenPartialHomeomorph.continuous_univBall _ _).continuousOn

private theorem local_conn : LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  rintro ⟨n, x⟩ U hu
  have h : Sigma.mk (β := Y) n ⁻¹' U ∈ 𝓝 x := continuous_sigmaMk.continuousAt hu
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp h
  exact ⟨Sigma.mk n '' Metric.ball x r, image_subset_iff.mpr hsub,
    isOpenMap_sigmaMk _ Metric.isOpen_ball, mem_image_of_mem _ (Metric.mem_ball_self hr),
    (ball_connected n x r hr).image _ continuous_sigmaMk.continuousOn⟩

private theorem inhomogeneous : ¬ HomogeneousSpace X := by
  intro hh
  obtain ⟨n, hn⟩ := (VectorRecognition.finite_euclidean 2).out
  obtain ⟨f, hf, hi⟩ := cube n
  obtain ⟨v, hv⟩ := ((small 0).dense_compl ℝ).nonempty
  obtain ⟨g, hg⟩ := hh.out (f 0) ⟨0, v, hv⟩
  have hπ : Continuous (Sigma.fst : X → ℕ) := continuous_sigma_iff.mpr fun _ ↦ continuous_const
  have hzero (t : Fin (n + 1) → I) : (g (f t)).fst = 0 := by
    have e := (hπ.comp (g.continuous.comp hf)).isConst_of_preconnectedSpace t 0
    change (g (f t)).fst = (g (f 0)).fst at e
    rw [e, hg]
  have hsub (t : Fin (n + 1) → I) : ∃ y : Y 0, Sigma.mk 0 y = g (f t) := by
    have h := hzero t
    generalize g (f t) = a at *
    obtain ⟨j, y⟩ := a
    change j = 0 at h
    subst j
    exact ⟨y, rfl⟩
  choose b hb using hsub
  have hc : Continuous b := by
    have h : IsEmbedding (Sigma.mk (β := Y) 0) := IsOpenEmbedding.sigmaMk.isEmbedding
    apply h.isInducing.continuous_iff.mpr
    exact (g.continuous.comp hf).congr (fun t ↦ (hb t).symm)
  have hinj : Injective b := fun a b' e ↦ hi (g.injective
    ((hb a).symm.trans ((congrArg (Sigma.mk (β := Y) 0) e).trans (hb b'))))
  exact not_coveringDimLe_fin_unitInterval n (coveringDimLe_of_isClosedEmbedding
    ((continuous_subtypeVal.comp hc).isClosedEmbedding (Subtype.val_injective.comp hinj)) hn)

/-- TBE-OP-11630. The connected cubes prevent transitivity between all summands. -/
public theorem op11630 : FrontierMined.PolishObstructionRowMUA11630 :=
  ⟨X, inferInstance, complete, inferInstance, local_conn, nowhere, inhomogeneous, matching, weak⟩

end TopologyByExample.OpenProblems.Resolved.DeletedEuclideanSum
