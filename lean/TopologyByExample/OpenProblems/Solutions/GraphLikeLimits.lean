/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.Theorems.IndecomposableInverseLimits

/-!
# Graph-like continua from inverse sequences

On a compact metric space, projections with nested fibers that separate points have
arbitrarily small fibers. Applied to an inverse sequence of copies of a fixed continuum,
this gives the small-fiber surjections in the definition of a graph-like continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open TopologyByExample.SequentialInverseLimit
open Set Function Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
namespace TopologyByExample.OpenProblems.Solutions.GraphLikeLimits

/-- Nested continuous surjections separating points have arbitrarily small fibers. -/
public theorem kLike_of_nested_projections {X K : Type} [MetricSpace X] [TopologicalSpace K]
    [T2Space K]
    (hX : IsMetricContinuum X) (p : ℕ → X → K) (hc : ∀ n, Continuous (p n))
    (hs : ∀ n, Surjective (p n))
    (hn : ∀ {i j : ℕ}, i ≤ j → ∀ {x y}, p j x = p j y → p i x = p i y)
    (sep : ∀ {x y}, (∀ n, p n x = p n y) → x = y) : IsKLikeContinuum K X := by
  let : CompactSpace X := hX.1.2.1
  refine ⟨hX, fun ε hε ↦ ?_⟩
  let far : Set (X × X) := {z | ε ≤ dist z.1 z.2}
  have hfar : IsCompact far := (isClosed_le continuous_const continuous_dist).isCompact
  let U (i : ℕ) : Set (X × X) := {z | p i z.1 ≠ p i z.2}
  have hU (i : ℕ) : IsOpen (U i) :=
    (isClosed_eq ((hc i).comp continuous_fst) ((hc i).comp continuous_snd)).isOpen_compl
  have monoU : Monotone U := fun _ _ hij _ hne he ↦ hne (hn hij he)
  have cover : far ⊆ ⋃ i, U i := by
    rintro ⟨x, y⟩ hxy
    apply mem_iUnion.mpr
    by_contra! h
    have he : x = y := sep (fun n ↦ not_ne_iff.mp (h n))
    exact (not_le_of_gt hε) (by simpa [far, he] using hxy)
  obtain ⟨i, hi⟩ := hfar.elim_directed_cover U hU cover monoU.directed_le
  exact ⟨p i, hc i, hs i, fun _ x y hx hy ↦ lt_of_not_ge
    (fun h ↦ hi (show (x, y) ∈ far from h) (hx.trans hy.symm))⟩

/-- An inverse limit of surjective self-maps of a metric continuum is like that continuum. -/
public theorem limit_kLike {K : Type} [TopologicalSpace K] [MetrizableSpace K] [CompactSpace K]
    [ConnectedSpace K] [Nontrivial K] (f : ℕ → C(K, K)) (hs : ∀ n, Surjective (f n)) :
    letI := metrizableSpaceMetric (Limit (X := fun _ ↦ K) f)
    IsKLikeContinuum K (Limit (X := fun _ ↦ K) f) := by
  let := metrizableSpaceMetric (Limit (X := fun _ ↦ K) f)
  have hsurj := surjective_projection (X := fun _ ↦ K) f hs
  have hnon := (hsurj 0).nontrivial
  exact kLike_of_nested_projections
    ⟨⟨hnon, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩
    (fun n ↦ projection (X := fun _ ↦ K) f n)
    (fun n ↦ (projection (X := fun _ ↦ K) f n).continuous) hsurj
    (fun hij ↦ projection_eq_of_le (X := fun _ ↦ K) f hij) (fun he ↦ Subtype.ext (funext he))


private lemma cross_eq :
    simpleFourOdSet = (Icc (-1 : ℝ) 1 ×ˢ {0}) ∪ ({0} ×ˢ Icc (-1 : ℝ) 1) := by
  ext z
  simp only [simpleFourOdSet, mem_ofPred_eq, mem_union, mem_prod, mem_Icc, mem_singleton_iff]
  tauto

/-- An inverse sequence of surjections on the planar four-od has a four-od-like limit. -/
public theorem fourOd_limit (f : ℕ → C(↥simpleFourOdSet, ↥simpleFourOdSet))
    (hs : ∀ n, Surjective (f n)) :
    letI := metrizableSpaceMetric (Limit (X := fun _ ↦ ↥simpleFourOdSet) f)
    IsKLikeContinuum ↥simpleFourOdSet (Limit (X := fun _ ↦ ↥simpleFourOdSet) f) := by
  have hc : IsCompact simpleFourOdSet := by
    rw [cross_eq]
    exact (isCompact_Icc.prod isCompact_singleton).union (isCompact_singleton.prod isCompact_Icc)
  have hconn : IsConnected simpleFourOdSet := by
    rw [cross_eq]
    exact IsConnected.union ⟨(0, 0), by simp⟩
      ((isConnected_Icc (by norm_num)).prod isConnected_singleton)
      (isConnected_singleton.prod (isConnected_Icc (by norm_num)))
  let : CompactSpace ↥simpleFourOdSet := isCompact_iff_compactSpace.mp hc
  let : ConnectedSpace ↥simpleFourOdSet := isConnected_iff_connectedSpace.mp hconn
  let : Nontrivial ↥simpleFourOdSet :=
    ⟨⟨⟨(0, 0), Or.inl (by norm_num)⟩, ⟨(1, 0), Or.inl (by norm_num)⟩, by
      intro he
      have := congrArg (fun p : ↥simpleFourOdSet ↦ p.val.1) he
      norm_num at this⟩⟩
  exact limit_kLike f hs

end TopologyByExample.OpenProblems.Solutions.GraphLikeLimits
