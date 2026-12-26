/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SymmetricRetract
public import TopologyByExample.OpenProblems.Resolved.SymmetricCharts
public import TopologyByExample.OpenProblems.Opit2Ch18To37
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Tactic

/-!
# Finite graphs

A finite graph is a metric continuum which is the union of finitely many arcs that meet only in
their end points. Finite graphs are locally connected and rim-finite, and all their points except
finitely many have a neighbourhood which is an open arc.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X]

/-- An open arc around a point of an open interval. -/
public theorem exists_line {U : Set ℝ} (hU : IsOpen U) {t : ℝ} (ht : t ∈ U) :
    ∃ f : ℝ → ℝ, IsOpenEmbedding f ∧ range f ⊆ U ∧ f 0 = t := by
  obtain ⟨r, hr, h1⟩ := Metric.isOpen_iff.1 hU t ht
  refine ⟨OpenPartialHomeomorph.univBall t r,
    (OpenPartialHomeomorph.univBall t r).isOpenEmbedding
      (OpenPartialHomeomorph.univBall_source t r), ?_,
    OpenPartialHomeomorph.univBall_apply_zero t r⟩
  rw [← image_univ, ← OpenPartialHomeomorph.univBall_source t r,
    (OpenPartialHomeomorph.univBall t r).image_source_eq_target,
    OpenPartialHomeomorph.univBall_target t hr]
  exact h1

section Graph

variable {k : ℕ} {e : Fin k → I → X}

/-- The vertices of a graph. -/
def vertices (e : Fin k → I → X) : Set X := ⋃ i, {e i 0, e i 1}

omit [TopologicalSpace X] in
theorem finite_vertices : (vertices e).Finite := finite_iUnion fun _ ↦ toFinite _

omit [TopologicalSpace X] in
theorem mem_vertices {i : Fin k} {t : I} (ht : t = 0 ∨ t = 1) : e i t ∈ vertices e := by
  refine mem_iUnion.2 ⟨i, ?_⟩
  rcases ht with rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr rfl

variable [T2Space X] (he : ∀ i, IsEmbedding (e i)) (hc : ⋃ i, range (e i) = univ)
  (hm : ∀ i j, i ≠ j → ∀ s t : I, e i s = e j t → (s = 0 ∨ s = 1) ∧ (t = 0 ∨ t = 1))

include he hc in
theorem locallyConnectedSpace_graph : LocallyConnectedSpace X := by
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  let f : Fin k × I → X := fun p ↦ e p.1 p.2
  have hf : Continuous f := continuous_prod_of_discrete_left.2 fun i ↦ (he i).continuous
  have hs : Function.Surjective f := fun x ↦ by
    obtain ⟨i, t, h⟩ := mem_iUnion.1 (hc ▸ mem_univ x : x ∈ ⋃ i, range (e i))
    exact ⟨(i, t), h⟩
  exact (hf.isClosedMap.isQuotientMap hf hs).isCoinducing.locallyConnectedSpace

include he hc hm in
/-- The interior of an edge carries the topology of an open interval. -/
theorem isOpen_image_edge {i : Fin k} {O : Set I} (hO : IsOpen O) (h0 : (0 : I) ∉ O)
    (h1 : (1 : I) ∉ O) : IsOpen (e i '' O) := by
  have h2 : (e i '' O)ᶜ = e i '' Oᶜ ∪ ⋃ j ∈ {j | j ≠ i}, range (e j) := by
    ext x
    constructor
    · intro hx
      obtain ⟨j, t, rfl⟩ := mem_iUnion.1 (hc ▸ mem_univ x : x ∈ ⋃ i, range (e i))
      by_cases hj : j = i
      · subst hj
        exact Or.inl ⟨t, fun ht ↦ hx ⟨t, ht, rfl⟩, rfl⟩
      · exact Or.inr (mem_iUnion₂.2 ⟨j, hj, t, rfl⟩)
    · rintro (⟨t, ht, rfl⟩ | hx) ⟨s, hs, hst⟩
      · exact ht ((he i).injective hst ▸ hs)
      · obtain ⟨j, hj, t, rfl⟩ := mem_iUnion₂.1 hx
        rcases (hm i j (Ne.symm hj) s t hst).1 with rfl | rfl
        · exact h0 hs
        · exact h1 hs
  rw [← isClosed_compl_iff, h2]
  exact ((hO.isClosed_compl.isCompact.image (he i).continuous).isClosed).union
    ((toFinite _).isClosed_biUnion fun j _ ↦ (isCompact_range (he j).continuous).isClosed)

include he hc hm in
theorem exists_openArc_of_notMem {x : X} (hx : x ∉ vertices e) {U : Set X} (hU : IsOpen U)
    (hxU : x ∈ U) : ∃ J : ℝ → X, IsOpenEmbedding J ∧ range J ⊆ U ∧ J 0 = x := by
  obtain ⟨i, t, rfl⟩ := mem_iUnion.1 (hc ▸ mem_univ x : x ∈ ⋃ i, range (e i))
  have ht0 : (0 : ℝ) < t := lt_of_le_of_ne t.property.1 fun h ↦
    hx (mem_vertices (Or.inl (Subtype.ext h.symm)))
  have ht1 : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 fun h ↦
    hx (mem_vertices (Or.inr (Subtype.ext h)))
  obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 (hU.preimage (he i).continuous)
  have htO : (t : ℝ) ∈ O := by
    change t ∈ Subtype.val ⁻¹' O
    rw [hOU]
    exact hxU
  obtain ⟨f, hf, hfO, hf0⟩ := exists_line (hO.inter (isOpen_Ioo (a := (0 : ℝ)) (b := 1)))
    ⟨htO, ht0, ht1⟩
  have hf1 : ∀ s, f s ∈ O ∩ Ioo 0 1 := fun s ↦ hfO (mem_range_self s)
  let g : ℝ → I := fun s ↦ ⟨f s, (hf1 s).2.1.le, (hf1 s).2.2.le⟩
  have hg : Continuous g := hf.continuous.subtype_mk _
  refine ⟨e i ∘ g, .of_continuous_injective_isOpenMap ((he i).continuous.comp hg)
    ((he i).injective.comp fun s s' h ↦ hf.injective (congrArg Subtype.val h)) ?_, ?_, ?_⟩
  · intro V hV
    rw [image_comp]
    refine isOpen_image_edge he hc hm ?_ ?_ ?_
    · have h1 : g '' V = Subtype.val ⁻¹' (f '' V) := by
        ext s
        constructor
        · rintro ⟨v, hv, rfl⟩
          exact ⟨v, hv, rfl⟩
        · rintro ⟨v, hv, h⟩
          exact ⟨v, hv, Subtype.ext h⟩
      rw [h1]
      exact (hf.isOpenMap V hV).preimage continuous_subtypeVal
    · rintro ⟨v, -, h⟩
      exact (hf1 v).2.1.ne' (congrArg Subtype.val h)
    · rintro ⟨v, -, h⟩
      exact (hf1 v).2.2.ne (congrArg Subtype.val h)
  · rintro _ ⟨s, rfl⟩
    have h1 : g s ∈ Subtype.val ⁻¹' O := (hf1 s).1
    rw [hOU] at h1
    exact h1
  · exact congrArg (e i) (Subtype.ext hf0)

theorem rimFinite_unitInterval : RimFinite I := by
  intro t U hU
  obtain ⟨r, hr, h1⟩ := Metric.mem_nhds_iff.1 hU
  refine ⟨Metric.ball t r, h1, Metric.isOpen_ball, Metric.mem_ball_self hr, ?_⟩
  refine Finite.subset (Finite.preimage (f := ((↑) : I → ℝ)) (s := {(t : ℝ) + r, t - r})
    Subtype.val_injective.injOn (toFinite _)) (Metric.frontier_ball_subset_sphere.trans ?_)
  intro s hs
  rw [Metric.mem_sphere, Subtype.dist_eq, Real.dist_eq, abs_eq hr.le] at hs
  rcases hs with h | h
  · exact Or.inl (by linarith)
  · exact Or.inr (by rw [mem_singleton_iff]; linarith)

include he hc hm in
theorem rimFinite_graph : RimFinite X := by
  intro y U hU
  have h1 : ∀ i, ∃ J : Set I, J ⊆ e i ⁻¹' U ∧ IsOpen J ∧ (∀ t, e i t = y → t ∈ J) ∧
      (frontier J).Finite := by
    intro i
    by_cases h : ∃ t, e i t = y
    · obtain ⟨t, rfl⟩ := h
      obtain ⟨J, h1, h2, h3, h4⟩ := rimFinite_unitInterval t _
        ((he i).continuous.continuousAt.preimage_mem_nhds hU)
      exact ⟨J, h1, h2, fun s hs ↦ (he i).injective hs ▸ h3, h4⟩
    · exact ⟨∅, empty_subset _, isOpen_empty, fun t ht ↦ (h ⟨t, ht⟩).elim, by simp⟩
  choose J hJU hJo hyJ hJ using h1
  have hcl : IsClosed (⋃ i, e i '' (J i)ᶜ) := isClosed_iUnion_of_finite fun i ↦
    ((hJo i).isClosed_compl.isCompact.image (he i).continuous).isClosed
  have hWJ : ∀ i t, e i t ∈ (⋃ i, e i '' (J i)ᶜ)ᶜ → t ∈ J i := fun i t h ↦ by
    by_contra ht
    exact h (mem_iUnion.2 ⟨i, t, ht, rfl⟩)
  refine ⟨(⋃ i, e i '' (J i)ᶜ)ᶜ, fun x hx ↦ ?_, hcl.isOpen_compl, ?_, ?_⟩
  · obtain ⟨i, t, rfl⟩ := mem_iUnion.1 (hc ▸ mem_univ x : x ∈ ⋃ i, range (e i))
    exact hJU i (hWJ i t hx)
  · intro hy
    obtain ⟨i, t, ht, h⟩ := mem_iUnion.1 hy
    exact ht (hyJ i t h)
  · refine ((finite_vertices (e := e)).union
      (finite_iUnion fun i ↦ (hJ i).image (e i))).subset fun x hx ↦ ?_
    have h2 : (⋃ i, e i '' (J i)ᶜ)ᶜ ⊆ ⋃ i, e i '' closure (J i) := fun z hz ↦ by
      obtain ⟨i, t, rfl⟩ := mem_iUnion.1 (hc ▸ mem_univ z : z ∈ ⋃ i, range (e i))
      exact mem_iUnion.2 ⟨i, t, subset_closure (hWJ i t hz), rfl⟩
    have h3 : IsClosed (⋃ i, e i '' closure (J i)) := isClosed_iUnion_of_finite fun i ↦
      (isClosed_closure.isCompact.image (he i).continuous).isClosed
    obtain ⟨i, t, ht, hxt⟩ := mem_iUnion.1 (closure_minimal h2 h3 hx.1)
    have h4 := hx.2
    rw [hcl.isOpen_compl.interior_eq, notMem_compl_iff] at h4
    obtain ⟨j, s, hs, hxs⟩ := mem_iUnion.1 h4
    by_cases hij : i = j
    · subst hij
      have hst := (he i).injective (hxt.trans hxs.symm)
      subst hst
      refine Or.inr (mem_iUnion.2 ⟨i, t, ⟨ht, ?_⟩, hxt⟩)
      rwa [(hJo i).interior_eq]
    · exact Or.inl (hxt ▸ mem_vertices (hm i j hij t s (hxt.trans hxs.symm)).1)

end Graph

/-- The properties of finite graphs that we use. -/
public theorem exists_vertices (hX : IsFiniteGraphSpace X) :
    LocallyConnectedSpace X ∧ RimFinite X ∧ ∃ F : Set X, F.Finite ∧
      (∀ p, IsEndpointInDendroid p → p ∈ F) ∧ ∀ x ∉ F, ∀ U, IsOpen U → x ∈ U →
        ∃ J : ℝ → X, IsOpenEmbedding J ∧ range J ⊆ U ∧ J 0 = x := by
  obtain ⟨⟨⟨-, -, -, _⟩, -⟩, k, e, he, hc, hm⟩ := hX
  refine ⟨locallyConnectedSpace_graph he hc, rimFinite_graph he hc hm, vertices e, finite_vertices,
    fun p hp ↦ ?_, fun x hx U hU hxU ↦ exists_openArc_of_notMem he hc hm hx hU hxU⟩
  obtain ⟨i, t, rfl⟩ := mem_iUnion.1 (hc ▸ mem_univ p : p ∈ ⋃ i, range (e i))
  exact mem_vertices (hp (e i) (he i) t rfl)

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
