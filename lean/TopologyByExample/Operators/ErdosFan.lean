/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorDoubledFinitePoints
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityHomeomorphisms
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.CompleteErdosSpaceSwaps
public import TopologyByExample.Spaces.ErdosInfinity
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.ErdosNormExtensionHomeomorphisms
public import TopologyByExample.Spaces.LeafBundle020
public import TopologyByExample.Spaces.SparseTwin002
public import TopologyByExample.Spaces.SparseTwin006
public import TopologyByExample.Spaces.TinyBundle005
public import TopologyByExample.Spaces.TinyBundle006
public import TopologyByExample.Spaces.TinyBundle010
public import TopologyByExample.Spaces.TinyBundle012
public import TopologyByExample.Spaces.TinyBundle013
public import TopologyByExample.Spaces.TinyBundle014
public import TopologyByExample.Theorems.LeafBundle019
public import TopologyByExample.Theorems.LeafBundle020
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin045
public import TopologyByExample.Theorems.TinyBundle009
public import TopologyByExample.Theorems.TinyBundle013
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# The Erdős fan on a metrizable label space

Identify the points at infinity in a family of complete Erdős dispersion spaces,
using the metric collapse of the product with the label space. The punctured fan
projects openly onto the labels, making the fan meagre when the labels are meagre.
Completely metrizable labels give a completely metrizable fan.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.ErdosFan

open CompleteErdosInfinity

universe u

/-- A compatible label metric, complete when possible. For a nonmetrizable
space, use a metric for the discrete topology on its underlying set. -/
@[instance_reducible] def labelMetric (X : Type u) [TopologicalSpace X] : MetricSpace X := by
  classical
  exact if _ : IsCompletelyMetrizableSpace X then completelyMetrizableMetric X
    else if _ : MetrizableSpace X then metrizableSpaceMetric X
    else @metrizableSpaceMetric X ⊥ (by
      let : TopologicalSpace X := ⊥
      let : DiscreteTopology X := ⟨rfl⟩
      infer_instance)

/-- The set of labels, equipped with the chosen label metric. -/
def Labels (X : Type u) := X

variable {X : Type u} [TopologicalSpace X]

instance : MetricSpace (Labels X) := labelMetric X

instance [Nonempty X] : Nonempty (Labels X) := ‹Nonempty X›

/-- For metrizable inputs the label metric gives the original topology. -/
def labelsHomeomorph [hm : MetrizableSpace X] : Labels X ≃ₜ X := by
  change @Homeomorph X X (labelMetric X).toUniformSpace.toTopologicalSpace _
  have h : (labelMetric X).toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› := by
    by_cases hc : IsCompletelyMetrizableSpace X
    · rw [labelMetric, dite_eq_left hc]
      rfl
    · rw [labelMetric, dite_eq_right hc, dite_eq_left hm]
      rfl
  rw [h]
  exact .refl X

instance [hc : IsCompletelyMetrizableSpace X] : CompleteSpace (Labels X) := by
  change @CompleteSpace X (labelMetric X).toUniformSpace
  rw [labelMetric, dite_eq_left hc]
  exact complete_completelyMetrizableMetric X

/-- All the points at infinity in the product. -/
def fibre (X : Type u) : Set (CompleteErdosInfinity × Labels X) :=
  Prod.fst ⁻¹' {point}

/-- The fan with one branch per label, all meeting at a single tip. -/
abbrev Space (X : Type u) [TopologicalSpace X] := ClosedSetMetricCollapse.Space (fibre X)

open ClosedSetMetricCollapse

/-- The fibre at infinity is closed. -/
theorem fibre_closed : IsClosed (fibre X) := isClosed_singleton.preimage continuous_fst

variable [Nonempty X]

omit [TopologicalSpace X] in
/-- Every label supplies one point in the fibre. -/
theorem fibre_nonempty : (fibre X).Nonempty := ⟨(point, Classical.arbitrary _), rfl⟩

/-- The common point of the branches. -/
def tip (X : Type u) [TopologicalSpace X] [Nonempty X] : Space X :=
  apex (fibre X) fibre_nonempty

/-- Removing the tip recovers the punctured product. -/
def puncture : ((fibre X)ᶜ : Set (CompleteErdosInfinity × Labels X)) ≃ₜ
    ({tip X}ᶜ : Set (Space X)) :=
  punctureHomeomorph (fibre X) fibre_closed fibre_nonempty

/-- Every nonempty label space gives a connected fan. -/
theorem preconnectedSpace : PreconnectedSpace (Space X) := by
  apply preconnectedSpace_of_transversal (fibre X) fibre_closed fibre_nonempty
  rintro V hv ⟨⟨e, x⟩, he⟩
  have hc : Continuous (fun z : CompleteErdosInfinity ↦ (z, x)) :=
    continuous_id.prodMk continuous_const
  have hall := (hv.preimage hc).eq_univ ⟨e, he⟩
  exact ⟨(point, x), (show point ∈ (fun z ↦ (z, x)) ⁻¹' V by rw [hall]; trivial), rfl⟩

/-- For a totally disconnected metrizable space of labels the tip disperses the fan. -/
theorem hasDispersionPoint (hm : MetrizableSpace X) (ht : TotallyDisconnectedSpace X) :
    HasDispersionPoint (Space X) := by
  let := preconnectedSpace (X := X)
  let : TotallyDisconnectedSpace (Labels X) := labelsHomeomorph.symm.totallyDisconnectedSpace
  let A := ({point}ᶜ : Set CompleteErdosInfinity)
  let : TotallyDisconnectedSpace A :=
    totallyDisconnectedSpace_subtype_iff.mpr isTotallyDisconnected_compl_point
  let f : ((fibre X)ᶜ : Set (CompleteErdosInfinity × Labels X)) → A × Labels X :=
    fun z ↦ (⟨z.val.1, z.property⟩, z.val.2)
  have hf : Continuous f :=
    (continuous_subtypeVal.fst.subtype_mk _).prodMk continuous_subtypeVal.snd
  have hi : Function.Injective f := fun _ _ h ↦
    Subtype.ext (Prod.ext (congrArg (fun z : A × Labels X ↦ z.1.val) h)
      (congrArg (fun z : A × Labels X ↦ z.2) h))
  refine ⟨⟨tip X, totallyDisconnectedSpace_subtype_iff.mp ⟨?_⟩⟩⟩
  exact isTotallyDisconnected_of_image (hf.comp puncture.symm.continuous).continuousOn
    (hi.comp puncture.symm.injective) (isTotallyDisconnected_of_totallyDisconnectedSpace _)

/-- A complete metric on the labels gives a complete metric on the fan. -/
theorem completelyMetrizable [IsCompletelyMetrizableSpace X] :
    IsCompletelyMetrizableSpace (Space X) := by
  let : CompleteSpace (Space X) := completeSpace (fibre X) fibre_nonempty
  infer_instance

/-- The projection of the puncture onto the original space. -/
def project [MetrizableSpace X] : ({tip X}ᶜ : Set (Space X)) → X :=
  labelsHomeomorph ∘ Prod.snd ∘ Subtype.val ∘ puncture.symm

/-- The punctured fan projects continuously onto the labels. -/
theorem continuous_project [MetrizableSpace X] : Continuous (project (X := X)) :=
  labelsHomeomorph.continuous.comp
    (continuous_subtypeVal.snd.comp puncture.symm.continuous)

/-- Projection of the puncture onto the label space is open. -/
theorem open_project [MetrizableSpace X] : IsOpenMap (project (X := X)) :=
  labelsHomeomorph.isOpenMap.comp (isOpenMap_snd.comp
    (fibre_closed.isOpen_compl.isOpenMap_subtypeVal.comp puncture.symm.isOpenMap))

/-- Every label occurs on the puncture. -/
theorem surjective_project [MetrizableSpace X] : Function.Surjective (project (X := X)) := by
  intro x
  refine ⟨puncture ⟨(ofErdos 0, labelsHomeomorph.symm x), ofErdos_ne_point 0⟩, ?_⟩
  simp [project]

/-- A fan over metrizable labels is separable exactly when the labels are. -/
theorem separable (hm : MetrizableSpace X) : SeparableSpace (Space X) ↔ SeparableSpace X := by
  constructor
  · intro _
    exact surjective_project.denseRange.separableSpace continuous_project
  intro _
  let : SeparableSpace (Labels X) :=
    labelsHomeomorph.symm.surjective.denseRange.separableSpace labelsHomeomorph.symm.continuous
  infer_instance

private theorem tip_nowhereDense : IsNowhereDense ({tip X} : Set (Space X)) := by
  let := preconnectedSpace (X := X)
  have hn : ¬ IsOpen ({tip X} : Set (Space X)) := by
    intro h
    have hu := (show IsClopen ({tip X} : Set (Space X)) from ⟨isClosed_singleton, h⟩).eq_univ
      (singleton_nonempty _)
    obtain ⟨x⟩ := ‹Nonempty (Labels X)›
    have he : ClosedSetMetricCollapse.mk (fibre X) (ofErdos 0, x) ∈ ({tip X} : Set (Space X)) :=
      hu.symm ▸ mem_univ _
    exact ofErdos_ne_point 0 ((mk_eq_apex_iff (fibre X) fibre_closed fibre_nonempty _).mp he)
  rw [isClosed_singleton.isNowhereDense_iff]
  have : Filter.NeBot (𝓝[≠] tip X) :=
    ⟨fun h ↦ hn ((isOpen_singleton_iff_punctured_nhds _).mpr h)⟩
  rw [interior_singleton]

/-- If the label space is metrizable and meagre, so is the fan. -/
theorem secondCategory (hm : MetrizableSpace X) (hs : ¬ IsMeagre (univ : Set (Space X))) :
    ¬ IsMeagre (univ : Set X) := by
  intro h
  have hp : IsMeagre (univ : Set ({tip X}ᶜ : Set (Space X))) := by
    simpa using h.preimage_of_isOpenMap continuous_project open_project
  have hc : IsMeagre ({tip X}ᶜ : Set (Space X)) := by
    simpa only [image_univ, Subtype.range_coe] using IsInducing.subtypeVal.isMeagre_image hp
  exact hs (by simpa using hc.union tip_nowhereDense.isMeagre)

/-- The fan on nonempty labels has cardinality the larger of the continuum and
the cardinality of the labels. -/
theorem cardinality : #(Space X) = max 𝔠 #X := by
  have hE : #CompleteErdosInfinity = 𝔠 := CompleteErdosInfinity.cardinalityContinuum
  have hbase : #CompleteErdosSpace = 𝔠 := CompleteErdosSpace.cardinalityContinuum
  have hinj := mk_injective_on_compl (fibre X) fibre_closed fibre_nonempty
  apply le_antisymm
  · apply (mk_le_of_surjective (surjective_mk (fibre X))).trans
    rw [mk_prod, hE, lift_continuum, lift_id']
    exact (mul_le_mul' (le_max_left _ _) (le_max_right _ _)).trans_eq
      (mul_eq_self (aleph0_le_continuum.trans (le_max_left _ _)))
  refine max_le ?_ ?_
  · obtain ⟨x⟩ := ‹Nonempty (Labels X)›
    have hi : Function.Injective
        (fun e ↦ ClosedSetMetricCollapse.mk (fibre X) (ofErdos e, x)) := by
      intro a b h
      exact ofErdos_injective (congrArg Prod.fst
        (hinj (x₁ := (ofErdos a, x)) (x₂ := (ofErdos b, x))
          (ofErdos_ne_point _) (ofErdos_ne_point _) h))
    simpa only [hbase, lift_continuum, lift_id'] using lift_mk_le'.mpr ⟨⟨_, hi⟩⟩
  · apply mk_le_of_injective (f := fun x : Labels X ↦
      ClosedSetMetricCollapse.mk (fibre X) (ofErdos 0, x))
    intro x y h
    exact congrArg Prod.snd (hinj (x₁ := (ofErdos 0, x)) (x₂ := (ofErdos 0, y))
      (ofErdos_ne_point _) (ofErdos_ne_point _) h)

/-- At most continuum many labels give a fan of continuum cardinality. -/
theorem cardinality_c (h : #X ≤ 𝔠) : #(Space X) = 𝔠 := by
  rw [cardinality, max_eq_left h]

/-- A fan on two to the continuum many labels has the same cardinality. -/
theorem cardinality_pow (h : #X = 2 ^ 𝔠) : #(Space X) = 2 ^ 𝔠 := by
  rw [cardinality, h, max_eq_right (cantor _).le]

/-- The label set has cardinality at most that of the fan. -/
theorem cardinality_bound (h : #(Space X) ≤ 2 ^ 𝔠) : #X ≤ 2 ^ 𝔠 := by
  rw [cardinality] at h
  exact (le_max_right _ _).trans h

end TopologyByExample.ErdosFan
