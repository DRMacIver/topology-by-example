/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CrookedPlaneRefinement
public import TopologyByExample.Theorems.LeafBundle019
public import TopologyByExample.Theorems.LeafBundle020
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin045
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle009
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.LeafBundle006
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.TinyBundle006
public import TopologyByExample.Theorems.TinyBundle039
public import TopologyByExample.Theorems.TreeIncidenceRealisation
public import TopologyByExample.Theorems.LeafBundle031
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle012
public import TopologyByExample.Theorems.TinyBundle027
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DendriteArcAttachments
import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
import TopologyByExample.Theorems.LeafBundle007
import TopologyByExample.Theorems.StronglyConnectedCovering
import TopologyByExample.Theorems.TinyBundle066
import TopologyByExample.Theorems.ClopenFunctionSpaceTree
import TopologyByExample.Theorems.SparseTwin003
import TopologyByExample.Theorems.SparseTwin038
import TopologyByExample.Theorems.TinyBundle001

/-!
# Metric and category properties of the uniform-height cone

Collapse the zero section of the metric cylinder. Distance to the collapsed section
is height, giving the required neighbourhoods of the apex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter TopologicalSpace

namespace TopologyByExample.UniformCone

open ClosedSetMetricCollapse in
private theorem metric_aux {X : Type*} [MetricSpace X] [Nonempty X] :
    MetrizableSpace (UniformCone X) := by
  let S : Set (X × ℝ) := {q | q.2 = 0}
  have hs : S.Nonempty := ⟨(Classical.arbitrary X, 0), rfl⟩
  have hc : IsClosed S := isClosed_eq continuous_snd continuous_const
  let lift : X × ConeHeight → ↥Sᶜ := fun p ↦
    ⟨(p.1, p.2.val), ne_of_gt p.2.property.1⟩
  have hl : IsEmbedding lift := by
    apply IsEmbedding.subtypeVal.of_comp_iff.mp
    exact IsEmbedding.id.prodMap IsEmbedding.subtypeVal
  let f : UniformCone X → Space S := fun z ↦
    match z with
    | none => ClosedSetMetricCollapse.apex S hs
    | some p => mk S (lift p).val
  have he : IsEmbedding (f ∘ of) :=
    IsEmbedding.subtypeVal.comp ((punctureHomeomorph S hc hs).isEmbedding.comp hl)
  have hd (z : UniformCone X) : dist (f z) (f apex) = height z := by
    cases z with
    | none => exact dist_self _
    | some p =>
      change dist (mk S (p.1, p.2.val)) (ClosedSetMetricCollapse.apex S hs) = p.2.val
      rw [dist_apex]
      apply le_antisymm
      · refine (infDist_le_dist_of_mem (y := (p.1, 0)) (show (p.1, (0 : ℝ)) ∈ S from rfl)).trans ?_
        simp [Prod.dist_eq, abs_of_pos p.2.property.1, p.2.property.1.le]
      · rw [le_infDist hs]
        rintro ⟨x, y⟩ (hy : y = 0)
        subst y
        rw [Prod.dist_eq]
        exact le_max_of_le_right (by simp [abs_of_pos p.2.property.1])
  have hi : Function.Injective f := by
    intro a b hab
    have hab' : height a = height b := by rw [← hd, ← hd b, hab]
    cases a with
    | none =>
      cases b with
      | none => rfl
      | some p => exact (ne_of_gt p.2.property.1 hab'.symm).elim
    | some p =>
      cases b with
      | none => exact (ne_of_gt p.2.property.1 hab').elim
      | some q => exact congrArg of (he.injective hab)
  suffices IsEmbedding f from this.metrizableSpace
  refine ⟨isInducing_iff_nhds.mpr ?_, hi⟩
  intro z
  cases z with
  | none =>
    change 𝓝 (apex : UniformCone X) = comap f (𝓝 (f apex))
    ext U
    rw [mem_comap]
    constructor
    · intro h
      obtain ⟨ε, hε, hsub⟩ := exists_strip_subset h
      refine ⟨ball (f apex) ε, ball_mem_nhds _ hε, fun z hz ↦ hsub ?_⟩
      change height z < ε
      rwa [← hd, ← mem_ball]
    · rintro ⟨V, hv, hsub⟩
      obtain ⟨ε, hε, heV⟩ := Metric.mem_nhds_iff.mp hv
      refine mem_of_superset (strip_mem_nhds hε) fun z hz ↦ hsub (heV ?_)
      rwa [mem_ball, hd]
  | some p =>
    change 𝓝 (of p) = comap f (𝓝 ((f ∘ of) p))
    rw [← isOpenEmbedding_of.map_nhds_eq, he.nhds_eq_comap, ← comap_comap, map_comap_of_mem]
    refine mem_comap.mpr ⟨{f apex}ᶜ, isClosed_singleton.isOpen_compl.mem_nhds
      (fun h ↦ of_ne_apex p (hi h)), ?_⟩
    intro z hz
    cases z with
    | none => exact (hz rfl).elim
    | some q => exact ⟨q, rfl⟩

variable {X : Type*} [TopologicalSpace X]

/-- A compatible metric on the base gives a metrizable uniform cone. -/
theorem metric_of_base [MetrizableSpace X] : MetrizableSpace (UniformCone X) := by
  cases isEmpty_or_nonempty X with
  | inl h =>
    have : Subsingleton (UniformCone X) := by unfold UniformCone; infer_instance
    infer_instance
  | inr h =>
    let := metrizableSpaceMetric X
    exact metric_aux

omit [TopologicalSpace X] in
private theorem partition : range (of : X × ConeHeight → UniformCone X) ∪ {apex} = univ := by
  ext z
  cases z with
  | none => exact iff_of_true (Or.inr rfl) trivial
  | some p => exact iff_of_true (Or.inl ⟨p, rfl⟩) trivial

/-- A completely metrizable base gives a completely metrizable cone. -/
theorem complete_of_base [IsCompletelyMetrizableSpace X] :
    IsCompletelyMetrizableSpace (UniformCone X) := by
  have := metric_of_base (X := X)
  have : IsCompletelyMetrizableSpace ConeHeight :=
    (isOpen_Ioi.isGδ.inter isClosed_Iic.isGδ).isCompletelyMetrizableSpace
  have : IsCompletelyMetrizableSpace (range (of : X × ConeHeight → UniformCone X)) :=
    (Homeomorph.isCompletelyMetrizableSpace_iff
      isOpenEmbedding_of.isEmbedding.toHomeomorph).mp inferInstance
  exact isCompletelyMetrizableSpace_of_union_eq_univ partition

/-- Over an inhabited meagre base the uniform cone is meagre. -/
theorem meagre_of_base [Nonempty X] (h : IsMeagre (univ : Set X)) :
    IsMeagre (univ : Set (UniformCone X)) := by
  have hp : IsMeagre (univ : Set (X × ConeHeight)) := by
    simpa using h.preimage_of_isOpenMap (continuous_fst (Y := ConeHeight)) isOpenMap_fst
  have hs : IsNowhereDense ({apex} : Set (UniformCone X)) := by
    change interior (closure {apex}) = ∅
    rw [isClosed_singleton_apex.closure_eq, eq_empty_iff_forall_notMem]
    intro z hz
    have hz' : z = apex := interior_subset hz
    subst z
    obtain ⟨ε, hε, he⟩ := exists_strip_subset (mem_interior_iff_mem_nhds.mp hz)
    let p : X × ConeHeight :=
      (Classical.arbitrary X, ⟨min (ε / 2) 1, by positivity, min_le_right _ _⟩)
    exact of_ne_apex p (he (show height (of p) < ε from
      (min_le_left _ _).trans_lt (half_lt_self hε)))
  rw [← partition, ← image_univ]
  exact (isOpenEmbedding_of.isEmbedding.isInducing.isMeagre_image hp).union hs.isMeagre

open Theorems.DispersionSetOnlyMainClosures

omit [TopologicalSpace X] in
private theorem height_preimage [Countable X] {s : Set ℝ} (hs : s.Countable) :
    ((height : UniformCone X → ℝ) ⁻¹' s).Countable := by
  have hc : ((Subtype.val : ConeHeight → ℝ) ⁻¹' s).Countable := hs.preimage Subtype.val_injective
  refine (((countable_univ (α := X)).prod hc).image of |>.insert apex).mono ?_
  intro z hz
  cases z with
  | none => exact Or.inl rfl
  | some p => exact Or.inr ⟨p, ⟨trivial, hz⟩, rfl⟩

/-- Cutting the spines at rational heights disperses a cone on countably many metric labels. -/
theorem dispersion_of_countable [MetrizableSpace X] [Countable X] :
    HasCountableDispersionSet (UniformCone X) := by
  have := metric_of_base (X := X)
  refine hasCountableDispersionSet_of_continuous_fibers continuous_height
    isTotallyDisconnected_compl_rat (height_preimage (countable_range _)) ?_
  intro y _
  have := (height_preimage (X := X) (countable_singleton y)).to_subtype
  exact totallyDisconnectedSpace_subtype_iff.mp
    (totallyDisconnectedSpace_of_countable_metrizable _)

/-- The disjoint positive spines force any dispersion set to meet every label. -/
theorem countable_of_dispersion (h : HasCountableDispersionSet (UniformCone X)) :
    Countable X := by
  by_contra hn
  have : Uncountable X := ⟨hn⟩
  have : PreconnectedSpace ConeHeight := isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioc
  have : Nontrivial ConeHeight :=
    ⟨⟨⟨1, by norm_num⟩, ⟨1 / 2, by norm_num⟩, fun e ↦ by
      have := congrArg Subtype.val e
      norm_num at this⟩⟩
  exact not_hasCountableDispersionSet_of_family_maps (fun x : X ↦ fun t : ConeHeight ↦ of (x, t))
    (fun _ ↦ continuous_of.comp (continuous_const.prodMk continuous_id)) of_injective h

end TopologyByExample.UniformCone
