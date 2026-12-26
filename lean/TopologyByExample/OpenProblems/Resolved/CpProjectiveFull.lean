/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpProjectiveProjection
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblems
import TopologyByExample.Theorems.CpInterpolation
import TopologyByExample.Theorems.CompleteProperties
import Mathlib.Topology.Baire.Lemmas

/-!
# Projective completeness and countable projections

Restriction to a closed set is open onto its image by finite
interpolation off that set. For a countable closed set projective
completeness makes this image a dense Gδ subgroup, hence the whole
product. Pseudocompleteness gives the same conclusion for arbitrary
countable sets by the back-and-forth lemma applied to two copies of
the domain.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Function
open TopologyByExample.CpIntervalPseudocompact

namespace TopologyByExample.OpenProblems.Resolved.CpProjective

open TkachukCpOpenProblems

variable {X : Type} [TopologicalSpace X]

private abbrev res (A : Set X) := project (Subtype.val : CpSpace X → X → ℝ) A

variable [T35Space X]

private theorem dense_res (A : Set X) : DenseRange (res A) := by
  let π := project (id : (X → ℝ) → X → ℝ) A
  have hs : Surjective π := by
    intro u
    refine ⟨patch A (fun _ ↦ 0) u, funext fun i ↦ ?_⟩
    simp [π, project, patch, i.property]
  exact hs.denseRange.comp dense_cp.dense (continuous_project continuous_id A)

private theorem open_res {A : Set X} (hc : IsClosed A) :
    IsOpenMap (rangeFactorization (res A)) := by
  classical
  intro U hU
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hU
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨f, hf, rfl⟩
  let T (u : range (res A)) := patch A f.val u.val
  have hT : Continuous T := (continuous_patch A f.val).comp continuous_subtypeVal
  have hf' : T (rangeFactorization (res A) f) ∈ W := by
    change patch A f.val (fun i ↦ f.val i.val) ∈ W
    rwa [patch_self]
  refine Filter.mem_of_superset ((hw.preimage hT).mem_nhds hf') ?_
  rintro ⟨_, g, rfl⟩ hg
  obtain ⟨s, v, hv, hs⟩ := isOpen_pi_iff.mp hw (patch A f.val (res A g)) hg
  obtain ⟨b, hb, hz⟩ := PointwiseFunctionSpace.exists_interpolant_on
    (s.finite_toSet.sdiff (t := A)) (fun x ↦ f.val x - g.val x) (0 : ℝ)
    hc.isOpen_compl (fun _ h ↦ h.2)
  let d : CpSpace X := ⟨fun x ↦ g.val x + b.toFun x, g.property.add b.toContinuousMap.continuous⟩
  have he (x : X) (hx : x ∈ A) : d.val x = g.val x :=
    add_eq_left.mpr (hz _ fun h ↦ h hx)
  refine ⟨d, hs fun x hx ↦ ?_, Subtype.ext (funext fun i ↦ he _ i.property)⟩
  have hd : d.val x = patch A f.val (res A g) x := by
    by_cases h : x ∈ A
    · rw [he x h, patch, dite_eq_left h]
      rfl
    · change g.val x + b.toFun x = _
      rw [hb _ ⟨hx, h⟩, patch, dite_eq_right h]
      exact add_sub_cancel _ _
  rw [hd]
  exact (hv x hx).2

private theorem lift_closed (h : IsProjectivelyComplete (CpSpace X))
    (A : Set X) (hA : A.Countable) (hc : IsClosed A) : Surjective (res A) := by
  intro u
  have : Countable A := hA.to_subtype
  have hM := h _ (rangeFactorization (res A)) inferInstance inferInstance
    (continuous_project continuous_subtypeVal A).rangeFactorization
    (open_res hc) rangeFactorization_surjective
  have : CechCompleteSpace (range (res A)) :=
    CechCompleteSpace.of_isGδ_range isEmbedding_stoneCechUnit hM.2
  have hd : Dense (range (res A)) := dense_res A
  have he : IsDenseEmbedding (Subtype.val : range (res A) → A → ℝ) :=
    ⟨⟨IsInducing.subtypeVal, by simpa only [DenseRange, Subtype.range_val] using hd⟩,
      Subtype.val_injective⟩
  have hg : IsGδ (range (res A)) := by
    simpa only [Subtype.range_val] using CechCompleteSpace.isGδ_range he
  let τ := Homeomorph.addLeft u
  obtain ⟨_, ⟨q, rfl⟩, p, hp⟩ :=
    (Dense.inter_of_Gδ hg (hg.preimage τ.continuous) hd (hd.preimage τ.isOpenMap)).nonempty
  refine ⟨⟨fun x ↦ p.val x - q.val x, p.property.sub q.property⟩, funext fun i ↦ ?_⟩
  exact sub_eq_iff_eq_add.mpr (congrFun hp i)

/-- In a projectively complete function space, all countable closed
subsets of the domain are discrete. -/
public theorem discrete (h : IsProjectivelyComplete (CpSpace X))
    (A : Set X) (hA : A.Countable) (hc : IsClosed A) : IsDiscrete A := by
  classical
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  obtain ⟨f, hf⟩ := lift_closed h A hA hc (fun a ↦ if a.val = x then 1 else 0)
  have he (y : X) (hy : y ∈ A) : f.val y = if y = x then 1 else 0 :=
    congrFun hf ⟨y, hy⟩
  refine ⟨{y | f.val y ≠ 0}, isOpen_ne_fun f.property continuous_const,
    subset_antisymm ?_ (singleton_subset_iff.mpr ⟨?_, hx⟩)⟩
  · rintro y ⟨hne, hy⟩
    exact Classical.byContradiction fun hn ↦ hne ((he y hy).trans (ite_eq_right hn))
  · exact ((he x hx).trans (ite_eq_left rfl)).trans_ne one_ne_zero

/-- Closedness of all countable sets suffices to pass from projective
completeness to full countable projections. -/
public theorem full_of_projective (h : IsProjectivelyComplete (CpSpace X))
    (hc : ∀ A : Set X, A.Countable → IsClosed A) :
    Full (Subtype.val : CpSpace X → X → ℝ) :=
  fun A hA ↦ lift_closed h A hA (hc A hA)

private theorem somewhere (A : Set X) (V : Set (CpSpace X)) (ho : IsOpen V)
    (hn : V.Nonempty) : (interior (closure (res A '' V))).Nonempty := by
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨f, hf⟩ := hn
  let π := project (id : (X → ℝ) → X → ℝ) A
  have hc : Continuous π := continuous_project continuous_id A
  have he : patch A f.val (res A f) ∈ W := by
    rwa [show patch A f.val (res A f) = f.val from patch_self A f.val]
  refine ⟨res A f, mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset
    ((hw.preimage (continuous_patch A f.val)).mem_nhds he) ?_)⟩
  intro u hu
  have hu' : patch A f.val u ∈
      closure (Subtype.val '' (Subtype.val ⁻¹' W : Set (CpSpace X))) :=
    dense_cp.dense.subset_closure_image_preimage_of_isOpen hw hu
  have hh := image_closure_subset_closure_image hc
    ⟨patch A f.val u, hu', (show π (patch A f.val u) = u from
      funext fun i ↦ by simp [π, project, patch, i.property])⟩
  erw [image_image] at hh
  exact hh

/-- Pseudocompleteness implies full countable projections. The argument has the same outline as
Lucas Wiman's `exists_eq_add_of_isPseudocomplete`, used for `TBE-OP-3912`. -/
public theorem full_of_pseudo (h : IsPseudocomplete (CpSpace X)) :
    Full (Subtype.val : CpSpace X → X → ℝ) := by
  intro A hA u
  have : Countable A := hA.to_subtype
  have : Nonempty (CpSpace X) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩
  have : RegularSpace (CpSpace X) := (dense_cp (X := X)).isInducing.regularSpace
  let τ := Homeomorph.addLeft u
  have hr : Continuous (res A) := continuous_project continuous_subtypeVal A
  have hs (V : Set (CpSpace X)) (ho : IsOpen V) (hn : V.Nonempty) :
      (interior (closure ((τ ∘ res A) '' V))).Nonempty := by
    erw [image_comp, ← τ.image_closure, ← τ.image_interior]
    exact (somewhere A V ho hn).image _
  obtain ⟨p, q, hp⟩ := exists_eq_of_isPseudocomplete h h hr (τ.continuous.comp hr)
    (somewhere A) hs (τ.surjective.denseRange.comp (dense_res A) τ.continuous)
  exact ⟨⟨fun x ↦ p.val x - q.val x, p.property.sub q.property⟩,
    funext fun i ↦ sub_eq_iff_eq_add.mpr (congrFun hp i)⟩

end TopologyByExample.OpenProblems.Resolved.CpProjective
