/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.CurveMoves
import TopologyByExample.OpenProblems.Resolved.Cross
import TopologyByExample.OpenProblems.Resolved.CyclicCover
import Mathlib.Tactic

/-!
# Components of lifted homogeneous continua

Let `X` be a homogeneous metric continuum in the product of the circle and the Hilbert cube, and
let `X'` be its preimage in the product of the real line and the Hilbert cube. A question of
Macías asks whether two points in one component of `X'` always lie in a compact connected subset of
`X'`. We construct a continuum for which this fails.

Let `Y` be the homogeneous curve of finite graphs, and let `φ` and `a` be maps from `Y` to the
circle with disjoint supports which have turns along loops at a common base point. Let `S` be the
pullback of the dyadic solenoid by `φ`. The space `S` is homogeneous, and hence the bundle of halves
of all circle valued maps on `S` is homogeneous. We take a component `X` of this bundle, with the
map to the circle given by `φ`. A path in the infinite cyclic cover goes to height `2 ^ j`, runs
around a loop there, and returns. The end points of such paths converge to a point which cannot be
reached inside a set of bounded height.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LiftedComponents

open EvenCovers GraphCurve

/-- A homogeneous continuum with a map to the circle gives a counterexample if a component of the
infinite cyclic cover is not a union of compact connected sets containing a given point. -/
private theorem not_of_cover {X : Type} [TopologicalSpace X] (hX : IsMetricContinuum X)
    (hh : IsHomogeneousSpace X) (f : C(X, T)) {a b : {p : X × ℝ | f p.1 = (p.2 : T)}}
    (hab : connectedComponent a = connectedComponent b)
    (hK : ¬ ∃ K : Set {p : X × ℝ | f p.1 = (p.2 : T)}, IsCompact K ∧ IsConnected K ∧
      a ∈ K ∧ b ∈ K) :
    ¬ PearlTopologyProceedings1.PearlF34CoveringHomogContinuumComponentsEqCont := by
  intro H
  obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := id hX
  let := metrizableSpaceMetric X
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := X)
  let c : T ≃ₜ Circle := AddCircle.homeomorphCircle one_ne_zero
  let p (t : ℝ) : Circle := c (t : T)
  let i (x : X) : Circle × (ℕ → unitInterval) := (c (f x), e x)
  have hi : IsEmbedding i := by
    refine IsEmbedding.of_comp (by fun_prop) continuous_snd he
  let j (q : {p : X × ℝ | f p.1 = (p.2 : T)}) : ℝ × (ℕ → unitInterval) := (q.val.2, e q.val.1)
  have hj : IsEmbedding j := by
    have h6 : IsEmbedding fun q : X × ℝ ↦ (q.2, e q.1) :=
      (IsEmbedding.id.prodMap he).comp (Homeomorph.prodComm X ℝ).isEmbedding
    exact h6.comp IsEmbedding.subtypeVal
  have hr : range j = (fun z : ℝ × (ℕ → unitInterval) ↦ (p z.1, z.2)) ⁻¹' range i := by
    ext ⟨t, z⟩
    constructor
    · rintro ⟨q, hq⟩
      refine ⟨q.val.1, ?_⟩
      have h7 : q.val.2 = t := congrArg Prod.fst hq
      have h8 : e q.val.1 = z := congrArg Prod.snd hq
      exact Prod.ext (congrArg c (q.property.trans (by rw [h7]))) h8
    · rintro ⟨x, hx⟩
      have h7 : f x = (t : T) := c.injective (congrArg Prod.fst hx)
      have h8 : e x = z := congrArg Prod.snd hx
      exact ⟨⟨(x, t), h7⟩, Prod.ext rfl h8⟩
  let k := hj.toHomeomorph.trans (Homeomorph.setCongr hr)
  let l := hi.toHomeomorph
  have hX' : IsMetricContinuum (range i) :=
    ⟨⟨l.toEquiv.nontrivial_congr.1 h1, l.compactSpace, l.surjective.connectedSpace l.continuous,
      l.t2Space⟩, l.symm.isEmbedding.metrizableSpace⟩
  have hh' : IsHomogeneousSpace (range i) := fun x y ↦ by
    obtain ⟨g, hg⟩ := hh (l.symm x) (l.symm y)
    exact ⟨(l.symm.trans g).trans l, by simp [hg]⟩
  obtain ⟨K, hK1, hK2, hK3, hK4⟩ := H p (range i)
    (c.continuous.comp (AddCircle.continuous_mk' 1))
    (c.isOpenMap.comp QuotientAddGroup.isOpenMap_coe)
    (c.surjective.comp QuotientAddGroup.mk_surjective)
    (fun t s ↦ by
      rw [show p t = p s ↔ (t : T) = (s : T) from c.injective.eq_iff, ← sub_eq_zero,
        ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff]
      exact exists_congr fun n ↦ by rw [zsmul_one, eq_comm])
    hX' hh' (k a) (k b) (by
      refine connectedComponent_eq ?_
      refine k.continuous.image_connectedComponent_subset a ⟨b, ?_, rfl⟩
      exact hab ▸ mem_connectedComponent)
  refine hK ⟨k ⁻¹' K, ?_, ?_, hK3, hK4⟩
  · rw [← k.image_symm]
    exact hK1.image k.symm.continuous
  · rw [← k.image_symm]
    exact hK2.image _ k.symm.continuous.continuousOn

/-- Two points in one component of a lifted homogeneous continuum need not lie in a compact
connected subset. -/
theorem op4467 :
    ¬ PearlTopologyProceedings1.PearlF34CoveringHomogContinuumComponentsEqCont := by
  obtain ⟨φ, a, o, α, β, h, hα, haα, hβ⟩ := exists_loops
  have ho : φ o = 0 := by
    have := hα 0
    rwa [α.source] at this
  obtain ⟨x, x', Q, hQ, hQC, hx, hx', hx1, hx2, hx3⟩ := exists_isPreconnected h ho α β hα hβ
  let C : Set (Total (towerPoint ho)) := connectedComponent x
  have hQ' {q : Total (towerPoint ho) × ℝ} (hq : q ∈ Q) : q.1 ∈ C :=
    (hQ.image Prod.fst continuous_fst.continuousOn).subset_connectedComponent ⟨_, hx, rfl⟩
      ⟨q, hq, rfl⟩
  have hne : x ≠ x' := fun h1 ↦ haα (by rw [← hx3 0, ← h1, hx2])
  have hC : IsMetricContinuum C := by
    refine ⟨⟨⟨⟨x, hQ' hx⟩, ⟨x', hQ' hx'⟩, fun h1 ↦ hne (congrArg Subtype.val h1)⟩,
      isCompact_iff_compactSpace.1 isClosed_connectedComponent.isCompact,
      isConnected_iff_connectedSpace.1 isConnected_connectedComponent, inferInstance⟩,
      inferInstance⟩
  have hh : IsHomogeneousSpace C := by
    intro y y'
    obtain ⟨k, hk⟩ := exists_homeomorph_tower y.val.val.1 y'.val.val.1
    obtain ⟨K, hK⟩ := exists_homeomorph k y.val y'.val hk
    have h1 : C = connectedComponent y.val := connectedComponent_eq y.property
    have h2 : C = connectedComponent y'.val := connectedComponent_eq y'.property
    refine ⟨K.subtype fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩, Subtype.ext hK⟩
    · rw [h2, ← hK]
      exact K.continuous.image_connectedComponent_subset _ ⟨z, h1 ▸ hz, rfl⟩
    · have h3 := K.symm.continuous.image_connectedComponent_subset y'.val ⟨K z, h2 ▸ hz, rfl⟩
      rwa [← hK, K.symm_apply_apply, K.symm_apply_apply, ← h1] at h3
  let f : C(C, T) := ⟨fun y ↦ φ y.val.val.1.val.1, by fun_prop⟩
  let E : Set (C × ℝ) := {p | f p.1 = (p.2 : T)}
  let ι (p : E) : Total (towerPoint ho) × ℝ := (p.val.1.val, p.val.2)
  have hι : IsEmbedding ι :=
    (IsEmbedding.subtypeVal.prodMap IsEmbedding.id).comp IsEmbedding.subtypeVal
  let a₁ : E := ⟨(⟨x, hQ' hx⟩, 0), hQC hx⟩
  let a₂ : E := ⟨(⟨x', hQ' hx'⟩, 0), hQC hx'⟩
  refine not_of_cover hC hh f (a := a₁) (b := a₂) ?_ ?_
  · have h1 : ι '' (ι ⁻¹' Q) = Q := image_preimage_eq_of_subset fun q hq ↦
      ⟨⟨(⟨q.1, hQ' hq⟩, q.2), hQC hq⟩, rfl⟩
    have h2 : IsPreconnected (ι ⁻¹' Q) := by
      rw [← hι.isInducing.isPreconnected_image, h1]
      exact hQ
    exact connectedComponent_eq (h2.subset_connectedComponent (show a₁ ∈ ι ⁻¹' Q from hx) hx')
  · rintro ⟨K, hK, hKc, h1, h2⟩
    obtain ⟨j, hj⟩ := exists_eq_zero h ho (hK.image hι.continuous)
      (hKc.isPreconnected.image _ hι.continuous.continuousOn)
      (by rintro _ ⟨p, -, rfl⟩; exact p.property) ⟨a₁, h1, rfl⟩ ⟨a₂, h2, rfl⟩ hx1 hx2
    exact haα ((hx3 j).symm.trans hj)

end TopologyByExample.OpenProblems.Resolved.LiftedComponents
