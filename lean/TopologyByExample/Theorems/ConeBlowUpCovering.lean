/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeBlowUp
public import TopologyByExample.Theorems.PseudocompactMeta
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.MetacompactRetracts

/-!
# Covering, size and semiregularity laws for cone blow-ups

Let `Z` be the cone blow-up of a metric space `M` at `p` with fibre `D`. On the open set of points
whose cone coordinate has positive height, the base coordinate of the cone is a retraction onto the
fibre, and the rest of `Z` is a copy of the metrizable space `M ∖ {p}`.

## Main results

* `TopologyByExample.ConeBlowUp.metacompactSpace_iff`,
  `TopologyByExample.ConeBlowUp.countablyMetacompactSpace_iff`: (countable) metacompactness of `Z`
  is that of `D`.
* `TopologyByExample.ConeBlowUp.not_countablyParacompactSpace_of_not`,
  `TopologyByExample.ConeBlowUp.not_countablyTightSpace_of_not`: reflection from the closed fibre.
* `TopologyByExample.ConeBlowUp.not_pseudocompactSpace`: `Z` is not pseudocompact if `M` is not
  compact.
* `TopologyByExample.ConeBlowUp.cardinality`, `TopologyByExample.ConeBlowUp.not_cardinality_le`.
* `TopologyByExample.ConeBlowUp.semiregularSpace`: `Z` is semiregular if `D` is.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

namespace ConeBlowUp

open MillerConeBlowUp (oscCurve rightEnd slotOf mem_Ioc_of_slotOf oscCurve_eq_apex_of_rightEnd
  rayMap oscCurve_eq_rayMap_of_mem_Ioo height_rayMap leftEnd leftEnd_pos tent visitIdx)

variable {M : Type*} [MetricSpace M] {p : M} {D : Type*} [TopologicalSpace D]
  [Nonempty D] [SeparableSpace D]

/-! ### The retraction onto the fibre -/

/-- The base coordinate of a point of the cone, arbitrary at the apex. -/
private def coord : UniformCone D → D
  | none => Classical.arbitrary D
  | some q => q.1

omit [SeparableSpace D] in
private theorem continuousAt_coord (q : D × ConeHeight) :
    ContinuousAt (coord (D := D)) (UniformCone.of q) :=
  UniformCone.isOpenEmbedding_of.continuousAt_iff.mp
    (show ContinuousAt (Prod.fst : D × ConeHeight → D) q from continuous_fst.continuousAt)

omit [TopologicalSpace D] [Nonempty D] [SeparableSpace D] in
private theorem exists_of_height {z : UniformCone D} (hz : 0 < UniformCone.height z) :
    ∃ q, z = UniformCone.of q := by
  cases z with
  | none => exact (lt_irrefl _ hz).elim
  | some q => exact ⟨q, rfl⟩

/-- The points whose cone coordinate has positive height. -/
private def upper : Set (ConeBlowUp M p D) := {z | 0 < UniformCone.height z.val.2}

private theorem continuous_height' :
    Continuous fun z : ConeBlowUp M p D ↦ UniformCone.height z.val.2 :=
  UniformCone.continuous_height.comp (continuous_snd.comp continuous_subtypeVal)

private theorem isOpen_upper : IsOpen (upper (M := M) (p := p) (D := D)) :=
  isOpen_lt continuous_const continuous_height'

private theorem continuousOn_coord :
    ContinuousOn (fun z : ConeBlowUp M p D ↦ coord z.val.2) upper := by
  intro z hz
  obtain ⟨q, hq⟩ := exists_of_height hz
  refine (ContinuousAt.comp (g := coord (D := D)) (f := fun z : ConeBlowUp M p D ↦ z.val.2) ?_
    (continuous_snd.comp continuous_subtypeVal).continuousAt).continuousWithinAt
  rw [hq]
  exact continuousAt_coord q

private theorem fibre_mem_upper (d : D) : fibre (M := M) (p := p) d ∈ upper :=
  show (0 : ℝ) < 1 from one_pos

private theorem compl_range_fibre :
    (range (fibre (M := M) (p := p) (D := D)))ᶜ ⊆ range graph := fun z hz ↦
  (mem_range_graph_iff z).mpr fun h ↦ hz ((mem_range_fibre_iff z).mpr h)

/-! ### Covering properties -/

/-- The blow-up is metacompact exactly when the fibre is. -/
theorem metacompactSpace_iff : MetacompactSpace (ConeBlowUp M p D) ↔ MetacompactSpace D := by
  refine ⟨fun _ ↦ (isClosedEmbedding_fibre (M := M) (p := p)).metacompactSpace, fun _ ↦ ?_⟩
  exact metacompactSpace_of_neighbourhood_retract (G := ({p}ᶜ : Set M))
    isClosedEmbedding_fibre.continuous isOpen_upper continuousOn_coord fibre_mem_upper
    (fun _ ↦ rfl) isOpenEmbedding_graph compl_range_fibre

/-- The blow-up is countably metacompact exactly when the fibre is. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (ConeBlowUp M p D) ↔ CountablyMetacompactSpace D := by
  refine ⟨fun _ ↦ (isClosedEmbedding_fibre (M := M) (p := p)).countablyMetacompactSpace,
    fun _ ↦ ?_⟩
  exact countablyMetacompactSpace_of_neighbourhood_retract (G := ({p}ᶜ : Set M))
    isClosedEmbedding_fibre.continuous isOpen_upper continuousOn_coord fibre_mem_upper
    (fun _ ↦ rfl) isOpenEmbedding_graph compl_range_fibre

/-- If the fibre is not countably paracompact, neither is the blow-up. -/
theorem not_countablyParacompactSpace_of_not (h : ¬CountablyParacompactSpace D) :
    ¬CountablyParacompactSpace (ConeBlowUp M p D) := fun _ ↦
  h (isClosedEmbedding_fibre (M := M) (p := p)).countablyParacompactSpace

/-- If the fibre is not countably tight, neither is the blow-up. -/
theorem not_countablyTightSpace_of_not (h : ¬CountablyTightSpace D) :
    ¬CountablyTightSpace (ConeBlowUp M p D) :=
  TailCleanupMainClosures.not_countablyTightSpace_of_isInducing
    (isClosedEmbedding_fibre (M := M) (p := p)).isInducing h

/-- The blow-up over a noncompact metric space is not pseudocompact. -/
theorem not_pseudocompactSpace (h : ¬CompactSpace M) :
    ¬PseudocompactSpace (ConeBlowUp M p D) := fun _ ↦ by
  have := PseudocompactSpace.of_surjective (continuous_proj (M := M) (p := p) (D := D))
    surjective_proj
  exact h compactSpace_of_pseudocompact_metacompact

/-- If `M ∖ {p}` is connected with more than one point, the blow-up has a nontrivial convergent
sequence. -/
theorem not_sequentiallyDiscreteSpace (h : IsPreconnected ({p}ᶜ : Set M))
    (hn : ({p}ᶜ : Set M).Nontrivial) : ¬SequentiallyDiscreteSpace (ConeBlowUp M p D) := by
  intro hd
  have : PreconnectedSpace ({p}ᶜ : Set M) := isPreconnected_iff_preconnectedSpace.mp h
  have : Nontrivial ({p}ᶜ : Set M) := hn.coe_sort
  have hs : SequentiallyDiscreteSpace ({p}ᶜ : Set M) := ⟨fun u x hu ↦
    (hd.eventually_eq_of_tendsto (graph ∘ u) (graph x)
      ((isOpenEmbedding_graph.continuous.tendsto x).comp hu)).mono fun _ hn ↦ graph_injective hn⟩
  have := SequentiallyDiscreteSpace.discreteTopology (X := ({p}ᶜ : Set M))
  exact _root_.not_subsingleton ({p}ᶜ : Set M) PreconnectedSpace.trivial_of_discrete

/-! ### Cardinality -/

/-- Over a base of cardinality `𝔠`, a fibre with at most `𝔠` points gives a blow-up of
cardinality `𝔠`. -/
theorem cardinality {M D : Type} [MetricSpace M] {p : M} [TopologicalSpace D] [Nonempty D]
    [SeparableSpace D] (hM : #M = 𝔠) (hD : #D ≤ 𝔠) : #(ConeBlowUp M p D) = 𝔠 := by
  refine le_antisymm ?_ (hM ▸ mk_le_of_surjective (surjective_proj (p := p) (D := D)))
  have hs : Function.Surjective (Sum.elim (graph (M := M) (p := p) (D := D)) fibre) := by
    intro z
    by_cases hz : z ∈ range (fibre (M := M) (p := p) (D := D))
    · obtain ⟨d, rfl⟩ := hz
      exact ⟨Sum.inr d, rfl⟩
    · obtain ⟨x, rfl⟩ := compl_range_fibre hz
      exact ⟨Sum.inl x, rfl⟩
  calc #(ConeBlowUp M p D) ≤ #(({p}ᶜ : Set M) ⊕ D) := mk_le_of_surjective hs
    _ ≤ 𝔠 + 𝔠 := by
      rw [mk_sum, lift_id, lift_id]
      exact add_le_add ((mk_subtype_le _).trans hM.le) hD
    _ = 𝔠 := add_eq_self aleph0_le_continuum

/-- A blow-up with more than `𝔠` points in the fibre has more than `𝔠` points. -/
theorem not_cardinality_le {M D : Type} [MetricSpace M] {p : M} [TopologicalSpace D] [Nonempty D]
    [SeparableSpace D] (hD : ¬#D ≤ 𝔠) : ¬#(ConeBlowUp M p D) ≤ 𝔠 := fun h ↦
  hD ((mk_le_of_injective (fibre_injective (M := M) (p := p))).trans h)

/-! ### Semiregularity -/

/-- A space is semiregular if each open neighbourhood of a point contains the interior of the
closure of a smaller one. -/
theorem _root_.TopologyByExample.semiregularSpace_of_interior_closure
    {X : Type*} [TopologicalSpace X] (h : ∀ (x : X) (W : Set X), IsOpen W → x ∈ W →
      ∃ U, IsOpen U ∧ x ∈ U ∧ interior (closure U) ⊆ W) : SemiregularSpace X := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun x W hx hW ↦ ?_⟩
  · rw [← show interior (closure s) = s from hs]
    exact isOpen_interior
  · obtain ⟨U, hU, hxU, hUW⟩ := h x W hW hx
    exact ⟨_, isRegularOpen_interior_closure U, interior_maximal subset_closure hU hxU, hUW⟩

/-- The collar of radius `ε` around the part `V` of the fibre. -/
private def collar' (V : Set D) (ε : ℝ) : Set (ConeBlowUp M p D) :=
  {z | dist (proj z) p < ε ∧ 1 - ε < UniformCone.height z.val.2 ∧ coord z.val.2 ∈ V}

private theorem isOpen_collar' {V : Set D} (hV : IsOpen V) {ε : ℝ} (hε : ε ≤ 1) :
    IsOpen (collar' (M := M) (p := p) V ε) := by
  have h : collar' (M := M) (p := p) V ε =
      {z | dist (proj z) p < ε} ∩ ({z | 1 - ε < UniformCone.height z.val.2} ∩
        (upper ∩ (fun z ↦ coord z.val.2) ⁻¹' V)) := by
    ext z
    exact ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, show 0 < UniformCone.height z.val.2 by linarith, h₃⟩,
      fun ⟨h₁, h₂, _, h₃⟩ ↦ ⟨h₁, h₂, h₃⟩⟩
  rw [h]
  exact (isOpen_lt (continuous_proj.dist continuous_const) continuous_const).inter
    ((isOpen_lt continuous_const continuous_height').inter
      (continuousOn_coord.isOpen_inter_preimage isOpen_upper hV))

private theorem exists_collar_subset {W : Set (ConeBlowUp M p D)} (hWo : IsOpen W) {d : D}
    (hdW : fibre (M := M) (p := p) d ∈ W) :
    ∃ (V : Set D) (ε : ℝ), IsOpen V ∧ d ∈ V ∧ 0 < ε ∧ ε < 1 ∧
      collar' (M := M) (p := p) V ε ⊆ W := by
  obtain ⟨O, hOo, rfl⟩ := isOpen_induced_iff.mp hWo
  obtain ⟨U₁, U₂, hU₁o, hU₂o, hpU₁, hbU₂, hprod⟩ := isOpen_prod_iff.mp hOo _ _ hdW
  obtain ⟨r₁, hr₁, hball⟩ := Metric.isOpen_iff.mp hU₁o p hpU₁
  obtain ⟨V, T, hVo, hTo, hdV, h1T, hVT⟩ :=
    isOpen_prod_iff.mp (hU₂o.preimage UniformCone.continuous_of) d ⟨1, by norm_num, le_rfl⟩ hbU₂
  obtain ⟨r₂, hr₂, hball₂⟩ := Metric.isOpen_iff.mp hTo _ h1T
  refine ⟨V, min (min r₁ r₂) (1 / 2), hVo, hdV, lt_min (lt_min hr₁ hr₂) (by norm_num),
    (min_le_right _ _).trans_lt (by norm_num), ?_⟩
  rintro z ⟨hdist, hh, hV⟩
  have h₁ : min (min r₁ r₂) (1 / 2) ≤ r₁ := (min_le_left _ _).trans (min_le_left _ _)
  have h₂ : min (min r₁ r₂) (1 / 2) ≤ r₂ := (min_le_left _ _).trans (min_le_right _ _)
  have h₃ : min (min r₁ r₂) (1 / 2 : ℝ) ≤ 1 / 2 := min_le_right _ _
  obtain ⟨⟨d', t⟩, hq⟩ := exists_of_height
    (show 0 < UniformCone.height z.val.2 by linarith)
  refine hprod ⟨hball (hdist.trans_le h₁), ?_⟩
  rw [hq] at hh hV ⊢
  refine hVT ⟨hV, hball₂ ?_⟩
  change |t.val - 1| < r₂
  change _ < t.val at hh
  rw [abs_lt]
  constructor <;> linarith [t.property.2]

/-- Near a point of the graph of positive height, the base coordinate is constant. -/
private theorem coord_eventually (x : ({p}ᶜ : Set M)) (hx : dist x.val p < 1)
    (hh : 0 < UniformCone.height (graphMap M p D x.val)) :
    ∀ᶠ w in 𝓝 (graph (M := M) (p := p) (D := D) x),
      coord w.val.2 = coord (graph (M := M) (p := p) (D := D) x).val.2 := by
  have ht : 0 < dist x.val p := dist_pos.mpr x.property
  set k := slotOf (dist x.val p)
  have hI := mem_Ioc_of_slotOf ht hx.le
  have hlt : dist x.val p < rightEnd k := by
    refine hI.2.lt_of_ne fun h ↦ ?_
    have hg : graphMap M p D x.val = UniformCone.apex := by
      change oscCurve (denseSeq D) (dist x.val p) = UniformCone.apex
      rw [h]
      exact oscCurve_eq_apex_of_rightEnd _ k
    rw [hg, UniformCone.height_apex] at hh
    exact lt_irrefl _ hh
  have key (y : ({p}ᶜ : Set M)) (h₁ : leftEnd k < dist y.val p) (h₂ : dist y.val p < rightEnd k)
      (h₃ : 0 < UniformCone.height (graphMap M p D y.val)) :
      coord (graphMap M p D y.val) = denseSeq D (visitIdx k) := by
    have ho : graphMap M p D y.val =
        rayMap (denseSeq D (visitIdx k)) (tent k (dist y.val p)) :=
      oscCurve_eq_rayMap_of_mem_Ioo _ h₁ h₂
    have hp : 0 < tent k (dist y.val p) := by
      by_contra hle
      rw [ho, height_rayMap, ite_eq_right hle] at h₃
      exact lt_irrefl _ h₃
    rw [ho, rayMap, dite_eq_left hp]
    rfl
  have hd : Continuous fun w : ConeBlowUp M p D ↦ dist (proj w) p :=
    continuous_proj.dist continuous_const
  filter_upwards [(isOpen_lt continuous_const hd).mem_nhds hI.1,
    (isOpen_lt hd continuous_const).mem_nhds hlt,
    (isOpen_lt continuous_const continuous_height').mem_nhds hh] with w h₁ h₂ h₃
  obtain ⟨y, rfl⟩ := (mem_range_graph_iff w).mpr fun h ↦ by
    have h₀ : dist (proj w) p = 0 := by rw [show proj w = p from h, dist_self]
    have h₁' : leftEnd k < dist (proj w) p := h₁
    linarith [leftEnd_pos k]
  exact (key y h₁ h₂ h₃).trans (key x hI.1 hlt hh).symm

/-- The blow-up is semiregular if the fibre is. -/
theorem semiregularSpace [SemiregularSpace D] : SemiregularSpace (ConeBlowUp M p D) := by
  refine semiregularSpace_of_interior_closure fun z W hW hz ↦ ?_
  by_cases hzr : z ∈ range (fibre (M := M) (p := p) (D := D))
  · obtain ⟨d, rfl⟩ := hzr
    obtain ⟨V₀, ε, hV₀, hd₀, hε, hε₁, hsub⟩ := exists_collar_subset hW hz
    obtain ⟨V, hV, hd, hVV⟩ :=
      SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open hd₀ hV₀
    have hVo : IsOpen V := SemiregularSpace.isTopologicalBasis.isOpen hV
    have hcoll := isOpen_collar' (M := M) (p := p) hVo (show ε / 2 ≤ 1 by linarith)
    refine ⟨collar' V (ε / 2), hcoll, ?_, fun w hw ↦ hsub ?_⟩
    · refine ⟨?_, ?_, hd⟩
      · change dist p p < ε / 2
        rw [dist_self]
        linarith
      · change 1 - ε / 2 < 1
        linarith
    have hwc := interior_subset hw
    have h₁ : dist (proj w) p ≤ ε / 2 := closure_minimal
      (fun y (hy : y ∈ collar' V (ε / 2)) ↦ hy.1.le)
      (isClosed_le (continuous_proj.dist continuous_const) continuous_const) hwc
    have h₂ : 1 - ε / 2 ≤ UniformCone.height w.val.2 := closure_minimal
      (fun y (hy : y ∈ collar' V (ε / 2)) ↦ hy.2.1.le)
      (isClosed_le continuous_const continuous_height') hwc
    have h₀ : 0 < UniformCone.height w.val.2 := by linarith
    refine ⟨by linarith, by linarith, hVV ?_⟩
    by_cases hwr : w ∈ range (fibre (M := M) (p := p) (D := D))
    · obtain ⟨e, rfl⟩ := hwr
      rw [← show interior (closure V) = V from hV]
      refine mem_interior.mpr ⟨fibre ⁻¹' interior (closure (collar' V (ε / 2))), fun a ha ↦ ?_,
        isOpen_interior.preimage isClosedEmbedding_fibre.continuous, hw⟩
      have hc := (continuousOn_coord (M := M) (p := p) (D := D)).continuousAt
        (isOpen_upper.mem_nhds (fibre_mem_upper a))
      exact closure_mono (image_subset_iff.mpr fun y (hy : y ∈ collar' V (ε / 2)) ↦ hy.2.2)
        (mem_closure_image hc (interior_subset ha))
    · obtain ⟨x, rfl⟩ := compl_range_fibre hwr
      obtain ⟨y, hy, hyc⟩ := (mem_closure_iff_nhds.mp hwc _
        (coord_eventually x (show dist x.val p < 1 from h₁.trans_lt (by linarith)) h₀))
      exact hy ▸ hyc.2.2
  · obtain ⟨x, rfl⟩ := compl_range_fibre hzr
    obtain ⟨O, hO, hOW⟩ := isOpen_induced_iff.mp (hW.preimage isOpenEmbedding_graph.continuous)
    have hxO : x.val ∈ O ∩ {p}ᶜ := ⟨by rw [← mem_preimage, hOW]; exact hz, x.property⟩
    obtain ⟨r, hr, hball⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
      ((hO.inter isClosed_singleton.isOpen_compl).mem_nhds hxO)
    refine ⟨proj ⁻¹' Metric.ball x.val r, Metric.isOpen_ball.preimage continuous_proj,
      Metric.mem_ball_self hr, fun w hw ↦ ?_⟩
    have hw' : proj w ∈ Metric.closedBall x.val r :=
      closure_minimal (preimage_mono Metric.ball_subset_closedBall)
        (Metric.isClosed_closedBall.preimage continuous_proj) (interior_subset hw)
    obtain ⟨y, rfl⟩ := (mem_range_graph_iff w).mpr (hball hw').2
    have : y ∈ Subtype.val ⁻¹' O := (hball hw').1
    rw [hOW] at this
    exact this

end ConeBlowUp

end TopologyByExample
