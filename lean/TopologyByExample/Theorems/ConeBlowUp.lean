/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.MillerConeBlowUp
public import TopologyByExample.Theorems.LiphamGeneral
public import TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
public import TopologyByExample.Spaces.DoubledBaireMillerSet
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.Theorems.UniformConeMetric
import Mathlib.Tactic.TypeStar

/-!
# The cone blow-up of a metric space at a point

For a metric space `M`, a point `p` and a nonempty separable space `D`, `ConeBlowUp M p D` is the
subspace of `M × UniformCone D` formed by the graph of `x ↦ oscCurve q (dist x p)` over `M ∖ {p}`,
where `q` is a dense sequence of `D`, together with the base `{p} × D` of the cone. This is the
construction of `MillerConeBlowUp` with Miller's set replaced by an arbitrary metric space; the
oscillating curve is reused from that file.

## Main results

* `ConeBlowUp.isClosedEmbedding_fibre`, `ConeBlowUp.isOpenEmbedding_graph`,
  `ConeBlowUp.denseRange_graph`: `D` is a closed subspace and `M ∖ {p}` a dense open subspace.
* `ConeBlowUp.biconnectedSpace`: if `M ∖ {p}` is preconnected, `p` lies outside a set `E` with
  the core intersection property and `D` is totally disconnected, the blow-up is biconnected.
* `ConeBlowUp.not_hasDispersionPoint`: if `M` is infinite and `M ∖ {p, q}` is preconnected for
  every `q`, the blow-up has no dispersion point.
* Transfer of `T₀` through complete normality from `D`, and their reflection back to `D`.
* `ConeBlowUp.perfectlyNormalSpace`, `ConeBlowUp.firstCountableTopology`,
  `ConeBlowUp.separableSpace`, `ConeBlowUp.lindelofSpace`, `ConeBlowUp.metrizableSpace`,
  `ConeBlowUp.baireSpace`: perfect normality, first countability and metrizability from `D`;
  separability from `M`; Lindelöfness from both; the Baire property over a completely metrizable
  `M`. The `_of_not` lemmas reflect the failure of perfect normality, (complete) metrizability,
  first and second countability, Lindelöfness and paracompactness from `D`, and
  `not_separableSpace_of_not_base`, `not_lindelofSpace_of_not_base` those of separability and
  Lindelöfness from `M`.
* `ConeBlowUp.not_sigmaCompactSpace`, `ConeBlowUp.not_compactSpace`,
  `ConeBlowUp.not_locallyConnectedSpace`: over a nondegenerate biconnected base.
* `ConeBlowUp.not_homogeneousSpace`, `ConeBlowUp.not_countableDenseHomogeneousSpace`,
  `ConeBlowUp.not_homogeneousSpace_of_isCompletelyMetrizableSpace`: if some point of `D` has no
  metrizable (completely metrizable, over a completely metrizable `M`) open neighbourhood, the
  blow-up is not homogeneous, and not countable dense homogeneous over a separable `M`.

## Relation to `MillerConeBlowUp`

The graph, embedding, collar and normality arguments here repeat those of
`Theorems/MillerConeBlowUp.lean` over a general metric base. Both are kept: the CH blow-ups of
Miller's set are defined there under a CH hypothesis and with their own base point, and their
records and downstream files cite those declarations. Deriving them as instances of the generic
construction would change a widely imported file without changing any result.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace ConeBlowUp

open MillerConeBlowUp (oscCurve continuousAt_oscCurve exists_visitIdx_ge midPt midPt_lt_rightEnd
  rightEnd midPt_pos oscCurve_midPt slotOf mem_Ioc_of_slotOf oscCurve_eq_apex_of_rightEnd rayMap
  oscCurve_eq_rayMap_of_mem_Ioo height_rayMap leftEnd leftEnd_pos tent visitIdx)

variable (M : Type*) [MetricSpace M] (p : M) (D : Type*) [TopologicalSpace D] [Nonempty D]
  [SeparableSpace D]

/-- The graph map `M → UniformCone D` driven by `dist · p`. -/
def graphMap (x : M) : UniformCone D :=
  oscCurve (TopologicalSpace.denseSeq D) (dist x p)

/-- The underlying subset of `M × UniformCone D`. -/
def carrier : Set (M × UniformCone D) :=
  { z | (z.1 ≠ p ∧ z.2 = graphMap M p D z.1) ∨ (z.1 = p ∧ ∃ d : D, z.2 = UniformCone.base d) }

end ConeBlowUp

/-- The cone blow-up of the metric space `M` at `p` with fibre `D`: the graph of the oscillating
curve driven by `dist · p` on `M ∖ {p}`, together with the base of the cone over `p`. -/
abbrev ConeBlowUp (M : Type*) [MetricSpace M] (p : M) (D : Type*) [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] : Type _ :=
  ↥(ConeBlowUp.carrier M p D)

namespace ConeBlowUp

open MillerConeBlowUp (oscCurve continuousAt_oscCurve exists_visitIdx_ge midPt midPt_lt_rightEnd
  rightEnd midPt_pos oscCurve_midPt slotOf mem_Ioc_of_slotOf oscCurve_eq_apex_of_rightEnd rayMap
  oscCurve_eq_rayMap_of_mem_Ioo height_rayMap leftEnd leftEnd_pos tent visitIdx)

variable {M : Type*} [MetricSpace M] {p : M} {D : Type*} [TopologicalSpace D]
  [Nonempty D] [SeparableSpace D]

/-- Inclusion of the fibre `D` over `p`. -/
def fibre (d : D) : ConeBlowUp M p D :=
  ⟨(p, UniformCone.base d), Or.inr ⟨rfl, d, rfl⟩⟩

/-- Inclusion of the punctured base `{x // x ≠ p}` onto the graph part. -/
def graph (x : ({p}ᶜ : Set M)) : ConeBlowUp M p D :=
  ⟨(x.val, graphMap M p D x.val), Or.inl ⟨x.property, rfl⟩⟩

/-- Continuous projection onto `M`. -/
def proj (z : ConeBlowUp M p D) : M := z.val.1

theorem continuous_proj : Continuous (proj (M := M) (p := p) (D := D)) :=
  continuous_fst.comp continuous_subtypeVal

theorem fibre_injective : Function.Injective (fibre (M := M) (p := p) (D := D)) := by
  intro d₁ d₂ h
  have h2 : UniformCone.base d₁ = UniformCone.base d₂ := congrArg (fun z ↦ z.val.2) h
  exact UniformCone.isEmbedding_base.injective h2

theorem graph_injective : Function.Injective (graph (M := M) (p := p) (D := D)) := by
  intro x₁ x₂ h
  exact Subtype.ext (congrArg (fun z ↦ z.val.1) h)

theorem fibre_ne_graph (d : D) (x : ({p}ᶜ : Set M)) :
    fibre (M := M) (p := p) d ≠ graph (M := M) (p := p) x := by
  intro h
  have h1 : p = x.val := congrArg (fun z ↦ z.val.1) h
  exact x.property h1.symm

theorem mem_range_fibre_iff (z : ConeBlowUp M p D) :
    z ∈ range (fibre (M := M) (p := p) (D := D)) ↔ z.val.1 = p := by
  constructor
  · rintro ⟨d, rfl⟩; rfl
  · intro h1
    rcases z.property with ⟨hne, _⟩ | ⟨_, d, hd⟩
    · exact (hne h1).elim
    · exact ⟨d, Subtype.ext (Prod.ext h1.symm hd.symm)⟩

theorem mem_range_graph_iff (z : ConeBlowUp M p D) :
    z ∈ range (graph (M := M) (p := p) (D := D)) ↔ z.val.1 ≠ p := by
  constructor
  · rintro ⟨x, rfl⟩; exact x.property
  · intro hne
    rcases z.property with ⟨_, h2⟩ | ⟨heq, _⟩
    · exact ⟨⟨z.val.1, hne⟩, Subtype.ext (Prod.ext rfl h2.symm)⟩
    · exact (hne heq).elim

instance instNonempty : Nonempty (ConeBlowUp M p D) :=
  ⟨fibre (Classical.arbitrary D)⟩

instance instNontrivial [Nontrivial M] : Nontrivial (ConeBlowUp M p D) := by
  obtain ⟨x, hx⟩ := exists_ne p
  exact ⟨⟨fibre (Classical.arbitrary D), graph ⟨x, hx⟩, fibre_ne_graph _ _⟩⟩

theorem not_subsingleton [Nontrivial M] : ¬Subsingleton (ConeBlowUp M p D) :=
  not_subsingleton_iff_nontrivial.2 inferInstance

/-- The fibre map `D → ConeBlowUp M p D` is a closed embedding. -/
theorem isClosedEmbedding_fibre : IsClosedEmbedding (fibre (M := M) (p := p) (D := D)) := by
  have hcomp : ((↑) : ConeBlowUp M p D → M × UniformCone D) ∘ fibre =
      fun d ↦ (p, UniformCone.base d) := rfl
  have hemb_amb : IsEmbedding (fun d : D ↦ (p, UniformCone.base d)) :=
    (isEmbedding_prodMkRight p).comp UniformCone.isEmbedding_base
  have hemb : IsEmbedding (fibre (M := M) (p := p) (D := D)) :=
    (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp (hcomp ▸ hemb_amb)
  refine ⟨hemb, ?_⟩
  have hrange : range (fibre (M := M) (p := p) (D := D)) = proj ⁻¹' {p} := by
    ext z
    exact mem_range_fibre_iff z
  rw [hrange]
  exact isClosed_singleton.preimage continuous_proj

/-- `graphMap` is continuous on `{p}ᶜ`. -/
theorem continuous_graphMap_restrict :
    Continuous (fun x : ({p}ᶜ : Set M) ↦ graphMap M p D x.val) := by
  rw [continuous_iff_continuousAt]
  intro x
  have hd_pos : 0 < dist x.val p := dist_pos.mpr x.property
  have hdist : ContinuousAt (fun y : ({p}ᶜ : Set M) ↦
      dist y.val p) x :=
    (continuous_subtypeVal.dist continuous_const).continuousAt
  exact ContinuousAt.comp (g := oscCurve (TopologicalSpace.denseSeq D))
    (f := fun y : ({p}ᶜ : Set M) ↦ dist y.val p)
    (continuousAt_oscCurve (TopologicalSpace.denseSeq D) hd_pos) hdist

/-- The graph map `{p}ᶜ → ConeBlowUp M p D` is an open embedding. -/
theorem isOpenEmbedding_graph : IsOpenEmbedding (graph (M := M) (p := p) (D := D)) := by
  have hcont : Continuous (graph (M := M) (p := p) (D := D)) :=
    (continuous_subtypeVal.prodMk continuous_graphMap_restrict).subtype_mk _
  have hemb : IsEmbedding (graph (M := M) (p := p) (D := D)) :=
    IsEmbedding.of_comp hcont continuous_proj IsEmbedding.subtypeVal
  refine ⟨hemb, ?_⟩
  have hrange : range (graph (M := M) (p := p) (D := D)) = proj ⁻¹' {p}ᶜ := by
    ext z
    exact mem_range_graph_iff z
  rw [hrange]
  exact isClosed_singleton.isOpen_compl.preimage continuous_proj

/-- The distance function `dist · p` on `M` hits an entire interval
`(0, δ)`. -/
private theorem exists_dist_eq_of_lt [PreconnectedSpace M] [Nontrivial M] (p : M) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ t ∈ Ioo (0 : ℝ) δ,
      ∃ x : M, x ≠ p ∧ dist x p = t := by
  obtain ⟨q, hqp⟩ := exists_ne p
  let δ := dist q p
  have hδ : 0 < δ := dist_pos.mpr hqp
  refine ⟨δ, hδ, fun t ht ↦ ?_⟩
  let f : M → ℝ := fun x ↦ dist x p
  have hf : Continuous f := continuous_id.dist continuous_const
  have h0 : (0 : ℝ) ∈ range f := ⟨p, dist_self _⟩
  have hq : δ ∈ range f := ⟨q, rfl⟩
  have hIcc : Icc 0 δ ⊆ range f := (isPreconnected_range hf).Icc_subset h0 hq
  obtain ⟨x, hx⟩ := hIcc ⟨ht.1.le, ht.2.le⟩
  refine ⟨x, fun hxe ↦ ?_, hx⟩
  rw [hxe] at hx
  simp only [f, dist_self] at hx
  linarith [ht.1]

/-- The open graph part is dense in `ConeBlowUp M p D`. -/
theorem denseRange_graph [PreconnectedSpace M] [Nontrivial M] :
    DenseRange (graph (M := M) (p := p) (D := D)) := by
  intro z
  rcases eq_or_ne z.val.1 p with h1 | hne
  · obtain ⟨d, hd⟩ := (mem_range_fibre_iff z).mpr h1
    rw [← hd, mem_closure_iff]
    intro U hUo hfd
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hpU₁, hbU₂, hprod⟩ := isOpen_prod_iff.mp hWo _ _ hfd
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU₁o p hpU₁
    have hpre_open : IsOpen (UniformCone.base ⁻¹' U₂) :=
      hU₂o.preimage UniformCone.continuous_base
    have hd_mem : d ∈ UniformCone.base ⁻¹' U₂ := hbU₂
    obtain ⟨m, hm⟩ := (TopologicalSpace.denseRange_denseSeq D).exists_mem_open hpre_open ⟨d, hd_mem⟩
    obtain ⟨δ, hδ, hdist⟩ := exists_dist_eq_of_lt p
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (lt_min hr hδ)
    obtain ⟨k, hkN, hvisit⟩ := exists_visitIdx_ge m N
    have hmid_lt : midPt k < min r δ := by
      have hle : rightEnd k ≤ 1 / ((N : ℝ) + 1) := by
        unfold rightEnd
        exact one_div_le_one_div_of_le (by positivity)
          (by exact_mod_cast Nat.add_le_add_right hkN 1)
      exact (midPt_lt_rightEnd k).trans_le (hle.trans hN.le)
    obtain ⟨x, hxp, hxdist⟩ :=
      hdist (midPt k) ⟨midPt_pos k, lt_of_lt_of_le hmid_lt (min_le_right _ _)⟩
    refine ⟨graph ⟨x, hxp⟩, ?_, mem_range_self _⟩
    apply hprod
    refine ⟨hball ?_, ?_⟩
    · change dist x p < r
      rw [hxdist]
      exact lt_of_lt_of_le hmid_lt (min_le_left _ _)
    · change graphMap M p D x ∈ U₂
      rw [graphMap, hxdist, oscCurve_midPt, hvisit]
      exact hm
  · exact subset_closure ((mem_range_graph_iff z).mpr hne)

/-! ### Connectedness, biconnectedness, and dispersion-freeness -/

/-- The blow-up is preconnected when `M ∖ {p}` is. -/
theorem preconnectedSpace [PreconnectedSpace M] [Nontrivial M]
    (hM : IsPreconnected ({p}ᶜ : Set M)) : PreconnectedSpace (ConeBlowUp M p D) := by
  let _ : PreconnectedSpace ({p}ᶜ : Set M) := isPreconnected_iff_preconnectedSpace.mp hM
  have hpc_range : IsPreconnected (range (graph (M := M) (p := p) (D := D))) :=
    isPreconnected_range isOpenEmbedding_graph.continuous
  refine ⟨?_⟩
  rw [← denseRange_graph.closure_eq]
  exact hpc_range.closure

/-- The fibres of the projection over points other than `p` are singletons. -/
theorem proj_fiber_subsingleton {m : M} (hm : m ≠ p) :
    (proj ⁻¹' {m} : Set (ConeBlowUp M p D)).Subsingleton := by
  intro z hz z' hz'
  have hz₁ : z.val.1 ≠ p := fun h ↦ hm ((show proj z = m from hz).symm.trans h)
  have hz₁' : z'.val.1 ≠ p := fun h ↦ hm ((show proj z' = m from hz').symm.trans h)
  obtain ⟨x, rfl⟩ := (mem_range_graph_iff z).2 hz₁
  obtain ⟨x', rfl⟩ := (mem_range_graph_iff z').2 hz₁'
  exact congrArg graph
    (Subtype.ext ((show x.val = m from hz).trans (show x'.val = m from hz').symm))

theorem isTotallyDisconnected_fiber [TotallyDisconnectedSpace D] (m : M) :
    IsTotallyDisconnected (proj ⁻¹' {m} : Set (ConeBlowUp M p D)) := by
  by_cases hm : m = p
  · subst hm
    have hsub : (proj ⁻¹' {m} : Set (ConeBlowUp M m D)) ⊆ range fibre := fun z hz ↦
      (mem_range_fibre_iff z).2 hz
    exact fun t ht htc ↦
      (isClosedEmbedding_fibre.isEmbedding.isTotallyDisconnected_range.2 ‹_›) t (ht.trans hsub) htc
  · exact fun R hR _ ↦ (proj_fiber_subsingleton hm).anti hR

/-- The core intersection property lifts along the projection. -/
theorem coreIntersection [TotallyDisconnectedSpace D] {E : Set M} (hE : p ∉ E)
    (h : CoreIntersection M E) : CoreIntersection (ConeBlowUp M p D) (proj ⁻¹' E) :=
  coreIntersection_of_light continuous_proj isTotallyDisconnected_fiber
    (fun _ hm ↦ proj_fiber_subsingleton fun e ↦ hE (e ▸ hm)) h

/-- The blow-up at a point outside a set with the core intersection property, with a totally
disconnected fibre, is biconnected. -/
theorem biconnectedSpace [TotallyDisconnectedSpace D] [PreconnectedSpace M] [Nontrivial M]
    (hM : IsPreconnected ({p}ᶜ : Set M)) {E : Set M} (hE : p ∉ E) (h : CoreIntersection M E) :
    BiconnectedSpace (ConeBlowUp M p D) :=
  have := preconnectedSpace (D := D) hM
  biconnectedSpace_of_core_intersection continuous_proj isTotallyDisconnected_fiber E
    (fun _ hm ↦ proj_fiber_subsingleton fun e ↦ hE (e ▸ hm)) h

/-- A countable core avoiding `p` gives a countable dispersion set. -/
theorem hasCountableDispersionSet [TotallyDisconnectedSpace D] {E : Set M} (hEc : E.Countable)
    (hE : p ∉ E) (h : CoreIntersection M E) : HasCountableDispersionSet (ConeBlowUp M p D) := by
  refine hasCountableDispersionSet_of_coreIntersection ?_ (coreIntersection hE h)
  exact Set.Countable.mono (s₂ := ⋃ k ∈ E, proj ⁻¹' {k})
    (fun z hz ↦ mem_biUnion (x := proj z) hz rfl)
    (hEc.biUnion fun k hk ↦ (proj_fiber_subsingleton (ne_of_mem_of_not_mem hk hE)).countable)

/-- If `M` is infinite and stays preconnected after removing `p` and any other point, the
blow-up has no dispersion point. -/
theorem not_hasDispersionPoint [Infinite M] (hB : ∀ q : M, IsPreconnected ({p, q}ᶜ : Set M)) :
    ¬HasDispersionPoint (ConeBlowUp M p D) := by
  intro hdisp
  obtain ⟨z, hz⟩ := hdisp.exists_point
  let E : Set M := {p, proj z}ᶜ
  have hE_pc : IsPreconnected E := hB (proj z)
  have hE_inf : E.Infinite :=
    (Set.toFinite ({p, proj z} : Set M)).infinite_compl
  obtain ⟨x₁, hx₁E, x₂, hx₂E, hxne⟩ := hE_inf.nontrivial
  let E' : Set ({p}ᶜ : Set M) := Subtype.val ⁻¹' E
  have hE'_img : Subtype.val '' E' = E := by
    ext x
    simp only [E', mem_image, mem_preimage, Subtype.exists, exists_and_right, exists_eq_right]
    exact ⟨fun ⟨_, hx⟩ ↦ hx, fun hx ↦ ⟨fun h ↦ hx (Or.inl h), hx⟩⟩
  have hE'_pc : IsPreconnected E' :=
    IsInducing.subtypeVal.isPreconnected_image.mp (hE'_img.symm ▸ hE_pc)
  let C : Set (ConeBlowUp M p D) := graph '' E'
  have hC_pc : IsPreconnected C := hE'_pc.image graph isOpenEmbedding_graph.continuous.continuousOn
  have hC_sub : C ⊆ {z}ᶜ := by
    rintro _ ⟨x, hxE, rfl⟩ hzeq
    have hpx : x.val = proj z := congrArg proj hzeq
    exact hxE (Or.inr hpx)
  have hsub := hz C hC_sub hC_pc
  have hx₁_mem : graph (M := M) (p := p) (D := D) ⟨x₁, fun h ↦ hx₁E (Or.inl h)⟩ ∈ C :=
    ⟨⟨x₁, fun h ↦ hx₁E (Or.inl h)⟩, hx₁E, rfl⟩
  have hx₂_mem : graph (M := M) (p := p) (D := D) ⟨x₂, fun h ↦ hx₂E (Or.inl h)⟩ ∈ C :=
    ⟨⟨x₂, fun h ↦ hx₂E (Or.inl h)⟩, hx₂E, rfl⟩
  exact hxne (congrArg proj (hsub hx₁_mem hx₂_mem))

/-- `ConeBlowUp M p D` is not strongly connected, since `dist (proj ·) p` is a
nonconstant continuous real-valued function. -/
theorem not_stronglyConnectedSpace [Nontrivial M] :
    ¬StronglyConnectedSpace (ConeBlowUp M p D) := by
  intro hsc
  obtain ⟨x, hxp⟩ := exists_ne p
  let f : C(ConeBlowUp M p D, ℝ) :=
    ⟨fun z ↦ dist (proj z) p, continuous_proj.dist continuous_const⟩
  have heq : f (fibre (Classical.arbitrary D)) = f (graph ⟨x, hxp⟩) :=
    hsc.apply_eq_apply f _ _
  change dist p p = dist x p at heq
  rw [dist_self] at heq
  exact (dist_pos.mpr hxp).ne heq

/-! ### Preservation of separation properties `T₀` through `CompletelyRegular` -/

instance t0Space [T0Space D] : T0Space (ConeBlowUp M p D) := by
  let _ : T0Space (UniformCone D) := UniformCone.t0Space
  infer_instance

instance t1Space [T1Space D] : T1Space (ConeBlowUp M p D) := by
  let _ : T1Space (UniformCone D) := UniformCone.t1Space
  infer_instance

instance t2Space [T2Space D] : T2Space (ConeBlowUp M p D) := inferInstance

instance t25Space [T25Space D] : T25Space (ConeBlowUp M p D) := by
  let _ : T25Space (UniformCone D) := UniformCone.t25Space
  exact IsEmbedding.subtypeVal.t25Space

instance functionallyHausdorffSpace [FunctionallyHausdorffSpace D] :
    FunctionallyHausdorffSpace (ConeBlowUp M p D) := by
  let _ : FunctionallyHausdorffSpace (UniformCone D) := UniformCone.functionallyHausdorffSpace
  exact FunctionallyHausdorffSpace.of_injective_continuous Subtype.val_injective
    continuous_subtypeVal

instance regularSpace [RegularSpace D] : RegularSpace (ConeBlowUp M p D) := inferInstance

instance completelyRegularSpace [CompletelyRegularSpace D] :
    CompletelyRegularSpace (ConeBlowUp M p D) := by
  let _ : CompletelyRegularSpace (UniformCone D) := UniformCone.completelyRegularSpace
  exact IsInducing.subtypeVal.completelyRegularSpace

/-! ### Preservation of `NormalSpace` and `CompletelyNormalSpace` -/

/-- A basic collar around `(p, base '' V)` of radius `ε` in `ConeBlowUp M p D`. -/
private def collar (V : Set D) (ε : ℝ) : Set (ConeBlowUp M p D) :=
  { z | dist z.val.1 p < ε ∧
        ∃ (d : D) (t : ConeHeight), z.val.2 = UniformCone.of (d, t) ∧ d ∈ V ∧ 1 - ε < t.val }

private theorem isOpen_collar {V : Set D} (hV : IsOpen V) (ε : ℝ) :
    IsOpen (collar (M := M) (p := p) V ε) := by
  let W₁ : Set (M × UniformCone D) :=
    { w | dist w.1 p < ε }
  let S : Set (D × ConeHeight) := V ×ˢ { t : ConeHeight | 1 - ε < t.val }
  let W₂ : Set (M × UniformCone D) :=
    Prod.snd ⁻¹' (UniformCone.of '' S)
  have hW₁ : IsOpen W₁ := isOpen_lt (continuous_fst.dist continuous_const) continuous_const
  have hS : IsOpen S := hV.prod (isOpen_lt continuous_const continuous_subtypeVal)
  have hW₂ : IsOpen W₂ := (UniformCone.isOpen_image_of hS).preimage continuous_snd
  have heq : collar (M := M) (p := p) V ε = Subtype.val ⁻¹' (W₁ ∩ W₂) := by
    ext z
    simp only [collar, mem_preimage, mem_inter_iff, W₁, W₂, S, mem_image, mem_prod, mem_ofPred_eq]
    constructor
    · rintro ⟨hd, d, t, h2, hdV, ht⟩
      exact ⟨hd, (d, t), ⟨hdV, ht⟩, h2.symm⟩
    · rintro ⟨hd, ⟨d, t⟩, ⟨hdV, ht⟩, h2⟩
      exact ⟨hd, d, t, h2.symm, hdV, ht⟩
  rw [heq]
  exact (hW₁.inter hW₂).preimage continuous_subtypeVal

private theorem fibre_mem_collar {V : Set D} {d : D} {ε : ℝ} (hd : d ∈ V) (hε : 0 < ε) :
    fibre (M := M) (p := p) d ∈ collar (M := M) (p := p) V ε := by
  refine ⟨by simpa [fibre, dist_self] using hε, d, ⟨1, by norm_num, le_rfl⟩, rfl, hd, by linarith⟩

/-- Every open neighbourhood of `fibre d` contains `collar V ε` for some open `V ∋ d` and
`0 < ε < 1 / 2`. -/
private theorem exists_collar_subset_of_isOpen {W : Set (ConeBlowUp M p D)}
    (hWo : IsOpen W) {d : D} (hdW : fibre (M := M) (p := p) d ∈ W) :
    ∃ (V : Set D) (ε : ℝ), IsOpen V ∧ d ∈ V ∧ 0 < ε ∧ ε < 1 / 2 ∧
      collar (M := M) (p := p) V ε ⊆ W := by
  obtain ⟨O, hOo, rfl⟩ := isOpen_induced_iff.mp hWo
  obtain ⟨U₁, U₂, hU₁o, hU₂o, hpU₁, hbU₂, hprod⟩ := isOpen_prod_iff.mp hOo _ _ hdW
  obtain ⟨r₁, hr₁, hball⟩ := Metric.isOpen_iff.mp hU₁o p hpU₁
  have hU₂pre : IsOpen (UniformCone.of ⁻¹' U₂) := hU₂o.preimage UniformCone.continuous_of
  obtain ⟨V, T, hVo, hTo, hdV, h1T, hVT⟩ :=
    isOpen_prod_iff.mp hU₂pre d ⟨1, by norm_num, le_rfl⟩ hbU₂
  obtain ⟨T₀, hT₀o, hT₀eq⟩ := isOpen_induced_iff.mp hTo
  have h1T₀ : (1 : ℝ) ∈ T₀ := by
    have : (⟨1, by norm_num, le_rfl⟩ : ConeHeight) ∈ Subtype.val ⁻¹' T₀ := by
      rwa [hT₀eq]
    exact this
  obtain ⟨r₂, hr₂, hball2⟩ := Metric.isOpen_iff.mp hT₀o 1 h1T₀
  let ε := min (min r₁ r₂) (1 / 4)
  have hε_pos : 0 < ε := lt_min (lt_min hr₁ hr₂) (by norm_num)
  have hε_lt : ε < 1 / 2 := (min_le_right _ _).trans_lt (by norm_num)
  refine ⟨V, ε, hVo, hdV, hε_pos, hε_lt, ?_⟩
  rintro z ⟨hdist, d', t', hz2, hd'V, ht'⟩
  apply hprod
  refine ⟨hball ?_, ?_⟩
  · rw [Metric.mem_ball]
    exact hdist.trans_le ((min_le_left _ _).trans (min_le_left _ _))
  · rw [hz2]
    apply hVT
    refine ⟨hd'V, ?_⟩
    rw [← hT₀eq]
    apply hball2
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    have hεr₂ : ε ≤ r₂ := (min_le_left _ _).trans (min_le_right _ _)
    constructor <;> linarith [t'.property.2]

/-- One-sided half-collar construction: given `A` disjoint from `closure B` and an open `U₀ ⊆ D`
containing `fibre ⁻¹' A`, there is an open set `G₀` containing `A ∩ range fibre`, contained in
`collar U₀ (1 / 4)`, and whose closure is disjoint from `B ∩ range graph`. -/
private theorem exists_halfCollar {A B : Set (ConeBlowUp M p D)}
    (hAB : Disjoint A (closure B)) {U₀ : Set D} (hU₀o : IsOpen U₀)
    (hAU₀ : fibre (M := M) (p := p) ⁻¹' A ⊆ U₀) :
    ∃ G₀ : Set (ConeBlowUp M p D),
      IsOpen G₀ ∧
      A ∩ range (fibre (M := M) (p := p) (D := D)) ⊆ G₀ ∧
      G₀ ⊆ collar (M := M) (p := p) U₀ (1 / 4) ∧
      Disjoint (closure G₀) (B ∩ range (graph (M := M) (p := p) (D := D))) := by
  classical
  have hex : ∀ d ∈ fibre (M := M) (p := p) ⁻¹' A,
      ∃ (V : Set D) (ε : ℝ), IsOpen V ∧ d ∈ V ∧ V ⊆ U₀ ∧ 0 < ε ∧ ε < 1 / 2 ∧
        Disjoint (collar (M := M) (p := p) V ε) B := by
    intro d hdA
    have hnot : fibre (M := M) (p := p) d ∈ (closure B)ᶜ := disjoint_left.mp hAB hdA
    obtain ⟨V, ε, hVo, hdV, hε0, hεhalf, hsub⟩ :=
      exists_collar_subset_of_isOpen isClosed_closure.isOpen_compl hnot
    refine ⟨V ∩ U₀, ε, hVo.inter hU₀o, ⟨hdV, hAU₀ hdA⟩, inter_subset_right, hε0, hεhalf, ?_⟩
    rw [disjoint_left]
    intro z hz hzB
    have hzV : z ∈ collar (M := M) (p := p) V ε := by
      rcases hz with ⟨hd1, d', t', h2, hd'VU, ht'⟩
      exact ⟨hd1, d', t', h2, hd'VU.1, ht'⟩
    exact hsub hzV (subset_closure hzB)
  choose V ε hVo hdV hVU₀ hε0 hεhalf hdisj using hex
  let G₀ : Set (ConeBlowUp M p D) :=
    ⋃ (d : D) (hd : d ∈ fibre (M := M) (p := p) ⁻¹' A),
      collar (M := M) (p := p) (V d hd) (ε d hd / 2)
  refine ⟨G₀, ?_, ?_, ?_, ?_⟩
  · exact isOpen_iUnion fun d ↦ isOpen_iUnion fun hd ↦ isOpen_collar (hVo d hd) (ε d hd / 2)
  · rintro z ⟨hzA, d, rfl⟩
    exact mem_iUnion.mpr
      ⟨d, mem_iUnion.mpr ⟨hzA, fibre_mem_collar (hdV d hzA) (half_pos (hε0 d hzA))⟩⟩
  · intro z hz
    obtain ⟨d, hd, hdist, d', t', h2, hd'V, ht'⟩ := by
      simpa only [G₀, mem_iUnion, collar, mem_ofPred_eq] using hz
    have hlt : ε d hd / 2 < 1 / 4 := by linarith [hεhalf d hd]
    exact ⟨hdist.trans hlt, d', t', h2, hVU₀ d hd hd'V, by linarith⟩
  · rw [disjoint_left]
    rintro z hzcl ⟨hzB, x, rfl⟩
    have hG₀_dist : G₀ ⊆ { w : ConeBlowUp M p D | dist w.val.1 p ≤ 1 / 4 } := by
      intro w hw
      obtain ⟨d, hd, hdist, _⟩ := by
        simpa only [G₀, mem_iUnion, collar, mem_ofPred_eq] using hw
      change dist w.val.1 p ≤ 1 / 4
      linarith [hεhalf d hd]
    have hG₀_height : G₀ ⊆ { w : ConeBlowUp M p D | 3 / 4 ≤ UniformCone.height w.val.2 } := by
      intro w hw
      obtain ⟨d, hd, _, d', t', h2, _, ht'⟩ := by
        simpa only [G₀, mem_iUnion, collar, mem_ofPred_eq] using hw
      change 3 / 4 ≤ UniformCone.height w.val.2
      rw [h2, UniformCone.height_of]
      linarith [hεhalf d hd]
    have hx_dist_le : dist x.val p ≤ 1 / 4 :=
      closure_minimal hG₀_dist
        (isClosed_le (continuous_proj.dist continuous_const) continuous_const) hzcl
    have hx_height_ge : 3 / 4 ≤ UniformCone.height (graphMap M p D x.val) :=
      closure_minimal hG₀_height
        (isClosed_le continuous_const
          (UniformCone.continuous_height.comp (continuous_snd.comp continuous_subtypeVal))) hzcl
    set t := dist x.val p
    have ht_pos : 0 < t := dist_pos.mpr x.property
    have ht_lt1 : t < 1 := by linarith
    set k := slotOf t
    have hIoc := mem_Ioc_of_slotOf ht_pos ht_lt1.le
    have ht_lt_right : t < rightEnd k := by
      rcases lt_or_eq_of_le hIoc.2 with hlt | heq
      · exact hlt
      · exfalso
        have hg : graphMap M p D x.val = UniformCone.apex := by
          change oscCurve (TopologicalSpace.denseSeq D) t = UniformCone.apex
          rw [heq]
          exact oscCurve_eq_apex_of_rightEnd _ k
        rw [hg, UniformCone.height_apex] at hx_height_ge
        linarith
    set h := UniformCone.height (graphMap M p D x.val)
    have hh_pos : 0 < h := by linarith
    have hh_le1 : h ≤ 1 := by
      have hosc : graphMap M p D x.val =
          rayMap (TopologicalSpace.denseSeq D (visitIdx k)) (tent k t) :=
        oscCurve_eq_rayMap_of_mem_Ioo _ hIoc.1 ht_lt_right
      change UniformCone.height (graphMap M p D x.val) ≤ 1
      rw [hosc, height_rayMap]
      split_ifs
      · exact min_le_right _ _
      · norm_num
    let N : Set (ConeBlowUp M p D) :=
      { w | leftEnd k < dist w.val.1 p } ∩
      { w | dist w.val.1 p < rightEnd k } ∩
      { w | t / 2 < dist w.val.1 p } ∩
      { w | 0 < UniformCone.height w.val.2 } ∩
      { w | h < 1 → UniformCone.height w.val.2 < 1 - (1 - h) / 2 }
    have hNo : IsOpen N := by
      have hdist_cont : Continuous (fun w : ConeBlowUp M p D ↦ dist w.val.1 p) :=
        continuous_proj.dist continuous_const
      have hht_cont : Continuous (fun w : ConeBlowUp M p D ↦ UniformCone.height w.val.2) :=
        UniformCone.continuous_height.comp (continuous_snd.comp continuous_subtypeVal)
      refine ((((isOpen_lt continuous_const hdist_cont).inter
        (isOpen_lt hdist_cont continuous_const)).inter
        (isOpen_lt continuous_const hdist_cont)).inter
        (isOpen_lt continuous_const hht_cont)).inter ?_
      by_cases hh1 : h < 1
      · simpa only [hh1, true_implies] using isOpen_lt hht_cont continuous_const
      · simp only [hh1, false_implies]
        exact isOpen_univ
    have hgx_N : graph (M := M) (p := p) (D := D) x ∈ N := by
      refine ⟨⟨⟨⟨hIoc.1, ht_lt_right⟩, ?_⟩, hh_pos⟩, fun hh1 ↦ ?_⟩
      · change t / 2 < t; linarith
      · change h < 1 - (1 - h) / 2; linarith
    obtain ⟨w, hwN, hwG₀⟩ := mem_closure_iff.mp hzcl N hNo hgx_N
    have hw_ne : w.val.1 ≠ p := by
      intro heq
      have h0 : dist w.val.1 p = 0 := by rw [heq, dist_self]
      have hlo : leftEnd k < dist w.val.1 p := hwN.1.1.1.1
      linarith [leftEnd_pos k]
    obtain ⟨x', rfl⟩ := (mem_range_graph_iff w).mpr hw_ne
    obtain ⟨d, hd, hdist', d', t', h2', hd'V, ht'⟩ := by
      simpa only [G₀, mem_iUnion, collar, mem_ofPred_eq] using hwG₀
    have hx'_lo : leftEnd k < dist x'.val p := hwN.1.1.1.1
    have hx'_hi : dist x'.val p < rightEnd k := hwN.1.1.1.2
    have hx'_half : t / 2 < dist x'.val p := hwN.1.1.2
    have hx'_htpos : 0 < UniformCone.height (graphMap M p D x'.val) := hwN.1.2
    have hx'_htlt : h < 1 → UniformCone.height (graphMap M p D x'.val) < 1 - (1 - h) / 2 := hwN.2
    have hosc_x : graphMap M p D x.val =
        rayMap (TopologicalSpace.denseSeq D (visitIdx k)) (tent k t) :=
      oscCurve_eq_rayMap_of_mem_Ioo _ hIoc.1 ht_lt_right
    have hosc_x' : graphMap M p D x'.val =
        rayMap (TopologicalSpace.denseSeq D (visitIdx k)) (tent k (dist x'.val p)) :=
      oscCurve_eq_rayMap_of_mem_Ioo _ hx'_lo hx'_hi
    have htent_x'_pos : 0 < tent k (dist x'.val p) := by
      by_contra hle
      have hht0 : UniformCone.height (graphMap M p D x'.val) = 0 := by
        rw [hosc_x', height_rayMap, ite_eq_right hle]
      linarith
    have htent_x_pos : 0 < tent k t := by
      by_contra hle
      have hht0 : UniformCone.height (graphMap M p D x.val) = 0 := by
        rw [hosc_x, height_rayMap, ite_eq_right hle]
      linarith
    have hd'_eq : d' = TopologicalSpace.denseSeq D (visitIdx k) := by
      have hof : UniformCone.of (d', t') =
          UniformCone.of (TopologicalSpace.denseSeq D (visitIdx k),
            ⟨min (tent k (dist x'.val p)) 1,
              lt_min htent_x'_pos zero_lt_one, min_le_right _ _⟩) := by
        rw [← h2']
        change graphMap M p D x'.val = _
        rw [hosc_x', rayMap, dite_eq_left htent_x'_pos]
      exact (Prod.mk.inj (UniformCone.of_injective hof)).1
    have ht'_val : t'.val = UniformCone.height (graphMap M p D x'.val) := by
      change t'.val = UniformCone.height (graph (M := M) (p := p) (D := D) x').val.2
      rw [h2', UniformCone.height_of]
    have hdist'_val : dist x'.val p < ε d hd / 2 := hdist'
    have hgx_collar :
        graph (M := M) (p := p) (D := D) x ∈ collar (M := M) (p := p) (V d hd) (ε d hd) := by
      refine ⟨by change t < ε d hd; linarith,
        TopologicalSpace.denseSeq D (visitIdx k),
        ⟨min (tent k t) 1, lt_min htent_x_pos zero_lt_one, min_le_right _ _⟩,
        ?_, hd'_eq ▸ hd'V, ?_⟩
      · change graphMap M p D x.val = _
        rw [hosc_x, rayMap, dite_eq_left htent_x_pos]
      · have hmin_eq : min (tent k t) 1 = h := by
          change min (tent k t) 1 = UniformCone.height (graphMap M p D x.val)
          rw [hosc_x, height_rayMap, ite_eq_left htent_x_pos]
        change 1 - ε d hd < min (tent k t) 1
        rw [hmin_eq]
        rcases lt_or_eq_of_le hh_le1 with hh1 | hh1
        · have hlt' := hx'_htlt hh1
          linarith
        · rw [hh1]
          linarith [hε0 d hd]
    exact disjoint_left.mp (hdisj d hd) hgx_collar hzB

/-- Core separation lemma: separated subsets of `ConeBlowUp M p D` whose fibre traces admit
disjoint open neighbourhoods in `D` admit disjoint open neighbourhoods in
`ConeBlowUp M p D`. -/
private theorem exists_disjoint_open_of_separated_and_fibre_sep
    {A B : Set (ConeBlowUp M p D)}
    (hAB : Disjoint (closure A) B) (hBA : Disjoint A (closure B))
    {U₀ V₀ : Set D} (hU₀o : IsOpen U₀) (hV₀o : IsOpen V₀) (hUV₀ : Disjoint U₀ V₀)
    (hAU₀ : fibre (M := M) (p := p) ⁻¹' A ⊆ U₀) (hBV₀ : fibre (M := M) (p := p) ⁻¹' B ⊆ V₀) :
    ∃ G_A G_B : Set (ConeBlowUp M p D), IsOpen G_A ∧ IsOpen G_B ∧
      A ⊆ G_A ∧ B ⊆ G_B ∧ Disjoint G_A G_B := by
  obtain ⟨G_A0, hGA0o, hA_GA0, hGA0_sub, hGA0_cl⟩ :=
    exists_halfCollar hBA hU₀o hAU₀
  obtain ⟨G_B0, hGB0o, hB_GB0, hGB0_sub, hGB0_cl⟩ :=
    exists_halfCollar hAB.symm hV₀o hBV₀
  have hG0_disj : Disjoint G_A0 G_B0 := by
    rw [disjoint_left]
    intro z hzA hzB
    obtain ⟨_, d₁, t₁, h2₁, hd₁, _⟩ := hGA0_sub hzA
    obtain ⟨_, d₂, t₂, h2₂, hd₂, _⟩ := hGB0_sub hzB
    have hdeq : d₁ = d₂ := (Prod.mk.inj (UniformCone.of_injective (h2₁.symm.trans h2₂))).1
    exact disjoint_left.mp hUV₀ hd₁ (hdeq ▸ hd₂)
  have h1 : Disjoint (closure (graph (M := M) (p := p) (D := D) ⁻¹' A)) (graph ⁻¹' B) :=
    (hAB.preimage graph).mono_left (isOpenEmbedding_graph.continuous.closure_preimage_subset A)
  have h2 : Disjoint (graph (M := M) (p := p) (D := D) ⁻¹' A) (closure (graph ⁻¹' B)) :=
    (hBA.preimage graph).mono_right (isOpenEmbedding_graph.continuous.closure_preimage_subset B)
  obtain ⟨P, Q, hPo, hQo, hAP, hBQ, hPQ⟩ :=
    separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
  let H_A : Set (ConeBlowUp M p D) := (graph '' P) \ closure G_B0
  let H_B : Set (ConeBlowUp M p D) := (graph '' Q) \ closure G_A0
  have hHAo : IsOpen H_A := (isOpenEmbedding_graph.isOpenMap P hPo).sdiff isClosed_closure
  have hHBo : IsOpen H_B := (isOpenEmbedding_graph.isOpenMap Q hQo).sdiff isClosed_closure
  refine ⟨G_A0 ∪ H_A, G_B0 ∪ H_B, hGA0o.union hHAo, hGB0o.union hHBo, ?_, ?_, ?_⟩
  · intro z hzA
    by_cases h1' : z.val.1 = p
    · exact Or.inl (hA_GA0 ⟨hzA, (mem_range_fibre_iff z).mpr h1'⟩)
    · obtain ⟨x, rfl⟩ := (mem_range_graph_iff z).mpr h1'
      refine Or.inr ⟨⟨x, hAP hzA, rfl⟩, ?_⟩
      exact disjoint_right.mp hGB0_cl ⟨hzA, mem_range_self x⟩
  · intro z hzB
    by_cases h1' : z.val.1 = p
    · exact Or.inl (hB_GB0 ⟨hzB, (mem_range_fibre_iff z).mpr h1'⟩)
    · obtain ⟨x, rfl⟩ := (mem_range_graph_iff z).mpr h1'
      refine Or.inr ⟨⟨x, hBQ hzB, rfl⟩, ?_⟩
      exact disjoint_right.mp hGA0_cl ⟨hzB, mem_range_self x⟩
  · rw [disjoint_left]
    intro z hzA hzB
    rcases hzA with hzA0 | ⟨⟨x₁, hx₁P, rfl⟩, hznotB⟩
    · rcases hzB with hzB0 | ⟨_, hznotA⟩
      · exact disjoint_left.mp hG0_disj hzA0 hzB0
      · exact hznotA (subset_closure hzA0)
    · rcases hzB with hzB0 | ⟨⟨x₂, hx₂Q, hxeq⟩, _⟩
      · exact hznotB (subset_closure hzB0)
      · exact disjoint_left.mp hPQ hx₁P (graph_injective hxeq.symm ▸ hx₂Q)

/-- `ConeBlowUp M p D` is normal whenever `D` is normal. -/
instance normalSpace [NormalSpace D] : NormalSpace (ConeBlowUp M p D) where
  normal A B hA hB hAB := by
    have hA' : IsClosed (fibre (M := M) (p := p) (D := D) ⁻¹' A) :=
      hA.preimage isClosedEmbedding_fibre.continuous
    have hB' : IsClosed (fibre (M := M) (p := p) (D := D) ⁻¹' B) :=
      hB.preimage isClosedEmbedding_fibre.continuous
    obtain ⟨U₀, V₀, hU₀o, hV₀o, hAU₀, hBV₀, hUV₀⟩ :=
      normal_separation hA' hB' (hAB.preimage fibre)
    exact exists_disjoint_open_of_separated_and_fibre_sep
      (by rwa [hA.closure_eq]) (by rwa [hB.closure_eq]) hU₀o hV₀o hUV₀ hAU₀ hBV₀

/-- `ConeBlowUp M p D` is completely normal whenever `D` is completely normal. -/
instance completelyNormalSpace [CompletelyNormalSpace D] :
    CompletelyNormalSpace (ConeBlowUp M p D) where
  completely_normal A B hAB hBA := by
    have h1 : Disjoint (closure (fibre (M := M) (p := p) (D := D) ⁻¹' A)) (fibre ⁻¹' B) :=
      (hAB.preimage fibre).mono_left (isClosedEmbedding_fibre.continuous.closure_preimage_subset A)
    have h2 : Disjoint (fibre (M := M) (p := p) (D := D) ⁻¹' A) (closure (fibre ⁻¹' B)) :=
      (hBA.preimage fibre).mono_right (isClosedEmbedding_fibre.continuous.closure_preimage_subset B)
    obtain ⟨U₀, V₀, hU₀o, hV₀o, hAU₀, hBV₀, hUV₀⟩ :=
      separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
    exact separatedNhds_iff_disjoint.1
      (exists_disjoint_open_of_separated_and_fibre_sep hAB hBA hU₀o hV₀o hUV₀ hAU₀ hBV₀)

/-! ### Reflection of closed-hereditary and hereditary failures from `D` -/

theorem not_t25Space_of_not (h : ¬T25Space D) : ¬T25Space (ConeBlowUp M p D) := fun _ ↦
  h (isClosedEmbedding_fibre (M := M) (p := p)).isEmbedding.t25Space

theorem not_functionallyHausdorffSpace_of_not (h : ¬FunctionallyHausdorffSpace D) :
    ¬FunctionallyHausdorffSpace (ConeBlowUp M p D) := fun _ ↦
  h (FunctionallyHausdorffSpace.of_injective_continuous
    (isClosedEmbedding_fibre (M := M) (p := p)).injective
    (isClosedEmbedding_fibre (M := M) (p := p)).continuous)

theorem not_regularSpace_of_not (h : ¬RegularSpace D) :
    ¬RegularSpace (ConeBlowUp M p D) := fun _ ↦
  h (isClosedEmbedding_fibre (M := M) (p := p)).isInducing.regularSpace

theorem not_completelyRegularSpace_of_not (h : ¬CompletelyRegularSpace D) :
    ¬CompletelyRegularSpace (ConeBlowUp M p D) := fun _ ↦
  h (isClosedEmbedding_fibre (M := M) (p := p)).isInducing.completelyRegularSpace

theorem not_normalSpace_of_not (h : ¬NormalSpace D) :
    ¬NormalSpace (ConeBlowUp M p D) := fun _ ↦
  h (isClosedEmbedding_fibre (M := M) (p := p)).normalSpace

theorem not_completelyNormalSpace_of_not (h : ¬CompletelyNormalSpace D) :
    ¬CompletelyNormalSpace (ConeBlowUp M p D) := fun _ ↦
  h (isClosedEmbedding_fibre (M := M) (p := p)).isInducing.completelyNormalSpace

theorem not_countablyMetacompactSpace_of_not (h : ¬CountablyMetacompactSpace D) :
    ¬CountablyMetacompactSpace (ConeBlowUp M p D) := fun _ ↦
  h (isClosedEmbedding_fibre (M := M) (p := p)).countablyMetacompactSpace


/-! ### Perfect normality -/

/-- With a perfectly normal fibre the blow-up is perfectly normal. A closed set splits into its
trace on the open copy of `M ∖ {p}`, an intersection of countably many open sets there, and its
trace on the fibre, the intersection of the collars of radius `1 / (n + 1)` around open sets of
`D` cutting it out. -/
instance perfectlyNormalSpace [PerfectlyNormalSpace D] :
    PerfectlyNormalSpace (ConeBlowUp M p D) where
  closed_gdelta A hA := by
    have hsplit : A = graph '' (graph ⁻¹' A) ∪ fibre '' (fibre ⁻¹' A) := by
      ext z
      refine ⟨fun hz ↦ ?_, ?_⟩
      · by_cases h : z.val.1 = p
        · obtain ⟨d, rfl⟩ := (mem_range_fibre_iff z).2 h
          exact Or.inr ⟨d, hz, rfl⟩
        · obtain ⟨x, rfl⟩ := (mem_range_graph_iff z).2 h
          exact Or.inl ⟨x, hz, rfl⟩
      · rintro (⟨x, hx, rfl⟩ | ⟨d, hd, rfl⟩) <;> assumption
    rw [hsplit]
    refine IsGδ.union ?_ ?_
    · obtain ⟨U, hUo, hU⟩ := isGδ_iff_eq_iInter_nat.1
        (hA.preimage (isOpenEmbedding_graph (M := M) (p := p) (D := D)).continuous).isGδ
      rw [hU, graph_injective.injOn.image_iInter_eq]
      exact IsGδ.iInter_of_isOpen fun n ↦ isOpenEmbedding_graph.isOpenMap _ (hUo n)
    · obtain ⟨V, hVo, hV⟩ := isGδ_iff_eq_iInter_nat.1
        (hA.preimage (isClosedEmbedding_fibre (M := M) (p := p) (D := D)).continuous).isGδ
      have heq : fibre '' (fibre ⁻¹' A) =
          ⋂ n : ℕ, collar (M := M) (p := p) (V n) (1 / ((n : ℝ) + 1)) := by
        ext z
        constructor
        · rintro ⟨d, hd, rfl⟩
          rw [hV] at hd
          exact mem_iInter.2 fun n ↦ fibre_mem_collar (mem_iInter.1 hd n) (by positivity)
        · intro hz
          have hz₀ := mem_iInter.1 hz
          by_cases h : z.val.1 = p
          · obtain ⟨d, rfl⟩ := (mem_range_fibre_iff z).2 h
            refine ⟨d, ?_, rfl⟩
            rw [hV]
            refine mem_iInter.2 fun n ↦ ?_
            obtain ⟨-, d', t, h2, hd', -⟩ := hz₀ n
            have hdd : d = d' := (Prod.mk.inj (UniformCone.of_injective h2)).1
            exact hdd ▸ hd'
          · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.2 h)
            exact absurd (hz₀ n).1 (not_lt.2 hn.le)
      rw [heq]
      exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_collar (hVo n) _

theorem not_perfectlyNormalSpace_of_not (h : ¬PerfectlyNormalSpace D) :
    ¬PerfectlyNormalSpace (ConeBlowUp M p D) := fun _ ↦
  h (isClosedEmbedding_fibre (M := M) (p := p)).isInducing.perfectlyNormalSpace

theorem not_metrizableSpace_of_not (h : ¬MetrizableSpace D) :
    ¬MetrizableSpace (ConeBlowUp M p D) := fun _ ↦
  h (isClosedEmbedding_fibre (M := M) (p := p)).isEmbedding.metrizableSpace

theorem not_isCompletelyMetrizableSpace_of_not (h : ¬IsCompletelyMetrizableSpace D) :
    ¬IsCompletelyMetrizableSpace (ConeBlowUp M p D) := fun _ ↦
  h (isClosedEmbedding_fibre (M := M) (p := p)).IsCompletelyMetrizableSpace

/-! ### Countability and covering properties -/

theorem separableSpace [SeparableSpace M] [PreconnectedSpace M] [Nontrivial M] :
    SeparableSpace (ConeBlowUp M p D) :=
  (denseRange_graph (M := M) (p := p) (D := D)).separableSpace isOpenEmbedding_graph.continuous

theorem firstCountableTopology [FirstCountableTopology D] :
    FirstCountableTopology (ConeBlowUp M p D) :=
  have := UniformCone.firstCountableTopology_iff.2 ‹FirstCountableTopology D›
  inferInstance

theorem not_firstCountableTopology_of_not (h : ¬FirstCountableTopology D) :
    ¬FirstCountableTopology (ConeBlowUp M p D) := fun _ ↦
  h (isClosedEmbedding_fibre (M := M) (p := p)).isEmbedding.firstCountableTopology

theorem not_secondCountableTopology_of_not (h : ¬SecondCountableTopology D) :
    ¬SecondCountableTopology (ConeBlowUp M p D) := fun _ ↦
  h (isClosedEmbedding_fibre (M := M) (p := p)).isEmbedding.secondCountableTopology

theorem range_graph_union_range_fibre :
    range (graph (M := M) (p := p) (D := D)) ∪ range fibre = univ := by
  refine eq_univ_of_forall fun z ↦ ?_
  by_cases h : z.val.1 = p
  · exact Or.inr ((mem_range_fibre_iff z).2 h)
  · exact Or.inl ((mem_range_graph_iff z).2 h)

/-- Over a separable base, a Lindelöf fibre gives a Lindelöf blow-up. -/
theorem lindelofSpace [SeparableSpace M] [LindelofSpace D] :
    LindelofSpace (ConeBlowUp M p D) := by
  have : SecondCountableTopology ({p}ᶜ : Set M) := inferInstance
  exact ⟨range_graph_union_range_fibre (M := M) (p := p) (D := D) ▸
    (isLindelof_range (isOpenEmbedding_graph (M := M) (p := p) (D := D)).continuous).union
      (isLindelof_range (isClosedEmbedding_fibre (M := M) (p := p) (D := D)).continuous)⟩

theorem not_lindelofSpace_of_not (h : ¬LindelofSpace D) :
    ¬LindelofSpace (ConeBlowUp M p D) := fun _ ↦
  h ⟨by simpa using
    (isClosedEmbedding_fibre (M := M) (p := p) (D := D)).isLindelof_preimage isLindelof_univ⟩

theorem not_paracompactSpace_of_not (h : ¬ParacompactSpace D) :
    ¬ParacompactSpace (ConeBlowUp M p D) := fun _ ↦
  h (isClosedEmbedding_fibre (M := M) (p := p)).paracompactSpace

theorem surjective_proj : Function.Surjective (proj : ConeBlowUp M p D → M) := by
  intro m
  by_cases h : m = p
  · exact ⟨fibre (Classical.arbitrary D), h.symm⟩
  · exact ⟨graph ⟨m, h⟩, rfl⟩

/-- Over a nondegenerate biconnected metric base the blow-up is not σ-compact. -/
theorem not_sigmaCompactSpace [BiconnectedSpace M] [Nontrivial M] :
    ¬SigmaCompactSpace (ConeBlowUp M p D) := by
  intro _
  have hsc : IsSigmaCompact (univ : Set M) := by
    rw [← (surjective_proj (p := p) (D := D)).range_eq]
    exact isSigmaCompact_range continuous_proj
  obtain ⟨a, b, hab⟩ := exists_pair_ne M
  exact hab (isTotallyDisconnected_of_isSigmaCompact_of_biconnectedSpace hsc univ Subset.rfl
    isPreconnected_univ trivial trivial)

theorem not_compactSpace [BiconnectedSpace M] [Nontrivial M] :
    ¬CompactSpace (ConeBlowUp M p D) := fun _ ↦
  not_sigmaCompactSpace (p := p) (D := D) inferInstance

/-! ### Local connectedness -/

/-- The blow-up is not locally connected: if it is biconnected, local connectedness would make
it preirreducible, but disjoint open sets of `M ∖ {p}` give disjoint open sets. -/
theorem not_locallyConnectedSpace [T1Space D] [Nontrivial M] [(𝓝[≠] p).NeBot]
    [BiconnectedSpace (ConeBlowUp M p D)] : ¬LocallyConnectedSpace (ConeBlowUp M p D) := by
  intro _
  have := preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
    (X := ConeBlowUp M p D)
  obtain ⟨x, hx⟩ := exists_ne p
  obtain ⟨U, V, hUo, hVo, hxU, hpV, hUV⟩ := t2_separation hx
  obtain ⟨y, hyp, hyV⟩ := Filter.nonempty_of_mem (inter_mem_nhdsWithin {p}ᶜ (hVo.mem_nhds hpV))
  obtain ⟨_, ⟨a, ha, rfl⟩, b, hb, hab⟩ := nonempty_preirreducible_inter
    ((isOpenEmbedding_graph (D := D)).isOpenMap _ (hUo.preimage continuous_subtypeVal))
    ((isOpenEmbedding_graph (D := D)).isOpenMap _ (hVo.preimage continuous_subtypeVal))
    ⟨_, ⟨⟨x, hx⟩, hxU, rfl⟩⟩ ⟨_, ⟨⟨y, hyp⟩, hyV, rfl⟩⟩
  exact disjoint_left.1 hUV ha (graph_injective (M := M) (p := p) (D := D) hab ▸ hb)

/-! ### Homogeneity -/

/-- A point has an open metrizable neighbourhood. -/
def HasMetrizableNhd {Z : Type*} [TopologicalSpace Z] (z : Z) : Prop :=
  ∃ U : Set Z, IsOpen U ∧ z ∈ U ∧ MetrizableSpace U

theorem HasMetrizableNhd.homeomorph {Z : Type*} [TopologicalSpace Z] (e : Z ≃ₜ Z) {z : Z}
    (h : HasMetrizableNhd z) : HasMetrizableNhd (e z) := by
  obtain ⟨U, hUo, hzU, hU⟩ := h
  exact ⟨e '' U, e.isOpenMap U hUo, mem_image_of_mem e hzU,
    (e.image U).symm.isEmbedding.metrizableSpace⟩

theorem hasMetrizableNhd_graph (x : ({p}ᶜ : Set M)) :
    HasMetrizableNhd (graph (M := M) (p := p) (D := D) x) :=
  ⟨range graph, isOpenEmbedding_graph.isOpen_range, mem_range_self x,
    isOpenEmbedding_graph.isEmbedding.toHomeomorph.symm.isEmbedding.metrizableSpace⟩

theorem not_hasMetrizableNhd_fibre {d : D}
    (hd : ∀ V : Set D, IsOpen V → d ∈ V → ¬MetrizableSpace V) :
    ¬HasMetrizableNhd (fibre (M := M) (p := p) d) := by
  rintro ⟨U, hUo, hdU, hU⟩
  refine hd (fibre ⁻¹' U) (hUo.preimage isClosedEmbedding_fibre.continuous) hdU ?_
  let φ : (fibre (M := M) (p := p) ⁻¹' U) → U := fun x ↦ ⟨fibre x, x.property⟩
  have hφ : IsEmbedding φ :=
    (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp
      (isClosedEmbedding_fibre.isEmbedding.comp IsEmbedding.subtypeVal)
  exact hφ.metrizableSpace

/-- If some point of `D` has no metrizable open neighbourhood, the blow-up is not homogeneous:
points of the open copy of `M ∖ {p}` have one. -/
theorem not_homogeneousSpace [Nontrivial M] {d : D}
    (hd : ∀ V : Set D, IsOpen V → d ∈ V → ¬MetrizableSpace V) :
    ¬HomogeneousSpace (ConeBlowUp M p D) := by
  intro hh
  obtain ⟨x, hx⟩ := exists_ne p
  obtain ⟨e, he⟩ := hh.out (graph ⟨x, hx⟩) (fibre d)
  exact not_hasMetrizableNhd_fibre hd (he ▸ (hasMetrizableNhd_graph ⟨x, hx⟩).homeomorph e)

/-- Over a separable base, if some point of `D` has no metrizable open neighbourhood, the
blow-up is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace [SeparableSpace M] [PreconnectedSpace M]
    [Nontrivial M] {d : D} (hd : ∀ V : Set D, IsOpen V → d ∈ V → ¬MetrizableSpace V) :
    ¬CountableDenseHomogeneousSpace (ConeBlowUp M p D) := by
  intro hc
  obtain ⟨Q₀, hQ₀c, hQ₀d⟩ := exists_countable_dense ({p}ᶜ : Set M)
  let Q : Set (ConeBlowUp M p D) := graph '' Q₀
  have hQc : Q.Countable := hQ₀c.image _
  have hQd : Dense Q := denseRange_graph.dense_image isOpenEmbedding_graph.continuous hQ₀d
  let z := fibre (M := M) (p := p) d
  obtain ⟨e, he⟩ := hc.out (insert z Q) Q (hQc.insert z) (hQd.mono (subset_insert z Q)) hQc hQd
  obtain ⟨x, -, hx⟩ : e z ∈ Q := he ▸ mem_image_of_mem e (mem_insert z Q)
  have := (hasMetrizableNhd_graph (D := D) x).homeomorph e.symm
  rw [hx, Homeomorph.symm_apply_apply] at this
  exact not_hasMetrizableNhd_fibre hd this

/-! ### Metrizability and the Baire property -/

/-- Over a metrizable fibre the blow-up is metrizable: it is a subspace of `M × C(D)`. -/
theorem metrizableSpace [MetrizableSpace D] : MetrizableSpace (ConeBlowUp M p D) := by
  have := UniformCone.metric_of_base (X := D)
  infer_instance

/-- Over a completely metrizable base the blow-up is a Baire space: the open copy of `M ∖ {p}`
is dense and completely metrizable. -/
theorem baireSpace [IsCompletelyMetrizableSpace M] [PreconnectedSpace M] [Nontrivial M] :
    BaireSpace (ConeBlowUp M p D) := by
  have : IsCompletelyMetrizableSpace ({p}ᶜ : Set M) :=
    isOpen_compl_singleton.isCompletelyMetrizableSpace
  have hg := isOpenEmbedding_graph (M := M) (p := p) (D := D)
  refine ⟨fun f hof hdf ↦ dense_iff_inter_open.mpr fun O hO hne ↦ ?_⟩
  obtain ⟨_, hxO, z, rfl⟩ :=
    (denseRange_graph (M := M) (p := p) (D := D)).inter_open_nonempty O hO hne
  have hdense : Dense (⋂ n, graph ⁻¹' f n) :=
    dense_iInter_of_isOpen_nat (fun n ↦ (hof n).preimage hg.continuous) fun n ↦
      (hdf n).preimage hg.isOpenMap
  obtain ⟨z', hz'O, hz'⟩ :=
    hdense.inter_open_nonempty (graph ⁻¹' O) (hO.preimage hg.continuous) ⟨z, hxO⟩
  exact ⟨graph z', hz'O, mem_iInter.mpr fun n ↦ mem_iInter.mp hz' n⟩

/-- A non-separable base gives a non-separable blow-up, through the projection. -/
theorem not_separableSpace_of_not_base (h : ¬SeparableSpace M) :
    ¬SeparableSpace (ConeBlowUp M p D) := fun _ ↦
  h ((surjective_proj (p := p) (D := D)).denseRange.separableSpace continuous_proj)

/-- A non-Lindelöf base gives a non-Lindelöf blow-up, through the projection. -/
theorem not_lindelofSpace_of_not_base (h : ¬LindelofSpace M) :
    ¬LindelofSpace (ConeBlowUp M p D) := fun _ ↦
  h ⟨(surjective_proj (p := p) (D := D)).range_eq ▸ isLindelof_range continuous_proj⟩

/-- A point has an open completely metrizable neighbourhood. -/
def HasCompletelyMetrizableNhd {Z : Type*} [TopologicalSpace Z] (z : Z) : Prop :=
  ∃ U : Set Z, IsOpen U ∧ z ∈ U ∧ IsCompletelyMetrizableSpace U

theorem HasCompletelyMetrizableNhd.homeomorph {Z : Type*} [TopologicalSpace Z] (e : Z ≃ₜ Z)
    {z : Z} (h : HasCompletelyMetrizableNhd z) : HasCompletelyMetrizableNhd (e z) := by
  obtain ⟨U, hUo, hzU, hU⟩ := h
  exact ⟨e '' U, e.isOpenMap U hUo, mem_image_of_mem e hzU,
    (e.image U).symm.isClosedEmbedding.IsCompletelyMetrizableSpace⟩

theorem hasCompletelyMetrizableNhd_graph [IsCompletelyMetrizableSpace M]
    (x : ({p}ᶜ : Set M)) : HasCompletelyMetrizableNhd (graph (M := M) (p := p) (D := D) x) := by
  have : IsCompletelyMetrizableSpace ({p}ᶜ : Set M) :=
    isOpen_compl_singleton.isCompletelyMetrizableSpace
  exact ⟨range graph, isOpenEmbedding_graph.isOpen_range, mem_range_self x,
    (isOpenEmbedding_graph (M := M) (p := p) (D := D)).isEmbedding.toHomeomorph.symm
      |>.isClosedEmbedding.IsCompletelyMetrizableSpace⟩

theorem not_hasCompletelyMetrizableNhd_fibre {d : D}
    (hd : ∀ V : Set D, IsOpen V → d ∈ V → ¬IsCompletelyMetrizableSpace V) :
    ¬HasCompletelyMetrizableNhd (fibre (M := M) (p := p) d) := by
  rintro ⟨U, hUo, hdU, hU⟩
  exact hd (fibre ⁻¹' U) (hUo.preimage isClosedEmbedding_fibre.continuous) hdU
    (U.restrictPreimage_isClosedEmbedding isClosedEmbedding_fibre).IsCompletelyMetrizableSpace

/-- Over a completely metrizable base, if some point of `D` has no completely metrizable open
neighbourhood, the blow-up is not homogeneous. -/
theorem not_homogeneousSpace_of_isCompletelyMetrizableSpace [IsCompletelyMetrizableSpace M]
    [Nontrivial M] {d : D}
    (hd : ∀ V : Set D, IsOpen V → d ∈ V → ¬IsCompletelyMetrizableSpace V) :
    ¬HomogeneousSpace (ConeBlowUp M p D) := by
  intro hh
  obtain ⟨x, hx⟩ := exists_ne p
  obtain ⟨e, he⟩ := hh.out (graph ⟨x, hx⟩) (fibre d)
  exact not_hasCompletelyMetrizableNhd_fibre hd
    (he ▸ (hasCompletelyMetrizableNhd_graph ⟨x, hx⟩).homeomorph e)

end ConeBlowUp

end TopologyByExample
